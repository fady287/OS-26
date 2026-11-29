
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
  800041:	e8 7a 22 00 00       	call   8022c0 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 31 80 00       	push   $0x8031e0
  80004e:	e8 36 0c 00 00       	call   800c89 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 31 80 00       	push   $0x8031e2
  80005e:	e8 26 0c 00 00       	call   800c89 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 f8 31 80 00       	push   $0x8031f8
  80006e:	e8 16 0c 00 00       	call   800c89 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 31 80 00       	push   $0x8031e2
  80007e:	e8 06 0c 00 00       	call   800c89 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 31 80 00       	push   $0x8031e0
  80008e:	e8 f6 0b 00 00       	call   800c89 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 10 32 80 00       	push   $0x803210
  8000a8:	e8 dc 0b 00 00       	call   800c89 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 34 32 80 00       	push   $0x803234
  8000b8:	e8 cc 0b 00 00       	call   800c89 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 56 32 80 00       	push   $0x803256
  8000c8:	e8 bc 0b 00 00       	call   800c89 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 64 32 80 00       	push   $0x803264
  8000d8:	e8 ac 0b 00 00       	call   800c89 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 73 32 80 00       	push   $0x803273
  8000e8:	e8 9c 0b 00 00       	call   800c89 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 83 32 80 00       	push   $0x803283
  8000f8:	e8 8c 0b 00 00       	call   800c89 <cprintf>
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
  800133:	e8 a2 21 00 00       	call   8022da <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 34 1c 00 00       	call   801d7b <malloc>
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
  8001bd:	e8 fe 20 00 00       	call   8022c0 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 8c 32 80 00       	push   $0x80328c
  8001ca:	e8 ba 0a 00 00       	call   800c89 <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 03 21 00 00       	call   8022da <sys_unlock_cons>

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
  8001f4:	68 c0 32 80 00       	push   $0x8032c0
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 e2 32 80 00       	push   $0x8032e2
  800200:	e8 b6 07 00 00       	call   8009bb <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 b6 20 00 00       	call   8022c0 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 f8 32 80 00       	push   $0x8032f8
  800212:	e8 72 0a 00 00       	call   800c89 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 2c 33 80 00       	push   $0x80332c
  800222:	e8 62 0a 00 00       	call   800c89 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 60 33 80 00       	push   $0x803360
  800232:	e8 52 0a 00 00       	call   800c89 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 9b 20 00 00       	call   8022da <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 77 1d 00 00       	call   801fc1 <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 6e 20 00 00       	call   8022c0 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 92 33 80 00       	push   $0x803392
  800260:	e8 24 0a 00 00       	call   800c89 <cprintf>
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
  8002a2:	e8 33 20 00 00       	call   8022da <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 8a 23 00 00       	call   802640 <inctst>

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
  800448:	68 e0 31 80 00       	push   $0x8031e0
  80044d:	e8 37 08 00 00       	call   800c89 <cprintf>
  800452:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	01 d0                	add    %edx,%eax
  800464:	8b 00                	mov    (%eax),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	50                   	push   %eax
  80046a:	68 b0 33 80 00       	push   $0x8033b0
  80046f:	e8 15 08 00 00       	call   800c89 <cprintf>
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
  800498:	68 b5 33 80 00       	push   $0x8033b5
  80049d:	e8 e7 07 00 00       	call   800c89 <cprintf>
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
  80053e:	e8 38 18 00 00       	call   801d7b <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 23 18 00 00       	call   801d7b <malloc>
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
  800700:	e8 bc 18 00 00       	call   801fc1 <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 ae 18 00 00       	call   801fc1 <free>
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
  80072d:	e8 d6 1c 00 00       	call   802408 <sys_cputc>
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
  80073e:	e8 64 1b 00 00       	call   8022a7 <sys_cgetc>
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
  800767:	e8 cc 1d 00 00       	call   802538 <sys_getenvindex>
  80076c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80076f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800772:	89 d0                	mov    %edx,%eax
  800774:	c1 e0 03             	shl    $0x3,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	c1 e0 07             	shl    $0x7,%eax
  80077c:	29 d0                	sub    %edx,%eax
  80077e:	c1 e0 02             	shl    $0x2,%eax
  800781:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800786:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80078b:	a1 24 40 80 00       	mov    0x804024,%eax
  800790:	8a 40 10             	mov    0x10(%eax),%al
  800793:	84 c0                	test   %al,%al
  800795:	74 0d                	je     8007a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800797:	a1 24 40 80 00       	mov    0x804024,%eax
  80079c:	83 c0 10             	add    $0x10,%eax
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
  8007cc:	0f 84 b7 01 00 00    	je     800989 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007d8:	bb f8 34 80 00       	mov    $0x8034f8,%ebx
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
  800810:	e8 23 1f 00 00       	call   802738 <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 a3 1a 00 00       	call   8022c0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 d4 33 80 00       	push   $0x8033d4
  800825:	e8 5f 04 00 00       	call   800c89 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 1d 1f 00 00       	call   802756 <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb 5c 35 80 00       	mov    $0x80355c,%ebx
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
  80086f:	e8 c4 1e 00 00       	call   802738 <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 fc 33 80 00       	push   $0x8033fc
  800882:	e8 02 04 00 00       	call   800c89 <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 59                	jmp    8008e5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80088c:	a1 24 40 80 00       	mov    0x804024,%eax
  800891:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800897:	a1 24 40 80 00       	mov    0x804024,%eax
  80089c:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	52                   	push   %edx
  8008a6:	50                   	push   %eax
  8008a7:	68 20 34 80 00       	push   $0x803420
  8008ac:	e8 d8 03 00 00       	call   800c89 <cprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008b9:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8008bf:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c4:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8008ca:	a1 24 40 80 00       	mov    0x804024,%eax
  8008cf:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8008d5:	51                   	push   %ecx
  8008d6:	52                   	push   %edx
  8008d7:	50                   	push   %eax
  8008d8:	68 48 34 80 00       	push   $0x803448
  8008dd:	e8 a7 03 00 00       	call   800c89 <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ea:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 a0 34 80 00       	push   $0x8034a0
  8008f9:	e8 8b 03 00 00       	call   800c89 <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 b4 34 80 00       	push   $0x8034b4
  800909:	e8 7b 03 00 00       	call   800c89 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800918:	eb 28                	jmp    800942 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80091a:	a1 24 40 80 00       	mov    0x804024,%eax
  80091f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800922:	81 c2 74 04 00 00    	add    $0x474,%edx
  800928:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80092b:	83 ec 04             	sub    $0x4,%esp
  80092e:	50                   	push   %eax
  80092f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800932:	68 cb 34 80 00       	push   $0x8034cb
  800937:	e8 4d 03 00 00       	call   800c89 <cprintf>
  80093c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093f:	ff 45 e4             	incl   -0x1c(%ebp)
  800942:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800946:	7e d2                	jle    80091a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800948:	83 ec 0c             	sub    $0xc,%esp
  80094b:	68 da 34 80 00       	push   $0x8034da
  800950:	e8 34 03 00 00       	call   800c89 <cprintf>
  800955:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800958:	a1 24 40 80 00       	mov    0x804024,%eax
  80095d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800963:	83 ec 08             	sub    $0x8,%esp
  800966:	50                   	push   %eax
  800967:	68 de 34 80 00       	push   $0x8034de
  80096c:	e8 18 03 00 00       	call   800c89 <cprintf>
  800971:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800974:	83 ec 0c             	sub    $0xc,%esp
  800977:	68 d4 33 80 00       	push   $0x8033d4
  80097c:	e8 08 03 00 00       	call   800c89 <cprintf>
  800981:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800984:	e8 51 19 00 00       	call   8022da <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800989:	e8 1f 00 00 00       	call   8009ad <exit>
}
  80098e:	90                   	nop
  80098f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800992:	5b                   	pop    %ebx
  800993:	5e                   	pop    %esi
  800994:	5f                   	pop    %edi
  800995:	5d                   	pop    %ebp
  800996:	c3                   	ret    

00800997 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800997:	55                   	push   %ebp
  800998:	89 e5                	mov    %esp,%ebp
  80099a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099d:	83 ec 0c             	sub    $0xc,%esp
  8009a0:	6a 00                	push   $0x0
  8009a2:	e8 5d 1b 00 00       	call   802504 <sys_destroy_env>
  8009a7:	83 c4 10             	add    $0x10,%esp
}
  8009aa:	90                   	nop
  8009ab:	c9                   	leave  
  8009ac:	c3                   	ret    

008009ad <exit>:

void
exit(void)
{
  8009ad:	55                   	push   %ebp
  8009ae:	89 e5                	mov    %esp,%ebp
  8009b0:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b3:	e8 b2 1b 00 00       	call   80256a <sys_exit_env>
}
  8009b8:	90                   	nop
  8009b9:	c9                   	leave  
  8009ba:	c3                   	ret    

008009bb <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009bb:	55                   	push   %ebp
  8009bc:	89 e5                	mov    %esp,%ebp
  8009be:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009c1:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c4:	83 c0 04             	add    $0x4,%eax
  8009c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009ca:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009cf:	85 c0                	test   %eax,%eax
  8009d1:	74 16                	je     8009e9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d3:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	50                   	push   %eax
  8009dc:	68 c0 35 80 00       	push   $0x8035c0
  8009e1:	e8 a3 02 00 00       	call   800c89 <cprintf>
  8009e6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e9:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ee:	83 ec 0c             	sub    $0xc,%esp
  8009f1:	ff 75 0c             	pushl  0xc(%ebp)
  8009f4:	ff 75 08             	pushl  0x8(%ebp)
  8009f7:	50                   	push   %eax
  8009f8:	68 c8 35 80 00       	push   $0x8035c8
  8009fd:	6a 74                	push   $0x74
  8009ff:	e8 b2 02 00 00       	call   800cb6 <cprintf_colored>
  800a04:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a07:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0a:	83 ec 08             	sub    $0x8,%esp
  800a0d:	ff 75 f4             	pushl  -0xc(%ebp)
  800a10:	50                   	push   %eax
  800a11:	e8 04 02 00 00       	call   800c1a <vcprintf>
  800a16:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a19:	83 ec 08             	sub    $0x8,%esp
  800a1c:	6a 00                	push   $0x0
  800a1e:	68 f0 35 80 00       	push   $0x8035f0
  800a23:	e8 f2 01 00 00       	call   800c1a <vcprintf>
  800a28:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a2b:	e8 7d ff ff ff       	call   8009ad <exit>

	// should not return here
	while (1) ;
  800a30:	eb fe                	jmp    800a30 <_panic+0x75>

00800a32 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a32:	55                   	push   %ebp
  800a33:	89 e5                	mov    %esp,%ebp
  800a35:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a38:	a1 24 40 80 00       	mov    0x804024,%eax
  800a3d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a46:	39 c2                	cmp    %eax,%edx
  800a48:	74 14                	je     800a5e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a4a:	83 ec 04             	sub    $0x4,%esp
  800a4d:	68 f4 35 80 00       	push   $0x8035f4
  800a52:	6a 26                	push   $0x26
  800a54:	68 40 36 80 00       	push   $0x803640
  800a59:	e8 5d ff ff ff       	call   8009bb <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a65:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a6c:	e9 c5 00 00 00       	jmp    800b36 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a74:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7e:	01 d0                	add    %edx,%eax
  800a80:	8b 00                	mov    (%eax),%eax
  800a82:	85 c0                	test   %eax,%eax
  800a84:	75 08                	jne    800a8e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a86:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a89:	e9 a5 00 00 00       	jmp    800b33 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a95:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a9c:	eb 69                	jmp    800b07 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9e:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aac:	89 d0                	mov    %edx,%eax
  800aae:	01 c0                	add    %eax,%eax
  800ab0:	01 d0                	add    %edx,%eax
  800ab2:	c1 e0 03             	shl    $0x3,%eax
  800ab5:	01 c8                	add    %ecx,%eax
  800ab7:	8a 40 04             	mov    0x4(%eax),%al
  800aba:	84 c0                	test   %al,%al
  800abc:	75 46                	jne    800b04 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abe:	a1 24 40 80 00       	mov    0x804024,%eax
  800ac3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800acc:	89 d0                	mov    %edx,%eax
  800ace:	01 c0                	add    %eax,%eax
  800ad0:	01 d0                	add    %edx,%eax
  800ad2:	c1 e0 03             	shl    $0x3,%eax
  800ad5:	01 c8                	add    %ecx,%eax
  800ad7:	8b 00                	mov    (%eax),%eax
  800ad9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800adc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800adf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800af0:	8b 45 08             	mov    0x8(%ebp),%eax
  800af3:	01 c8                	add    %ecx,%eax
  800af5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af7:	39 c2                	cmp    %eax,%edx
  800af9:	75 09                	jne    800b04 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800afb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b02:	eb 15                	jmp    800b19 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b04:	ff 45 e8             	incl   -0x18(%ebp)
  800b07:	a1 24 40 80 00       	mov    0x804024,%eax
  800b0c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b15:	39 c2                	cmp    %eax,%edx
  800b17:	77 85                	ja     800a9e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b19:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1d:	75 14                	jne    800b33 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1f:	83 ec 04             	sub    $0x4,%esp
  800b22:	68 4c 36 80 00       	push   $0x80364c
  800b27:	6a 3a                	push   $0x3a
  800b29:	68 40 36 80 00       	push   $0x803640
  800b2e:	e8 88 fe ff ff       	call   8009bb <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b33:	ff 45 f0             	incl   -0x10(%ebp)
  800b36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b39:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b3c:	0f 8c 2f ff ff ff    	jl     800a71 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b42:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b49:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b50:	eb 26                	jmp    800b78 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b52:	a1 24 40 80 00       	mov    0x804024,%eax
  800b57:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b5d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b60:	89 d0                	mov    %edx,%eax
  800b62:	01 c0                	add    %eax,%eax
  800b64:	01 d0                	add    %edx,%eax
  800b66:	c1 e0 03             	shl    $0x3,%eax
  800b69:	01 c8                	add    %ecx,%eax
  800b6b:	8a 40 04             	mov    0x4(%eax),%al
  800b6e:	3c 01                	cmp    $0x1,%al
  800b70:	75 03                	jne    800b75 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b72:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b75:	ff 45 e0             	incl   -0x20(%ebp)
  800b78:	a1 24 40 80 00       	mov    0x804024,%eax
  800b7d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b86:	39 c2                	cmp    %eax,%edx
  800b88:	77 c8                	ja     800b52 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b90:	74 14                	je     800ba6 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b92:	83 ec 04             	sub    $0x4,%esp
  800b95:	68 a0 36 80 00       	push   $0x8036a0
  800b9a:	6a 44                	push   $0x44
  800b9c:	68 40 36 80 00       	push   $0x803640
  800ba1:	e8 15 fe ff ff       	call   8009bb <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba6:	90                   	nop
  800ba7:	c9                   	leave  
  800ba8:	c3                   	ret    

00800ba9 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba9:	55                   	push   %ebp
  800baa:	89 e5                	mov    %esp,%ebp
  800bac:	53                   	push   %ebx
  800bad:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb3:	8b 00                	mov    (%eax),%eax
  800bb5:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bbb:	89 0a                	mov    %ecx,(%edx)
  800bbd:	8b 55 08             	mov    0x8(%ebp),%edx
  800bc0:	88 d1                	mov    %dl,%cl
  800bc2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcc:	8b 00                	mov    (%eax),%eax
  800bce:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd3:	75 30                	jne    800c05 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd5:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bdb:	a0 40 40 80 00       	mov    0x804040,%al
  800be0:	0f b6 c0             	movzbl %al,%eax
  800be3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be6:	8b 09                	mov    (%ecx),%ecx
  800be8:	89 cb                	mov    %ecx,%ebx
  800bea:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bed:	83 c1 08             	add    $0x8,%ecx
  800bf0:	52                   	push   %edx
  800bf1:	50                   	push   %eax
  800bf2:	53                   	push   %ebx
  800bf3:	51                   	push   %ecx
  800bf4:	e8 83 16 00 00       	call   80227c <sys_cputs>
  800bf9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bff:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c08:	8b 40 04             	mov    0x4(%eax),%eax
  800c0b:	8d 50 01             	lea    0x1(%eax),%edx
  800c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c11:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c14:	90                   	nop
  800c15:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c18:	c9                   	leave  
  800c19:	c3                   	ret    

00800c1a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c1a:	55                   	push   %ebp
  800c1b:	89 e5                	mov    %esp,%ebp
  800c1d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c23:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c2a:	00 00 00 
	b.cnt = 0;
  800c2d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c34:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c37:	ff 75 0c             	pushl  0xc(%ebp)
  800c3a:	ff 75 08             	pushl  0x8(%ebp)
  800c3d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c43:	50                   	push   %eax
  800c44:	68 a9 0b 80 00       	push   $0x800ba9
  800c49:	e8 5a 02 00 00       	call   800ea8 <vprintfmt>
  800c4e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c51:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c57:	a0 40 40 80 00       	mov    0x804040,%al
  800c5c:	0f b6 c0             	movzbl %al,%eax
  800c5f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c65:	52                   	push   %edx
  800c66:	50                   	push   %eax
  800c67:	51                   	push   %ecx
  800c68:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6e:	83 c0 08             	add    $0x8,%eax
  800c71:	50                   	push   %eax
  800c72:	e8 05 16 00 00       	call   80227c <sys_cputs>
  800c77:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c7a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c81:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c87:	c9                   	leave  
  800c88:	c3                   	ret    

00800c89 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c89:	55                   	push   %ebp
  800c8a:	89 e5                	mov    %esp,%ebp
  800c8c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c96:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9f:	83 ec 08             	sub    $0x8,%esp
  800ca2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca5:	50                   	push   %eax
  800ca6:	e8 6f ff ff ff       	call   800c1a <vcprintf>
  800cab:	83 c4 10             	add    $0x10,%esp
  800cae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb4:	c9                   	leave  
  800cb5:	c3                   	ret    

00800cb6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb6:	55                   	push   %ebp
  800cb7:	89 e5                	mov    %esp,%ebp
  800cb9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbc:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	c1 e0 08             	shl    $0x8,%eax
  800cc9:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cce:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cd1:	83 c0 04             	add    $0x4,%eax
  800cd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cda:	83 ec 08             	sub    $0x8,%esp
  800cdd:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce0:	50                   	push   %eax
  800ce1:	e8 34 ff ff ff       	call   800c1a <vcprintf>
  800ce6:	83 c4 10             	add    $0x10,%esp
  800ce9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cec:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cf3:	07 00 00 

	return cnt;
  800cf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d01:	e8 ba 15 00 00       	call   8022c0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d06:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d09:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0f:	83 ec 08             	sub    $0x8,%esp
  800d12:	ff 75 f4             	pushl  -0xc(%ebp)
  800d15:	50                   	push   %eax
  800d16:	e8 ff fe ff ff       	call   800c1a <vcprintf>
  800d1b:	83 c4 10             	add    $0x10,%esp
  800d1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d21:	e8 b4 15 00 00       	call   8022da <sys_unlock_cons>
	return cnt;
  800d26:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d29:	c9                   	leave  
  800d2a:	c3                   	ret    

00800d2b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d2b:	55                   	push   %ebp
  800d2c:	89 e5                	mov    %esp,%ebp
  800d2e:	53                   	push   %ebx
  800d2f:	83 ec 14             	sub    $0x14,%esp
  800d32:	8b 45 10             	mov    0x10(%ebp),%eax
  800d35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d38:	8b 45 14             	mov    0x14(%ebp),%eax
  800d3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3e:	8b 45 18             	mov    0x18(%ebp),%eax
  800d41:	ba 00 00 00 00       	mov    $0x0,%edx
  800d46:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d49:	77 55                	ja     800da0 <printnum+0x75>
  800d4b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4e:	72 05                	jb     800d55 <printnum+0x2a>
  800d50:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d53:	77 4b                	ja     800da0 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d55:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d58:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d5b:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5e:	ba 00 00 00 00       	mov    $0x0,%edx
  800d63:	52                   	push   %edx
  800d64:	50                   	push   %eax
  800d65:	ff 75 f4             	pushl  -0xc(%ebp)
  800d68:	ff 75 f0             	pushl  -0x10(%ebp)
  800d6b:	e8 00 22 00 00       	call   802f70 <__udivdi3>
  800d70:	83 c4 10             	add    $0x10,%esp
  800d73:	83 ec 04             	sub    $0x4,%esp
  800d76:	ff 75 20             	pushl  0x20(%ebp)
  800d79:	53                   	push   %ebx
  800d7a:	ff 75 18             	pushl  0x18(%ebp)
  800d7d:	52                   	push   %edx
  800d7e:	50                   	push   %eax
  800d7f:	ff 75 0c             	pushl  0xc(%ebp)
  800d82:	ff 75 08             	pushl  0x8(%ebp)
  800d85:	e8 a1 ff ff ff       	call   800d2b <printnum>
  800d8a:	83 c4 20             	add    $0x20,%esp
  800d8d:	eb 1a                	jmp    800da9 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8f:	83 ec 08             	sub    $0x8,%esp
  800d92:	ff 75 0c             	pushl  0xc(%ebp)
  800d95:	ff 75 20             	pushl  0x20(%ebp)
  800d98:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9b:	ff d0                	call   *%eax
  800d9d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800da0:	ff 4d 1c             	decl   0x1c(%ebp)
  800da3:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da7:	7f e6                	jg     800d8f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da9:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dac:	bb 00 00 00 00       	mov    $0x0,%ebx
  800db1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db7:	53                   	push   %ebx
  800db8:	51                   	push   %ecx
  800db9:	52                   	push   %edx
  800dba:	50                   	push   %eax
  800dbb:	e8 c0 22 00 00       	call   803080 <__umoddi3>
  800dc0:	83 c4 10             	add    $0x10,%esp
  800dc3:	05 14 39 80 00       	add    $0x803914,%eax
  800dc8:	8a 00                	mov    (%eax),%al
  800dca:	0f be c0             	movsbl %al,%eax
  800dcd:	83 ec 08             	sub    $0x8,%esp
  800dd0:	ff 75 0c             	pushl  0xc(%ebp)
  800dd3:	50                   	push   %eax
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	ff d0                	call   *%eax
  800dd9:	83 c4 10             	add    $0x10,%esp
}
  800ddc:	90                   	nop
  800ddd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800de0:	c9                   	leave  
  800de1:	c3                   	ret    

00800de2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800de2:	55                   	push   %ebp
  800de3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de9:	7e 1c                	jle    800e07 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8b 00                	mov    (%eax),%eax
  800df0:	8d 50 08             	lea    0x8(%eax),%edx
  800df3:	8b 45 08             	mov    0x8(%ebp),%eax
  800df6:	89 10                	mov    %edx,(%eax)
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	8b 00                	mov    (%eax),%eax
  800dfd:	83 e8 08             	sub    $0x8,%eax
  800e00:	8b 50 04             	mov    0x4(%eax),%edx
  800e03:	8b 00                	mov    (%eax),%eax
  800e05:	eb 40                	jmp    800e47 <getuint+0x65>
	else if (lflag)
  800e07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0b:	74 1e                	je     800e2b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	8b 00                	mov    (%eax),%eax
  800e12:	8d 50 04             	lea    0x4(%eax),%edx
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	89 10                	mov    %edx,(%eax)
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	8b 00                	mov    (%eax),%eax
  800e1f:	83 e8 04             	sub    $0x4,%eax
  800e22:	8b 00                	mov    (%eax),%eax
  800e24:	ba 00 00 00 00       	mov    $0x0,%edx
  800e29:	eb 1c                	jmp    800e47 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8b 00                	mov    (%eax),%eax
  800e30:	8d 50 04             	lea    0x4(%eax),%edx
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	89 10                	mov    %edx,(%eax)
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8b 00                	mov    (%eax),%eax
  800e3d:	83 e8 04             	sub    $0x4,%eax
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e47:	5d                   	pop    %ebp
  800e48:	c3                   	ret    

00800e49 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e49:	55                   	push   %ebp
  800e4a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e4c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e50:	7e 1c                	jle    800e6e <getint+0x25>
		return va_arg(*ap, long long);
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	8d 50 08             	lea    0x8(%eax),%edx
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	89 10                	mov    %edx,(%eax)
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8b 00                	mov    (%eax),%eax
  800e64:	83 e8 08             	sub    $0x8,%eax
  800e67:	8b 50 04             	mov    0x4(%eax),%edx
  800e6a:	8b 00                	mov    (%eax),%eax
  800e6c:	eb 38                	jmp    800ea6 <getint+0x5d>
	else if (lflag)
  800e6e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e72:	74 1a                	je     800e8e <getint+0x45>
		return va_arg(*ap, long);
  800e74:	8b 45 08             	mov    0x8(%ebp),%eax
  800e77:	8b 00                	mov    (%eax),%eax
  800e79:	8d 50 04             	lea    0x4(%eax),%edx
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	89 10                	mov    %edx,(%eax)
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	8b 00                	mov    (%eax),%eax
  800e86:	83 e8 04             	sub    $0x4,%eax
  800e89:	8b 00                	mov    (%eax),%eax
  800e8b:	99                   	cltd   
  800e8c:	eb 18                	jmp    800ea6 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	8b 00                	mov    (%eax),%eax
  800e93:	8d 50 04             	lea    0x4(%eax),%edx
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
  800e99:	89 10                	mov    %edx,(%eax)
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8b 00                	mov    (%eax),%eax
  800ea0:	83 e8 04             	sub    $0x4,%eax
  800ea3:	8b 00                	mov    (%eax),%eax
  800ea5:	99                   	cltd   
}
  800ea6:	5d                   	pop    %ebp
  800ea7:	c3                   	ret    

00800ea8 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	56                   	push   %esi
  800eac:	53                   	push   %ebx
  800ead:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eb0:	eb 17                	jmp    800ec9 <vprintfmt+0x21>
			if (ch == '\0')
  800eb2:	85 db                	test   %ebx,%ebx
  800eb4:	0f 84 c1 03 00 00    	je     80127b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eba:	83 ec 08             	sub    $0x8,%esp
  800ebd:	ff 75 0c             	pushl  0xc(%ebp)
  800ec0:	53                   	push   %ebx
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	ff d0                	call   *%eax
  800ec6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec9:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecc:	8d 50 01             	lea    0x1(%eax),%edx
  800ecf:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed2:	8a 00                	mov    (%eax),%al
  800ed4:	0f b6 d8             	movzbl %al,%ebx
  800ed7:	83 fb 25             	cmp    $0x25,%ebx
  800eda:	75 d6                	jne    800eb2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800edc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ee0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eee:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800efc:	8b 45 10             	mov    0x10(%ebp),%eax
  800eff:	8d 50 01             	lea    0x1(%eax),%edx
  800f02:	89 55 10             	mov    %edx,0x10(%ebp)
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	0f b6 d8             	movzbl %al,%ebx
  800f0a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0d:	83 f8 5b             	cmp    $0x5b,%eax
  800f10:	0f 87 3d 03 00 00    	ja     801253 <vprintfmt+0x3ab>
  800f16:	8b 04 85 38 39 80 00 	mov    0x803938(,%eax,4),%eax
  800f1d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f23:	eb d7                	jmp    800efc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f25:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f29:	eb d1                	jmp    800efc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f32:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f35:	89 d0                	mov    %edx,%eax
  800f37:	c1 e0 02             	shl    $0x2,%eax
  800f3a:	01 d0                	add    %edx,%eax
  800f3c:	01 c0                	add    %eax,%eax
  800f3e:	01 d8                	add    %ebx,%eax
  800f40:	83 e8 30             	sub    $0x30,%eax
  800f43:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f46:	8b 45 10             	mov    0x10(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4e:	83 fb 2f             	cmp    $0x2f,%ebx
  800f51:	7e 3e                	jle    800f91 <vprintfmt+0xe9>
  800f53:	83 fb 39             	cmp    $0x39,%ebx
  800f56:	7f 39                	jg     800f91 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f58:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f5b:	eb d5                	jmp    800f32 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f60:	83 c0 04             	add    $0x4,%eax
  800f63:	89 45 14             	mov    %eax,0x14(%ebp)
  800f66:	8b 45 14             	mov    0x14(%ebp),%eax
  800f69:	83 e8 04             	sub    $0x4,%eax
  800f6c:	8b 00                	mov    (%eax),%eax
  800f6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f71:	eb 1f                	jmp    800f92 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f73:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f77:	79 83                	jns    800efc <vprintfmt+0x54>
				width = 0;
  800f79:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f80:	e9 77 ff ff ff       	jmp    800efc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f85:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f8c:	e9 6b ff ff ff       	jmp    800efc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f91:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f92:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f96:	0f 89 60 ff ff ff    	jns    800efc <vprintfmt+0x54>
				width = precision, precision = -1;
  800f9c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fa2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa9:	e9 4e ff ff ff       	jmp    800efc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fae:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fb1:	e9 46 ff ff ff       	jmp    800efc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb9:	83 c0 04             	add    $0x4,%eax
  800fbc:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbf:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc2:	83 e8 04             	sub    $0x4,%eax
  800fc5:	8b 00                	mov    (%eax),%eax
  800fc7:	83 ec 08             	sub    $0x8,%esp
  800fca:	ff 75 0c             	pushl  0xc(%ebp)
  800fcd:	50                   	push   %eax
  800fce:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd1:	ff d0                	call   *%eax
  800fd3:	83 c4 10             	add    $0x10,%esp
			break;
  800fd6:	e9 9b 02 00 00       	jmp    801276 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fdb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fde:	83 c0 04             	add    $0x4,%eax
  800fe1:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe4:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe7:	83 e8 04             	sub    $0x4,%eax
  800fea:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fec:	85 db                	test   %ebx,%ebx
  800fee:	79 02                	jns    800ff2 <vprintfmt+0x14a>
				err = -err;
  800ff0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ff2:	83 fb 64             	cmp    $0x64,%ebx
  800ff5:	7f 0b                	jg     801002 <vprintfmt+0x15a>
  800ff7:	8b 34 9d 80 37 80 00 	mov    0x803780(,%ebx,4),%esi
  800ffe:	85 f6                	test   %esi,%esi
  801000:	75 19                	jne    80101b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801002:	53                   	push   %ebx
  801003:	68 25 39 80 00       	push   $0x803925
  801008:	ff 75 0c             	pushl  0xc(%ebp)
  80100b:	ff 75 08             	pushl  0x8(%ebp)
  80100e:	e8 70 02 00 00       	call   801283 <printfmt>
  801013:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801016:	e9 5b 02 00 00       	jmp    801276 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80101b:	56                   	push   %esi
  80101c:	68 2e 39 80 00       	push   $0x80392e
  801021:	ff 75 0c             	pushl  0xc(%ebp)
  801024:	ff 75 08             	pushl  0x8(%ebp)
  801027:	e8 57 02 00 00       	call   801283 <printfmt>
  80102c:	83 c4 10             	add    $0x10,%esp
			break;
  80102f:	e9 42 02 00 00       	jmp    801276 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801034:	8b 45 14             	mov    0x14(%ebp),%eax
  801037:	83 c0 04             	add    $0x4,%eax
  80103a:	89 45 14             	mov    %eax,0x14(%ebp)
  80103d:	8b 45 14             	mov    0x14(%ebp),%eax
  801040:	83 e8 04             	sub    $0x4,%eax
  801043:	8b 30                	mov    (%eax),%esi
  801045:	85 f6                	test   %esi,%esi
  801047:	75 05                	jne    80104e <vprintfmt+0x1a6>
				p = "(null)";
  801049:	be 31 39 80 00       	mov    $0x803931,%esi
			if (width > 0 && padc != '-')
  80104e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801052:	7e 6d                	jle    8010c1 <vprintfmt+0x219>
  801054:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801058:	74 67                	je     8010c1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80105a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105d:	83 ec 08             	sub    $0x8,%esp
  801060:	50                   	push   %eax
  801061:	56                   	push   %esi
  801062:	e8 1e 03 00 00       	call   801385 <strnlen>
  801067:	83 c4 10             	add    $0x10,%esp
  80106a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106d:	eb 16                	jmp    801085 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801073:	83 ec 08             	sub    $0x8,%esp
  801076:	ff 75 0c             	pushl  0xc(%ebp)
  801079:	50                   	push   %eax
  80107a:	8b 45 08             	mov    0x8(%ebp),%eax
  80107d:	ff d0                	call   *%eax
  80107f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801082:	ff 4d e4             	decl   -0x1c(%ebp)
  801085:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801089:	7f e4                	jg     80106f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80108b:	eb 34                	jmp    8010c1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801091:	74 1c                	je     8010af <vprintfmt+0x207>
  801093:	83 fb 1f             	cmp    $0x1f,%ebx
  801096:	7e 05                	jle    80109d <vprintfmt+0x1f5>
  801098:	83 fb 7e             	cmp    $0x7e,%ebx
  80109b:	7e 12                	jle    8010af <vprintfmt+0x207>
					putch('?', putdat);
  80109d:	83 ec 08             	sub    $0x8,%esp
  8010a0:	ff 75 0c             	pushl  0xc(%ebp)
  8010a3:	6a 3f                	push   $0x3f
  8010a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a8:	ff d0                	call   *%eax
  8010aa:	83 c4 10             	add    $0x10,%esp
  8010ad:	eb 0f                	jmp    8010be <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010af:	83 ec 08             	sub    $0x8,%esp
  8010b2:	ff 75 0c             	pushl  0xc(%ebp)
  8010b5:	53                   	push   %ebx
  8010b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b9:	ff d0                	call   *%eax
  8010bb:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010be:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c1:	89 f0                	mov    %esi,%eax
  8010c3:	8d 70 01             	lea    0x1(%eax),%esi
  8010c6:	8a 00                	mov    (%eax),%al
  8010c8:	0f be d8             	movsbl %al,%ebx
  8010cb:	85 db                	test   %ebx,%ebx
  8010cd:	74 24                	je     8010f3 <vprintfmt+0x24b>
  8010cf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d3:	78 b8                	js     80108d <vprintfmt+0x1e5>
  8010d5:	ff 4d e0             	decl   -0x20(%ebp)
  8010d8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010dc:	79 af                	jns    80108d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010de:	eb 13                	jmp    8010f3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010e0:	83 ec 08             	sub    $0x8,%esp
  8010e3:	ff 75 0c             	pushl  0xc(%ebp)
  8010e6:	6a 20                	push   $0x20
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	ff d0                	call   *%eax
  8010ed:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010f0:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f7:	7f e7                	jg     8010e0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f9:	e9 78 01 00 00       	jmp    801276 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fe:	83 ec 08             	sub    $0x8,%esp
  801101:	ff 75 e8             	pushl  -0x18(%ebp)
  801104:	8d 45 14             	lea    0x14(%ebp),%eax
  801107:	50                   	push   %eax
  801108:	e8 3c fd ff ff       	call   800e49 <getint>
  80110d:	83 c4 10             	add    $0x10,%esp
  801110:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801113:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801116:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801119:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111c:	85 d2                	test   %edx,%edx
  80111e:	79 23                	jns    801143 <vprintfmt+0x29b>
				putch('-', putdat);
  801120:	83 ec 08             	sub    $0x8,%esp
  801123:	ff 75 0c             	pushl  0xc(%ebp)
  801126:	6a 2d                	push   $0x2d
  801128:	8b 45 08             	mov    0x8(%ebp),%eax
  80112b:	ff d0                	call   *%eax
  80112d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801133:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801136:	f7 d8                	neg    %eax
  801138:	83 d2 00             	adc    $0x0,%edx
  80113b:	f7 da                	neg    %edx
  80113d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801140:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801143:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80114a:	e9 bc 00 00 00       	jmp    80120b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114f:	83 ec 08             	sub    $0x8,%esp
  801152:	ff 75 e8             	pushl  -0x18(%ebp)
  801155:	8d 45 14             	lea    0x14(%ebp),%eax
  801158:	50                   	push   %eax
  801159:	e8 84 fc ff ff       	call   800de2 <getuint>
  80115e:	83 c4 10             	add    $0x10,%esp
  801161:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801164:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801167:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116e:	e9 98 00 00 00       	jmp    80120b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801173:	83 ec 08             	sub    $0x8,%esp
  801176:	ff 75 0c             	pushl  0xc(%ebp)
  801179:	6a 58                	push   $0x58
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	ff d0                	call   *%eax
  801180:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801183:	83 ec 08             	sub    $0x8,%esp
  801186:	ff 75 0c             	pushl  0xc(%ebp)
  801189:	6a 58                	push   $0x58
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	ff d0                	call   *%eax
  801190:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801193:	83 ec 08             	sub    $0x8,%esp
  801196:	ff 75 0c             	pushl  0xc(%ebp)
  801199:	6a 58                	push   $0x58
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	ff d0                	call   *%eax
  8011a0:	83 c4 10             	add    $0x10,%esp
			break;
  8011a3:	e9 ce 00 00 00       	jmp    801276 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a8:	83 ec 08             	sub    $0x8,%esp
  8011ab:	ff 75 0c             	pushl  0xc(%ebp)
  8011ae:	6a 30                	push   $0x30
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	ff d0                	call   *%eax
  8011b5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b8:	83 ec 08             	sub    $0x8,%esp
  8011bb:	ff 75 0c             	pushl  0xc(%ebp)
  8011be:	6a 78                	push   $0x78
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	ff d0                	call   *%eax
  8011c5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011cb:	83 c0 04             	add    $0x4,%eax
  8011ce:	89 45 14             	mov    %eax,0x14(%ebp)
  8011d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d4:	83 e8 04             	sub    $0x4,%eax
  8011d7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011dc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011ea:	eb 1f                	jmp    80120b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011ec:	83 ec 08             	sub    $0x8,%esp
  8011ef:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f2:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f5:	50                   	push   %eax
  8011f6:	e8 e7 fb ff ff       	call   800de2 <getuint>
  8011fb:	83 c4 10             	add    $0x10,%esp
  8011fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801201:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801204:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80120b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801212:	83 ec 04             	sub    $0x4,%esp
  801215:	52                   	push   %edx
  801216:	ff 75 e4             	pushl  -0x1c(%ebp)
  801219:	50                   	push   %eax
  80121a:	ff 75 f4             	pushl  -0xc(%ebp)
  80121d:	ff 75 f0             	pushl  -0x10(%ebp)
  801220:	ff 75 0c             	pushl  0xc(%ebp)
  801223:	ff 75 08             	pushl  0x8(%ebp)
  801226:	e8 00 fb ff ff       	call   800d2b <printnum>
  80122b:	83 c4 20             	add    $0x20,%esp
			break;
  80122e:	eb 46                	jmp    801276 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801230:	83 ec 08             	sub    $0x8,%esp
  801233:	ff 75 0c             	pushl  0xc(%ebp)
  801236:	53                   	push   %ebx
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	ff d0                	call   *%eax
  80123c:	83 c4 10             	add    $0x10,%esp
			break;
  80123f:	eb 35                	jmp    801276 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801241:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801248:	eb 2c                	jmp    801276 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80124a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801251:	eb 23                	jmp    801276 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801253:	83 ec 08             	sub    $0x8,%esp
  801256:	ff 75 0c             	pushl  0xc(%ebp)
  801259:	6a 25                	push   $0x25
  80125b:	8b 45 08             	mov    0x8(%ebp),%eax
  80125e:	ff d0                	call   *%eax
  801260:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801263:	ff 4d 10             	decl   0x10(%ebp)
  801266:	eb 03                	jmp    80126b <vprintfmt+0x3c3>
  801268:	ff 4d 10             	decl   0x10(%ebp)
  80126b:	8b 45 10             	mov    0x10(%ebp),%eax
  80126e:	48                   	dec    %eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	3c 25                	cmp    $0x25,%al
  801273:	75 f3                	jne    801268 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801275:	90                   	nop
		}
	}
  801276:	e9 35 fc ff ff       	jmp    800eb0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80127b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80127c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127f:	5b                   	pop    %ebx
  801280:	5e                   	pop    %esi
  801281:	5d                   	pop    %ebp
  801282:	c3                   	ret    

00801283 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801283:	55                   	push   %ebp
  801284:	89 e5                	mov    %esp,%ebp
  801286:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801289:	8d 45 10             	lea    0x10(%ebp),%eax
  80128c:	83 c0 04             	add    $0x4,%eax
  80128f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801292:	8b 45 10             	mov    0x10(%ebp),%eax
  801295:	ff 75 f4             	pushl  -0xc(%ebp)
  801298:	50                   	push   %eax
  801299:	ff 75 0c             	pushl  0xc(%ebp)
  80129c:	ff 75 08             	pushl  0x8(%ebp)
  80129f:	e8 04 fc ff ff       	call   800ea8 <vprintfmt>
  8012a4:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a7:	90                   	nop
  8012a8:	c9                   	leave  
  8012a9:	c3                   	ret    

008012aa <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012aa:	55                   	push   %ebp
  8012ab:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b0:	8b 40 08             	mov    0x8(%eax),%eax
  8012b3:	8d 50 01             	lea    0x1(%eax),%edx
  8012b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bf:	8b 10                	mov    (%eax),%edx
  8012c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c4:	8b 40 04             	mov    0x4(%eax),%eax
  8012c7:	39 c2                	cmp    %eax,%edx
  8012c9:	73 12                	jae    8012dd <sprintputch+0x33>
		*b->buf++ = ch;
  8012cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ce:	8b 00                	mov    (%eax),%eax
  8012d0:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d6:	89 0a                	mov    %ecx,(%edx)
  8012d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8012db:	88 10                	mov    %dl,(%eax)
}
  8012dd:	90                   	nop
  8012de:	5d                   	pop    %ebp
  8012df:	c3                   	ret    

008012e0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012e0:	55                   	push   %ebp
  8012e1:	89 e5                	mov    %esp,%ebp
  8012e3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ef:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f5:	01 d0                	add    %edx,%eax
  8012f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012fa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801301:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801305:	74 06                	je     80130d <vsnprintf+0x2d>
  801307:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80130b:	7f 07                	jg     801314 <vsnprintf+0x34>
		return -E_INVAL;
  80130d:	b8 03 00 00 00       	mov    $0x3,%eax
  801312:	eb 20                	jmp    801334 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801314:	ff 75 14             	pushl  0x14(%ebp)
  801317:	ff 75 10             	pushl  0x10(%ebp)
  80131a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131d:	50                   	push   %eax
  80131e:	68 aa 12 80 00       	push   $0x8012aa
  801323:	e8 80 fb ff ff       	call   800ea8 <vprintfmt>
  801328:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80132b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801331:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801334:	c9                   	leave  
  801335:	c3                   	ret    

00801336 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801336:	55                   	push   %ebp
  801337:	89 e5                	mov    %esp,%ebp
  801339:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80133c:	8d 45 10             	lea    0x10(%ebp),%eax
  80133f:	83 c0 04             	add    $0x4,%eax
  801342:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801345:	8b 45 10             	mov    0x10(%ebp),%eax
  801348:	ff 75 f4             	pushl  -0xc(%ebp)
  80134b:	50                   	push   %eax
  80134c:	ff 75 0c             	pushl  0xc(%ebp)
  80134f:	ff 75 08             	pushl  0x8(%ebp)
  801352:	e8 89 ff ff ff       	call   8012e0 <vsnprintf>
  801357:	83 c4 10             	add    $0x10,%esp
  80135a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801360:	c9                   	leave  
  801361:	c3                   	ret    

00801362 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801362:	55                   	push   %ebp
  801363:	89 e5                	mov    %esp,%ebp
  801365:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801368:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80136f:	eb 06                	jmp    801377 <strlen+0x15>
		n++;
  801371:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801374:	ff 45 08             	incl   0x8(%ebp)
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	8a 00                	mov    (%eax),%al
  80137c:	84 c0                	test   %al,%al
  80137e:	75 f1                	jne    801371 <strlen+0xf>
		n++;
	return n;
  801380:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801383:	c9                   	leave  
  801384:	c3                   	ret    

00801385 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801385:	55                   	push   %ebp
  801386:	89 e5                	mov    %esp,%ebp
  801388:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80138b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801392:	eb 09                	jmp    80139d <strnlen+0x18>
		n++;
  801394:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801397:	ff 45 08             	incl   0x8(%ebp)
  80139a:	ff 4d 0c             	decl   0xc(%ebp)
  80139d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013a1:	74 09                	je     8013ac <strnlen+0x27>
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	84 c0                	test   %al,%al
  8013aa:	75 e8                	jne    801394 <strnlen+0xf>
		n++;
	return n;
  8013ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013bd:	90                   	nop
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	8d 50 01             	lea    0x1(%eax),%edx
  8013c4:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ca:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013cd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013d0:	8a 12                	mov    (%edx),%dl
  8013d2:	88 10                	mov    %dl,(%eax)
  8013d4:	8a 00                	mov    (%eax),%al
  8013d6:	84 c0                	test   %al,%al
  8013d8:	75 e4                	jne    8013be <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013da:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013dd:	c9                   	leave  
  8013de:	c3                   	ret    

008013df <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013df:	55                   	push   %ebp
  8013e0:	89 e5                	mov    %esp,%ebp
  8013e2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013eb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013f2:	eb 1f                	jmp    801413 <strncpy+0x34>
		*dst++ = *src;
  8013f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f7:	8d 50 01             	lea    0x1(%eax),%edx
  8013fa:	89 55 08             	mov    %edx,0x8(%ebp)
  8013fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801400:	8a 12                	mov    (%edx),%dl
  801402:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801404:	8b 45 0c             	mov    0xc(%ebp),%eax
  801407:	8a 00                	mov    (%eax),%al
  801409:	84 c0                	test   %al,%al
  80140b:	74 03                	je     801410 <strncpy+0x31>
			src++;
  80140d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801410:	ff 45 fc             	incl   -0x4(%ebp)
  801413:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801416:	3b 45 10             	cmp    0x10(%ebp),%eax
  801419:	72 d9                	jb     8013f4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80141b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80141e:	c9                   	leave  
  80141f:	c3                   	ret    

00801420 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801420:	55                   	push   %ebp
  801421:	89 e5                	mov    %esp,%ebp
  801423:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801426:	8b 45 08             	mov    0x8(%ebp),%eax
  801429:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80142c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801430:	74 30                	je     801462 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801432:	eb 16                	jmp    80144a <strlcpy+0x2a>
			*dst++ = *src++;
  801434:	8b 45 08             	mov    0x8(%ebp),%eax
  801437:	8d 50 01             	lea    0x1(%eax),%edx
  80143a:	89 55 08             	mov    %edx,0x8(%ebp)
  80143d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801440:	8d 4a 01             	lea    0x1(%edx),%ecx
  801443:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801446:	8a 12                	mov    (%edx),%dl
  801448:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80144a:	ff 4d 10             	decl   0x10(%ebp)
  80144d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801451:	74 09                	je     80145c <strlcpy+0x3c>
  801453:	8b 45 0c             	mov    0xc(%ebp),%eax
  801456:	8a 00                	mov    (%eax),%al
  801458:	84 c0                	test   %al,%al
  80145a:	75 d8                	jne    801434 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80145c:	8b 45 08             	mov    0x8(%ebp),%eax
  80145f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801462:	8b 55 08             	mov    0x8(%ebp),%edx
  801465:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801468:	29 c2                	sub    %eax,%edx
  80146a:	89 d0                	mov    %edx,%eax
}
  80146c:	c9                   	leave  
  80146d:	c3                   	ret    

0080146e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80146e:	55                   	push   %ebp
  80146f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801471:	eb 06                	jmp    801479 <strcmp+0xb>
		p++, q++;
  801473:	ff 45 08             	incl   0x8(%ebp)
  801476:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	84 c0                	test   %al,%al
  801480:	74 0e                	je     801490 <strcmp+0x22>
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 10                	mov    (%eax),%dl
  801487:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148a:	8a 00                	mov    (%eax),%al
  80148c:	38 c2                	cmp    %al,%dl
  80148e:	74 e3                	je     801473 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801490:	8b 45 08             	mov    0x8(%ebp),%eax
  801493:	8a 00                	mov    (%eax),%al
  801495:	0f b6 d0             	movzbl %al,%edx
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	0f b6 c0             	movzbl %al,%eax
  8014a0:	29 c2                	sub    %eax,%edx
  8014a2:	89 d0                	mov    %edx,%eax
}
  8014a4:	5d                   	pop    %ebp
  8014a5:	c3                   	ret    

008014a6 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014a6:	55                   	push   %ebp
  8014a7:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014a9:	eb 09                	jmp    8014b4 <strncmp+0xe>
		n--, p++, q++;
  8014ab:	ff 4d 10             	decl   0x10(%ebp)
  8014ae:	ff 45 08             	incl   0x8(%ebp)
  8014b1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014b4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b8:	74 17                	je     8014d1 <strncmp+0x2b>
  8014ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bd:	8a 00                	mov    (%eax),%al
  8014bf:	84 c0                	test   %al,%al
  8014c1:	74 0e                	je     8014d1 <strncmp+0x2b>
  8014c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c6:	8a 10                	mov    (%eax),%dl
  8014c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cb:	8a 00                	mov    (%eax),%al
  8014cd:	38 c2                	cmp    %al,%dl
  8014cf:	74 da                	je     8014ab <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d5:	75 07                	jne    8014de <strncmp+0x38>
		return 0;
  8014d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8014dc:	eb 14                	jmp    8014f2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	8a 00                	mov    (%eax),%al
  8014e3:	0f b6 d0             	movzbl %al,%edx
  8014e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	0f b6 c0             	movzbl %al,%eax
  8014ee:	29 c2                	sub    %eax,%edx
  8014f0:	89 d0                	mov    %edx,%eax
}
  8014f2:	5d                   	pop    %ebp
  8014f3:	c3                   	ret    

008014f4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014f4:	55                   	push   %ebp
  8014f5:	89 e5                	mov    %esp,%ebp
  8014f7:	83 ec 04             	sub    $0x4,%esp
  8014fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801500:	eb 12                	jmp    801514 <strchr+0x20>
		if (*s == c)
  801502:	8b 45 08             	mov    0x8(%ebp),%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80150a:	75 05                	jne    801511 <strchr+0x1d>
			return (char *) s;
  80150c:	8b 45 08             	mov    0x8(%ebp),%eax
  80150f:	eb 11                	jmp    801522 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801511:	ff 45 08             	incl   0x8(%ebp)
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	8a 00                	mov    (%eax),%al
  801519:	84 c0                	test   %al,%al
  80151b:	75 e5                	jne    801502 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80151d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801522:	c9                   	leave  
  801523:	c3                   	ret    

00801524 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801524:	55                   	push   %ebp
  801525:	89 e5                	mov    %esp,%ebp
  801527:	83 ec 04             	sub    $0x4,%esp
  80152a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801530:	eb 0d                	jmp    80153f <strfind+0x1b>
		if (*s == c)
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	8a 00                	mov    (%eax),%al
  801537:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80153a:	74 0e                	je     80154a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80153c:	ff 45 08             	incl   0x8(%ebp)
  80153f:	8b 45 08             	mov    0x8(%ebp),%eax
  801542:	8a 00                	mov    (%eax),%al
  801544:	84 c0                	test   %al,%al
  801546:	75 ea                	jne    801532 <strfind+0xe>
  801548:	eb 01                	jmp    80154b <strfind+0x27>
		if (*s == c)
			break;
  80154a:	90                   	nop
	return (char *) s;
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80154e:	c9                   	leave  
  80154f:	c3                   	ret    

00801550 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
  801553:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801556:	8b 45 08             	mov    0x8(%ebp),%eax
  801559:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80155c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801560:	76 63                	jbe    8015c5 <memset+0x75>
		uint64 data_block = c;
  801562:	8b 45 0c             	mov    0xc(%ebp),%eax
  801565:	99                   	cltd   
  801566:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801569:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80156c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801572:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801576:	c1 e0 08             	shl    $0x8,%eax
  801579:	09 45 f0             	or     %eax,-0x10(%ebp)
  80157c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80157f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801582:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801585:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801589:	c1 e0 10             	shl    $0x10,%eax
  80158c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80158f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801592:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801595:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801598:	89 c2                	mov    %eax,%edx
  80159a:	b8 00 00 00 00       	mov    $0x0,%eax
  80159f:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a2:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015a5:	eb 18                	jmp    8015bf <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015a7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015aa:	8d 41 08             	lea    0x8(%ecx),%eax
  8015ad:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b6:	89 01                	mov    %eax,(%ecx)
  8015b8:	89 51 04             	mov    %edx,0x4(%ecx)
  8015bb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015c3:	77 e2                	ja     8015a7 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015c5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c9:	74 23                	je     8015ee <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015d1:	eb 0e                	jmp    8015e1 <memset+0x91>
			*p8++ = (uint8)c;
  8015d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d6:	8d 50 01             	lea    0x1(%eax),%edx
  8015d9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015df:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e7:	89 55 10             	mov    %edx,0x10(%ebp)
  8015ea:	85 c0                	test   %eax,%eax
  8015ec:	75 e5                	jne    8015d3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015f1:	c9                   	leave  
  8015f2:	c3                   	ret    

008015f3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015f3:	55                   	push   %ebp
  8015f4:	89 e5                	mov    %esp,%ebp
  8015f6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801605:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801609:	76 24                	jbe    80162f <memcpy+0x3c>
		while(n >= 8){
  80160b:	eb 1c                	jmp    801629 <memcpy+0x36>
			*d64 = *s64;
  80160d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801610:	8b 50 04             	mov    0x4(%eax),%edx
  801613:	8b 00                	mov    (%eax),%eax
  801615:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801618:	89 01                	mov    %eax,(%ecx)
  80161a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80161d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801621:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801625:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801629:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162d:	77 de                	ja     80160d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80162f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801633:	74 31                	je     801666 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801635:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801638:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80163b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80163e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801641:	eb 16                	jmp    801659 <memcpy+0x66>
			*d8++ = *s8++;
  801643:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801646:	8d 50 01             	lea    0x1(%eax),%edx
  801649:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80164c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801652:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801655:	8a 12                	mov    (%edx),%dl
  801657:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801659:	8b 45 10             	mov    0x10(%ebp),%eax
  80165c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80165f:	89 55 10             	mov    %edx,0x10(%ebp)
  801662:	85 c0                	test   %eax,%eax
  801664:	75 dd                	jne    801643 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801666:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
  80166e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801671:	8b 45 0c             	mov    0xc(%ebp),%eax
  801674:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
  80167a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801680:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801683:	73 50                	jae    8016d5 <memmove+0x6a>
  801685:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801688:	8b 45 10             	mov    0x10(%ebp),%eax
  80168b:	01 d0                	add    %edx,%eax
  80168d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801690:	76 43                	jbe    8016d5 <memmove+0x6a>
		s += n;
  801692:	8b 45 10             	mov    0x10(%ebp),%eax
  801695:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801698:	8b 45 10             	mov    0x10(%ebp),%eax
  80169b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169e:	eb 10                	jmp    8016b0 <memmove+0x45>
			*--d = *--s;
  8016a0:	ff 4d f8             	decl   -0x8(%ebp)
  8016a3:	ff 4d fc             	decl   -0x4(%ebp)
  8016a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a9:	8a 10                	mov    (%eax),%dl
  8016ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ae:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b9:	85 c0                	test   %eax,%eax
  8016bb:	75 e3                	jne    8016a0 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016bd:	eb 23                	jmp    8016e2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c2:	8d 50 01             	lea    0x1(%eax),%edx
  8016c5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016c8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ce:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016d1:	8a 12                	mov    (%edx),%dl
  8016d3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016db:	89 55 10             	mov    %edx,0x10(%ebp)
  8016de:	85 c0                	test   %eax,%eax
  8016e0:	75 dd                	jne    8016bf <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e5:	c9                   	leave  
  8016e6:	c3                   	ret    

008016e7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016e7:	55                   	push   %ebp
  8016e8:	89 e5                	mov    %esp,%ebp
  8016ea:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016f9:	eb 2a                	jmp    801725 <memcmp+0x3e>
		if (*s1 != *s2)
  8016fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fe:	8a 10                	mov    (%eax),%dl
  801700:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801703:	8a 00                	mov    (%eax),%al
  801705:	38 c2                	cmp    %al,%dl
  801707:	74 16                	je     80171f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801709:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170c:	8a 00                	mov    (%eax),%al
  80170e:	0f b6 d0             	movzbl %al,%edx
  801711:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801714:	8a 00                	mov    (%eax),%al
  801716:	0f b6 c0             	movzbl %al,%eax
  801719:	29 c2                	sub    %eax,%edx
  80171b:	89 d0                	mov    %edx,%eax
  80171d:	eb 18                	jmp    801737 <memcmp+0x50>
		s1++, s2++;
  80171f:	ff 45 fc             	incl   -0x4(%ebp)
  801722:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801725:	8b 45 10             	mov    0x10(%ebp),%eax
  801728:	8d 50 ff             	lea    -0x1(%eax),%edx
  80172b:	89 55 10             	mov    %edx,0x10(%ebp)
  80172e:	85 c0                	test   %eax,%eax
  801730:	75 c9                	jne    8016fb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801732:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801737:	c9                   	leave  
  801738:	c3                   	ret    

00801739 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801739:	55                   	push   %ebp
  80173a:	89 e5                	mov    %esp,%ebp
  80173c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80173f:	8b 55 08             	mov    0x8(%ebp),%edx
  801742:	8b 45 10             	mov    0x10(%ebp),%eax
  801745:	01 d0                	add    %edx,%eax
  801747:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80174a:	eb 15                	jmp    801761 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
  80174f:	8a 00                	mov    (%eax),%al
  801751:	0f b6 d0             	movzbl %al,%edx
  801754:	8b 45 0c             	mov    0xc(%ebp),%eax
  801757:	0f b6 c0             	movzbl %al,%eax
  80175a:	39 c2                	cmp    %eax,%edx
  80175c:	74 0d                	je     80176b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80175e:	ff 45 08             	incl   0x8(%ebp)
  801761:	8b 45 08             	mov    0x8(%ebp),%eax
  801764:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801767:	72 e3                	jb     80174c <memfind+0x13>
  801769:	eb 01                	jmp    80176c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80176b:	90                   	nop
	return (void *) s;
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80176f:	c9                   	leave  
  801770:	c3                   	ret    

00801771 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
  801774:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801777:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80177e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801785:	eb 03                	jmp    80178a <strtol+0x19>
		s++;
  801787:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80178a:	8b 45 08             	mov    0x8(%ebp),%eax
  80178d:	8a 00                	mov    (%eax),%al
  80178f:	3c 20                	cmp    $0x20,%al
  801791:	74 f4                	je     801787 <strtol+0x16>
  801793:	8b 45 08             	mov    0x8(%ebp),%eax
  801796:	8a 00                	mov    (%eax),%al
  801798:	3c 09                	cmp    $0x9,%al
  80179a:	74 eb                	je     801787 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	8a 00                	mov    (%eax),%al
  8017a1:	3c 2b                	cmp    $0x2b,%al
  8017a3:	75 05                	jne    8017aa <strtol+0x39>
		s++;
  8017a5:	ff 45 08             	incl   0x8(%ebp)
  8017a8:	eb 13                	jmp    8017bd <strtol+0x4c>
	else if (*s == '-')
  8017aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ad:	8a 00                	mov    (%eax),%al
  8017af:	3c 2d                	cmp    $0x2d,%al
  8017b1:	75 0a                	jne    8017bd <strtol+0x4c>
		s++, neg = 1;
  8017b3:	ff 45 08             	incl   0x8(%ebp)
  8017b6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017c1:	74 06                	je     8017c9 <strtol+0x58>
  8017c3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017c7:	75 20                	jne    8017e9 <strtol+0x78>
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	8a 00                	mov    (%eax),%al
  8017ce:	3c 30                	cmp    $0x30,%al
  8017d0:	75 17                	jne    8017e9 <strtol+0x78>
  8017d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d5:	40                   	inc    %eax
  8017d6:	8a 00                	mov    (%eax),%al
  8017d8:	3c 78                	cmp    $0x78,%al
  8017da:	75 0d                	jne    8017e9 <strtol+0x78>
		s += 2, base = 16;
  8017dc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017e0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017e7:	eb 28                	jmp    801811 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017e9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ed:	75 15                	jne    801804 <strtol+0x93>
  8017ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	3c 30                	cmp    $0x30,%al
  8017f6:	75 0c                	jne    801804 <strtol+0x93>
		s++, base = 8;
  8017f8:	ff 45 08             	incl   0x8(%ebp)
  8017fb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801802:	eb 0d                	jmp    801811 <strtol+0xa0>
	else if (base == 0)
  801804:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801808:	75 07                	jne    801811 <strtol+0xa0>
		base = 10;
  80180a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801811:	8b 45 08             	mov    0x8(%ebp),%eax
  801814:	8a 00                	mov    (%eax),%al
  801816:	3c 2f                	cmp    $0x2f,%al
  801818:	7e 19                	jle    801833 <strtol+0xc2>
  80181a:	8b 45 08             	mov    0x8(%ebp),%eax
  80181d:	8a 00                	mov    (%eax),%al
  80181f:	3c 39                	cmp    $0x39,%al
  801821:	7f 10                	jg     801833 <strtol+0xc2>
			dig = *s - '0';
  801823:	8b 45 08             	mov    0x8(%ebp),%eax
  801826:	8a 00                	mov    (%eax),%al
  801828:	0f be c0             	movsbl %al,%eax
  80182b:	83 e8 30             	sub    $0x30,%eax
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801831:	eb 42                	jmp    801875 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801833:	8b 45 08             	mov    0x8(%ebp),%eax
  801836:	8a 00                	mov    (%eax),%al
  801838:	3c 60                	cmp    $0x60,%al
  80183a:	7e 19                	jle    801855 <strtol+0xe4>
  80183c:	8b 45 08             	mov    0x8(%ebp),%eax
  80183f:	8a 00                	mov    (%eax),%al
  801841:	3c 7a                	cmp    $0x7a,%al
  801843:	7f 10                	jg     801855 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801845:	8b 45 08             	mov    0x8(%ebp),%eax
  801848:	8a 00                	mov    (%eax),%al
  80184a:	0f be c0             	movsbl %al,%eax
  80184d:	83 e8 57             	sub    $0x57,%eax
  801850:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801853:	eb 20                	jmp    801875 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801855:	8b 45 08             	mov    0x8(%ebp),%eax
  801858:	8a 00                	mov    (%eax),%al
  80185a:	3c 40                	cmp    $0x40,%al
  80185c:	7e 39                	jle    801897 <strtol+0x126>
  80185e:	8b 45 08             	mov    0x8(%ebp),%eax
  801861:	8a 00                	mov    (%eax),%al
  801863:	3c 5a                	cmp    $0x5a,%al
  801865:	7f 30                	jg     801897 <strtol+0x126>
			dig = *s - 'A' + 10;
  801867:	8b 45 08             	mov    0x8(%ebp),%eax
  80186a:	8a 00                	mov    (%eax),%al
  80186c:	0f be c0             	movsbl %al,%eax
  80186f:	83 e8 37             	sub    $0x37,%eax
  801872:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801875:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801878:	3b 45 10             	cmp    0x10(%ebp),%eax
  80187b:	7d 19                	jge    801896 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80187d:	ff 45 08             	incl   0x8(%ebp)
  801880:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801883:	0f af 45 10          	imul   0x10(%ebp),%eax
  801887:	89 c2                	mov    %eax,%edx
  801889:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188c:	01 d0                	add    %edx,%eax
  80188e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801891:	e9 7b ff ff ff       	jmp    801811 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801896:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801897:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80189b:	74 08                	je     8018a5 <strtol+0x134>
		*endptr = (char *) s;
  80189d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8018a3:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018a5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018a9:	74 07                	je     8018b2 <strtol+0x141>
  8018ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ae:	f7 d8                	neg    %eax
  8018b0:	eb 03                	jmp    8018b5 <strtol+0x144>
  8018b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018b5:	c9                   	leave  
  8018b6:	c3                   	ret    

008018b7 <ltostr>:

void
ltostr(long value, char *str)
{
  8018b7:	55                   	push   %ebp
  8018b8:	89 e5                	mov    %esp,%ebp
  8018ba:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cf:	79 13                	jns    8018e4 <ltostr+0x2d>
	{
		neg = 1;
  8018d1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018db:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018de:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018e1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018ec:	99                   	cltd   
  8018ed:	f7 f9                	idiv   %ecx
  8018ef:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f5:	8d 50 01             	lea    0x1(%eax),%edx
  8018f8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018fb:	89 c2                	mov    %eax,%edx
  8018fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801900:	01 d0                	add    %edx,%eax
  801902:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801905:	83 c2 30             	add    $0x30,%edx
  801908:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80190a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80190d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801912:	f7 e9                	imul   %ecx
  801914:	c1 fa 02             	sar    $0x2,%edx
  801917:	89 c8                	mov    %ecx,%eax
  801919:	c1 f8 1f             	sar    $0x1f,%eax
  80191c:	29 c2                	sub    %eax,%edx
  80191e:	89 d0                	mov    %edx,%eax
  801920:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801923:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801927:	75 bb                	jne    8018e4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801929:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801930:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801933:	48                   	dec    %eax
  801934:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801937:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80193b:	74 3d                	je     80197a <ltostr+0xc3>
		start = 1 ;
  80193d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801944:	eb 34                	jmp    80197a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801946:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801949:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194c:	01 d0                	add    %edx,%eax
  80194e:	8a 00                	mov    (%eax),%al
  801950:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801953:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801956:	8b 45 0c             	mov    0xc(%ebp),%eax
  801959:	01 c2                	add    %eax,%edx
  80195b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80195e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801961:	01 c8                	add    %ecx,%eax
  801963:	8a 00                	mov    (%eax),%al
  801965:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801967:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80196a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196d:	01 c2                	add    %eax,%edx
  80196f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801972:	88 02                	mov    %al,(%edx)
		start++ ;
  801974:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801977:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80197a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801980:	7c c4                	jl     801946 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801982:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801985:	8b 45 0c             	mov    0xc(%ebp),%eax
  801988:	01 d0                	add    %edx,%eax
  80198a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80198d:	90                   	nop
  80198e:	c9                   	leave  
  80198f:	c3                   	ret    

00801990 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801990:	55                   	push   %ebp
  801991:	89 e5                	mov    %esp,%ebp
  801993:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801996:	ff 75 08             	pushl  0x8(%ebp)
  801999:	e8 c4 f9 ff ff       	call   801362 <strlen>
  80199e:	83 c4 04             	add    $0x4,%esp
  8019a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019a4:	ff 75 0c             	pushl  0xc(%ebp)
  8019a7:	e8 b6 f9 ff ff       	call   801362 <strlen>
  8019ac:	83 c4 04             	add    $0x4,%esp
  8019af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019c0:	eb 17                	jmp    8019d9 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019c2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c8:	01 c2                	add    %eax,%edx
  8019ca:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d0:	01 c8                	add    %ecx,%eax
  8019d2:	8a 00                	mov    (%eax),%al
  8019d4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019d6:	ff 45 fc             	incl   -0x4(%ebp)
  8019d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019dc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019df:	7c e1                	jl     8019c2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019e8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019ef:	eb 1f                	jmp    801a10 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f4:	8d 50 01             	lea    0x1(%eax),%edx
  8019f7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019fa:	89 c2                	mov    %eax,%edx
  8019fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ff:	01 c2                	add    %eax,%edx
  801a01:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a07:	01 c8                	add    %ecx,%eax
  801a09:	8a 00                	mov    (%eax),%al
  801a0b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a0d:	ff 45 f8             	incl   -0x8(%ebp)
  801a10:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a13:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a16:	7c d9                	jl     8019f1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a18:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a1b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1e:	01 d0                	add    %edx,%eax
  801a20:	c6 00 00             	movb   $0x0,(%eax)
}
  801a23:	90                   	nop
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a29:	8b 45 14             	mov    0x14(%ebp),%eax
  801a2c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a32:	8b 45 14             	mov    0x14(%ebp),%eax
  801a35:	8b 00                	mov    (%eax),%eax
  801a37:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801a41:	01 d0                	add    %edx,%eax
  801a43:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a49:	eb 0c                	jmp    801a57 <strsplit+0x31>
			*string++ = 0;
  801a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4e:	8d 50 01             	lea    0x1(%eax),%edx
  801a51:	89 55 08             	mov    %edx,0x8(%ebp)
  801a54:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a57:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5a:	8a 00                	mov    (%eax),%al
  801a5c:	84 c0                	test   %al,%al
  801a5e:	74 18                	je     801a78 <strsplit+0x52>
  801a60:	8b 45 08             	mov    0x8(%ebp),%eax
  801a63:	8a 00                	mov    (%eax),%al
  801a65:	0f be c0             	movsbl %al,%eax
  801a68:	50                   	push   %eax
  801a69:	ff 75 0c             	pushl  0xc(%ebp)
  801a6c:	e8 83 fa ff ff       	call   8014f4 <strchr>
  801a71:	83 c4 08             	add    $0x8,%esp
  801a74:	85 c0                	test   %eax,%eax
  801a76:	75 d3                	jne    801a4b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	8a 00                	mov    (%eax),%al
  801a7d:	84 c0                	test   %al,%al
  801a7f:	74 5a                	je     801adb <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a81:	8b 45 14             	mov    0x14(%ebp),%eax
  801a84:	8b 00                	mov    (%eax),%eax
  801a86:	83 f8 0f             	cmp    $0xf,%eax
  801a89:	75 07                	jne    801a92 <strsplit+0x6c>
		{
			return 0;
  801a8b:	b8 00 00 00 00       	mov    $0x0,%eax
  801a90:	eb 66                	jmp    801af8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a92:	8b 45 14             	mov    0x14(%ebp),%eax
  801a95:	8b 00                	mov    (%eax),%eax
  801a97:	8d 48 01             	lea    0x1(%eax),%ecx
  801a9a:	8b 55 14             	mov    0x14(%ebp),%edx
  801a9d:	89 0a                	mov    %ecx,(%edx)
  801a9f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa6:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa9:	01 c2                	add    %eax,%edx
  801aab:	8b 45 08             	mov    0x8(%ebp),%eax
  801aae:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab0:	eb 03                	jmp    801ab5 <strsplit+0x8f>
			string++;
  801ab2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab8:	8a 00                	mov    (%eax),%al
  801aba:	84 c0                	test   %al,%al
  801abc:	74 8b                	je     801a49 <strsplit+0x23>
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	8a 00                	mov    (%eax),%al
  801ac3:	0f be c0             	movsbl %al,%eax
  801ac6:	50                   	push   %eax
  801ac7:	ff 75 0c             	pushl  0xc(%ebp)
  801aca:	e8 25 fa ff ff       	call   8014f4 <strchr>
  801acf:	83 c4 08             	add    $0x8,%esp
  801ad2:	85 c0                	test   %eax,%eax
  801ad4:	74 dc                	je     801ab2 <strsplit+0x8c>
			string++;
	}
  801ad6:	e9 6e ff ff ff       	jmp    801a49 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801adb:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801adc:	8b 45 14             	mov    0x14(%ebp),%eax
  801adf:	8b 00                	mov    (%eax),%eax
  801ae1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae8:	8b 45 10             	mov    0x10(%ebp),%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801af3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af8:	c9                   	leave  
  801af9:	c3                   	ret    

00801afa <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801afa:	55                   	push   %ebp
  801afb:	89 e5                	mov    %esp,%ebp
  801afd:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b00:	8b 45 08             	mov    0x8(%ebp),%eax
  801b03:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b06:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b0d:	eb 4a                	jmp    801b59 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b0f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b12:	8b 45 08             	mov    0x8(%ebp),%eax
  801b15:	01 c2                	add    %eax,%edx
  801b17:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1d:	01 c8                	add    %ecx,%eax
  801b1f:	8a 00                	mov    (%eax),%al
  801b21:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b29:	01 d0                	add    %edx,%eax
  801b2b:	8a 00                	mov    (%eax),%al
  801b2d:	3c 40                	cmp    $0x40,%al
  801b2f:	7e 25                	jle    801b56 <str2lower+0x5c>
  801b31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b34:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b37:	01 d0                	add    %edx,%eax
  801b39:	8a 00                	mov    (%eax),%al
  801b3b:	3c 5a                	cmp    $0x5a,%al
  801b3d:	7f 17                	jg     801b56 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b3f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b42:	8b 45 08             	mov    0x8(%ebp),%eax
  801b45:	01 d0                	add    %edx,%eax
  801b47:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b4a:	8b 55 08             	mov    0x8(%ebp),%edx
  801b4d:	01 ca                	add    %ecx,%edx
  801b4f:	8a 12                	mov    (%edx),%dl
  801b51:	83 c2 20             	add    $0x20,%edx
  801b54:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b56:	ff 45 fc             	incl   -0x4(%ebp)
  801b59:	ff 75 0c             	pushl  0xc(%ebp)
  801b5c:	e8 01 f8 ff ff       	call   801362 <strlen>
  801b61:	83 c4 04             	add    $0x4,%esp
  801b64:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b67:	7f a6                	jg     801b0f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b69:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b6c:	c9                   	leave  
  801b6d:	c3                   	ret    

00801b6e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b6e:	55                   	push   %ebp
  801b6f:	89 e5                	mov    %esp,%ebp
  801b71:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b74:	a1 10 40 80 00       	mov    0x804010,%eax
  801b79:	85 c0                	test   %eax,%eax
  801b7b:	74 2d                	je     801baa <uheap_init+0x3c>
	{
		buddy_init();
  801b7d:	e8 42 0c 00 00       	call   8027c4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b82:	e8 ec 0a 00 00       	call   802673 <sys_get_uheap_strategy>
  801b87:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b8c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b93:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b96:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b9d:	00 00 80 
		__firstTimeFlag = 0;
  801ba0:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801ba7:	00 00 00 
	}
}
  801baa:	90                   	nop
  801bab:	c9                   	leave  
  801bac:	c3                   	ret    

00801bad <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bad:	55                   	push   %ebp
  801bae:	89 e5                	mov    %esp,%ebp
  801bb0:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bb9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bbc:	05 00 00 00 80       	add    $0x80000000,%eax
  801bc1:	c1 e8 0c             	shr    $0xc,%eax
  801bc4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bc7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bca:	c9                   	leave  
  801bcb:	c3                   	ret    

00801bcc <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bcc:	55                   	push   %ebp
  801bcd:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd2:	05 00 00 08 00       	add    $0x80000,%eax
  801bd7:	c1 e0 0c             	shl    $0xc,%eax
}
  801bda:	5d                   	pop    %ebp
  801bdb:	c3                   	ret    

00801bdc <uremgap>:

void uremgap(uint32 curgap)
{
  801bdc:	55                   	push   %ebp
  801bdd:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801be2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801be9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bee:	74 1d                	je     801c0d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bfa:	8b 55 08             	mov    0x8(%ebp),%edx
  801bfd:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801c04:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801c0b:	eb 0f                	jmp    801c1c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c17:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1f:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c26:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c2b:	74 1d                	je     801c4a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c30:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c37:	8b 55 08             	mov    0x8(%ebp),%edx
  801c3a:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c41:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c48:	eb 0f                	jmp    801c59 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c54:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c59:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5c:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c63:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c67:	8b 45 08             	mov    0x8(%ebp),%eax
  801c6a:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c71:	00 00 00 a0 
}
  801c75:	90                   	nop
  801c76:	5d                   	pop    %ebp
  801c77:	c3                   	ret    

00801c78 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c78:	55                   	push   %ebp
  801c79:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7e:	8b 55 08             	mov    0x8(%ebp),%edx
  801c81:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c88:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c8f:	75 1a                	jne    801cab <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c91:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c97:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c9a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca4:	a3 08 40 80 00       	mov    %eax,0x804008
  801ca9:	eb 21                	jmp    801ccc <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801cb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb8:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ccc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccf:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cd6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cdb:	74 16                	je     801cf3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ce7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cea:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cf1:	eb 08                	jmp    801cfb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf6:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cfb:	90                   	nop
  801cfc:	5d                   	pop    %ebp
  801cfd:	c3                   	ret    

00801cfe <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cfe:	55                   	push   %ebp
  801cff:	89 e5                	mov    %esp,%ebp
  801d01:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d04:	83 ec 0c             	sub    $0xc,%esp
  801d07:	68 00 10 00 00       	push   $0x1000
  801d0c:	e8 6a 00 00 00       	call   801d7b <malloc>
  801d11:	83 c4 10             	add    $0x10,%esp
  801d14:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d17:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d1b:	75 07                	jne    801d24 <create_buddy_space+0x26>
  801d1d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d22:	eb 22                	jmp    801d46 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d24:	83 ec 0c             	sub    $0xc,%esp
  801d27:	ff 75 f4             	pushl  -0xc(%ebp)
  801d2a:	e8 7e fe ff ff       	call   801bad <ugetindex>
  801d2f:	83 c4 10             	add    $0x10,%esp
  801d32:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d38:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d3f:	01 00 00 00 
	return va;
  801d43:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d46:	c9                   	leave  
  801d47:	c3                   	ret    

00801d48 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d48:	55                   	push   %ebp
  801d49:	89 e5                	mov    %esp,%ebp
  801d4b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d4e:	ff 75 08             	pushl  0x8(%ebp)
  801d51:	e8 57 fe ff ff       	call   801bad <ugetindex>
  801d56:	83 c4 04             	add    $0x4,%esp
  801d59:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5f:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d66:	00 00 00 00 
	free(va);
  801d6a:	83 ec 0c             	sub    $0xc,%esp
  801d6d:	ff 75 08             	pushl  0x8(%ebp)
  801d70:	e8 4c 02 00 00       	call   801fc1 <free>
  801d75:	83 c4 10             	add    $0x10,%esp
}
  801d78:	90                   	nop
  801d79:	c9                   	leave  
  801d7a:	c3                   	ret    

00801d7b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d7b:	55                   	push   %ebp
  801d7c:	89 e5                	mov    %esp,%ebp
  801d7e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d81:	e8 e8 fd ff ff       	call   801b6e <uheap_init>
	if (size == 0) return NULL ;
  801d86:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d8a:	75 0a                	jne    801d96 <malloc+0x1b>
  801d8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d91:	e9 29 02 00 00       	jmp    801fbf <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d96:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d9d:	77 13                	ja     801db2 <malloc+0x37>
  801d9f:	83 ec 0c             	sub    $0xc,%esp
  801da2:	ff 75 08             	pushl  0x8(%ebp)
  801da5:	e8 d4 0a 00 00       	call   80287e <alloc_block>
  801daa:	83 c4 10             	add    $0x10,%esp
  801dad:	e9 0d 02 00 00       	jmp    801fbf <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801db2:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801db9:	76 0a                	jbe    801dc5 <malloc+0x4a>
  801dbb:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc0:	e9 fa 01 00 00       	jmp    801fbf <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801dc5:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dcc:	8b 55 08             	mov    0x8(%ebp),%edx
  801dcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dd2:	01 d0                	add    %edx,%eax
  801dd4:	48                   	dec    %eax
  801dd5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dd8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddb:	ba 00 00 00 00       	mov    $0x0,%edx
  801de0:	f7 75 ec             	divl   -0x14(%ebp)
  801de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de6:	29 d0                	sub    %edx,%eax
  801de8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801deb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801df2:	a1 08 40 80 00       	mov    0x804008,%eax
  801df7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dfa:	eb 4b                	jmp    801e47 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801dfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dff:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e06:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e09:	75 08                	jne    801e13 <malloc+0x98>
			mx = cur;
  801e0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e11:	eb 3d                	jmp    801e50 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e13:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e1a:	74 18                	je     801e34 <malloc+0xb9>
  801e1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e1f:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e29:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e30:	39 c2                	cmp    %eax,%edx
  801e32:	73 06                	jae    801e3a <malloc+0xbf>
  801e34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e37:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e44:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e47:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e4e:	75 ac                	jne    801dfc <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e50:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e57:	0f 84 a3 00 00 00    	je     801f00 <malloc+0x185>
  801e5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e60:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e67:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e6a:	0f 86 90 00 00 00    	jbe    801f00 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e70:	83 ec 0c             	sub    $0xc,%esp
  801e73:	ff 75 f0             	pushl  -0x10(%ebp)
  801e76:	e8 51 fd ff ff       	call   801bcc <ugetaddr>
  801e7b:	83 c4 10             	add    $0x10,%esp
  801e7e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e84:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e8b:	2b 45 08             	sub    0x8(%ebp),%eax
  801e8e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e91:	8b 45 08             	mov    0x8(%ebp),%eax
  801e94:	c1 e8 0c             	shr    $0xc,%eax
  801e97:	89 c2                	mov    %eax,%edx
  801e99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9c:	01 d0                	add    %edx,%eax
  801e9e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea4:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801eab:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801eae:	83 ec 0c             	sub    $0xc,%esp
  801eb1:	ff 75 f0             	pushl  -0x10(%ebp)
  801eb4:	e8 23 fd ff ff       	call   801bdc <uremgap>
  801eb9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ebc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ebf:	8b 55 08             	mov    0x8(%ebp),%edx
  801ec2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801ec9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ecc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ecf:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801ed6:	83 ec 08             	sub    $0x8,%esp
  801ed9:	ff 75 dc             	pushl  -0x24(%ebp)
  801edc:	ff 75 d8             	pushl  -0x28(%ebp)
  801edf:	e8 94 fd ff ff       	call   801c78 <uaddgap>
  801ee4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ee7:	83 ec 08             	sub    $0x8,%esp
  801eea:	ff 75 08             	pushl  0x8(%ebp)
  801eed:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ef0:	e8 b3 08 00 00       	call   8027a8 <sys_allocate_user_mem>
  801ef5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ef8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801efb:	e9 bf 00 00 00       	jmp    801fbf <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f00:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f07:	74 51                	je     801f5a <malloc+0x1df>
  801f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f0c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f13:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f16:	75 42                	jne    801f5a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f18:	83 ec 0c             	sub    $0xc,%esp
  801f1b:	ff 75 f0             	pushl  -0x10(%ebp)
  801f1e:	e8 a9 fc ff ff       	call   801bcc <ugetaddr>
  801f23:	83 c4 10             	add    $0x10,%esp
  801f26:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f29:	83 ec 0c             	sub    $0xc,%esp
  801f2c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f2f:	e8 a8 fc ff ff       	call   801bdc <uremgap>
  801f34:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3a:	8b 55 08             	mov    0x8(%ebp),%edx
  801f3d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f44:	83 ec 08             	sub    $0x8,%esp
  801f47:	ff 75 08             	pushl  0x8(%ebp)
  801f4a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f4d:	e8 56 08 00 00       	call   8027a8 <sys_allocate_user_mem>
  801f52:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f55:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f58:	eb 65                	jmp    801fbf <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f5a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f5f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f64:	29 c2                	sub    %eax,%edx
  801f66:	89 d0                	mov    %edx,%eax
  801f68:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f6b:	73 07                	jae    801f74 <malloc+0x1f9>
  801f6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801f72:	eb 4b                	jmp    801fbf <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f74:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f79:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f7c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f7f:	83 ec 0c             	sub    $0xc,%esp
  801f82:	50                   	push   %eax
  801f83:	e8 25 fc ff ff       	call   801bad <ugetindex>
  801f88:	83 c4 10             	add    $0x10,%esp
  801f8b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f91:	8b 55 08             	mov    0x8(%ebp),%edx
  801f94:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f9b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa4:	01 d0                	add    %edx,%eax
  801fa6:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801fab:	83 ec 08             	sub    $0x8,%esp
  801fae:	ff 75 08             	pushl  0x8(%ebp)
  801fb1:	ff 75 d0             	pushl  -0x30(%ebp)
  801fb4:	e8 ef 07 00 00       	call   8027a8 <sys_allocate_user_mem>
  801fb9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fbc:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fbf:	c9                   	leave  
  801fc0:	c3                   	ret    

00801fc1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fc1:	55                   	push   %ebp
  801fc2:	89 e5                	mov    %esp,%ebp
  801fc4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fca:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd0:	85 c0                	test   %eax,%eax
  801fd2:	0f 89 fd 01 00 00    	jns    8021d5 <free+0x214>
  801fd8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fdd:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fe0:	0f 83 ef 01 00 00    	jae    8021d5 <free+0x214>
  801fe6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fea:	0f 84 e5 01 00 00    	je     8021d5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ff0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ff3:	50                   	push   %eax
  801ff4:	e8 b4 fb ff ff       	call   801bad <ugetindex>
  801ff9:	83 c4 04             	add    $0x4,%esp
  801ffc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801fff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802002:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  802009:	85 c0                	test   %eax,%eax
  80200b:	74 13                	je     802020 <free+0x5f>
		free_block(virtual_address);
  80200d:	83 ec 0c             	sub    $0xc,%esp
  802010:	ff 75 08             	pushl  0x8(%ebp)
  802013:	e8 1c 0d 00 00       	call   802d34 <free_block>
  802018:	83 c4 10             	add    $0x10,%esp
		return;
  80201b:	e9 b9 01 00 00       	jmp    8021d9 <free+0x218>
	}
	uint32 size = usz[index];
  802020:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802023:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80202a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80202d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802030:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802033:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80203a:	a1 08 40 80 00       	mov    0x804008,%eax
  80203f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802042:	eb 1b                	jmp    80205f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802044:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802047:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80204a:	73 1e                	jae    80206a <free+0xa9>
  80204c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802055:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80205c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80205f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802066:	75 dc                	jne    802044 <free+0x83>
  802068:	eb 01                	jmp    80206b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80206a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80206b:	83 ec 08             	sub    $0x8,%esp
  80206e:	ff 75 e0             	pushl  -0x20(%ebp)
  802071:	ff 75 f0             	pushl  -0x10(%ebp)
  802074:	e8 ff fb ff ff       	call   801c78 <uaddgap>
  802079:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80207c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80207f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802086:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802089:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80208c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802093:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802096:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80209d:	74 55                	je     8020f4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80209f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020a9:	c1 e8 0c             	shr    $0xc,%eax
  8020ac:	89 c2                	mov    %eax,%edx
  8020ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b1:	01 d0                	add    %edx,%eax
  8020b3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020b6:	75 3c                	jne    8020f4 <free+0x133>
			usz[cur] += usz[nxt];
  8020b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020bb:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020c2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020c5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020cc:	01 c2                	add    %eax,%edx
  8020ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020d8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020db:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020e2:	00 00 00 00 
			uremgap(nxt);
  8020e6:	83 ec 0c             	sub    $0xc,%esp
  8020e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8020ec:	e8 eb fa ff ff       	call   801bdc <uremgap>
  8020f1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020f4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020fb:	74 5b                	je     802158 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802100:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802107:	c1 e8 0c             	shr    $0xc,%eax
  80210a:	89 c2                	mov    %eax,%edx
  80210c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80210f:	01 d0                	add    %edx,%eax
  802111:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802114:	75 42                	jne    802158 <free+0x197>
			usz[prv] += usz[cur];
  802116:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802119:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802120:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802123:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80212a:	01 c2                	add    %eax,%edx
  80212c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802136:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802139:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802140:	00 00 00 00 
			uremgap(cur);
  802144:	83 ec 0c             	sub    $0xc,%esp
  802147:	ff 75 e0             	pushl  -0x20(%ebp)
  80214a:	e8 8d fa ff ff       	call   801bdc <uremgap>
  80214f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802152:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802155:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802158:	83 ec 08             	sub    $0x8,%esp
  80215b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80215e:	ff 75 ec             	pushl  -0x14(%ebp)
  802161:	e8 26 06 00 00       	call   80278c <sys_free_user_mem>
  802166:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802169:	eb 5c                	jmp    8021c7 <free+0x206>
		uint32 tmp = ULastGap;
  80216b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802170:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802173:	83 ec 0c             	sub    $0xc,%esp
  802176:	ff 75 d4             	pushl  -0x2c(%ebp)
  802179:	e8 4e fa ff ff       	call   801bcc <ugetaddr>
  80217e:	83 c4 10             	add    $0x10,%esp
  802181:	89 c2                	mov    %eax,%edx
  802183:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802186:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80218d:	01 c2                	add    %eax,%edx
  80218f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802194:	39 c2                	cmp    %eax,%edx
  802196:	75 40                	jne    8021d8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802198:	83 ec 0c             	sub    $0xc,%esp
  80219b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80219e:	e8 29 fa ff ff       	call   801bcc <ugetaddr>
  8021a3:	83 c4 10             	add    $0x10,%esp
  8021a6:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  8021ab:	83 ec 0c             	sub    $0xc,%esp
  8021ae:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021b1:	e8 26 fa ff ff       	call   801bdc <uremgap>
  8021b6:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021b9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021bc:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021c3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021c7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021cc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021d1:	75 98                	jne    80216b <free+0x1aa>
  8021d3:	eb 04                	jmp    8021d9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021d5:	90                   	nop
  8021d6:	eb 01                	jmp    8021d9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021d8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021d9:	c9                   	leave  
  8021da:	c3                   	ret    

008021db <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021db:	55                   	push   %ebp
  8021dc:	89 e5                	mov    %esp,%ebp
  8021de:	83 ec 18             	sub    $0x18,%esp
  8021e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8021e4:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021e7:	e8 82 f9 ff ff       	call   801b6e <uheap_init>
	if (size == 0) return NULL ;
  8021ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021f0:	75 07                	jne    8021f9 <smalloc+0x1e>
  8021f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8021f7:	eb 17                	jmp    802210 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8021f9:	83 ec 04             	sub    $0x4,%esp
  8021fc:	68 a8 3a 80 00       	push   $0x803aa8
  802201:	68 e4 00 00 00       	push   $0xe4
  802206:	68 ce 3a 80 00       	push   $0x803ace
  80220b:	e8 ab e7 ff ff       	call   8009bb <_panic>
}
  802210:	c9                   	leave  
  802211:	c3                   	ret    

00802212 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802212:	55                   	push   %ebp
  802213:	89 e5                	mov    %esp,%ebp
  802215:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802218:	e8 51 f9 ff ff       	call   801b6e <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80221d:	83 ec 04             	sub    $0x4,%esp
  802220:	68 dc 3a 80 00       	push   $0x803adc
  802225:	68 f4 00 00 00       	push   $0xf4
  80222a:	68 ce 3a 80 00       	push   $0x803ace
  80222f:	e8 87 e7 ff ff       	call   8009bb <_panic>

00802234 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802234:	55                   	push   %ebp
  802235:	89 e5                	mov    %esp,%ebp
  802237:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80223a:	83 ec 04             	sub    $0x4,%esp
  80223d:	68 00 3b 80 00       	push   $0x803b00
  802242:	68 03 01 00 00       	push   $0x103
  802247:	68 ce 3a 80 00       	push   $0x803ace
  80224c:	e8 6a e7 ff ff       	call   8009bb <_panic>

00802251 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
  802254:	57                   	push   %edi
  802255:	56                   	push   %esi
  802256:	53                   	push   %ebx
  802257:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80225a:	8b 45 08             	mov    0x8(%ebp),%eax
  80225d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802260:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802263:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802266:	8b 7d 18             	mov    0x18(%ebp),%edi
  802269:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80226c:	cd 30                	int    $0x30
  80226e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802271:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802274:	83 c4 10             	add    $0x10,%esp
  802277:	5b                   	pop    %ebx
  802278:	5e                   	pop    %esi
  802279:	5f                   	pop    %edi
  80227a:	5d                   	pop    %ebp
  80227b:	c3                   	ret    

0080227c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80227c:	55                   	push   %ebp
  80227d:	89 e5                	mov    %esp,%ebp
  80227f:	83 ec 04             	sub    $0x4,%esp
  802282:	8b 45 10             	mov    0x10(%ebp),%eax
  802285:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802288:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80228b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80228f:	8b 45 08             	mov    0x8(%ebp),%eax
  802292:	6a 00                	push   $0x0
  802294:	51                   	push   %ecx
  802295:	52                   	push   %edx
  802296:	ff 75 0c             	pushl  0xc(%ebp)
  802299:	50                   	push   %eax
  80229a:	6a 00                	push   $0x0
  80229c:	e8 b0 ff ff ff       	call   802251 <syscall>
  8022a1:	83 c4 18             	add    $0x18,%esp
}
  8022a4:	90                   	nop
  8022a5:	c9                   	leave  
  8022a6:	c3                   	ret    

008022a7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8022a7:	55                   	push   %ebp
  8022a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022aa:	6a 00                	push   $0x0
  8022ac:	6a 00                	push   $0x0
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 02                	push   $0x2
  8022b6:	e8 96 ff ff ff       	call   802251 <syscall>
  8022bb:	83 c4 18             	add    $0x18,%esp
}
  8022be:	c9                   	leave  
  8022bf:	c3                   	ret    

008022c0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8022c0:	55                   	push   %ebp
  8022c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 03                	push   $0x3
  8022cf:	e8 7d ff ff ff       	call   802251 <syscall>
  8022d4:	83 c4 18             	add    $0x18,%esp
}
  8022d7:	90                   	nop
  8022d8:	c9                   	leave  
  8022d9:	c3                   	ret    

008022da <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8022da:	55                   	push   %ebp
  8022db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	6a 04                	push   $0x4
  8022e9:	e8 63 ff ff ff       	call   802251 <syscall>
  8022ee:	83 c4 18             	add    $0x18,%esp
}
  8022f1:	90                   	nop
  8022f2:	c9                   	leave  
  8022f3:	c3                   	ret    

008022f4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8022f4:	55                   	push   %ebp
  8022f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8022f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 00                	push   $0x0
  802301:	6a 00                	push   $0x0
  802303:	52                   	push   %edx
  802304:	50                   	push   %eax
  802305:	6a 08                	push   $0x8
  802307:	e8 45 ff ff ff       	call   802251 <syscall>
  80230c:	83 c4 18             	add    $0x18,%esp
}
  80230f:	c9                   	leave  
  802310:	c3                   	ret    

00802311 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
  802314:	56                   	push   %esi
  802315:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802316:	8b 75 18             	mov    0x18(%ebp),%esi
  802319:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80231c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80231f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802322:	8b 45 08             	mov    0x8(%ebp),%eax
  802325:	56                   	push   %esi
  802326:	53                   	push   %ebx
  802327:	51                   	push   %ecx
  802328:	52                   	push   %edx
  802329:	50                   	push   %eax
  80232a:	6a 09                	push   $0x9
  80232c:	e8 20 ff ff ff       	call   802251 <syscall>
  802331:	83 c4 18             	add    $0x18,%esp
}
  802334:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802337:	5b                   	pop    %ebx
  802338:	5e                   	pop    %esi
  802339:	5d                   	pop    %ebp
  80233a:	c3                   	ret    

0080233b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80233b:	55                   	push   %ebp
  80233c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80233e:	6a 00                	push   $0x0
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	6a 00                	push   $0x0
  802346:	ff 75 08             	pushl  0x8(%ebp)
  802349:	6a 0a                	push   $0xa
  80234b:	e8 01 ff ff ff       	call   802251 <syscall>
  802350:	83 c4 18             	add    $0x18,%esp
}
  802353:	c9                   	leave  
  802354:	c3                   	ret    

00802355 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802355:	55                   	push   %ebp
  802356:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802358:	6a 00                	push   $0x0
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	ff 75 0c             	pushl  0xc(%ebp)
  802361:	ff 75 08             	pushl  0x8(%ebp)
  802364:	6a 0b                	push   $0xb
  802366:	e8 e6 fe ff ff       	call   802251 <syscall>
  80236b:	83 c4 18             	add    $0x18,%esp
}
  80236e:	c9                   	leave  
  80236f:	c3                   	ret    

00802370 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802370:	55                   	push   %ebp
  802371:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 0c                	push   $0xc
  80237f:	e8 cd fe ff ff       	call   802251 <syscall>
  802384:	83 c4 18             	add    $0x18,%esp
}
  802387:	c9                   	leave  
  802388:	c3                   	ret    

00802389 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802389:	55                   	push   %ebp
  80238a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80238c:	6a 00                	push   $0x0
  80238e:	6a 00                	push   $0x0
  802390:	6a 00                	push   $0x0
  802392:	6a 00                	push   $0x0
  802394:	6a 00                	push   $0x0
  802396:	6a 0d                	push   $0xd
  802398:	e8 b4 fe ff ff       	call   802251 <syscall>
  80239d:	83 c4 18             	add    $0x18,%esp
}
  8023a0:	c9                   	leave  
  8023a1:	c3                   	ret    

008023a2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023a2:	55                   	push   %ebp
  8023a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	6a 00                	push   $0x0
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 0e                	push   $0xe
  8023b1:	e8 9b fe ff ff       	call   802251 <syscall>
  8023b6:	83 c4 18             	add    $0x18,%esp
}
  8023b9:	c9                   	leave  
  8023ba:	c3                   	ret    

008023bb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023bb:	55                   	push   %ebp
  8023bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8023be:	6a 00                	push   $0x0
  8023c0:	6a 00                	push   $0x0
  8023c2:	6a 00                	push   $0x0
  8023c4:	6a 00                	push   $0x0
  8023c6:	6a 00                	push   $0x0
  8023c8:	6a 0f                	push   $0xf
  8023ca:	e8 82 fe ff ff       	call   802251 <syscall>
  8023cf:	83 c4 18             	add    $0x18,%esp
}
  8023d2:	c9                   	leave  
  8023d3:	c3                   	ret    

008023d4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023d4:	55                   	push   %ebp
  8023d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8023d7:	6a 00                	push   $0x0
  8023d9:	6a 00                	push   $0x0
  8023db:	6a 00                	push   $0x0
  8023dd:	6a 00                	push   $0x0
  8023df:	ff 75 08             	pushl  0x8(%ebp)
  8023e2:	6a 10                	push   $0x10
  8023e4:	e8 68 fe ff ff       	call   802251 <syscall>
  8023e9:	83 c4 18             	add    $0x18,%esp
}
  8023ec:	c9                   	leave  
  8023ed:	c3                   	ret    

008023ee <sys_scarce_memory>:

void sys_scarce_memory()
{
  8023ee:	55                   	push   %ebp
  8023ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8023f1:	6a 00                	push   $0x0
  8023f3:	6a 00                	push   $0x0
  8023f5:	6a 00                	push   $0x0
  8023f7:	6a 00                	push   $0x0
  8023f9:	6a 00                	push   $0x0
  8023fb:	6a 11                	push   $0x11
  8023fd:	e8 4f fe ff ff       	call   802251 <syscall>
  802402:	83 c4 18             	add    $0x18,%esp
}
  802405:	90                   	nop
  802406:	c9                   	leave  
  802407:	c3                   	ret    

00802408 <sys_cputc>:

void
sys_cputc(const char c)
{
  802408:	55                   	push   %ebp
  802409:	89 e5                	mov    %esp,%ebp
  80240b:	83 ec 04             	sub    $0x4,%esp
  80240e:	8b 45 08             	mov    0x8(%ebp),%eax
  802411:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802414:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802418:	6a 00                	push   $0x0
  80241a:	6a 00                	push   $0x0
  80241c:	6a 00                	push   $0x0
  80241e:	6a 00                	push   $0x0
  802420:	50                   	push   %eax
  802421:	6a 01                	push   $0x1
  802423:	e8 29 fe ff ff       	call   802251 <syscall>
  802428:	83 c4 18             	add    $0x18,%esp
}
  80242b:	90                   	nop
  80242c:	c9                   	leave  
  80242d:	c3                   	ret    

0080242e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80242e:	55                   	push   %ebp
  80242f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802431:	6a 00                	push   $0x0
  802433:	6a 00                	push   $0x0
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 14                	push   $0x14
  80243d:	e8 0f fe ff ff       	call   802251 <syscall>
  802442:	83 c4 18             	add    $0x18,%esp
}
  802445:	90                   	nop
  802446:	c9                   	leave  
  802447:	c3                   	ret    

00802448 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802448:	55                   	push   %ebp
  802449:	89 e5                	mov    %esp,%ebp
  80244b:	83 ec 04             	sub    $0x4,%esp
  80244e:	8b 45 10             	mov    0x10(%ebp),%eax
  802451:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802454:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802457:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80245b:	8b 45 08             	mov    0x8(%ebp),%eax
  80245e:	6a 00                	push   $0x0
  802460:	51                   	push   %ecx
  802461:	52                   	push   %edx
  802462:	ff 75 0c             	pushl  0xc(%ebp)
  802465:	50                   	push   %eax
  802466:	6a 15                	push   $0x15
  802468:	e8 e4 fd ff ff       	call   802251 <syscall>
  80246d:	83 c4 18             	add    $0x18,%esp
}
  802470:	c9                   	leave  
  802471:	c3                   	ret    

00802472 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802472:	55                   	push   %ebp
  802473:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802475:	8b 55 10             	mov    0x10(%ebp),%edx
  802478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	52                   	push   %edx
  802480:	50                   	push   %eax
  802481:	ff 75 08             	pushl  0x8(%ebp)
  802484:	6a 16                	push   $0x16
  802486:	e8 c6 fd ff ff       	call   802251 <syscall>
  80248b:	83 c4 18             	add    $0x18,%esp
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802493:	8b 55 0c             	mov    0xc(%ebp),%edx
  802496:	8b 45 08             	mov    0x8(%ebp),%eax
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	52                   	push   %edx
  8024a0:	50                   	push   %eax
  8024a1:	6a 17                	push   $0x17
  8024a3:	e8 a9 fd ff ff       	call   802251 <syscall>
  8024a8:	83 c4 18             	add    $0x18,%esp
}
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b6:	6a 00                	push   $0x0
  8024b8:	6a 00                	push   $0x0
  8024ba:	6a 00                	push   $0x0
  8024bc:	52                   	push   %edx
  8024bd:	50                   	push   %eax
  8024be:	6a 18                	push   $0x18
  8024c0:	e8 8c fd ff ff       	call   802251 <syscall>
  8024c5:	83 c4 18             	add    $0x18,%esp
}
  8024c8:	c9                   	leave  
  8024c9:	c3                   	ret    

008024ca <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8024ca:	55                   	push   %ebp
  8024cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8024cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d0:	6a 00                	push   $0x0
  8024d2:	ff 75 14             	pushl  0x14(%ebp)
  8024d5:	ff 75 10             	pushl  0x10(%ebp)
  8024d8:	ff 75 0c             	pushl  0xc(%ebp)
  8024db:	50                   	push   %eax
  8024dc:	6a 19                	push   $0x19
  8024de:	e8 6e fd ff ff       	call   802251 <syscall>
  8024e3:	83 c4 18             	add    $0x18,%esp
}
  8024e6:	c9                   	leave  
  8024e7:	c3                   	ret    

008024e8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8024e8:	55                   	push   %ebp
  8024e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8024eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	50                   	push   %eax
  8024f7:	6a 1a                	push   $0x1a
  8024f9:	e8 53 fd ff ff       	call   802251 <syscall>
  8024fe:	83 c4 18             	add    $0x18,%esp
}
  802501:	90                   	nop
  802502:	c9                   	leave  
  802503:	c3                   	ret    

00802504 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802504:	55                   	push   %ebp
  802505:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802507:	8b 45 08             	mov    0x8(%ebp),%eax
  80250a:	6a 00                	push   $0x0
  80250c:	6a 00                	push   $0x0
  80250e:	6a 00                	push   $0x0
  802510:	6a 00                	push   $0x0
  802512:	50                   	push   %eax
  802513:	6a 1b                	push   $0x1b
  802515:	e8 37 fd ff ff       	call   802251 <syscall>
  80251a:	83 c4 18             	add    $0x18,%esp
}
  80251d:	c9                   	leave  
  80251e:	c3                   	ret    

0080251f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80251f:	55                   	push   %ebp
  802520:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802522:	6a 00                	push   $0x0
  802524:	6a 00                	push   $0x0
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 05                	push   $0x5
  80252e:	e8 1e fd ff ff       	call   802251 <syscall>
  802533:	83 c4 18             	add    $0x18,%esp
}
  802536:	c9                   	leave  
  802537:	c3                   	ret    

00802538 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802538:	55                   	push   %ebp
  802539:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 06                	push   $0x6
  802547:	e8 05 fd ff ff       	call   802251 <syscall>
  80254c:	83 c4 18             	add    $0x18,%esp
}
  80254f:	c9                   	leave  
  802550:	c3                   	ret    

00802551 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802551:	55                   	push   %ebp
  802552:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 07                	push   $0x7
  802560:	e8 ec fc ff ff       	call   802251 <syscall>
  802565:	83 c4 18             	add    $0x18,%esp
}
  802568:	c9                   	leave  
  802569:	c3                   	ret    

0080256a <sys_exit_env>:


void sys_exit_env(void)
{
  80256a:	55                   	push   %ebp
  80256b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 1c                	push   $0x1c
  802579:	e8 d3 fc ff ff       	call   802251 <syscall>
  80257e:	83 c4 18             	add    $0x18,%esp
}
  802581:	90                   	nop
  802582:	c9                   	leave  
  802583:	c3                   	ret    

00802584 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802584:	55                   	push   %ebp
  802585:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802587:	6a 00                	push   $0x0
  802589:	6a 00                	push   $0x0
  80258b:	ff 75 10             	pushl  0x10(%ebp)
  80258e:	ff 75 0c             	pushl  0xc(%ebp)
  802591:	ff 75 08             	pushl  0x8(%ebp)
  802594:	6a 13                	push   $0x13
  802596:	e8 b6 fc ff ff       	call   802251 <syscall>
  80259b:	83 c4 18             	add    $0x18,%esp
	return ;
  80259e:	90                   	nop
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 1e                	push   $0x1e
  8025b0:	e8 9c fc ff ff       	call   802251 <syscall>
  8025b5:	83 c4 18             	add    $0x18,%esp
}
  8025b8:	c9                   	leave  
  8025b9:	c3                   	ret    

008025ba <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025ba:	55                   	push   %ebp
  8025bb:	89 e5                	mov    %esp,%ebp
  8025bd:	83 ec 04             	sub    $0x4,%esp
  8025c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8025c6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 00                	push   $0x0
  8025d2:	50                   	push   %eax
  8025d3:	6a 1f                	push   $0x1f
  8025d5:	e8 77 fc ff ff       	call   802251 <syscall>
  8025da:	83 c4 18             	add    $0x18,%esp
	return ;
  8025dd:	90                   	nop
}
  8025de:	c9                   	leave  
  8025df:	c3                   	ret    

008025e0 <rsttst>:
void rsttst()
{
  8025e0:	55                   	push   %ebp
  8025e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 00                	push   $0x0
  8025eb:	6a 00                	push   $0x0
  8025ed:	6a 21                	push   $0x21
  8025ef:	e8 5d fc ff ff       	call   802251 <syscall>
  8025f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025f7:	90                   	nop
}
  8025f8:	c9                   	leave  
  8025f9:	c3                   	ret    

008025fa <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8025fa:	55                   	push   %ebp
  8025fb:	89 e5                	mov    %esp,%ebp
  8025fd:	83 ec 04             	sub    $0x4,%esp
  802600:	8b 45 14             	mov    0x14(%ebp),%eax
  802603:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802606:	8b 55 18             	mov    0x18(%ebp),%edx
  802609:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80260d:	52                   	push   %edx
  80260e:	50                   	push   %eax
  80260f:	ff 75 10             	pushl  0x10(%ebp)
  802612:	ff 75 0c             	pushl  0xc(%ebp)
  802615:	ff 75 08             	pushl  0x8(%ebp)
  802618:	6a 20                	push   $0x20
  80261a:	e8 32 fc ff ff       	call   802251 <syscall>
  80261f:	83 c4 18             	add    $0x18,%esp
	return ;
  802622:	90                   	nop
}
  802623:	c9                   	leave  
  802624:	c3                   	ret    

00802625 <chktst>:
void chktst(uint32 n)
{
  802625:	55                   	push   %ebp
  802626:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	ff 75 08             	pushl  0x8(%ebp)
  802633:	6a 22                	push   $0x22
  802635:	e8 17 fc ff ff       	call   802251 <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
	return ;
  80263d:	90                   	nop
}
  80263e:	c9                   	leave  
  80263f:	c3                   	ret    

00802640 <inctst>:

void inctst()
{
  802640:	55                   	push   %ebp
  802641:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 23                	push   $0x23
  80264f:	e8 fd fb ff ff       	call   802251 <syscall>
  802654:	83 c4 18             	add    $0x18,%esp
	return ;
  802657:	90                   	nop
}
  802658:	c9                   	leave  
  802659:	c3                   	ret    

0080265a <gettst>:
uint32 gettst()
{
  80265a:	55                   	push   %ebp
  80265b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	6a 00                	push   $0x0
  802665:	6a 00                	push   $0x0
  802667:	6a 24                	push   $0x24
  802669:	e8 e3 fb ff ff       	call   802251 <syscall>
  80266e:	83 c4 18             	add    $0x18,%esp
}
  802671:	c9                   	leave  
  802672:	c3                   	ret    

00802673 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802673:	55                   	push   %ebp
  802674:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 25                	push   $0x25
  802682:	e8 ca fb ff ff       	call   802251 <syscall>
  802687:	83 c4 18             	add    $0x18,%esp
  80268a:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80268f:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802694:	c9                   	leave  
  802695:	c3                   	ret    

00802696 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802696:	55                   	push   %ebp
  802697:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802699:	8b 45 08             	mov    0x8(%ebp),%eax
  80269c:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	ff 75 08             	pushl  0x8(%ebp)
  8026ac:	6a 26                	push   $0x26
  8026ae:	e8 9e fb ff ff       	call   802251 <syscall>
  8026b3:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b6:	90                   	nop
}
  8026b7:	c9                   	leave  
  8026b8:	c3                   	ret    

008026b9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026b9:	55                   	push   %ebp
  8026ba:	89 e5                	mov    %esp,%ebp
  8026bc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026c0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c9:	6a 00                	push   $0x0
  8026cb:	53                   	push   %ebx
  8026cc:	51                   	push   %ecx
  8026cd:	52                   	push   %edx
  8026ce:	50                   	push   %eax
  8026cf:	6a 27                	push   $0x27
  8026d1:	e8 7b fb ff ff       	call   802251 <syscall>
  8026d6:	83 c4 18             	add    $0x18,%esp
}
  8026d9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026dc:	c9                   	leave  
  8026dd:	c3                   	ret    

008026de <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8026de:	55                   	push   %ebp
  8026df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8026e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	52                   	push   %edx
  8026ee:	50                   	push   %eax
  8026ef:	6a 28                	push   $0x28
  8026f1:	e8 5b fb ff ff       	call   802251 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026fe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802701:	8b 55 0c             	mov    0xc(%ebp),%edx
  802704:	8b 45 08             	mov    0x8(%ebp),%eax
  802707:	6a 00                	push   $0x0
  802709:	51                   	push   %ecx
  80270a:	ff 75 10             	pushl  0x10(%ebp)
  80270d:	52                   	push   %edx
  80270e:	50                   	push   %eax
  80270f:	6a 29                	push   $0x29
  802711:	e8 3b fb ff ff       	call   802251 <syscall>
  802716:	83 c4 18             	add    $0x18,%esp
}
  802719:	c9                   	leave  
  80271a:	c3                   	ret    

0080271b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80271b:	55                   	push   %ebp
  80271c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80271e:	6a 00                	push   $0x0
  802720:	6a 00                	push   $0x0
  802722:	ff 75 10             	pushl  0x10(%ebp)
  802725:	ff 75 0c             	pushl  0xc(%ebp)
  802728:	ff 75 08             	pushl  0x8(%ebp)
  80272b:	6a 12                	push   $0x12
  80272d:	e8 1f fb ff ff       	call   802251 <syscall>
  802732:	83 c4 18             	add    $0x18,%esp
	return ;
  802735:	90                   	nop
}
  802736:	c9                   	leave  
  802737:	c3                   	ret    

00802738 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802738:	55                   	push   %ebp
  802739:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80273b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80273e:	8b 45 08             	mov    0x8(%ebp),%eax
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	52                   	push   %edx
  802748:	50                   	push   %eax
  802749:	6a 2a                	push   $0x2a
  80274b:	e8 01 fb ff ff       	call   802251 <syscall>
  802750:	83 c4 18             	add    $0x18,%esp
	return;
  802753:	90                   	nop
}
  802754:	c9                   	leave  
  802755:	c3                   	ret    

00802756 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 2b                	push   $0x2b
  802765:	e8 e7 fa ff ff       	call   802251 <syscall>
  80276a:	83 c4 18             	add    $0x18,%esp
}
  80276d:	c9                   	leave  
  80276e:	c3                   	ret    

0080276f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80276f:	55                   	push   %ebp
  802770:	89 e5                	mov    %esp,%ebp
  802772:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802775:	83 ec 04             	sub    $0x4,%esp
  802778:	68 24 3b 80 00       	push   $0x803b24
  80277d:	68 0a 01 00 00       	push   $0x10a
  802782:	68 34 3b 80 00       	push   $0x803b34
  802787:	e8 2f e2 ff ff       	call   8009bb <_panic>

0080278c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80278c:	55                   	push   %ebp
  80278d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	ff 75 0c             	pushl  0xc(%ebp)
  802798:	ff 75 08             	pushl  0x8(%ebp)
  80279b:	6a 33                	push   $0x33
  80279d:	e8 af fa ff ff       	call   802251 <syscall>
  8027a2:	83 c4 18             	add    $0x18,%esp
	return;
  8027a5:	90                   	nop
}
  8027a6:	c9                   	leave  
  8027a7:	c3                   	ret    

008027a8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027a8:	55                   	push   %ebp
  8027a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	ff 75 0c             	pushl  0xc(%ebp)
  8027b4:	ff 75 08             	pushl  0x8(%ebp)
  8027b7:	6a 34                	push   $0x34
  8027b9:	e8 93 fa ff ff       	call   802251 <syscall>
  8027be:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c1:	90                   	nop
}
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
  8027c7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027ca:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8027d1:	eb 36                	jmp    802809 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8027d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d6:	c1 e0 04             	shl    $0x4,%eax
  8027d9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e7:	c1 e0 04             	shl    $0x4,%eax
  8027ea:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8027ef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f8:	c1 e0 04             	shl    $0x4,%eax
  8027fb:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802800:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802806:	ff 45 fc             	incl   -0x4(%ebp)
  802809:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80280d:	7e c4                	jle    8027d3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80280f:	90                   	nop
  802810:	c9                   	leave  
  802811:	c3                   	ret    

00802812 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802812:	55                   	push   %ebp
  802813:	89 e5                	mov    %esp,%ebp
  802815:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802818:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80281f:	eb 24                	jmp    802845 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802821:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802824:	c1 e0 04             	shl    $0x4,%eax
  802827:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80282c:	8b 00                	mov    (%eax),%eax
  80282e:	83 ec 04             	sub    $0x4,%esp
  802831:	50                   	push   %eax
  802832:	ff 75 f4             	pushl  -0xc(%ebp)
  802835:	68 44 3b 80 00       	push   $0x803b44
  80283a:	e8 4a e4 ff ff       	call   800c89 <cprintf>
  80283f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802842:	ff 45 f4             	incl   -0xc(%ebp)
  802845:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802849:	7e d6                	jle    802821 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80284b:	90                   	nop
  80284c:	c9                   	leave  
  80284d:	c3                   	ret    

0080284e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80284e:	55                   	push   %ebp
  80284f:	89 e5                	mov    %esp,%ebp
  802851:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802854:	8b 45 08             	mov    0x8(%ebp),%eax
  802857:	83 e8 0a             	sub    $0xa,%eax
  80285a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80285d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802860:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802863:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802866:	8a 00                	mov    (%eax),%al
  802868:	0f b6 c0             	movzbl %al,%eax
  80286b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80286e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802871:	ba 01 00 00 00       	mov    $0x1,%edx
  802876:	88 c1                	mov    %al,%cl
  802878:	d3 e2                	shl    %cl,%edx
  80287a:	89 d0                	mov    %edx,%eax

}
  80287c:	c9                   	leave  
  80287d:	c3                   	ret    

0080287e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80287e:	55                   	push   %ebp
  80287f:	89 e5                	mov    %esp,%ebp
  802881:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802884:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802888:	75 0a                	jne    802894 <alloc_block+0x16>
  80288a:	b8 00 00 00 00       	mov    $0x0,%eax
  80288f:	e9 9e 04 00 00       	jmp    802d32 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802894:	8b 45 08             	mov    0x8(%ebp),%eax
  802897:	83 c0 0a             	add    $0xa,%eax
  80289a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80289d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028a4:	eb 1e                	jmp    8028c4 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8028a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8028ae:	88 c1                	mov    %al,%cl
  8028b0:	d3 e2                	shl    %cl,%edx
  8028b2:	89 d0                	mov    %edx,%eax
  8028b4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028b7:	72 08                	jb     8028c1 <alloc_block+0x43>
			level=i;
  8028b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8028bf:	eb 09                	jmp    8028ca <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028c1:	ff 45 f0             	incl   -0x10(%ebp)
  8028c4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8028c8:	7e dc                	jle    8028a6 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8028ca:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8028d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8028d7:	eb 23                	jmp    8028fc <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8028d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028dc:	c1 e0 04             	shl    $0x4,%eax
  8028df:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028e4:	8b 00                	mov    (%eax),%eax
  8028e6:	85 c0                	test   %eax,%eax
  8028e8:	74 0f                	je     8028f9 <alloc_block+0x7b>
			found = 1;
  8028ea:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8028f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8028f7:	eb 09                	jmp    802902 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8028f9:	ff 45 e4             	incl   -0x1c(%ebp)
  8028fc:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802900:	7e d7                	jle    8028d9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802902:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802906:	0f 85 4e 03 00 00    	jne    802c5a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80290c:	e8 ed f3 ff ff       	call   801cfe <create_buddy_space>
  802911:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802914:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802918:	75 0a                	jne    802924 <alloc_block+0xa6>
  80291a:	b8 00 00 00 00       	mov    $0x0,%eax
  80291f:	e9 0e 04 00 00       	jmp    802d32 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802924:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802927:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80292a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80292d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802930:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802933:	05 00 08 00 00       	add    $0x800,%eax
  802938:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80293b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80293e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802941:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802944:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802948:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80294b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80294e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802951:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802955:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802958:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80295b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80295f:	75 14                	jne    802975 <alloc_block+0xf7>
  802961:	83 ec 04             	sub    $0x4,%esp
  802964:	68 54 3b 80 00       	push   $0x803b54
  802969:	6a 5a                	push   $0x5a
  80296b:	68 77 3b 80 00       	push   $0x803b77
  802970:	e8 46 e0 ff ff       	call   8009bb <_panic>
  802975:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80297b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80297e:	89 50 02             	mov    %edx,0x2(%eax)
  802981:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802984:	8b 40 02             	mov    0x2(%eax),%eax
  802987:	85 c0                	test   %eax,%eax
  802989:	74 0d                	je     802998 <alloc_block+0x11a>
  80298b:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802990:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802993:	89 50 06             	mov    %edx,0x6(%eax)
  802996:	eb 08                	jmp    8029a0 <alloc_block+0x122>
  802998:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80299b:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8029a0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029a3:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8029a8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029ab:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029b2:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8029b7:	40                   	inc    %eax
  8029b8:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8029bd:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029c1:	75 14                	jne    8029d7 <alloc_block+0x159>
  8029c3:	83 ec 04             	sub    $0x4,%esp
  8029c6:	68 54 3b 80 00       	push   $0x803b54
  8029cb:	6a 5b                	push   $0x5b
  8029cd:	68 77 3b 80 00       	push   $0x803b77
  8029d2:	e8 e4 df ff ff       	call   8009bb <_panic>
  8029d7:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8029dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029e0:	89 50 02             	mov    %edx,0x2(%eax)
  8029e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029e6:	8b 40 02             	mov    0x2(%eax),%eax
  8029e9:	85 c0                	test   %eax,%eax
  8029eb:	74 0d                	je     8029fa <alloc_block+0x17c>
  8029ed:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8029f2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029f5:	89 50 06             	mov    %edx,0x6(%eax)
  8029f8:	eb 08                	jmp    802a02 <alloc_block+0x184>
  8029fa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029fd:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a02:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a05:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a0d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a14:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802a19:	40                   	inc    %eax
  802a1a:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802a1f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a26:	e9 2f 02 00 00       	jmp    802c5a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a2e:	c1 e0 04             	shl    $0x4,%eax
  802a31:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a36:	8b 00                	mov    (%eax),%eax
  802a38:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a3b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a3f:	75 14                	jne    802a55 <alloc_block+0x1d7>
  802a41:	83 ec 04             	sub    $0x4,%esp
  802a44:	68 8f 3b 80 00       	push   $0x803b8f
  802a49:	6a 62                	push   $0x62
  802a4b:	68 77 3b 80 00       	push   $0x803b77
  802a50:	e8 66 df ff ff       	call   8009bb <_panic>
  802a55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a58:	8b 40 02             	mov    0x2(%eax),%eax
  802a5b:	85 c0                	test   %eax,%eax
  802a5d:	74 11                	je     802a70 <alloc_block+0x1f2>
  802a5f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a62:	8b 40 02             	mov    0x2(%eax),%eax
  802a65:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a68:	8b 52 06             	mov    0x6(%edx),%edx
  802a6b:	89 50 06             	mov    %edx,0x6(%eax)
  802a6e:	eb 14                	jmp    802a84 <alloc_block+0x206>
  802a70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a73:	8b 40 06             	mov    0x6(%eax),%eax
  802a76:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a79:	c1 e2 04             	shl    $0x4,%edx
  802a7c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802a82:	89 02                	mov    %eax,(%edx)
  802a84:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a87:	8b 40 06             	mov    0x6(%eax),%eax
  802a8a:	85 c0                	test   %eax,%eax
  802a8c:	74 11                	je     802a9f <alloc_block+0x221>
  802a8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a91:	8b 40 06             	mov    0x6(%eax),%eax
  802a94:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a97:	8b 52 02             	mov    0x2(%edx),%edx
  802a9a:	89 50 02             	mov    %edx,0x2(%eax)
  802a9d:	eb 14                	jmp    802ab3 <alloc_block+0x235>
  802a9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa2:	8b 40 02             	mov    0x2(%eax),%eax
  802aa5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802aa8:	c1 e2 04             	shl    $0x4,%edx
  802aab:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ab1:	89 02                	mov    %eax,(%edx)
  802ab3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802abd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ac0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ac7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aca:	c1 e0 04             	shl    $0x4,%eax
  802acd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ad2:	8b 00                	mov    (%eax),%eax
  802ad4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ad7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ada:	c1 e0 04             	shl    $0x4,%eax
  802add:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ae2:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ae4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae7:	48                   	dec    %eax
  802ae8:	ba 01 00 00 00       	mov    $0x1,%edx
  802aed:	88 c1                	mov    %al,%cl
  802aef:	d3 e2                	shl    %cl,%edx
  802af1:	89 d0                	mov    %edx,%eax
  802af3:	89 c2                	mov    %eax,%edx
  802af5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802af8:	31 d0                	xor    %edx,%eax
  802afa:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802afd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b00:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802b03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b06:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b09:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b0c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802b0e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b11:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802b15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b18:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802b1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b25:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b27:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b2b:	75 14                	jne    802b41 <alloc_block+0x2c3>
  802b2d:	83 ec 04             	sub    $0x4,%esp
  802b30:	68 54 3b 80 00       	push   $0x803b54
  802b35:	6a 69                	push   $0x69
  802b37:	68 77 3b 80 00       	push   $0x803b77
  802b3c:	e8 7a de ff ff       	call   8009bb <_panic>
  802b41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b44:	48                   	dec    %eax
  802b45:	c1 e0 04             	shl    $0x4,%eax
  802b48:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b4d:	8b 10                	mov    (%eax),%edx
  802b4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b52:	89 50 02             	mov    %edx,0x2(%eax)
  802b55:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b58:	8b 40 02             	mov    0x2(%eax),%eax
  802b5b:	85 c0                	test   %eax,%eax
  802b5d:	74 16                	je     802b75 <alloc_block+0x2f7>
  802b5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b62:	48                   	dec    %eax
  802b63:	c1 e0 04             	shl    $0x4,%eax
  802b66:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b6b:	8b 00                	mov    (%eax),%eax
  802b6d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b70:	89 50 06             	mov    %edx,0x6(%eax)
  802b73:	eb 12                	jmp    802b87 <alloc_block+0x309>
  802b75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b78:	48                   	dec    %eax
  802b79:	c1 e0 04             	shl    $0x4,%eax
  802b7c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b82:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b85:	89 02                	mov    %eax,(%edx)
  802b87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b8a:	48                   	dec    %eax
  802b8b:	c1 e0 04             	shl    $0x4,%eax
  802b8e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b94:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b97:	89 02                	mov    %eax,(%edx)
  802b99:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b9c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ba3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba6:	48                   	dec    %eax
  802ba7:	89 c2                	mov    %eax,%edx
  802ba9:	c1 e2 04             	shl    $0x4,%edx
  802bac:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802bb2:	8b 12                	mov    (%edx),%edx
  802bb4:	42                   	inc    %edx
  802bb5:	c1 e0 04             	shl    $0x4,%eax
  802bb8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bbd:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802bbf:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bc3:	75 14                	jne    802bd9 <alloc_block+0x35b>
  802bc5:	83 ec 04             	sub    $0x4,%esp
  802bc8:	68 54 3b 80 00       	push   $0x803b54
  802bcd:	6a 6a                	push   $0x6a
  802bcf:	68 77 3b 80 00       	push   $0x803b77
  802bd4:	e8 e2 dd ff ff       	call   8009bb <_panic>
  802bd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdc:	48                   	dec    %eax
  802bdd:	c1 e0 04             	shl    $0x4,%eax
  802be0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802be5:	8b 10                	mov    (%eax),%edx
  802be7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bea:	89 50 02             	mov    %edx,0x2(%eax)
  802bed:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf0:	8b 40 02             	mov    0x2(%eax),%eax
  802bf3:	85 c0                	test   %eax,%eax
  802bf5:	74 16                	je     802c0d <alloc_block+0x38f>
  802bf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bfa:	48                   	dec    %eax
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c03:	8b 00                	mov    (%eax),%eax
  802c05:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c08:	89 50 06             	mov    %edx,0x6(%eax)
  802c0b:	eb 12                	jmp    802c1f <alloc_block+0x3a1>
  802c0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c10:	48                   	dec    %eax
  802c11:	c1 e0 04             	shl    $0x4,%eax
  802c14:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1d:	89 02                	mov    %eax,(%edx)
  802c1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c22:	48                   	dec    %eax
  802c23:	c1 e0 04             	shl    $0x4,%eax
  802c26:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2f:	89 02                	mov    %eax,(%edx)
  802c31:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c34:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c3b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3e:	48                   	dec    %eax
  802c3f:	89 c2                	mov    %eax,%edx
  802c41:	c1 e2 04             	shl    $0x4,%edx
  802c44:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c4a:	8b 12                	mov    (%edx),%edx
  802c4c:	42                   	inc    %edx
  802c4d:	c1 e0 04             	shl    $0x4,%eax
  802c50:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c55:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c57:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802c5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c5d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c60:	0f 87 c5 fd ff ff    	ja     802a2b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802c66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c69:	c1 e0 04             	shl    $0x4,%eax
  802c6c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c71:	8b 00                	mov    (%eax),%eax
  802c73:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c76:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802c7a:	75 14                	jne    802c90 <alloc_block+0x412>
  802c7c:	83 ec 04             	sub    $0x4,%esp
  802c7f:	68 8f 3b 80 00       	push   $0x803b8f
  802c84:	6a 6e                	push   $0x6e
  802c86:	68 77 3b 80 00       	push   $0x803b77
  802c8b:	e8 2b dd ff ff       	call   8009bb <_panic>
  802c90:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c93:	8b 40 02             	mov    0x2(%eax),%eax
  802c96:	85 c0                	test   %eax,%eax
  802c98:	74 11                	je     802cab <alloc_block+0x42d>
  802c9a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c9d:	8b 40 02             	mov    0x2(%eax),%eax
  802ca0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ca3:	8b 52 06             	mov    0x6(%edx),%edx
  802ca6:	89 50 06             	mov    %edx,0x6(%eax)
  802ca9:	eb 14                	jmp    802cbf <alloc_block+0x441>
  802cab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cae:	8b 40 06             	mov    0x6(%eax),%eax
  802cb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cb4:	c1 e2 04             	shl    $0x4,%edx
  802cb7:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802cbd:	89 02                	mov    %eax,(%edx)
  802cbf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cc2:	8b 40 06             	mov    0x6(%eax),%eax
  802cc5:	85 c0                	test   %eax,%eax
  802cc7:	74 11                	je     802cda <alloc_block+0x45c>
  802cc9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ccc:	8b 40 06             	mov    0x6(%eax),%eax
  802ccf:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802cd2:	8b 52 02             	mov    0x2(%edx),%edx
  802cd5:	89 50 02             	mov    %edx,0x2(%eax)
  802cd8:	eb 14                	jmp    802cee <alloc_block+0x470>
  802cda:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdd:	8b 40 02             	mov    0x2(%eax),%eax
  802ce0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ce3:	c1 e2 04             	shl    $0x4,%edx
  802ce6:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802cec:	89 02                	mov    %eax,(%edx)
  802cee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cf1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cf8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cfb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d05:	c1 e0 04             	shl    $0x4,%eax
  802d08:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d0d:	8b 00                	mov    (%eax),%eax
  802d0f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d15:	c1 e0 04             	shl    $0x4,%eax
  802d18:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d1d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802d1f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d22:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d26:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d29:	83 c0 0a             	add    $0xa,%eax
  802d2c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d2f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d32:	c9                   	leave  
  802d33:	c3                   	ret    

00802d34 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d34:	55                   	push   %ebp
  802d35:	89 e5                	mov    %esp,%ebp
  802d37:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3d:	83 e8 0a             	sub    $0xa,%eax
  802d40:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d46:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d4c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d50:	e9 1a 01 00 00       	jmp    802e6f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d58:	83 c0 0a             	add    $0xa,%eax
  802d5b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802d5e:	ff 75 ec             	pushl  -0x14(%ebp)
  802d61:	e8 e8 fa ff ff       	call   80284e <get_block_size>
  802d66:	83 c4 04             	add    $0x4,%esp
  802d69:	33 45 f4             	xor    -0xc(%ebp),%eax
  802d6c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d72:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d75:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d78:	8a 40 01             	mov    0x1(%eax),%al
  802d7b:	3c 01                	cmp    $0x1,%al
  802d7d:	0f 85 f9 00 00 00    	jne    802e7c <free_block+0x148>
  802d83:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d86:	8a 10                	mov    (%eax),%dl
  802d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d8b:	8a 00                	mov    (%eax),%al
  802d8d:	38 c2                	cmp    %al,%dl
  802d8f:	0f 85 e7 00 00 00    	jne    802e7c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d98:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d9b:	73 06                	jae    802da3 <free_block+0x6f>
  802d9d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802da0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802da3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802da7:	75 17                	jne    802dc0 <free_block+0x8c>
  802da9:	83 ec 04             	sub    $0x4,%esp
  802dac:	68 8f 3b 80 00       	push   $0x803b8f
  802db1:	68 83 00 00 00       	push   $0x83
  802db6:	68 77 3b 80 00       	push   $0x803b77
  802dbb:	e8 fb db ff ff       	call   8009bb <_panic>
  802dc0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc3:	8b 40 02             	mov    0x2(%eax),%eax
  802dc6:	85 c0                	test   %eax,%eax
  802dc8:	74 11                	je     802ddb <free_block+0xa7>
  802dca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dcd:	8b 40 02             	mov    0x2(%eax),%eax
  802dd0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802dd3:	8b 52 06             	mov    0x6(%edx),%edx
  802dd6:	89 50 06             	mov    %edx,0x6(%eax)
  802dd9:	eb 19                	jmp    802df4 <free_block+0xc0>
  802ddb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dde:	8a 00                	mov    (%eax),%al
  802de0:	0f b6 d0             	movzbl %al,%edx
  802de3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802de6:	8b 40 06             	mov    0x6(%eax),%eax
  802de9:	c1 e2 04             	shl    $0x4,%edx
  802dec:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802df2:	89 02                	mov    %eax,(%edx)
  802df4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802df7:	8b 40 06             	mov    0x6(%eax),%eax
  802dfa:	85 c0                	test   %eax,%eax
  802dfc:	74 11                	je     802e0f <free_block+0xdb>
  802dfe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e01:	8b 40 06             	mov    0x6(%eax),%eax
  802e04:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e07:	8b 52 02             	mov    0x2(%edx),%edx
  802e0a:	89 50 02             	mov    %edx,0x2(%eax)
  802e0d:	eb 19                	jmp    802e28 <free_block+0xf4>
  802e0f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e12:	8a 00                	mov    (%eax),%al
  802e14:	0f b6 d0             	movzbl %al,%edx
  802e17:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e1a:	8b 40 02             	mov    0x2(%eax),%eax
  802e1d:	c1 e2 04             	shl    $0x4,%edx
  802e20:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e26:	89 02                	mov    %eax,(%edx)
  802e28:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e2b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e32:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e3f:	8a 00                	mov    (%eax),%al
  802e41:	0f b6 c0             	movzbl %al,%eax
  802e44:	89 c2                	mov    %eax,%edx
  802e46:	c1 e2 04             	shl    $0x4,%edx
  802e49:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e4f:	8b 12                	mov    (%edx),%edx
  802e51:	4a                   	dec    %edx
  802e52:	c1 e0 04             	shl    $0x4,%eax
  802e55:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e5a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802e5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802e62:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e65:	8a 00                	mov    (%eax),%al
  802e67:	8d 50 01             	lea    0x1(%eax),%edx
  802e6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e72:	8a 00                	mov    (%eax),%al
  802e74:	3c 0b                	cmp    $0xb,%al
  802e76:	0f 86 d9 fe ff ff    	jbe    802d55 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802e7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7f:	8a 00                	mov    (%eax),%al
  802e81:	3c 0b                	cmp    $0xb,%al
  802e83:	76 1c                	jbe    802ea1 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e88:	83 c0 0a             	add    $0xa,%eax
  802e8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e8e:	83 ec 0c             	sub    $0xc,%esp
  802e91:	ff 75 e0             	pushl  -0x20(%ebp)
  802e94:	e8 af ee ff ff       	call   801d48 <delete_buddy_space>
  802e99:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e9c:	e9 af 00 00 00       	jmp    802f50 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ea1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ea5:	75 17                	jne    802ebe <free_block+0x18a>
  802ea7:	83 ec 04             	sub    $0x4,%esp
  802eaa:	68 54 3b 80 00       	push   $0x803b54
  802eaf:	68 8d 00 00 00       	push   $0x8d
  802eb4:	68 77 3b 80 00       	push   $0x803b77
  802eb9:	e8 fd da ff ff       	call   8009bb <_panic>
  802ebe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec1:	8a 00                	mov    (%eax),%al
  802ec3:	0f b6 c0             	movzbl %al,%eax
  802ec6:	c1 e0 04             	shl    $0x4,%eax
  802ec9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ece:	8b 10                	mov    (%eax),%edx
  802ed0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed3:	89 50 02             	mov    %edx,0x2(%eax)
  802ed6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed9:	8b 40 02             	mov    0x2(%eax),%eax
  802edc:	85 c0                	test   %eax,%eax
  802ede:	74 1a                	je     802efa <free_block+0x1c6>
  802ee0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ee3:	8a 00                	mov    (%eax),%al
  802ee5:	0f b6 c0             	movzbl %al,%eax
  802ee8:	c1 e0 04             	shl    $0x4,%eax
  802eeb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ef0:	8b 00                	mov    (%eax),%eax
  802ef2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ef5:	89 50 06             	mov    %edx,0x6(%eax)
  802ef8:	eb 16                	jmp    802f10 <free_block+0x1dc>
  802efa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802efd:	8a 00                	mov    (%eax),%al
  802eff:	0f b6 c0             	movzbl %al,%eax
  802f02:	c1 e0 04             	shl    $0x4,%eax
  802f05:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802f0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f0e:	89 02                	mov    %eax,(%edx)
  802f10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f13:	8a 00                	mov    (%eax),%al
  802f15:	0f b6 c0             	movzbl %al,%eax
  802f18:	c1 e0 04             	shl    $0x4,%eax
  802f1b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f24:	89 02                	mov    %eax,(%edx)
  802f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f29:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f33:	8a 00                	mov    (%eax),%al
  802f35:	0f b6 c0             	movzbl %al,%eax
  802f38:	89 c2                	mov    %eax,%edx
  802f3a:	c1 e2 04             	shl    $0x4,%edx
  802f3d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f43:	8b 12                	mov    (%edx),%edx
  802f45:	42                   	inc    %edx
  802f46:	c1 e0 04             	shl    $0x4,%eax
  802f49:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f4e:	89 10                	mov    %edx,(%eax)
}
  802f50:	90                   	nop
  802f51:	c9                   	leave  
  802f52:	c3                   	ret    

00802f53 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f53:	55                   	push   %ebp
  802f54:	89 e5                	mov    %esp,%ebp
  802f56:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802f59:	83 ec 04             	sub    $0x4,%esp
  802f5c:	68 b0 3b 80 00       	push   $0x803bb0
  802f61:	68 9c 00 00 00       	push   $0x9c
  802f66:	68 77 3b 80 00       	push   $0x803b77
  802f6b:	e8 4b da ff ff       	call   8009bb <_panic>

00802f70 <__udivdi3>:
  802f70:	55                   	push   %ebp
  802f71:	57                   	push   %edi
  802f72:	56                   	push   %esi
  802f73:	53                   	push   %ebx
  802f74:	83 ec 1c             	sub    $0x1c,%esp
  802f77:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802f7b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f7f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f87:	89 ca                	mov    %ecx,%edx
  802f89:	89 f8                	mov    %edi,%eax
  802f8b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f8f:	85 f6                	test   %esi,%esi
  802f91:	75 2d                	jne    802fc0 <__udivdi3+0x50>
  802f93:	39 cf                	cmp    %ecx,%edi
  802f95:	77 65                	ja     802ffc <__udivdi3+0x8c>
  802f97:	89 fd                	mov    %edi,%ebp
  802f99:	85 ff                	test   %edi,%edi
  802f9b:	75 0b                	jne    802fa8 <__udivdi3+0x38>
  802f9d:	b8 01 00 00 00       	mov    $0x1,%eax
  802fa2:	31 d2                	xor    %edx,%edx
  802fa4:	f7 f7                	div    %edi
  802fa6:	89 c5                	mov    %eax,%ebp
  802fa8:	31 d2                	xor    %edx,%edx
  802faa:	89 c8                	mov    %ecx,%eax
  802fac:	f7 f5                	div    %ebp
  802fae:	89 c1                	mov    %eax,%ecx
  802fb0:	89 d8                	mov    %ebx,%eax
  802fb2:	f7 f5                	div    %ebp
  802fb4:	89 cf                	mov    %ecx,%edi
  802fb6:	89 fa                	mov    %edi,%edx
  802fb8:	83 c4 1c             	add    $0x1c,%esp
  802fbb:	5b                   	pop    %ebx
  802fbc:	5e                   	pop    %esi
  802fbd:	5f                   	pop    %edi
  802fbe:	5d                   	pop    %ebp
  802fbf:	c3                   	ret    
  802fc0:	39 ce                	cmp    %ecx,%esi
  802fc2:	77 28                	ja     802fec <__udivdi3+0x7c>
  802fc4:	0f bd fe             	bsr    %esi,%edi
  802fc7:	83 f7 1f             	xor    $0x1f,%edi
  802fca:	75 40                	jne    80300c <__udivdi3+0x9c>
  802fcc:	39 ce                	cmp    %ecx,%esi
  802fce:	72 0a                	jb     802fda <__udivdi3+0x6a>
  802fd0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802fd4:	0f 87 9e 00 00 00    	ja     803078 <__udivdi3+0x108>
  802fda:	b8 01 00 00 00       	mov    $0x1,%eax
  802fdf:	89 fa                	mov    %edi,%edx
  802fe1:	83 c4 1c             	add    $0x1c,%esp
  802fe4:	5b                   	pop    %ebx
  802fe5:	5e                   	pop    %esi
  802fe6:	5f                   	pop    %edi
  802fe7:	5d                   	pop    %ebp
  802fe8:	c3                   	ret    
  802fe9:	8d 76 00             	lea    0x0(%esi),%esi
  802fec:	31 ff                	xor    %edi,%edi
  802fee:	31 c0                	xor    %eax,%eax
  802ff0:	89 fa                	mov    %edi,%edx
  802ff2:	83 c4 1c             	add    $0x1c,%esp
  802ff5:	5b                   	pop    %ebx
  802ff6:	5e                   	pop    %esi
  802ff7:	5f                   	pop    %edi
  802ff8:	5d                   	pop    %ebp
  802ff9:	c3                   	ret    
  802ffa:	66 90                	xchg   %ax,%ax
  802ffc:	89 d8                	mov    %ebx,%eax
  802ffe:	f7 f7                	div    %edi
  803000:	31 ff                	xor    %edi,%edi
  803002:	89 fa                	mov    %edi,%edx
  803004:	83 c4 1c             	add    $0x1c,%esp
  803007:	5b                   	pop    %ebx
  803008:	5e                   	pop    %esi
  803009:	5f                   	pop    %edi
  80300a:	5d                   	pop    %ebp
  80300b:	c3                   	ret    
  80300c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803011:	89 eb                	mov    %ebp,%ebx
  803013:	29 fb                	sub    %edi,%ebx
  803015:	89 f9                	mov    %edi,%ecx
  803017:	d3 e6                	shl    %cl,%esi
  803019:	89 c5                	mov    %eax,%ebp
  80301b:	88 d9                	mov    %bl,%cl
  80301d:	d3 ed                	shr    %cl,%ebp
  80301f:	89 e9                	mov    %ebp,%ecx
  803021:	09 f1                	or     %esi,%ecx
  803023:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803027:	89 f9                	mov    %edi,%ecx
  803029:	d3 e0                	shl    %cl,%eax
  80302b:	89 c5                	mov    %eax,%ebp
  80302d:	89 d6                	mov    %edx,%esi
  80302f:	88 d9                	mov    %bl,%cl
  803031:	d3 ee                	shr    %cl,%esi
  803033:	89 f9                	mov    %edi,%ecx
  803035:	d3 e2                	shl    %cl,%edx
  803037:	8b 44 24 08          	mov    0x8(%esp),%eax
  80303b:	88 d9                	mov    %bl,%cl
  80303d:	d3 e8                	shr    %cl,%eax
  80303f:	09 c2                	or     %eax,%edx
  803041:	89 d0                	mov    %edx,%eax
  803043:	89 f2                	mov    %esi,%edx
  803045:	f7 74 24 0c          	divl   0xc(%esp)
  803049:	89 d6                	mov    %edx,%esi
  80304b:	89 c3                	mov    %eax,%ebx
  80304d:	f7 e5                	mul    %ebp
  80304f:	39 d6                	cmp    %edx,%esi
  803051:	72 19                	jb     80306c <__udivdi3+0xfc>
  803053:	74 0b                	je     803060 <__udivdi3+0xf0>
  803055:	89 d8                	mov    %ebx,%eax
  803057:	31 ff                	xor    %edi,%edi
  803059:	e9 58 ff ff ff       	jmp    802fb6 <__udivdi3+0x46>
  80305e:	66 90                	xchg   %ax,%ax
  803060:	8b 54 24 08          	mov    0x8(%esp),%edx
  803064:	89 f9                	mov    %edi,%ecx
  803066:	d3 e2                	shl    %cl,%edx
  803068:	39 c2                	cmp    %eax,%edx
  80306a:	73 e9                	jae    803055 <__udivdi3+0xe5>
  80306c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80306f:	31 ff                	xor    %edi,%edi
  803071:	e9 40 ff ff ff       	jmp    802fb6 <__udivdi3+0x46>
  803076:	66 90                	xchg   %ax,%ax
  803078:	31 c0                	xor    %eax,%eax
  80307a:	e9 37 ff ff ff       	jmp    802fb6 <__udivdi3+0x46>
  80307f:	90                   	nop

00803080 <__umoddi3>:
  803080:	55                   	push   %ebp
  803081:	57                   	push   %edi
  803082:	56                   	push   %esi
  803083:	53                   	push   %ebx
  803084:	83 ec 1c             	sub    $0x1c,%esp
  803087:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80308b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80308f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803093:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803097:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80309b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80309f:	89 f3                	mov    %esi,%ebx
  8030a1:	89 fa                	mov    %edi,%edx
  8030a3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030a7:	89 34 24             	mov    %esi,(%esp)
  8030aa:	85 c0                	test   %eax,%eax
  8030ac:	75 1a                	jne    8030c8 <__umoddi3+0x48>
  8030ae:	39 f7                	cmp    %esi,%edi
  8030b0:	0f 86 a2 00 00 00    	jbe    803158 <__umoddi3+0xd8>
  8030b6:	89 c8                	mov    %ecx,%eax
  8030b8:	89 f2                	mov    %esi,%edx
  8030ba:	f7 f7                	div    %edi
  8030bc:	89 d0                	mov    %edx,%eax
  8030be:	31 d2                	xor    %edx,%edx
  8030c0:	83 c4 1c             	add    $0x1c,%esp
  8030c3:	5b                   	pop    %ebx
  8030c4:	5e                   	pop    %esi
  8030c5:	5f                   	pop    %edi
  8030c6:	5d                   	pop    %ebp
  8030c7:	c3                   	ret    
  8030c8:	39 f0                	cmp    %esi,%eax
  8030ca:	0f 87 ac 00 00 00    	ja     80317c <__umoddi3+0xfc>
  8030d0:	0f bd e8             	bsr    %eax,%ebp
  8030d3:	83 f5 1f             	xor    $0x1f,%ebp
  8030d6:	0f 84 ac 00 00 00    	je     803188 <__umoddi3+0x108>
  8030dc:	bf 20 00 00 00       	mov    $0x20,%edi
  8030e1:	29 ef                	sub    %ebp,%edi
  8030e3:	89 fe                	mov    %edi,%esi
  8030e5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8030e9:	89 e9                	mov    %ebp,%ecx
  8030eb:	d3 e0                	shl    %cl,%eax
  8030ed:	89 d7                	mov    %edx,%edi
  8030ef:	89 f1                	mov    %esi,%ecx
  8030f1:	d3 ef                	shr    %cl,%edi
  8030f3:	09 c7                	or     %eax,%edi
  8030f5:	89 e9                	mov    %ebp,%ecx
  8030f7:	d3 e2                	shl    %cl,%edx
  8030f9:	89 14 24             	mov    %edx,(%esp)
  8030fc:	89 d8                	mov    %ebx,%eax
  8030fe:	d3 e0                	shl    %cl,%eax
  803100:	89 c2                	mov    %eax,%edx
  803102:	8b 44 24 08          	mov    0x8(%esp),%eax
  803106:	d3 e0                	shl    %cl,%eax
  803108:	89 44 24 04          	mov    %eax,0x4(%esp)
  80310c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803110:	89 f1                	mov    %esi,%ecx
  803112:	d3 e8                	shr    %cl,%eax
  803114:	09 d0                	or     %edx,%eax
  803116:	d3 eb                	shr    %cl,%ebx
  803118:	89 da                	mov    %ebx,%edx
  80311a:	f7 f7                	div    %edi
  80311c:	89 d3                	mov    %edx,%ebx
  80311e:	f7 24 24             	mull   (%esp)
  803121:	89 c6                	mov    %eax,%esi
  803123:	89 d1                	mov    %edx,%ecx
  803125:	39 d3                	cmp    %edx,%ebx
  803127:	0f 82 87 00 00 00    	jb     8031b4 <__umoddi3+0x134>
  80312d:	0f 84 91 00 00 00    	je     8031c4 <__umoddi3+0x144>
  803133:	8b 54 24 04          	mov    0x4(%esp),%edx
  803137:	29 f2                	sub    %esi,%edx
  803139:	19 cb                	sbb    %ecx,%ebx
  80313b:	89 d8                	mov    %ebx,%eax
  80313d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803141:	d3 e0                	shl    %cl,%eax
  803143:	89 e9                	mov    %ebp,%ecx
  803145:	d3 ea                	shr    %cl,%edx
  803147:	09 d0                	or     %edx,%eax
  803149:	89 e9                	mov    %ebp,%ecx
  80314b:	d3 eb                	shr    %cl,%ebx
  80314d:	89 da                	mov    %ebx,%edx
  80314f:	83 c4 1c             	add    $0x1c,%esp
  803152:	5b                   	pop    %ebx
  803153:	5e                   	pop    %esi
  803154:	5f                   	pop    %edi
  803155:	5d                   	pop    %ebp
  803156:	c3                   	ret    
  803157:	90                   	nop
  803158:	89 fd                	mov    %edi,%ebp
  80315a:	85 ff                	test   %edi,%edi
  80315c:	75 0b                	jne    803169 <__umoddi3+0xe9>
  80315e:	b8 01 00 00 00       	mov    $0x1,%eax
  803163:	31 d2                	xor    %edx,%edx
  803165:	f7 f7                	div    %edi
  803167:	89 c5                	mov    %eax,%ebp
  803169:	89 f0                	mov    %esi,%eax
  80316b:	31 d2                	xor    %edx,%edx
  80316d:	f7 f5                	div    %ebp
  80316f:	89 c8                	mov    %ecx,%eax
  803171:	f7 f5                	div    %ebp
  803173:	89 d0                	mov    %edx,%eax
  803175:	e9 44 ff ff ff       	jmp    8030be <__umoddi3+0x3e>
  80317a:	66 90                	xchg   %ax,%ax
  80317c:	89 c8                	mov    %ecx,%eax
  80317e:	89 f2                	mov    %esi,%edx
  803180:	83 c4 1c             	add    $0x1c,%esp
  803183:	5b                   	pop    %ebx
  803184:	5e                   	pop    %esi
  803185:	5f                   	pop    %edi
  803186:	5d                   	pop    %ebp
  803187:	c3                   	ret    
  803188:	3b 04 24             	cmp    (%esp),%eax
  80318b:	72 06                	jb     803193 <__umoddi3+0x113>
  80318d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803191:	77 0f                	ja     8031a2 <__umoddi3+0x122>
  803193:	89 f2                	mov    %esi,%edx
  803195:	29 f9                	sub    %edi,%ecx
  803197:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80319b:	89 14 24             	mov    %edx,(%esp)
  80319e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031a2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031a6:	8b 14 24             	mov    (%esp),%edx
  8031a9:	83 c4 1c             	add    $0x1c,%esp
  8031ac:	5b                   	pop    %ebx
  8031ad:	5e                   	pop    %esi
  8031ae:	5f                   	pop    %edi
  8031af:	5d                   	pop    %ebp
  8031b0:	c3                   	ret    
  8031b1:	8d 76 00             	lea    0x0(%esi),%esi
  8031b4:	2b 04 24             	sub    (%esp),%eax
  8031b7:	19 fa                	sbb    %edi,%edx
  8031b9:	89 d1                	mov    %edx,%ecx
  8031bb:	89 c6                	mov    %eax,%esi
  8031bd:	e9 71 ff ff ff       	jmp    803133 <__umoddi3+0xb3>
  8031c2:	66 90                	xchg   %ax,%ax
  8031c4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8031c8:	72 ea                	jb     8031b4 <__umoddi3+0x134>
  8031ca:	89 d9                	mov    %ebx,%ecx
  8031cc:	e9 62 ff ff ff       	jmp    803133 <__umoddi3+0xb3>
