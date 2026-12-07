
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
  800041:	e8 2d 24 00 00       	call   802473 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 37 80 00       	push   $0x803740
  80004e:	e8 53 0c 00 00       	call   800ca6 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 37 80 00       	push   $0x803742
  80005e:	e8 43 0c 00 00       	call   800ca6 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 58 37 80 00       	push   $0x803758
  80006e:	e8 33 0c 00 00       	call   800ca6 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 37 80 00       	push   $0x803742
  80007e:	e8 23 0c 00 00       	call   800ca6 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 37 80 00       	push   $0x803740
  80008e:	e8 13 0c 00 00       	call   800ca6 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 70 37 80 00       	push   $0x803770
  8000a8:	e8 f9 0b 00 00       	call   800ca6 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 94 37 80 00       	push   $0x803794
  8000b8:	e8 e9 0b 00 00       	call   800ca6 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 b6 37 80 00       	push   $0x8037b6
  8000c8:	e8 d9 0b 00 00       	call   800ca6 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 c4 37 80 00       	push   $0x8037c4
  8000d8:	e8 c9 0b 00 00       	call   800ca6 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 d3 37 80 00       	push   $0x8037d3
  8000e8:	e8 b9 0b 00 00       	call   800ca6 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 e3 37 80 00       	push   $0x8037e3
  8000f8:	e8 a9 0b 00 00       	call   800ca6 <cprintf>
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
  800133:	e8 55 23 00 00       	call   80248d <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 51 1c 00 00       	call   801d98 <malloc>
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
  8001bd:	e8 b1 22 00 00       	call   802473 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 ec 37 80 00       	push   $0x8037ec
  8001ca:	e8 d7 0a 00 00       	call   800ca6 <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 b6 22 00 00       	call   80248d <sys_unlock_cons>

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
  8001f4:	68 20 38 80 00       	push   $0x803820
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 42 38 80 00       	push   $0x803842
  800200:	e8 d3 07 00 00       	call   8009d8 <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 69 22 00 00       	call   802473 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 58 38 80 00       	push   $0x803858
  800212:	e8 8f 0a 00 00       	call   800ca6 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 8c 38 80 00       	push   $0x80388c
  800222:	e8 7f 0a 00 00       	call   800ca6 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 c0 38 80 00       	push   $0x8038c0
  800232:	e8 6f 0a 00 00       	call   800ca6 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 4e 22 00 00       	call   80248d <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 98 1d 00 00       	call   801fe2 <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 21 22 00 00       	call   802473 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 f2 38 80 00       	push   $0x8038f2
  800260:	e8 41 0a 00 00       	call   800ca6 <cprintf>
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
  8002a2:	e8 e6 21 00 00       	call   80248d <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 3d 25 00 00       	call   8027f3 <inctst>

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
  800448:	68 40 37 80 00       	push   $0x803740
  80044d:	e8 54 08 00 00       	call   800ca6 <cprintf>
  800452:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	01 d0                	add    %edx,%eax
  800464:	8b 00                	mov    (%eax),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	50                   	push   %eax
  80046a:	68 10 39 80 00       	push   $0x803910
  80046f:	e8 32 08 00 00       	call   800ca6 <cprintf>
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
  800498:	68 15 39 80 00       	push   $0x803915
  80049d:	e8 04 08 00 00       	call   800ca6 <cprintf>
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
  80053e:	e8 55 18 00 00       	call   801d98 <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 40 18 00 00       	call   801d98 <malloc>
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
  800700:	e8 dd 18 00 00       	call   801fe2 <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 cf 18 00 00       	call   801fe2 <free>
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
  80072d:	e8 89 1e 00 00       	call   8025bb <sys_cputc>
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
  80073e:	e8 17 1d 00 00       	call   80245a <sys_cgetc>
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
  800767:	e8 7f 1f 00 00       	call   8026eb <sys_getenvindex>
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
  800786:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80078b:	a1 24 50 80 00       	mov    0x805024,%eax
  800790:	8a 40 18             	mov    0x18(%eax),%al
  800793:	84 c0                	test   %al,%al
  800795:	74 0d                	je     8007a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800797:	a1 24 50 80 00       	mov    0x805024,%eax
  80079c:	83 c0 18             	add    $0x18,%eax
  80079f:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007a8:	7e 0a                	jle    8007b4 <libmain+0x59>
		binaryname = argv[0];
  8007aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	ff 75 08             	pushl  0x8(%ebp)
  8007bd:	e8 76 f8 ff ff       	call   800038 <_main>
  8007c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007c5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007ca:	85 c0                	test   %eax,%eax
  8007cc:	0f 84 d4 01 00 00    	je     8009a6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007d8:	bb 97 3a 80 00       	mov    $0x803a97,%ebx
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
  800810:	e8 d6 20 00 00       	call   8028eb <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 56 1c 00 00       	call   802473 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 34 39 80 00       	push   $0x803934
  800825:	e8 7c 04 00 00       	call   800ca6 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 d0 20 00 00       	call   802909 <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb fb 3a 80 00       	mov    $0x803afb,%ebx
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
  80086f:	e8 77 20 00 00       	call   8028eb <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 5c 39 80 00       	push   $0x80395c
  800882:	e8 1f 04 00 00       	call   800ca6 <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 59                	jmp    8008e5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80088c:	a1 24 50 80 00       	mov    0x805024,%eax
  800891:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800897:	a1 24 50 80 00       	mov    0x805024,%eax
  80089c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	52                   	push   %edx
  8008a6:	50                   	push   %eax
  8008a7:	68 80 39 80 00       	push   $0x803980
  8008ac:	e8 f5 03 00 00       	call   800ca6 <cprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008b4:	a1 24 50 80 00       	mov    0x805024,%eax
  8008b9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008bf:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008ca:	a1 24 50 80 00       	mov    0x805024,%eax
  8008cf:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008d5:	51                   	push   %ecx
  8008d6:	52                   	push   %edx
  8008d7:	50                   	push   %eax
  8008d8:	68 ac 39 80 00       	push   $0x8039ac
  8008dd:	e8 c4 03 00 00       	call   800ca6 <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ea:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 09 3a 80 00       	push   $0x803a09
  8008f9:	e8 a8 03 00 00       	call   800ca6 <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 22 3a 80 00       	push   $0x803a22
  800909:	e8 98 03 00 00       	call   800ca6 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800918:	eb 29                	jmp    800943 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80091a:	a1 24 50 80 00       	mov    0x805024,%eax
  80091f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800922:	81 c2 74 04 00 00    	add    $0x474,%edx
  800928:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80092c:	83 ec 04             	sub    $0x4,%esp
  80092f:	50                   	push   %eax
  800930:	ff 75 e4             	pushl  -0x1c(%ebp)
  800933:	68 3e 3a 80 00       	push   $0x803a3e
  800938:	e8 69 03 00 00       	call   800ca6 <cprintf>
  80093d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800940:	ff 45 e4             	incl   -0x1c(%ebp)
  800943:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800947:	7e d1                	jle    80091a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800949:	83 ec 0c             	sub    $0xc,%esp
  80094c:	68 4d 3a 80 00       	push   $0x803a4d
  800951:	e8 50 03 00 00       	call   800ca6 <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800959:	a1 24 50 80 00       	mov    0x805024,%eax
  80095e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800964:	83 ec 08             	sub    $0x8,%esp
  800967:	50                   	push   %eax
  800968:	68 54 3a 80 00       	push   $0x803a54
  80096d:	e8 34 03 00 00       	call   800ca6 <cprintf>
  800972:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800975:	a1 24 50 80 00       	mov    0x805024,%eax
  80097a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800980:	83 ec 08             	sub    $0x8,%esp
  800983:	50                   	push   %eax
  800984:	68 74 3a 80 00       	push   $0x803a74
  800989:	e8 18 03 00 00       	call   800ca6 <cprintf>
  80098e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800991:	83 ec 0c             	sub    $0xc,%esp
  800994:	68 34 39 80 00       	push   $0x803934
  800999:	e8 08 03 00 00       	call   800ca6 <cprintf>
  80099e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009a1:	e8 e7 1a 00 00       	call   80248d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009a6:	e8 1f 00 00 00       	call   8009ca <exit>
}
  8009ab:	90                   	nop
  8009ac:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009af:	5b                   	pop    %ebx
  8009b0:	5e                   	pop    %esi
  8009b1:	5f                   	pop    %edi
  8009b2:	5d                   	pop    %ebp
  8009b3:	c3                   	ret    

008009b4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009b4:	55                   	push   %ebp
  8009b5:	89 e5                	mov    %esp,%ebp
  8009b7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009ba:	83 ec 0c             	sub    $0xc,%esp
  8009bd:	6a 00                	push   $0x0
  8009bf:	e8 f3 1c 00 00       	call   8026b7 <sys_destroy_env>
  8009c4:	83 c4 10             	add    $0x10,%esp
}
  8009c7:	90                   	nop
  8009c8:	c9                   	leave  
  8009c9:	c3                   	ret    

008009ca <exit>:

void
exit(void)
{
  8009ca:	55                   	push   %ebp
  8009cb:	89 e5                	mov    %esp,%ebp
  8009cd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009d0:	e8 48 1d 00 00       	call   80271d <sys_exit_env>
}
  8009d5:	90                   	nop
  8009d6:	c9                   	leave  
  8009d7:	c3                   	ret    

008009d8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009d8:	55                   	push   %ebp
  8009d9:	89 e5                	mov    %esp,%ebp
  8009db:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009de:	8d 45 10             	lea    0x10(%ebp),%eax
  8009e1:	83 c0 04             	add    $0x4,%eax
  8009e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009e7:	a1 28 51 80 00       	mov    0x805128,%eax
  8009ec:	85 c0                	test   %eax,%eax
  8009ee:	74 16                	je     800a06 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009f0:	a1 28 51 80 00       	mov    0x805128,%eax
  8009f5:	83 ec 08             	sub    $0x8,%esp
  8009f8:	50                   	push   %eax
  8009f9:	68 60 3b 80 00       	push   $0x803b60
  8009fe:	e8 a3 02 00 00       	call   800ca6 <cprintf>
  800a03:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a06:	a1 04 50 80 00       	mov    0x805004,%eax
  800a0b:	83 ec 0c             	sub    $0xc,%esp
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	ff 75 08             	pushl  0x8(%ebp)
  800a14:	50                   	push   %eax
  800a15:	68 68 3b 80 00       	push   $0x803b68
  800a1a:	6a 74                	push   $0x74
  800a1c:	e8 b2 02 00 00       	call   800cd3 <cprintf_colored>
  800a21:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a24:	8b 45 10             	mov    0x10(%ebp),%eax
  800a27:	83 ec 08             	sub    $0x8,%esp
  800a2a:	ff 75 f4             	pushl  -0xc(%ebp)
  800a2d:	50                   	push   %eax
  800a2e:	e8 04 02 00 00       	call   800c37 <vcprintf>
  800a33:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	6a 00                	push   $0x0
  800a3b:	68 90 3b 80 00       	push   $0x803b90
  800a40:	e8 f2 01 00 00       	call   800c37 <vcprintf>
  800a45:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a48:	e8 7d ff ff ff       	call   8009ca <exit>

	// should not return here
	while (1) ;
  800a4d:	eb fe                	jmp    800a4d <_panic+0x75>

00800a4f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a4f:	55                   	push   %ebp
  800a50:	89 e5                	mov    %esp,%ebp
  800a52:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a55:	a1 24 50 80 00       	mov    0x805024,%eax
  800a5a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a63:	39 c2                	cmp    %eax,%edx
  800a65:	74 14                	je     800a7b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a67:	83 ec 04             	sub    $0x4,%esp
  800a6a:	68 94 3b 80 00       	push   $0x803b94
  800a6f:	6a 26                	push   $0x26
  800a71:	68 e0 3b 80 00       	push   $0x803be0
  800a76:	e8 5d ff ff ff       	call   8009d8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a7b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a82:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a89:	e9 c5 00 00 00       	jmp    800b53 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a98:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9b:	01 d0                	add    %edx,%eax
  800a9d:	8b 00                	mov    (%eax),%eax
  800a9f:	85 c0                	test   %eax,%eax
  800aa1:	75 08                	jne    800aab <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800aa3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800aa6:	e9 a5 00 00 00       	jmp    800b50 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800aab:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ab2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ab9:	eb 69                	jmp    800b24 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800abb:	a1 24 50 80 00       	mov    0x805024,%eax
  800ac0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ac6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac9:	89 d0                	mov    %edx,%eax
  800acb:	01 c0                	add    %eax,%eax
  800acd:	01 d0                	add    %edx,%eax
  800acf:	c1 e0 03             	shl    $0x3,%eax
  800ad2:	01 c8                	add    %ecx,%eax
  800ad4:	8a 40 04             	mov    0x4(%eax),%al
  800ad7:	84 c0                	test   %al,%al
  800ad9:	75 46                	jne    800b21 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800adb:	a1 24 50 80 00       	mov    0x805024,%eax
  800ae0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ae6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ae9:	89 d0                	mov    %edx,%eax
  800aeb:	01 c0                	add    %eax,%eax
  800aed:	01 d0                	add    %edx,%eax
  800aef:	c1 e0 03             	shl    $0x3,%eax
  800af2:	01 c8                	add    %ecx,%eax
  800af4:	8b 00                	mov    (%eax),%eax
  800af6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800af9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800afc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b01:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b06:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b10:	01 c8                	add    %ecx,%eax
  800b12:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b14:	39 c2                	cmp    %eax,%edx
  800b16:	75 09                	jne    800b21 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b18:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b1f:	eb 15                	jmp    800b36 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b21:	ff 45 e8             	incl   -0x18(%ebp)
  800b24:	a1 24 50 80 00       	mov    0x805024,%eax
  800b29:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b32:	39 c2                	cmp    %eax,%edx
  800b34:	77 85                	ja     800abb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b36:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b3a:	75 14                	jne    800b50 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b3c:	83 ec 04             	sub    $0x4,%esp
  800b3f:	68 ec 3b 80 00       	push   $0x803bec
  800b44:	6a 3a                	push   $0x3a
  800b46:	68 e0 3b 80 00       	push   $0x803be0
  800b4b:	e8 88 fe ff ff       	call   8009d8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b50:	ff 45 f0             	incl   -0x10(%ebp)
  800b53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b56:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b59:	0f 8c 2f ff ff ff    	jl     800a8e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b5f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b66:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b6d:	eb 26                	jmp    800b95 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b6f:	a1 24 50 80 00       	mov    0x805024,%eax
  800b74:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b7a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b7d:	89 d0                	mov    %edx,%eax
  800b7f:	01 c0                	add    %eax,%eax
  800b81:	01 d0                	add    %edx,%eax
  800b83:	c1 e0 03             	shl    $0x3,%eax
  800b86:	01 c8                	add    %ecx,%eax
  800b88:	8a 40 04             	mov    0x4(%eax),%al
  800b8b:	3c 01                	cmp    $0x1,%al
  800b8d:	75 03                	jne    800b92 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b8f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b92:	ff 45 e0             	incl   -0x20(%ebp)
  800b95:	a1 24 50 80 00       	mov    0x805024,%eax
  800b9a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ba0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba3:	39 c2                	cmp    %eax,%edx
  800ba5:	77 c8                	ja     800b6f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ba7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800baa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bad:	74 14                	je     800bc3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800baf:	83 ec 04             	sub    $0x4,%esp
  800bb2:	68 40 3c 80 00       	push   $0x803c40
  800bb7:	6a 44                	push   $0x44
  800bb9:	68 e0 3b 80 00       	push   $0x803be0
  800bbe:	e8 15 fe ff ff       	call   8009d8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bc3:	90                   	nop
  800bc4:	c9                   	leave  
  800bc5:	c3                   	ret    

00800bc6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bc6:	55                   	push   %ebp
  800bc7:	89 e5                	mov    %esp,%ebp
  800bc9:	53                   	push   %ebx
  800bca:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd0:	8b 00                	mov    (%eax),%eax
  800bd2:	8d 48 01             	lea    0x1(%eax),%ecx
  800bd5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd8:	89 0a                	mov    %ecx,(%edx)
  800bda:	8b 55 08             	mov    0x8(%ebp),%edx
  800bdd:	88 d1                	mov    %dl,%cl
  800bdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800be6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be9:	8b 00                	mov    (%eax),%eax
  800beb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bf0:	75 30                	jne    800c22 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bf2:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800bf8:	a0 40 50 80 00       	mov    0x805040,%al
  800bfd:	0f b6 c0             	movzbl %al,%eax
  800c00:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c03:	8b 09                	mov    (%ecx),%ecx
  800c05:	89 cb                	mov    %ecx,%ebx
  800c07:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c0a:	83 c1 08             	add    $0x8,%ecx
  800c0d:	52                   	push   %edx
  800c0e:	50                   	push   %eax
  800c0f:	53                   	push   %ebx
  800c10:	51                   	push   %ecx
  800c11:	e8 19 18 00 00       	call   80242f <sys_cputs>
  800c16:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	8b 40 04             	mov    0x4(%eax),%eax
  800c28:	8d 50 01             	lea    0x1(%eax),%edx
  800c2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c31:	90                   	nop
  800c32:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c35:	c9                   	leave  
  800c36:	c3                   	ret    

00800c37 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c37:	55                   	push   %ebp
  800c38:	89 e5                	mov    %esp,%ebp
  800c3a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c40:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c47:	00 00 00 
	b.cnt = 0;
  800c4a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c51:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c54:	ff 75 0c             	pushl  0xc(%ebp)
  800c57:	ff 75 08             	pushl  0x8(%ebp)
  800c5a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c60:	50                   	push   %eax
  800c61:	68 c6 0b 80 00       	push   $0x800bc6
  800c66:	e8 5a 02 00 00       	call   800ec5 <vprintfmt>
  800c6b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c6e:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c74:	a0 40 50 80 00       	mov    0x805040,%al
  800c79:	0f b6 c0             	movzbl %al,%eax
  800c7c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c82:	52                   	push   %edx
  800c83:	50                   	push   %eax
  800c84:	51                   	push   %ecx
  800c85:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c8b:	83 c0 08             	add    $0x8,%eax
  800c8e:	50                   	push   %eax
  800c8f:	e8 9b 17 00 00       	call   80242f <sys_cputs>
  800c94:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c97:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800c9e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ca4:	c9                   	leave  
  800ca5:	c3                   	ret    

00800ca6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800ca6:	55                   	push   %ebp
  800ca7:	89 e5                	mov    %esp,%ebp
  800ca9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cac:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800cb3:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	83 ec 08             	sub    $0x8,%esp
  800cbf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc2:	50                   	push   %eax
  800cc3:	e8 6f ff ff ff       	call   800c37 <vcprintf>
  800cc8:	83 c4 10             	add    $0x10,%esp
  800ccb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd1:	c9                   	leave  
  800cd2:	c3                   	ret    

00800cd3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cd3:	55                   	push   %ebp
  800cd4:	89 e5                	mov    %esp,%ebp
  800cd6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd9:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	c1 e0 08             	shl    $0x8,%eax
  800ce6:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800ceb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cee:	83 c0 04             	add    $0x4,%eax
  800cf1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf7:	83 ec 08             	sub    $0x8,%esp
  800cfa:	ff 75 f4             	pushl  -0xc(%ebp)
  800cfd:	50                   	push   %eax
  800cfe:	e8 34 ff ff ff       	call   800c37 <vcprintf>
  800d03:	83 c4 10             	add    $0x10,%esp
  800d06:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d09:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800d10:	07 00 00 

	return cnt;
  800d13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d16:	c9                   	leave  
  800d17:	c3                   	ret    

00800d18 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d18:	55                   	push   %ebp
  800d19:	89 e5                	mov    %esp,%ebp
  800d1b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d1e:	e8 50 17 00 00       	call   802473 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d23:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d26:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	83 ec 08             	sub    $0x8,%esp
  800d2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d32:	50                   	push   %eax
  800d33:	e8 ff fe ff ff       	call   800c37 <vcprintf>
  800d38:	83 c4 10             	add    $0x10,%esp
  800d3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d3e:	e8 4a 17 00 00       	call   80248d <sys_unlock_cons>
	return cnt;
  800d43:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d46:	c9                   	leave  
  800d47:	c3                   	ret    

00800d48 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d48:	55                   	push   %ebp
  800d49:	89 e5                	mov    %esp,%ebp
  800d4b:	53                   	push   %ebx
  800d4c:	83 ec 14             	sub    $0x14,%esp
  800d4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d52:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d55:	8b 45 14             	mov    0x14(%ebp),%eax
  800d58:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d5b:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5e:	ba 00 00 00 00       	mov    $0x0,%edx
  800d63:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d66:	77 55                	ja     800dbd <printnum+0x75>
  800d68:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d6b:	72 05                	jb     800d72 <printnum+0x2a>
  800d6d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d70:	77 4b                	ja     800dbd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d72:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d75:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d78:	8b 45 18             	mov    0x18(%ebp),%eax
  800d7b:	ba 00 00 00 00       	mov    $0x0,%edx
  800d80:	52                   	push   %edx
  800d81:	50                   	push   %eax
  800d82:	ff 75 f4             	pushl  -0xc(%ebp)
  800d85:	ff 75 f0             	pushl  -0x10(%ebp)
  800d88:	e8 43 27 00 00       	call   8034d0 <__udivdi3>
  800d8d:	83 c4 10             	add    $0x10,%esp
  800d90:	83 ec 04             	sub    $0x4,%esp
  800d93:	ff 75 20             	pushl  0x20(%ebp)
  800d96:	53                   	push   %ebx
  800d97:	ff 75 18             	pushl  0x18(%ebp)
  800d9a:	52                   	push   %edx
  800d9b:	50                   	push   %eax
  800d9c:	ff 75 0c             	pushl  0xc(%ebp)
  800d9f:	ff 75 08             	pushl  0x8(%ebp)
  800da2:	e8 a1 ff ff ff       	call   800d48 <printnum>
  800da7:	83 c4 20             	add    $0x20,%esp
  800daa:	eb 1a                	jmp    800dc6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dac:	83 ec 08             	sub    $0x8,%esp
  800daf:	ff 75 0c             	pushl  0xc(%ebp)
  800db2:	ff 75 20             	pushl  0x20(%ebp)
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	ff d0                	call   *%eax
  800dba:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dbd:	ff 4d 1c             	decl   0x1c(%ebp)
  800dc0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dc4:	7f e6                	jg     800dac <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dc6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dc9:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dd4:	53                   	push   %ebx
  800dd5:	51                   	push   %ecx
  800dd6:	52                   	push   %edx
  800dd7:	50                   	push   %eax
  800dd8:	e8 03 28 00 00       	call   8035e0 <__umoddi3>
  800ddd:	83 c4 10             	add    $0x10,%esp
  800de0:	05 b4 3e 80 00       	add    $0x803eb4,%eax
  800de5:	8a 00                	mov    (%eax),%al
  800de7:	0f be c0             	movsbl %al,%eax
  800dea:	83 ec 08             	sub    $0x8,%esp
  800ded:	ff 75 0c             	pushl  0xc(%ebp)
  800df0:	50                   	push   %eax
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	ff d0                	call   *%eax
  800df6:	83 c4 10             	add    $0x10,%esp
}
  800df9:	90                   	nop
  800dfa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dfd:	c9                   	leave  
  800dfe:	c3                   	ret    

00800dff <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dff:	55                   	push   %ebp
  800e00:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e02:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e06:	7e 1c                	jle    800e24 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	8b 00                	mov    (%eax),%eax
  800e0d:	8d 50 08             	lea    0x8(%eax),%edx
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	89 10                	mov    %edx,(%eax)
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	8b 00                	mov    (%eax),%eax
  800e1a:	83 e8 08             	sub    $0x8,%eax
  800e1d:	8b 50 04             	mov    0x4(%eax),%edx
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	eb 40                	jmp    800e64 <getuint+0x65>
	else if (lflag)
  800e24:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e28:	74 1e                	je     800e48 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	8b 00                	mov    (%eax),%eax
  800e2f:	8d 50 04             	lea    0x4(%eax),%edx
  800e32:	8b 45 08             	mov    0x8(%ebp),%eax
  800e35:	89 10                	mov    %edx,(%eax)
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8b 00                	mov    (%eax),%eax
  800e3c:	83 e8 04             	sub    $0x4,%eax
  800e3f:	8b 00                	mov    (%eax),%eax
  800e41:	ba 00 00 00 00       	mov    $0x0,%edx
  800e46:	eb 1c                	jmp    800e64 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	8b 00                	mov    (%eax),%eax
  800e4d:	8d 50 04             	lea    0x4(%eax),%edx
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
  800e53:	89 10                	mov    %edx,(%eax)
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8b 00                	mov    (%eax),%eax
  800e5a:	83 e8 04             	sub    $0x4,%eax
  800e5d:	8b 00                	mov    (%eax),%eax
  800e5f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e64:	5d                   	pop    %ebp
  800e65:	c3                   	ret    

00800e66 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e66:	55                   	push   %ebp
  800e67:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e69:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e6d:	7e 1c                	jle    800e8b <getint+0x25>
		return va_arg(*ap, long long);
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8b 00                	mov    (%eax),%eax
  800e74:	8d 50 08             	lea    0x8(%eax),%edx
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	89 10                	mov    %edx,(%eax)
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	8b 00                	mov    (%eax),%eax
  800e81:	83 e8 08             	sub    $0x8,%eax
  800e84:	8b 50 04             	mov    0x4(%eax),%edx
  800e87:	8b 00                	mov    (%eax),%eax
  800e89:	eb 38                	jmp    800ec3 <getint+0x5d>
	else if (lflag)
  800e8b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8f:	74 1a                	je     800eab <getint+0x45>
		return va_arg(*ap, long);
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	8b 00                	mov    (%eax),%eax
  800e96:	8d 50 04             	lea    0x4(%eax),%edx
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9c:	89 10                	mov    %edx,(%eax)
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	8b 00                	mov    (%eax),%eax
  800ea3:	83 e8 04             	sub    $0x4,%eax
  800ea6:	8b 00                	mov    (%eax),%eax
  800ea8:	99                   	cltd   
  800ea9:	eb 18                	jmp    800ec3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8b 00                	mov    (%eax),%eax
  800eb0:	8d 50 04             	lea    0x4(%eax),%edx
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	89 10                	mov    %edx,(%eax)
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8b 00                	mov    (%eax),%eax
  800ebd:	83 e8 04             	sub    $0x4,%eax
  800ec0:	8b 00                	mov    (%eax),%eax
  800ec2:	99                   	cltd   
}
  800ec3:	5d                   	pop    %ebp
  800ec4:	c3                   	ret    

00800ec5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ec5:	55                   	push   %ebp
  800ec6:	89 e5                	mov    %esp,%ebp
  800ec8:	56                   	push   %esi
  800ec9:	53                   	push   %ebx
  800eca:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ecd:	eb 17                	jmp    800ee6 <vprintfmt+0x21>
			if (ch == '\0')
  800ecf:	85 db                	test   %ebx,%ebx
  800ed1:	0f 84 c1 03 00 00    	je     801298 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ed7:	83 ec 08             	sub    $0x8,%esp
  800eda:	ff 75 0c             	pushl  0xc(%ebp)
  800edd:	53                   	push   %ebx
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	ff d0                	call   *%eax
  800ee3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ee6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee9:	8d 50 01             	lea    0x1(%eax),%edx
  800eec:	89 55 10             	mov    %edx,0x10(%ebp)
  800eef:	8a 00                	mov    (%eax),%al
  800ef1:	0f b6 d8             	movzbl %al,%ebx
  800ef4:	83 fb 25             	cmp    $0x25,%ebx
  800ef7:	75 d6                	jne    800ecf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ef9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800efd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f04:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f0b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f12:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f19:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1c:	8d 50 01             	lea    0x1(%eax),%edx
  800f1f:	89 55 10             	mov    %edx,0x10(%ebp)
  800f22:	8a 00                	mov    (%eax),%al
  800f24:	0f b6 d8             	movzbl %al,%ebx
  800f27:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f2a:	83 f8 5b             	cmp    $0x5b,%eax
  800f2d:	0f 87 3d 03 00 00    	ja     801270 <vprintfmt+0x3ab>
  800f33:	8b 04 85 d8 3e 80 00 	mov    0x803ed8(,%eax,4),%eax
  800f3a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f3c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f40:	eb d7                	jmp    800f19 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f42:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f46:	eb d1                	jmp    800f19 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f48:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f52:	89 d0                	mov    %edx,%eax
  800f54:	c1 e0 02             	shl    $0x2,%eax
  800f57:	01 d0                	add    %edx,%eax
  800f59:	01 c0                	add    %eax,%eax
  800f5b:	01 d8                	add    %ebx,%eax
  800f5d:	83 e8 30             	sub    $0x30,%eax
  800f60:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f63:	8b 45 10             	mov    0x10(%ebp),%eax
  800f66:	8a 00                	mov    (%eax),%al
  800f68:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f6b:	83 fb 2f             	cmp    $0x2f,%ebx
  800f6e:	7e 3e                	jle    800fae <vprintfmt+0xe9>
  800f70:	83 fb 39             	cmp    $0x39,%ebx
  800f73:	7f 39                	jg     800fae <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f75:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f78:	eb d5                	jmp    800f4f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f7a:	8b 45 14             	mov    0x14(%ebp),%eax
  800f7d:	83 c0 04             	add    $0x4,%eax
  800f80:	89 45 14             	mov    %eax,0x14(%ebp)
  800f83:	8b 45 14             	mov    0x14(%ebp),%eax
  800f86:	83 e8 04             	sub    $0x4,%eax
  800f89:	8b 00                	mov    (%eax),%eax
  800f8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f8e:	eb 1f                	jmp    800faf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f90:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f94:	79 83                	jns    800f19 <vprintfmt+0x54>
				width = 0;
  800f96:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f9d:	e9 77 ff ff ff       	jmp    800f19 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fa2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fa9:	e9 6b ff ff ff       	jmp    800f19 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fae:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800faf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fb3:	0f 89 60 ff ff ff    	jns    800f19 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fb9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fbc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fbf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fc6:	e9 4e ff ff ff       	jmp    800f19 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fcb:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fce:	e9 46 ff ff ff       	jmp    800f19 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fd3:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd6:	83 c0 04             	add    $0x4,%eax
  800fd9:	89 45 14             	mov    %eax,0x14(%ebp)
  800fdc:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdf:	83 e8 04             	sub    $0x4,%eax
  800fe2:	8b 00                	mov    (%eax),%eax
  800fe4:	83 ec 08             	sub    $0x8,%esp
  800fe7:	ff 75 0c             	pushl  0xc(%ebp)
  800fea:	50                   	push   %eax
  800feb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fee:	ff d0                	call   *%eax
  800ff0:	83 c4 10             	add    $0x10,%esp
			break;
  800ff3:	e9 9b 02 00 00       	jmp    801293 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ff8:	8b 45 14             	mov    0x14(%ebp),%eax
  800ffb:	83 c0 04             	add    $0x4,%eax
  800ffe:	89 45 14             	mov    %eax,0x14(%ebp)
  801001:	8b 45 14             	mov    0x14(%ebp),%eax
  801004:	83 e8 04             	sub    $0x4,%eax
  801007:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801009:	85 db                	test   %ebx,%ebx
  80100b:	79 02                	jns    80100f <vprintfmt+0x14a>
				err = -err;
  80100d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80100f:	83 fb 64             	cmp    $0x64,%ebx
  801012:	7f 0b                	jg     80101f <vprintfmt+0x15a>
  801014:	8b 34 9d 20 3d 80 00 	mov    0x803d20(,%ebx,4),%esi
  80101b:	85 f6                	test   %esi,%esi
  80101d:	75 19                	jne    801038 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80101f:	53                   	push   %ebx
  801020:	68 c5 3e 80 00       	push   $0x803ec5
  801025:	ff 75 0c             	pushl  0xc(%ebp)
  801028:	ff 75 08             	pushl  0x8(%ebp)
  80102b:	e8 70 02 00 00       	call   8012a0 <printfmt>
  801030:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801033:	e9 5b 02 00 00       	jmp    801293 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801038:	56                   	push   %esi
  801039:	68 ce 3e 80 00       	push   $0x803ece
  80103e:	ff 75 0c             	pushl  0xc(%ebp)
  801041:	ff 75 08             	pushl  0x8(%ebp)
  801044:	e8 57 02 00 00       	call   8012a0 <printfmt>
  801049:	83 c4 10             	add    $0x10,%esp
			break;
  80104c:	e9 42 02 00 00       	jmp    801293 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801051:	8b 45 14             	mov    0x14(%ebp),%eax
  801054:	83 c0 04             	add    $0x4,%eax
  801057:	89 45 14             	mov    %eax,0x14(%ebp)
  80105a:	8b 45 14             	mov    0x14(%ebp),%eax
  80105d:	83 e8 04             	sub    $0x4,%eax
  801060:	8b 30                	mov    (%eax),%esi
  801062:	85 f6                	test   %esi,%esi
  801064:	75 05                	jne    80106b <vprintfmt+0x1a6>
				p = "(null)";
  801066:	be d1 3e 80 00       	mov    $0x803ed1,%esi
			if (width > 0 && padc != '-')
  80106b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106f:	7e 6d                	jle    8010de <vprintfmt+0x219>
  801071:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801075:	74 67                	je     8010de <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801077:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80107a:	83 ec 08             	sub    $0x8,%esp
  80107d:	50                   	push   %eax
  80107e:	56                   	push   %esi
  80107f:	e8 1e 03 00 00       	call   8013a2 <strnlen>
  801084:	83 c4 10             	add    $0x10,%esp
  801087:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80108a:	eb 16                	jmp    8010a2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80108c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801090:	83 ec 08             	sub    $0x8,%esp
  801093:	ff 75 0c             	pushl  0xc(%ebp)
  801096:	50                   	push   %eax
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	ff d0                	call   *%eax
  80109c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80109f:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010a6:	7f e4                	jg     80108c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010a8:	eb 34                	jmp    8010de <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010aa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010ae:	74 1c                	je     8010cc <vprintfmt+0x207>
  8010b0:	83 fb 1f             	cmp    $0x1f,%ebx
  8010b3:	7e 05                	jle    8010ba <vprintfmt+0x1f5>
  8010b5:	83 fb 7e             	cmp    $0x7e,%ebx
  8010b8:	7e 12                	jle    8010cc <vprintfmt+0x207>
					putch('?', putdat);
  8010ba:	83 ec 08             	sub    $0x8,%esp
  8010bd:	ff 75 0c             	pushl  0xc(%ebp)
  8010c0:	6a 3f                	push   $0x3f
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	ff d0                	call   *%eax
  8010c7:	83 c4 10             	add    $0x10,%esp
  8010ca:	eb 0f                	jmp    8010db <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010cc:	83 ec 08             	sub    $0x8,%esp
  8010cf:	ff 75 0c             	pushl  0xc(%ebp)
  8010d2:	53                   	push   %ebx
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d6:	ff d0                	call   *%eax
  8010d8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010db:	ff 4d e4             	decl   -0x1c(%ebp)
  8010de:	89 f0                	mov    %esi,%eax
  8010e0:	8d 70 01             	lea    0x1(%eax),%esi
  8010e3:	8a 00                	mov    (%eax),%al
  8010e5:	0f be d8             	movsbl %al,%ebx
  8010e8:	85 db                	test   %ebx,%ebx
  8010ea:	74 24                	je     801110 <vprintfmt+0x24b>
  8010ec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010f0:	78 b8                	js     8010aa <vprintfmt+0x1e5>
  8010f2:	ff 4d e0             	decl   -0x20(%ebp)
  8010f5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010f9:	79 af                	jns    8010aa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010fb:	eb 13                	jmp    801110 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010fd:	83 ec 08             	sub    $0x8,%esp
  801100:	ff 75 0c             	pushl  0xc(%ebp)
  801103:	6a 20                	push   $0x20
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	ff d0                	call   *%eax
  80110a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110d:	ff 4d e4             	decl   -0x1c(%ebp)
  801110:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801114:	7f e7                	jg     8010fd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801116:	e9 78 01 00 00       	jmp    801293 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80111b:	83 ec 08             	sub    $0x8,%esp
  80111e:	ff 75 e8             	pushl  -0x18(%ebp)
  801121:	8d 45 14             	lea    0x14(%ebp),%eax
  801124:	50                   	push   %eax
  801125:	e8 3c fd ff ff       	call   800e66 <getint>
  80112a:	83 c4 10             	add    $0x10,%esp
  80112d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801130:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801133:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801136:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801139:	85 d2                	test   %edx,%edx
  80113b:	79 23                	jns    801160 <vprintfmt+0x29b>
				putch('-', putdat);
  80113d:	83 ec 08             	sub    $0x8,%esp
  801140:	ff 75 0c             	pushl  0xc(%ebp)
  801143:	6a 2d                	push   $0x2d
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
  801148:	ff d0                	call   *%eax
  80114a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80114d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801150:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801153:	f7 d8                	neg    %eax
  801155:	83 d2 00             	adc    $0x0,%edx
  801158:	f7 da                	neg    %edx
  80115a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80115d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801160:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801167:	e9 bc 00 00 00       	jmp    801228 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80116c:	83 ec 08             	sub    $0x8,%esp
  80116f:	ff 75 e8             	pushl  -0x18(%ebp)
  801172:	8d 45 14             	lea    0x14(%ebp),%eax
  801175:	50                   	push   %eax
  801176:	e8 84 fc ff ff       	call   800dff <getuint>
  80117b:	83 c4 10             	add    $0x10,%esp
  80117e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801181:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801184:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80118b:	e9 98 00 00 00       	jmp    801228 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801190:	83 ec 08             	sub    $0x8,%esp
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	6a 58                	push   $0x58
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	ff d0                	call   *%eax
  80119d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011a0:	83 ec 08             	sub    $0x8,%esp
  8011a3:	ff 75 0c             	pushl  0xc(%ebp)
  8011a6:	6a 58                	push   $0x58
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	ff d0                	call   *%eax
  8011ad:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011b0:	83 ec 08             	sub    $0x8,%esp
  8011b3:	ff 75 0c             	pushl  0xc(%ebp)
  8011b6:	6a 58                	push   $0x58
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	ff d0                	call   *%eax
  8011bd:	83 c4 10             	add    $0x10,%esp
			break;
  8011c0:	e9 ce 00 00 00       	jmp    801293 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011c5:	83 ec 08             	sub    $0x8,%esp
  8011c8:	ff 75 0c             	pushl  0xc(%ebp)
  8011cb:	6a 30                	push   $0x30
  8011cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d0:	ff d0                	call   *%eax
  8011d2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011d5:	83 ec 08             	sub    $0x8,%esp
  8011d8:	ff 75 0c             	pushl  0xc(%ebp)
  8011db:	6a 78                	push   $0x78
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	ff d0                	call   *%eax
  8011e2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e8:	83 c0 04             	add    $0x4,%eax
  8011eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8011ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f1:	83 e8 04             	sub    $0x4,%eax
  8011f4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801200:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801207:	eb 1f                	jmp    801228 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801209:	83 ec 08             	sub    $0x8,%esp
  80120c:	ff 75 e8             	pushl  -0x18(%ebp)
  80120f:	8d 45 14             	lea    0x14(%ebp),%eax
  801212:	50                   	push   %eax
  801213:	e8 e7 fb ff ff       	call   800dff <getuint>
  801218:	83 c4 10             	add    $0x10,%esp
  80121b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80121e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801221:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801228:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80122c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80122f:	83 ec 04             	sub    $0x4,%esp
  801232:	52                   	push   %edx
  801233:	ff 75 e4             	pushl  -0x1c(%ebp)
  801236:	50                   	push   %eax
  801237:	ff 75 f4             	pushl  -0xc(%ebp)
  80123a:	ff 75 f0             	pushl  -0x10(%ebp)
  80123d:	ff 75 0c             	pushl  0xc(%ebp)
  801240:	ff 75 08             	pushl  0x8(%ebp)
  801243:	e8 00 fb ff ff       	call   800d48 <printnum>
  801248:	83 c4 20             	add    $0x20,%esp
			break;
  80124b:	eb 46                	jmp    801293 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80124d:	83 ec 08             	sub    $0x8,%esp
  801250:	ff 75 0c             	pushl  0xc(%ebp)
  801253:	53                   	push   %ebx
  801254:	8b 45 08             	mov    0x8(%ebp),%eax
  801257:	ff d0                	call   *%eax
  801259:	83 c4 10             	add    $0x10,%esp
			break;
  80125c:	eb 35                	jmp    801293 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80125e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801265:	eb 2c                	jmp    801293 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801267:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80126e:	eb 23                	jmp    801293 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801270:	83 ec 08             	sub    $0x8,%esp
  801273:	ff 75 0c             	pushl  0xc(%ebp)
  801276:	6a 25                	push   $0x25
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	ff d0                	call   *%eax
  80127d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801280:	ff 4d 10             	decl   0x10(%ebp)
  801283:	eb 03                	jmp    801288 <vprintfmt+0x3c3>
  801285:	ff 4d 10             	decl   0x10(%ebp)
  801288:	8b 45 10             	mov    0x10(%ebp),%eax
  80128b:	48                   	dec    %eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	3c 25                	cmp    $0x25,%al
  801290:	75 f3                	jne    801285 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801292:	90                   	nop
		}
	}
  801293:	e9 35 fc ff ff       	jmp    800ecd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801298:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801299:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80129c:	5b                   	pop    %ebx
  80129d:	5e                   	pop    %esi
  80129e:	5d                   	pop    %ebp
  80129f:	c3                   	ret    

008012a0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012a0:	55                   	push   %ebp
  8012a1:	89 e5                	mov    %esp,%ebp
  8012a3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012a6:	8d 45 10             	lea    0x10(%ebp),%eax
  8012a9:	83 c0 04             	add    $0x4,%eax
  8012ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012af:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b2:	ff 75 f4             	pushl  -0xc(%ebp)
  8012b5:	50                   	push   %eax
  8012b6:	ff 75 0c             	pushl  0xc(%ebp)
  8012b9:	ff 75 08             	pushl  0x8(%ebp)
  8012bc:	e8 04 fc ff ff       	call   800ec5 <vprintfmt>
  8012c1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012c4:	90                   	nop
  8012c5:	c9                   	leave  
  8012c6:	c3                   	ret    

008012c7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012c7:	55                   	push   %ebp
  8012c8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cd:	8b 40 08             	mov    0x8(%eax),%eax
  8012d0:	8d 50 01             	lea    0x1(%eax),%edx
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dc:	8b 10                	mov    (%eax),%edx
  8012de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e1:	8b 40 04             	mov    0x4(%eax),%eax
  8012e4:	39 c2                	cmp    %eax,%edx
  8012e6:	73 12                	jae    8012fa <sprintputch+0x33>
		*b->buf++ = ch;
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	8b 00                	mov    (%eax),%eax
  8012ed:	8d 48 01             	lea    0x1(%eax),%ecx
  8012f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012f3:	89 0a                	mov    %ecx,(%edx)
  8012f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f8:	88 10                	mov    %dl,(%eax)
}
  8012fa:	90                   	nop
  8012fb:	5d                   	pop    %ebp
  8012fc:	c3                   	ret    

008012fd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012fd:	55                   	push   %ebp
  8012fe:	89 e5                	mov    %esp,%ebp
  801300:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	01 d0                	add    %edx,%eax
  801314:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801317:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80131e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801322:	74 06                	je     80132a <vsnprintf+0x2d>
  801324:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801328:	7f 07                	jg     801331 <vsnprintf+0x34>
		return -E_INVAL;
  80132a:	b8 03 00 00 00       	mov    $0x3,%eax
  80132f:	eb 20                	jmp    801351 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801331:	ff 75 14             	pushl  0x14(%ebp)
  801334:	ff 75 10             	pushl  0x10(%ebp)
  801337:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80133a:	50                   	push   %eax
  80133b:	68 c7 12 80 00       	push   $0x8012c7
  801340:	e8 80 fb ff ff       	call   800ec5 <vprintfmt>
  801345:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801348:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80134b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80134e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801351:	c9                   	leave  
  801352:	c3                   	ret    

00801353 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801353:	55                   	push   %ebp
  801354:	89 e5                	mov    %esp,%ebp
  801356:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801359:	8d 45 10             	lea    0x10(%ebp),%eax
  80135c:	83 c0 04             	add    $0x4,%eax
  80135f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801362:	8b 45 10             	mov    0x10(%ebp),%eax
  801365:	ff 75 f4             	pushl  -0xc(%ebp)
  801368:	50                   	push   %eax
  801369:	ff 75 0c             	pushl  0xc(%ebp)
  80136c:	ff 75 08             	pushl  0x8(%ebp)
  80136f:	e8 89 ff ff ff       	call   8012fd <vsnprintf>
  801374:	83 c4 10             	add    $0x10,%esp
  801377:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80137a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80137d:	c9                   	leave  
  80137e:	c3                   	ret    

0080137f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80137f:	55                   	push   %ebp
  801380:	89 e5                	mov    %esp,%ebp
  801382:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801385:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138c:	eb 06                	jmp    801394 <strlen+0x15>
		n++;
  80138e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801391:	ff 45 08             	incl   0x8(%ebp)
  801394:	8b 45 08             	mov    0x8(%ebp),%eax
  801397:	8a 00                	mov    (%eax),%al
  801399:	84 c0                	test   %al,%al
  80139b:	75 f1                	jne    80138e <strlen+0xf>
		n++;
	return n;
  80139d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013a0:	c9                   	leave  
  8013a1:	c3                   	ret    

008013a2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013a2:	55                   	push   %ebp
  8013a3:	89 e5                	mov    %esp,%ebp
  8013a5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013a8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013af:	eb 09                	jmp    8013ba <strnlen+0x18>
		n++;
  8013b1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b4:	ff 45 08             	incl   0x8(%ebp)
  8013b7:	ff 4d 0c             	decl   0xc(%ebp)
  8013ba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013be:	74 09                	je     8013c9 <strnlen+0x27>
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	8a 00                	mov    (%eax),%al
  8013c5:	84 c0                	test   %al,%al
  8013c7:	75 e8                	jne    8013b1 <strnlen+0xf>
		n++;
	return n;
  8013c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013cc:	c9                   	leave  
  8013cd:	c3                   	ret    

008013ce <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013ce:	55                   	push   %ebp
  8013cf:	89 e5                	mov    %esp,%ebp
  8013d1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013da:	90                   	nop
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
  8013de:	8d 50 01             	lea    0x1(%eax),%edx
  8013e1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ea:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013ed:	8a 12                	mov    (%edx),%dl
  8013ef:	88 10                	mov    %dl,(%eax)
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	84 c0                	test   %al,%al
  8013f5:	75 e4                	jne    8013db <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013fa:	c9                   	leave  
  8013fb:	c3                   	ret    

008013fc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013fc:	55                   	push   %ebp
  8013fd:	89 e5                	mov    %esp,%ebp
  8013ff:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801402:	8b 45 08             	mov    0x8(%ebp),%eax
  801405:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801408:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80140f:	eb 1f                	jmp    801430 <strncpy+0x34>
		*dst++ = *src;
  801411:	8b 45 08             	mov    0x8(%ebp),%eax
  801414:	8d 50 01             	lea    0x1(%eax),%edx
  801417:	89 55 08             	mov    %edx,0x8(%ebp)
  80141a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141d:	8a 12                	mov    (%edx),%dl
  80141f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801421:	8b 45 0c             	mov    0xc(%ebp),%eax
  801424:	8a 00                	mov    (%eax),%al
  801426:	84 c0                	test   %al,%al
  801428:	74 03                	je     80142d <strncpy+0x31>
			src++;
  80142a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80142d:	ff 45 fc             	incl   -0x4(%ebp)
  801430:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801433:	3b 45 10             	cmp    0x10(%ebp),%eax
  801436:	72 d9                	jb     801411 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801438:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143b:	c9                   	leave  
  80143c:	c3                   	ret    

0080143d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80143d:	55                   	push   %ebp
  80143e:	89 e5                	mov    %esp,%ebp
  801440:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801449:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144d:	74 30                	je     80147f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80144f:	eb 16                	jmp    801467 <strlcpy+0x2a>
			*dst++ = *src++;
  801451:	8b 45 08             	mov    0x8(%ebp),%eax
  801454:	8d 50 01             	lea    0x1(%eax),%edx
  801457:	89 55 08             	mov    %edx,0x8(%ebp)
  80145a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80145d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801460:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801463:	8a 12                	mov    (%edx),%dl
  801465:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801467:	ff 4d 10             	decl   0x10(%ebp)
  80146a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80146e:	74 09                	je     801479 <strlcpy+0x3c>
  801470:	8b 45 0c             	mov    0xc(%ebp),%eax
  801473:	8a 00                	mov    (%eax),%al
  801475:	84 c0                	test   %al,%al
  801477:	75 d8                	jne    801451 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80147f:	8b 55 08             	mov    0x8(%ebp),%edx
  801482:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801485:	29 c2                	sub    %eax,%edx
  801487:	89 d0                	mov    %edx,%eax
}
  801489:	c9                   	leave  
  80148a:	c3                   	ret    

0080148b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80148b:	55                   	push   %ebp
  80148c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80148e:	eb 06                	jmp    801496 <strcmp+0xb>
		p++, q++;
  801490:	ff 45 08             	incl   0x8(%ebp)
  801493:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	8a 00                	mov    (%eax),%al
  80149b:	84 c0                	test   %al,%al
  80149d:	74 0e                	je     8014ad <strcmp+0x22>
  80149f:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a2:	8a 10                	mov    (%eax),%dl
  8014a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a7:	8a 00                	mov    (%eax),%al
  8014a9:	38 c2                	cmp    %al,%dl
  8014ab:	74 e3                	je     801490 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	0f b6 d0             	movzbl %al,%edx
  8014b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	0f b6 c0             	movzbl %al,%eax
  8014bd:	29 c2                	sub    %eax,%edx
  8014bf:	89 d0                	mov    %edx,%eax
}
  8014c1:	5d                   	pop    %ebp
  8014c2:	c3                   	ret    

008014c3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014c3:	55                   	push   %ebp
  8014c4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014c6:	eb 09                	jmp    8014d1 <strncmp+0xe>
		n--, p++, q++;
  8014c8:	ff 4d 10             	decl   0x10(%ebp)
  8014cb:	ff 45 08             	incl   0x8(%ebp)
  8014ce:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d5:	74 17                	je     8014ee <strncmp+0x2b>
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	8a 00                	mov    (%eax),%al
  8014dc:	84 c0                	test   %al,%al
  8014de:	74 0e                	je     8014ee <strncmp+0x2b>
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	8a 10                	mov    (%eax),%dl
  8014e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	38 c2                	cmp    %al,%dl
  8014ec:	74 da                	je     8014c8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014ee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014f2:	75 07                	jne    8014fb <strncmp+0x38>
		return 0;
  8014f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8014f9:	eb 14                	jmp    80150f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fe:	8a 00                	mov    (%eax),%al
  801500:	0f b6 d0             	movzbl %al,%edx
  801503:	8b 45 0c             	mov    0xc(%ebp),%eax
  801506:	8a 00                	mov    (%eax),%al
  801508:	0f b6 c0             	movzbl %al,%eax
  80150b:	29 c2                	sub    %eax,%edx
  80150d:	89 d0                	mov    %edx,%eax
}
  80150f:	5d                   	pop    %ebp
  801510:	c3                   	ret    

00801511 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801511:	55                   	push   %ebp
  801512:	89 e5                	mov    %esp,%ebp
  801514:	83 ec 04             	sub    $0x4,%esp
  801517:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80151d:	eb 12                	jmp    801531 <strchr+0x20>
		if (*s == c)
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
  801522:	8a 00                	mov    (%eax),%al
  801524:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801527:	75 05                	jne    80152e <strchr+0x1d>
			return (char *) s;
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	eb 11                	jmp    80153f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80152e:	ff 45 08             	incl   0x8(%ebp)
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	84 c0                	test   %al,%al
  801538:	75 e5                	jne    80151f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80153a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80153f:	c9                   	leave  
  801540:	c3                   	ret    

00801541 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801541:	55                   	push   %ebp
  801542:	89 e5                	mov    %esp,%ebp
  801544:	83 ec 04             	sub    $0x4,%esp
  801547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80154d:	eb 0d                	jmp    80155c <strfind+0x1b>
		if (*s == c)
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	8a 00                	mov    (%eax),%al
  801554:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801557:	74 0e                	je     801567 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801559:	ff 45 08             	incl   0x8(%ebp)
  80155c:	8b 45 08             	mov    0x8(%ebp),%eax
  80155f:	8a 00                	mov    (%eax),%al
  801561:	84 c0                	test   %al,%al
  801563:	75 ea                	jne    80154f <strfind+0xe>
  801565:	eb 01                	jmp    801568 <strfind+0x27>
		if (*s == c)
			break;
  801567:	90                   	nop
	return (char *) s;
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80156b:	c9                   	leave  
  80156c:	c3                   	ret    

0080156d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80156d:	55                   	push   %ebp
  80156e:	89 e5                	mov    %esp,%ebp
  801570:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801573:	8b 45 08             	mov    0x8(%ebp),%eax
  801576:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801579:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80157d:	76 63                	jbe    8015e2 <memset+0x75>
		uint64 data_block = c;
  80157f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801582:	99                   	cltd   
  801583:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801586:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801589:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80158c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801593:	c1 e0 08             	shl    $0x8,%eax
  801596:	09 45 f0             	or     %eax,-0x10(%ebp)
  801599:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80159c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015a6:	c1 e0 10             	shl    $0x10,%eax
  8015a9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ac:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b5:	89 c2                	mov    %eax,%edx
  8015b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8015bc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015bf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015c2:	eb 18                	jmp    8015dc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015c4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c7:	8d 41 08             	lea    0x8(%ecx),%eax
  8015ca:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015d3:	89 01                	mov    %eax,(%ecx)
  8015d5:	89 51 04             	mov    %edx,0x4(%ecx)
  8015d8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015dc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015e0:	77 e2                	ja     8015c4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015e2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015e6:	74 23                	je     80160b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015ee:	eb 0e                	jmp    8015fe <memset+0x91>
			*p8++ = (uint8)c;
  8015f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015f3:	8d 50 01             	lea    0x1(%eax),%edx
  8015f6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015fc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801601:	8d 50 ff             	lea    -0x1(%eax),%edx
  801604:	89 55 10             	mov    %edx,0x10(%ebp)
  801607:	85 c0                	test   %eax,%eax
  801609:	75 e5                	jne    8015f0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80160b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
  801613:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801616:	8b 45 0c             	mov    0xc(%ebp),%eax
  801619:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80161c:	8b 45 08             	mov    0x8(%ebp),%eax
  80161f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801622:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801626:	76 24                	jbe    80164c <memcpy+0x3c>
		while(n >= 8){
  801628:	eb 1c                	jmp    801646 <memcpy+0x36>
			*d64 = *s64;
  80162a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162d:	8b 50 04             	mov    0x4(%eax),%edx
  801630:	8b 00                	mov    (%eax),%eax
  801632:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801635:	89 01                	mov    %eax,(%ecx)
  801637:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80163a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80163e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801642:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801646:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80164a:	77 de                	ja     80162a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80164c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801650:	74 31                	je     801683 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801652:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801655:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801658:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80165b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80165e:	eb 16                	jmp    801676 <memcpy+0x66>
			*d8++ = *s8++;
  801660:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801663:	8d 50 01             	lea    0x1(%eax),%edx
  801666:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801669:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80166c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80166f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801672:	8a 12                	mov    (%edx),%dl
  801674:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801676:	8b 45 10             	mov    0x10(%ebp),%eax
  801679:	8d 50 ff             	lea    -0x1(%eax),%edx
  80167c:	89 55 10             	mov    %edx,0x10(%ebp)
  80167f:	85 c0                	test   %eax,%eax
  801681:	75 dd                	jne    801660 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801683:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
  80168b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80168e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801691:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801694:	8b 45 08             	mov    0x8(%ebp),%eax
  801697:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80169a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016a0:	73 50                	jae    8016f2 <memmove+0x6a>
  8016a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a8:	01 d0                	add    %edx,%eax
  8016aa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ad:	76 43                	jbe    8016f2 <memmove+0x6a>
		s += n;
  8016af:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016bb:	eb 10                	jmp    8016cd <memmove+0x45>
			*--d = *--s;
  8016bd:	ff 4d f8             	decl   -0x8(%ebp)
  8016c0:	ff 4d fc             	decl   -0x4(%ebp)
  8016c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c6:	8a 10                	mov    (%eax),%dl
  8016c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016cb:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d6:	85 c0                	test   %eax,%eax
  8016d8:	75 e3                	jne    8016bd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016da:	eb 23                	jmp    8016ff <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016df:	8d 50 01             	lea    0x1(%eax),%edx
  8016e2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016e5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016eb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016ee:	8a 12                	mov    (%edx),%dl
  8016f0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8016fb:	85 c0                	test   %eax,%eax
  8016fd:	75 dd                	jne    8016dc <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801702:	c9                   	leave  
  801703:	c3                   	ret    

00801704 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801704:	55                   	push   %ebp
  801705:	89 e5                	mov    %esp,%ebp
  801707:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801710:	8b 45 0c             	mov    0xc(%ebp),%eax
  801713:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801716:	eb 2a                	jmp    801742 <memcmp+0x3e>
		if (*s1 != *s2)
  801718:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171b:	8a 10                	mov    (%eax),%dl
  80171d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801720:	8a 00                	mov    (%eax),%al
  801722:	38 c2                	cmp    %al,%dl
  801724:	74 16                	je     80173c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801726:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801729:	8a 00                	mov    (%eax),%al
  80172b:	0f b6 d0             	movzbl %al,%edx
  80172e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801731:	8a 00                	mov    (%eax),%al
  801733:	0f b6 c0             	movzbl %al,%eax
  801736:	29 c2                	sub    %eax,%edx
  801738:	89 d0                	mov    %edx,%eax
  80173a:	eb 18                	jmp    801754 <memcmp+0x50>
		s1++, s2++;
  80173c:	ff 45 fc             	incl   -0x4(%ebp)
  80173f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801742:	8b 45 10             	mov    0x10(%ebp),%eax
  801745:	8d 50 ff             	lea    -0x1(%eax),%edx
  801748:	89 55 10             	mov    %edx,0x10(%ebp)
  80174b:	85 c0                	test   %eax,%eax
  80174d:	75 c9                	jne    801718 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80174f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801754:	c9                   	leave  
  801755:	c3                   	ret    

00801756 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801756:	55                   	push   %ebp
  801757:	89 e5                	mov    %esp,%ebp
  801759:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80175c:	8b 55 08             	mov    0x8(%ebp),%edx
  80175f:	8b 45 10             	mov    0x10(%ebp),%eax
  801762:	01 d0                	add    %edx,%eax
  801764:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801767:	eb 15                	jmp    80177e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	8a 00                	mov    (%eax),%al
  80176e:	0f b6 d0             	movzbl %al,%edx
  801771:	8b 45 0c             	mov    0xc(%ebp),%eax
  801774:	0f b6 c0             	movzbl %al,%eax
  801777:	39 c2                	cmp    %eax,%edx
  801779:	74 0d                	je     801788 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80177b:	ff 45 08             	incl   0x8(%ebp)
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801784:	72 e3                	jb     801769 <memfind+0x13>
  801786:	eb 01                	jmp    801789 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801788:	90                   	nop
	return (void *) s;
  801789:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80178c:	c9                   	leave  
  80178d:	c3                   	ret    

0080178e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80178e:	55                   	push   %ebp
  80178f:	89 e5                	mov    %esp,%ebp
  801791:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801794:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80179b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a2:	eb 03                	jmp    8017a7 <strtol+0x19>
		s++;
  8017a4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017aa:	8a 00                	mov    (%eax),%al
  8017ac:	3c 20                	cmp    $0x20,%al
  8017ae:	74 f4                	je     8017a4 <strtol+0x16>
  8017b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b3:	8a 00                	mov    (%eax),%al
  8017b5:	3c 09                	cmp    $0x9,%al
  8017b7:	74 eb                	je     8017a4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bc:	8a 00                	mov    (%eax),%al
  8017be:	3c 2b                	cmp    $0x2b,%al
  8017c0:	75 05                	jne    8017c7 <strtol+0x39>
		s++;
  8017c2:	ff 45 08             	incl   0x8(%ebp)
  8017c5:	eb 13                	jmp    8017da <strtol+0x4c>
	else if (*s == '-')
  8017c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ca:	8a 00                	mov    (%eax),%al
  8017cc:	3c 2d                	cmp    $0x2d,%al
  8017ce:	75 0a                	jne    8017da <strtol+0x4c>
		s++, neg = 1;
  8017d0:	ff 45 08             	incl   0x8(%ebp)
  8017d3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017de:	74 06                	je     8017e6 <strtol+0x58>
  8017e0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017e4:	75 20                	jne    801806 <strtol+0x78>
  8017e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e9:	8a 00                	mov    (%eax),%al
  8017eb:	3c 30                	cmp    $0x30,%al
  8017ed:	75 17                	jne    801806 <strtol+0x78>
  8017ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f2:	40                   	inc    %eax
  8017f3:	8a 00                	mov    (%eax),%al
  8017f5:	3c 78                	cmp    $0x78,%al
  8017f7:	75 0d                	jne    801806 <strtol+0x78>
		s += 2, base = 16;
  8017f9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017fd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801804:	eb 28                	jmp    80182e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801806:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80180a:	75 15                	jne    801821 <strtol+0x93>
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3c 30                	cmp    $0x30,%al
  801813:	75 0c                	jne    801821 <strtol+0x93>
		s++, base = 8;
  801815:	ff 45 08             	incl   0x8(%ebp)
  801818:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80181f:	eb 0d                	jmp    80182e <strtol+0xa0>
	else if (base == 0)
  801821:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801825:	75 07                	jne    80182e <strtol+0xa0>
		base = 10;
  801827:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	8a 00                	mov    (%eax),%al
  801833:	3c 2f                	cmp    $0x2f,%al
  801835:	7e 19                	jle    801850 <strtol+0xc2>
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	8a 00                	mov    (%eax),%al
  80183c:	3c 39                	cmp    $0x39,%al
  80183e:	7f 10                	jg     801850 <strtol+0xc2>
			dig = *s - '0';
  801840:	8b 45 08             	mov    0x8(%ebp),%eax
  801843:	8a 00                	mov    (%eax),%al
  801845:	0f be c0             	movsbl %al,%eax
  801848:	83 e8 30             	sub    $0x30,%eax
  80184b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184e:	eb 42                	jmp    801892 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801850:	8b 45 08             	mov    0x8(%ebp),%eax
  801853:	8a 00                	mov    (%eax),%al
  801855:	3c 60                	cmp    $0x60,%al
  801857:	7e 19                	jle    801872 <strtol+0xe4>
  801859:	8b 45 08             	mov    0x8(%ebp),%eax
  80185c:	8a 00                	mov    (%eax),%al
  80185e:	3c 7a                	cmp    $0x7a,%al
  801860:	7f 10                	jg     801872 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801862:	8b 45 08             	mov    0x8(%ebp),%eax
  801865:	8a 00                	mov    (%eax),%al
  801867:	0f be c0             	movsbl %al,%eax
  80186a:	83 e8 57             	sub    $0x57,%eax
  80186d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801870:	eb 20                	jmp    801892 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801872:	8b 45 08             	mov    0x8(%ebp),%eax
  801875:	8a 00                	mov    (%eax),%al
  801877:	3c 40                	cmp    $0x40,%al
  801879:	7e 39                	jle    8018b4 <strtol+0x126>
  80187b:	8b 45 08             	mov    0x8(%ebp),%eax
  80187e:	8a 00                	mov    (%eax),%al
  801880:	3c 5a                	cmp    $0x5a,%al
  801882:	7f 30                	jg     8018b4 <strtol+0x126>
			dig = *s - 'A' + 10;
  801884:	8b 45 08             	mov    0x8(%ebp),%eax
  801887:	8a 00                	mov    (%eax),%al
  801889:	0f be c0             	movsbl %al,%eax
  80188c:	83 e8 37             	sub    $0x37,%eax
  80188f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801892:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801895:	3b 45 10             	cmp    0x10(%ebp),%eax
  801898:	7d 19                	jge    8018b3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80189a:	ff 45 08             	incl   0x8(%ebp)
  80189d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018a4:	89 c2                	mov    %eax,%edx
  8018a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a9:	01 d0                	add    %edx,%eax
  8018ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018ae:	e9 7b ff ff ff       	jmp    80182e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018b3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018b4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018b8:	74 08                	je     8018c2 <strtol+0x134>
		*endptr = (char *) s;
  8018ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8018c0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018c2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018c6:	74 07                	je     8018cf <strtol+0x141>
  8018c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cb:	f7 d8                	neg    %eax
  8018cd:	eb 03                	jmp    8018d2 <strtol+0x144>
  8018cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018d2:	c9                   	leave  
  8018d3:	c3                   	ret    

008018d4 <ltostr>:

void
ltostr(long value, char *str)
{
  8018d4:	55                   	push   %ebp
  8018d5:	89 e5                	mov    %esp,%ebp
  8018d7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018e8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018ec:	79 13                	jns    801901 <ltostr+0x2d>
	{
		neg = 1;
  8018ee:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018fb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018fe:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801901:	8b 45 08             	mov    0x8(%ebp),%eax
  801904:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801909:	99                   	cltd   
  80190a:	f7 f9                	idiv   %ecx
  80190c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80190f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801912:	8d 50 01             	lea    0x1(%eax),%edx
  801915:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801918:	89 c2                	mov    %eax,%edx
  80191a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191d:	01 d0                	add    %edx,%eax
  80191f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801922:	83 c2 30             	add    $0x30,%edx
  801925:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801927:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80192a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80192f:	f7 e9                	imul   %ecx
  801931:	c1 fa 02             	sar    $0x2,%edx
  801934:	89 c8                	mov    %ecx,%eax
  801936:	c1 f8 1f             	sar    $0x1f,%eax
  801939:	29 c2                	sub    %eax,%edx
  80193b:	89 d0                	mov    %edx,%eax
  80193d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801940:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801944:	75 bb                	jne    801901 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801946:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80194d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801950:	48                   	dec    %eax
  801951:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801954:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801958:	74 3d                	je     801997 <ltostr+0xc3>
		start = 1 ;
  80195a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801961:	eb 34                	jmp    801997 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801963:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	01 d0                	add    %edx,%eax
  80196b:	8a 00                	mov    (%eax),%al
  80196d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801970:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801973:	8b 45 0c             	mov    0xc(%ebp),%eax
  801976:	01 c2                	add    %eax,%edx
  801978:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80197b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197e:	01 c8                	add    %ecx,%eax
  801980:	8a 00                	mov    (%eax),%al
  801982:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801984:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801987:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198a:	01 c2                	add    %eax,%edx
  80198c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80198f:	88 02                	mov    %al,(%edx)
		start++ ;
  801991:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801994:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801997:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80199a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80199d:	7c c4                	jl     801963 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80199f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a5:	01 d0                	add    %edx,%eax
  8019a7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019aa:	90                   	nop
  8019ab:	c9                   	leave  
  8019ac:	c3                   	ret    

008019ad <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019ad:	55                   	push   %ebp
  8019ae:	89 e5                	mov    %esp,%ebp
  8019b0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019b3:	ff 75 08             	pushl  0x8(%ebp)
  8019b6:	e8 c4 f9 ff ff       	call   80137f <strlen>
  8019bb:	83 c4 04             	add    $0x4,%esp
  8019be:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019c1:	ff 75 0c             	pushl  0xc(%ebp)
  8019c4:	e8 b6 f9 ff ff       	call   80137f <strlen>
  8019c9:	83 c4 04             	add    $0x4,%esp
  8019cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019dd:	eb 17                	jmp    8019f6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019df:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019e5:	01 c2                	add    %eax,%edx
  8019e7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	01 c8                	add    %ecx,%eax
  8019ef:	8a 00                	mov    (%eax),%al
  8019f1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019f3:	ff 45 fc             	incl   -0x4(%ebp)
  8019f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019fc:	7c e1                	jl     8019df <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019fe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a05:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a0c:	eb 1f                	jmp    801a2d <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a11:	8d 50 01             	lea    0x1(%eax),%edx
  801a14:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a17:	89 c2                	mov    %eax,%edx
  801a19:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1c:	01 c2                	add    %eax,%edx
  801a1e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a21:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a24:	01 c8                	add    %ecx,%eax
  801a26:	8a 00                	mov    (%eax),%al
  801a28:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a2a:	ff 45 f8             	incl   -0x8(%ebp)
  801a2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a30:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a33:	7c d9                	jl     801a0e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a35:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a38:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3b:	01 d0                	add    %edx,%eax
  801a3d:	c6 00 00             	movb   $0x0,(%eax)
}
  801a40:	90                   	nop
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a46:	8b 45 14             	mov    0x14(%ebp),%eax
  801a49:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a4f:	8b 45 14             	mov    0x14(%ebp),%eax
  801a52:	8b 00                	mov    (%eax),%eax
  801a54:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a5b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a5e:	01 d0                	add    %edx,%eax
  801a60:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a66:	eb 0c                	jmp    801a74 <strsplit+0x31>
			*string++ = 0;
  801a68:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6b:	8d 50 01             	lea    0x1(%eax),%edx
  801a6e:	89 55 08             	mov    %edx,0x8(%ebp)
  801a71:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a74:	8b 45 08             	mov    0x8(%ebp),%eax
  801a77:	8a 00                	mov    (%eax),%al
  801a79:	84 c0                	test   %al,%al
  801a7b:	74 18                	je     801a95 <strsplit+0x52>
  801a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a80:	8a 00                	mov    (%eax),%al
  801a82:	0f be c0             	movsbl %al,%eax
  801a85:	50                   	push   %eax
  801a86:	ff 75 0c             	pushl  0xc(%ebp)
  801a89:	e8 83 fa ff ff       	call   801511 <strchr>
  801a8e:	83 c4 08             	add    $0x8,%esp
  801a91:	85 c0                	test   %eax,%eax
  801a93:	75 d3                	jne    801a68 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a95:	8b 45 08             	mov    0x8(%ebp),%eax
  801a98:	8a 00                	mov    (%eax),%al
  801a9a:	84 c0                	test   %al,%al
  801a9c:	74 5a                	je     801af8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a9e:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa1:	8b 00                	mov    (%eax),%eax
  801aa3:	83 f8 0f             	cmp    $0xf,%eax
  801aa6:	75 07                	jne    801aaf <strsplit+0x6c>
		{
			return 0;
  801aa8:	b8 00 00 00 00       	mov    $0x0,%eax
  801aad:	eb 66                	jmp    801b15 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801aaf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab2:	8b 00                	mov    (%eax),%eax
  801ab4:	8d 48 01             	lea    0x1(%eax),%ecx
  801ab7:	8b 55 14             	mov    0x14(%ebp),%edx
  801aba:	89 0a                	mov    %ecx,(%edx)
  801abc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac3:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac6:	01 c2                	add    %eax,%edx
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801acd:	eb 03                	jmp    801ad2 <strsplit+0x8f>
			string++;
  801acf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad5:	8a 00                	mov    (%eax),%al
  801ad7:	84 c0                	test   %al,%al
  801ad9:	74 8b                	je     801a66 <strsplit+0x23>
  801adb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ade:	8a 00                	mov    (%eax),%al
  801ae0:	0f be c0             	movsbl %al,%eax
  801ae3:	50                   	push   %eax
  801ae4:	ff 75 0c             	pushl  0xc(%ebp)
  801ae7:	e8 25 fa ff ff       	call   801511 <strchr>
  801aec:	83 c4 08             	add    $0x8,%esp
  801aef:	85 c0                	test   %eax,%eax
  801af1:	74 dc                	je     801acf <strsplit+0x8c>
			string++;
	}
  801af3:	e9 6e ff ff ff       	jmp    801a66 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801af8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801af9:	8b 45 14             	mov    0x14(%ebp),%eax
  801afc:	8b 00                	mov    (%eax),%eax
  801afe:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b05:	8b 45 10             	mov    0x10(%ebp),%eax
  801b08:	01 d0                	add    %edx,%eax
  801b0a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b10:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b15:	c9                   	leave  
  801b16:	c3                   	ret    

00801b17 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b17:	55                   	push   %ebp
  801b18:	89 e5                	mov    %esp,%ebp
  801b1a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b20:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b2a:	eb 4a                	jmp    801b76 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b2c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b32:	01 c2                	add    %eax,%edx
  801b34:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b3a:	01 c8                	add    %ecx,%eax
  801b3c:	8a 00                	mov    (%eax),%al
  801b3e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b40:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b46:	01 d0                	add    %edx,%eax
  801b48:	8a 00                	mov    (%eax),%al
  801b4a:	3c 40                	cmp    $0x40,%al
  801b4c:	7e 25                	jle    801b73 <str2lower+0x5c>
  801b4e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b54:	01 d0                	add    %edx,%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	3c 5a                	cmp    $0x5a,%al
  801b5a:	7f 17                	jg     801b73 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b5c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b62:	01 d0                	add    %edx,%eax
  801b64:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b67:	8b 55 08             	mov    0x8(%ebp),%edx
  801b6a:	01 ca                	add    %ecx,%edx
  801b6c:	8a 12                	mov    (%edx),%dl
  801b6e:	83 c2 20             	add    $0x20,%edx
  801b71:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b73:	ff 45 fc             	incl   -0x4(%ebp)
  801b76:	ff 75 0c             	pushl  0xc(%ebp)
  801b79:	e8 01 f8 ff ff       	call   80137f <strlen>
  801b7e:	83 c4 04             	add    $0x4,%esp
  801b81:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b84:	7f a6                	jg     801b2c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b86:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b89:	c9                   	leave  
  801b8a:	c3                   	ret    

00801b8b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
  801b8e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b91:	a1 10 50 80 00       	mov    0x805010,%eax
  801b96:	85 c0                	test   %eax,%eax
  801b98:	74 2d                	je     801bc7 <uheap_init+0x3c>
	{
		buddy_init();
  801b9a:	e8 d8 0d 00 00       	call   802977 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b9f:	e8 82 0c 00 00       	call   802826 <sys_get_uheap_strategy>
  801ba4:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801ba9:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801bb0:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bb3:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801bba:	00 00 80 
		__firstTimeFlag = 0;
  801bbd:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801bc4:	00 00 00 
	}
}
  801bc7:	90                   	nop
  801bc8:	c9                   	leave  
  801bc9:	c3                   	ret    

00801bca <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bca:	55                   	push   %ebp
  801bcb:	89 e5                	mov    %esp,%ebp
  801bcd:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bd9:	05 00 00 00 80       	add    $0x80000000,%eax
  801bde:	c1 e8 0c             	shr    $0xc,%eax
  801be1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801be4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801be7:	c9                   	leave  
  801be8:	c3                   	ret    

00801be9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801be9:	55                   	push   %ebp
  801bea:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bec:	8b 45 08             	mov    0x8(%ebp),%eax
  801bef:	05 00 00 08 00       	add    $0x80000,%eax
  801bf4:	c1 e0 0c             	shl    $0xc,%eax
}
  801bf7:	5d                   	pop    %ebp
  801bf8:	c3                   	ret    

00801bf9 <uremgap>:

void uremgap(uint32 curgap)
{
  801bf9:	55                   	push   %ebp
  801bfa:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bff:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c06:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c0b:	74 1d                	je     801c2a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c17:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1a:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801c21:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801c28:	eb 0f                	jmp    801c39 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c34:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c39:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c43:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c48:	74 1d                	je     801c67 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c54:	8b 55 08             	mov    0x8(%ebp),%edx
  801c57:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c5e:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c65:	eb 0f                	jmp    801c76 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c67:	8b 45 08             	mov    0x8(%ebp),%eax
  801c6a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c71:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c76:	8b 45 08             	mov    0x8(%ebp),%eax
  801c79:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801c80:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c84:	8b 45 08             	mov    0x8(%ebp),%eax
  801c87:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801c8e:	00 00 00 a0 
}
  801c92:	90                   	nop
  801c93:	5d                   	pop    %ebp
  801c94:	c3                   	ret    

00801c95 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c95:	55                   	push   %ebp
  801c96:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c9b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c9e:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801ca5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cac:	75 1a                	jne    801cc8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cae:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801cb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb7:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801cbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc1:	a3 08 50 80 00       	mov    %eax,0x805008
  801cc6:	eb 21                	jmp    801ce9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccb:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801cd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd5:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce2:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cec:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cf3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cf8:	74 16                	je     801d10 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfd:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d04:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d07:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d0e:	eb 08                	jmp    801d18 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d13:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801d18:	90                   	nop
  801d19:	5d                   	pop    %ebp
  801d1a:	c3                   	ret    

00801d1b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d1b:	55                   	push   %ebp
  801d1c:	89 e5                	mov    %esp,%ebp
  801d1e:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d21:	83 ec 0c             	sub    $0xc,%esp
  801d24:	68 00 10 00 00       	push   $0x1000
  801d29:	e8 6a 00 00 00       	call   801d98 <malloc>
  801d2e:	83 c4 10             	add    $0x10,%esp
  801d31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d34:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d38:	75 07                	jne    801d41 <create_buddy_space+0x26>
  801d3a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d3f:	eb 22                	jmp    801d63 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d41:	83 ec 0c             	sub    $0xc,%esp
  801d44:	ff 75 f4             	pushl  -0xc(%ebp)
  801d47:	e8 7e fe ff ff       	call   801bca <ugetindex>
  801d4c:	83 c4 10             	add    $0x10,%esp
  801d4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d55:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801d5c:	01 00 00 00 
	return va;
  801d60:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d63:	c9                   	leave  
  801d64:	c3                   	ret    

00801d65 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d65:	55                   	push   %ebp
  801d66:	89 e5                	mov    %esp,%ebp
  801d68:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d6b:	ff 75 08             	pushl  0x8(%ebp)
  801d6e:	e8 57 fe ff ff       	call   801bca <ugetindex>
  801d73:	83 c4 04             	add    $0x4,%esp
  801d76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d7c:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d83:	00 00 00 00 
	free(va);
  801d87:	83 ec 0c             	sub    $0xc,%esp
  801d8a:	ff 75 08             	pushl  0x8(%ebp)
  801d8d:	e8 50 02 00 00       	call   801fe2 <free>
  801d92:	83 c4 10             	add    $0x10,%esp
}
  801d95:	90                   	nop
  801d96:	c9                   	leave  
  801d97:	c3                   	ret    

00801d98 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d98:	55                   	push   %ebp
  801d99:	89 e5                	mov    %esp,%ebp
  801d9b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d9e:	e8 e8 fd ff ff       	call   801b8b <uheap_init>
	if (size == 0) return NULL ;
  801da3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da7:	75 0a                	jne    801db3 <malloc+0x1b>
  801da9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dae:	e9 2d 02 00 00       	jmp    801fe0 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801db3:	8b 45 08             	mov    0x8(%ebp),%eax
  801db6:	83 c0 0a             	add    $0xa,%eax
  801db9:	3d 00 08 00 00       	cmp    $0x800,%eax
  801dbe:	77 13                	ja     801dd3 <malloc+0x3b>
  801dc0:	83 ec 0c             	sub    $0xc,%esp
  801dc3:	ff 75 08             	pushl  0x8(%ebp)
  801dc6:	e8 66 0c 00 00       	call   802a31 <alloc_block>
  801dcb:	83 c4 10             	add    $0x10,%esp
  801dce:	e9 0d 02 00 00       	jmp    801fe0 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801dd3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dda:	8b 55 08             	mov    0x8(%ebp),%edx
  801ddd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801de0:	01 d0                	add    %edx,%eax
  801de2:	48                   	dec    %eax
  801de3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801de6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de9:	ba 00 00 00 00       	mov    $0x0,%edx
  801dee:	f7 75 ec             	divl   -0x14(%ebp)
  801df1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df4:	29 d0                	sub    %edx,%eax
  801df6:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801df9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e00:	76 0a                	jbe    801e0c <malloc+0x74>
  801e02:	b8 00 00 00 00       	mov    $0x0,%eax
  801e07:	e9 d4 01 00 00       	jmp    801fe0 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e0c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e13:	a1 08 50 80 00       	mov    0x805008,%eax
  801e18:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e1b:	eb 4b                	jmp    801e68 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e20:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e27:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e2a:	75 08                	jne    801e34 <malloc+0x9c>
			mx = cur;
  801e2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e32:	eb 3d                	jmp    801e71 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e34:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e3b:	74 18                	je     801e55 <malloc+0xbd>
  801e3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e40:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e51:	39 c2                	cmp    %eax,%edx
  801e53:	73 06                	jae    801e5b <malloc+0xc3>
  801e55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e58:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e65:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e68:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e6f:	75 ac                	jne    801e1d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e71:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e78:	0f 84 a3 00 00 00    	je     801f21 <malloc+0x189>
  801e7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e81:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e88:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e8b:	0f 86 90 00 00 00    	jbe    801f21 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801e91:	83 ec 0c             	sub    $0xc,%esp
  801e94:	ff 75 f0             	pushl  -0x10(%ebp)
  801e97:	e8 4d fd ff ff       	call   801be9 <ugetaddr>
  801e9c:	83 c4 10             	add    $0x10,%esp
  801e9f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801ea2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801eac:	2b 45 08             	sub    0x8(%ebp),%eax
  801eaf:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb5:	c1 e8 0c             	shr    $0xc,%eax
  801eb8:	89 c2                	mov    %eax,%edx
  801eba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ebd:	01 d0                	add    %edx,%eax
  801ebf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ec2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec5:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ecc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ecf:	83 ec 0c             	sub    $0xc,%esp
  801ed2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ed5:	e8 1f fd ff ff       	call   801bf9 <uremgap>
  801eda:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801edd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801eea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eed:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ef0:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801ef7:	83 ec 08             	sub    $0x8,%esp
  801efa:	ff 75 dc             	pushl  -0x24(%ebp)
  801efd:	ff 75 d8             	pushl  -0x28(%ebp)
  801f00:	e8 90 fd ff ff       	call   801c95 <uaddgap>
  801f05:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f08:	83 ec 08             	sub    $0x8,%esp
  801f0b:	ff 75 08             	pushl  0x8(%ebp)
  801f0e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f11:	e8 45 0a 00 00       	call   80295b <sys_allocate_user_mem>
  801f16:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f1c:	e9 bf 00 00 00       	jmp    801fe0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f21:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f28:	74 51                	je     801f7b <malloc+0x1e3>
  801f2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f2d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f34:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f37:	75 42                	jne    801f7b <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f39:	83 ec 0c             	sub    $0xc,%esp
  801f3c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f3f:	e8 a5 fc ff ff       	call   801be9 <ugetaddr>
  801f44:	83 c4 10             	add    $0x10,%esp
  801f47:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f4a:	83 ec 0c             	sub    $0xc,%esp
  801f4d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f50:	e8 a4 fc ff ff       	call   801bf9 <uremgap>
  801f55:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f5b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f5e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f65:	83 ec 08             	sub    $0x8,%esp
  801f68:	ff 75 08             	pushl  0x8(%ebp)
  801f6b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f6e:	e8 e8 09 00 00       	call   80295b <sys_allocate_user_mem>
  801f73:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f79:	eb 65                	jmp    801fe0 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f7b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f80:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f85:	29 c2                	sub    %eax,%edx
  801f87:	89 d0                	mov    %edx,%eax
  801f89:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f8c:	73 07                	jae    801f95 <malloc+0x1fd>
  801f8e:	b8 00 00 00 00       	mov    $0x0,%eax
  801f93:	eb 4b                	jmp    801fe0 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801f95:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f9a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f9d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fa0:	83 ec 0c             	sub    $0xc,%esp
  801fa3:	50                   	push   %eax
  801fa4:	e8 21 fc ff ff       	call   801bca <ugetindex>
  801fa9:	83 c4 10             	add    $0x10,%esp
  801fac:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801faf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fb2:	8b 55 08             	mov    0x8(%ebp),%edx
  801fb5:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801fbc:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc5:	01 d0                	add    %edx,%eax
  801fc7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fcc:	83 ec 08             	sub    $0x8,%esp
  801fcf:	ff 75 08             	pushl  0x8(%ebp)
  801fd2:	ff 75 d0             	pushl  -0x30(%ebp)
  801fd5:	e8 81 09 00 00       	call   80295b <sys_allocate_user_mem>
  801fda:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fdd:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fe0:	c9                   	leave  
  801fe1:	c3                   	ret    

00801fe2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fe2:	55                   	push   %ebp
  801fe3:	89 e5                	mov    %esp,%ebp
  801fe5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  801feb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ff1:	85 c0                	test   %eax,%eax
  801ff3:	0f 89 fd 01 00 00    	jns    8021f6 <free+0x214>
  801ff9:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801ffe:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802001:	0f 83 ef 01 00 00    	jae    8021f6 <free+0x214>
  802007:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80200b:	0f 84 e5 01 00 00    	je     8021f6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802011:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802014:	50                   	push   %eax
  802015:	e8 b0 fb ff ff       	call   801bca <ugetindex>
  80201a:	83 c4 04             	add    $0x4,%esp
  80201d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802020:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802023:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80202a:	85 c0                	test   %eax,%eax
  80202c:	74 13                	je     802041 <free+0x5f>
		free_block(virtual_address);
  80202e:	83 ec 0c             	sub    $0xc,%esp
  802031:	ff 75 08             	pushl  0x8(%ebp)
  802034:	e8 ae 0e 00 00       	call   802ee7 <free_block>
  802039:	83 c4 10             	add    $0x10,%esp
		return;
  80203c:	e9 b9 01 00 00       	jmp    8021fa <free+0x218>
	}
	uint32 size = usz[index];
  802041:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802044:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80204b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80204e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802051:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802054:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80205b:	a1 08 50 80 00       	mov    0x805008,%eax
  802060:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802063:	eb 1b                	jmp    802080 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802068:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80206b:	73 1e                	jae    80208b <free+0xa9>
  80206d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802070:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802073:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802076:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80207d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802080:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802087:	75 dc                	jne    802065 <free+0x83>
  802089:	eb 01                	jmp    80208c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80208b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80208c:	83 ec 08             	sub    $0x8,%esp
  80208f:	ff 75 e0             	pushl  -0x20(%ebp)
  802092:	ff 75 f0             	pushl  -0x10(%ebp)
  802095:	e8 fb fb ff ff       	call   801c95 <uaddgap>
  80209a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80209d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ad:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020b4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020b7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020be:	74 55                	je     802115 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020ca:	c1 e8 0c             	shr    $0xc,%eax
  8020cd:	89 c2                	mov    %eax,%edx
  8020cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d2:	01 d0                	add    %edx,%eax
  8020d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020d7:	75 3c                	jne    802115 <free+0x133>
			usz[cur] += usz[nxt];
  8020d9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020dc:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020ed:	01 c2                	add    %eax,%edx
  8020ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8020f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020fc:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802103:	00 00 00 00 
			uremgap(nxt);
  802107:	83 ec 0c             	sub    $0xc,%esp
  80210a:	ff 75 dc             	pushl  -0x24(%ebp)
  80210d:	e8 e7 fa ff ff       	call   801bf9 <uremgap>
  802112:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802115:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80211c:	74 5b                	je     802179 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80211e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802121:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802128:	c1 e8 0c             	shr    $0xc,%eax
  80212b:	89 c2                	mov    %eax,%edx
  80212d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802130:	01 d0                	add    %edx,%eax
  802132:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802135:	75 42                	jne    802179 <free+0x197>
			usz[prv] += usz[cur];
  802137:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80213a:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802141:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802144:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80214b:	01 c2                	add    %eax,%edx
  80214d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802150:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802157:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80215a:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802161:	00 00 00 00 
			uremgap(cur);
  802165:	83 ec 0c             	sub    $0xc,%esp
  802168:	ff 75 e0             	pushl  -0x20(%ebp)
  80216b:	e8 89 fa ff ff       	call   801bf9 <uremgap>
  802170:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802173:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802176:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802179:	83 ec 08             	sub    $0x8,%esp
  80217c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80217f:	ff 75 ec             	pushl  -0x14(%ebp)
  802182:	e8 b8 07 00 00       	call   80293f <sys_free_user_mem>
  802187:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80218a:	eb 5c                	jmp    8021e8 <free+0x206>
		uint32 tmp = ULastGap;
  80218c:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802191:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802194:	83 ec 0c             	sub    $0xc,%esp
  802197:	ff 75 d4             	pushl  -0x2c(%ebp)
  80219a:	e8 4a fa ff ff       	call   801be9 <ugetaddr>
  80219f:	83 c4 10             	add    $0x10,%esp
  8021a2:	89 c2                	mov    %eax,%edx
  8021a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021a7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021ae:	01 c2                	add    %eax,%edx
  8021b0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021b5:	39 c2                	cmp    %eax,%edx
  8021b7:	75 40                	jne    8021f9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021b9:	83 ec 0c             	sub    $0xc,%esp
  8021bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021bf:	e8 25 fa ff ff       	call   801be9 <ugetaddr>
  8021c4:	83 c4 10             	add    $0x10,%esp
  8021c7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021cc:	83 ec 0c             	sub    $0xc,%esp
  8021cf:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021d2:	e8 22 fa ff ff       	call   801bf9 <uremgap>
  8021d7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021dd:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021e4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021e8:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021ed:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021f2:	75 98                	jne    80218c <free+0x1aa>
  8021f4:	eb 04                	jmp    8021fa <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021f6:	90                   	nop
  8021f7:	eb 01                	jmp    8021fa <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021f9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021fa:	c9                   	leave  
  8021fb:	c3                   	ret    

008021fc <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021fc:	55                   	push   %ebp
  8021fd:	89 e5                	mov    %esp,%ebp
  8021ff:	83 ec 38             	sub    $0x38,%esp
  802202:	8b 45 10             	mov    0x10(%ebp),%eax
  802205:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802208:	e8 7e f9 ff ff       	call   801b8b <uheap_init>
	if (size == 0) return NULL ;
  80220d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802211:	75 0a                	jne    80221d <smalloc+0x21>
  802213:	b8 00 00 00 00       	mov    $0x0,%eax
  802218:	e9 93 00 00 00       	jmp    8022b0 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80221d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802224:	8b 55 0c             	mov    0xc(%ebp),%edx
  802227:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80222a:	01 d0                	add    %edx,%eax
  80222c:	48                   	dec    %eax
  80222d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802230:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802233:	ba 00 00 00 00       	mov    $0x0,%edx
  802238:	f7 75 f4             	divl   -0xc(%ebp)
  80223b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223e:	29 d0                	sub    %edx,%eax
  802240:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802243:	83 ec 0c             	sub    $0xc,%esp
  802246:	ff 75 ec             	pushl  -0x14(%ebp)
  802249:	e8 4a fb ff ff       	call   801d98 <malloc>
  80224e:	83 c4 10             	add    $0x10,%esp
  802251:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802254:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802258:	75 07                	jne    802261 <smalloc+0x65>
  80225a:	b8 00 00 00 00       	mov    $0x0,%eax
  80225f:	eb 4f                	jmp    8022b0 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802261:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802265:	ff 75 e8             	pushl  -0x18(%ebp)
  802268:	50                   	push   %eax
  802269:	ff 75 0c             	pushl  0xc(%ebp)
  80226c:	ff 75 08             	pushl  0x8(%ebp)
  80226f:	e8 87 03 00 00       	call   8025fb <sys_create_shared_object>
  802274:	83 c4 10             	add    $0x10,%esp
  802277:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80227a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80227e:	7f 15                	jg     802295 <smalloc+0x99>
		free(va);
  802280:	83 ec 0c             	sub    $0xc,%esp
  802283:	ff 75 e8             	pushl  -0x18(%ebp)
  802286:	e8 57 fd ff ff       	call   801fe2 <free>
  80228b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80228e:	b8 00 00 00 00       	mov    $0x0,%eax
  802293:	eb 1b                	jmp    8022b0 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802295:	83 ec 0c             	sub    $0xc,%esp
  802298:	ff 75 e8             	pushl  -0x18(%ebp)
  80229b:	e8 2a f9 ff ff       	call   801bca <ugetindex>
  8022a0:	83 c4 10             	add    $0x10,%esp
  8022a3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022a6:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8022ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
  8022b5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022b8:	e8 ce f8 ff ff       	call   801b8b <uheap_init>
	//==============================================================
	int size = 0;
  8022bd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c7:	83 ec 04             	sub    $0x4,%esp
  8022ca:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022cd:	52                   	push   %edx
  8022ce:	ff 75 0c             	pushl  0xc(%ebp)
  8022d1:	50                   	push   %eax
  8022d2:	e8 4e 03 00 00       	call   802625 <sys_get_share_info>
  8022d7:	83 c4 10             	add    $0x10,%esp
  8022da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022dd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022e1:	7f 0a                	jg     8022ed <sget+0x3b>
  8022e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e8:	e9 91 00 00 00       	jmp    80237e <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022ed:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f7:	89 c2                	mov    %eax,%edx
  8022f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fc:	01 d0                	add    %edx,%eax
  8022fe:	48                   	dec    %eax
  8022ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802302:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802305:	ba 00 00 00 00       	mov    $0x0,%edx
  80230a:	f7 75 f0             	divl   -0x10(%ebp)
  80230d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802310:	29 d0                	sub    %edx,%eax
  802312:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802315:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802318:	83 ec 0c             	sub    $0xc,%esp
  80231b:	50                   	push   %eax
  80231c:	e8 77 fa ff ff       	call   801d98 <malloc>
  802321:	83 c4 10             	add    $0x10,%esp
  802324:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802327:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80232b:	75 07                	jne    802334 <sget+0x82>
  80232d:	b8 00 00 00 00       	mov    $0x0,%eax
  802332:	eb 4a                	jmp    80237e <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802334:	83 ec 08             	sub    $0x8,%esp
  802337:	ff 75 e8             	pushl  -0x18(%ebp)
  80233a:	ff 75 f4             	pushl  -0xc(%ebp)
  80233d:	e8 01 03 00 00       	call   802643 <sys_get_shared_object>
  802342:	83 c4 10             	add    $0x10,%esp
  802345:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802348:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80234c:	74 15                	je     802363 <sget+0xb1>
		free(va);
  80234e:	83 ec 0c             	sub    $0xc,%esp
  802351:	ff 75 e8             	pushl  -0x18(%ebp)
  802354:	e8 89 fc ff ff       	call   801fe2 <free>
  802359:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80235c:	b8 00 00 00 00       	mov    $0x0,%eax
  802361:	eb 1b                	jmp    80237e <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802363:	83 ec 0c             	sub    $0xc,%esp
  802366:	ff 75 e8             	pushl  -0x18(%ebp)
  802369:	e8 5c f8 ff ff       	call   801bca <ugetindex>
  80236e:	83 c4 10             	add    $0x10,%esp
  802371:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802374:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80237b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80237e:	c9                   	leave  
  80237f:	c3                   	ret    

00802380 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802380:	55                   	push   %ebp
  802381:	89 e5                	mov    %esp,%ebp
  802383:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802386:	8b 45 08             	mov    0x8(%ebp),%eax
  802389:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80238c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238f:	85 c0                	test   %eax,%eax
  802391:	79 6b                	jns    8023fe <sfree+0x7e>
  802393:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802398:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80239b:	73 61                	jae    8023fe <sfree+0x7e>
  80239d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a0:	25 ff 0f 00 00       	and    $0xfff,%eax
  8023a5:	85 c0                	test   %eax,%eax
  8023a7:	75 55                	jne    8023fe <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8023a9:	ff 75 08             	pushl  0x8(%ebp)
  8023ac:	e8 19 f8 ff ff       	call   801bca <ugetindex>
  8023b1:	83 c4 04             	add    $0x4,%esp
  8023b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8023b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ba:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023c4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023c8:	74 37                	je     802401 <sfree+0x81>
  8023ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023cd:	83 ec 08             	sub    $0x8,%esp
  8023d0:	ff 75 08             	pushl  0x8(%ebp)
  8023d3:	50                   	push   %eax
  8023d4:	e8 87 02 00 00       	call   802660 <sys_delete_shared_object>
  8023d9:	83 c4 10             	add    $0x10,%esp
  8023dc:	85 c0                	test   %eax,%eax
  8023de:	75 21                	jne    802401 <sfree+0x81>
	Shared_ID[i]=0;
  8023e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e3:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023ea:	00 00 00 00 
	free(virtual_address);
  8023ee:	83 ec 0c             	sub    $0xc,%esp
  8023f1:	ff 75 08             	pushl  0x8(%ebp)
  8023f4:	e8 e9 fb ff ff       	call   801fe2 <free>
  8023f9:	83 c4 10             	add    $0x10,%esp
  8023fc:	eb 04                	jmp    802402 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023fe:	90                   	nop
  8023ff:	eb 01                	jmp    802402 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802401:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802402:	c9                   	leave  
  802403:	c3                   	ret    

00802404 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802404:	55                   	push   %ebp
  802405:	89 e5                	mov    %esp,%ebp
  802407:	57                   	push   %edi
  802408:	56                   	push   %esi
  802409:	53                   	push   %ebx
  80240a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80240d:	8b 45 08             	mov    0x8(%ebp),%eax
  802410:	8b 55 0c             	mov    0xc(%ebp),%edx
  802413:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802416:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802419:	8b 7d 18             	mov    0x18(%ebp),%edi
  80241c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80241f:	cd 30                	int    $0x30
  802421:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802424:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802427:	83 c4 10             	add    $0x10,%esp
  80242a:	5b                   	pop    %ebx
  80242b:	5e                   	pop    %esi
  80242c:	5f                   	pop    %edi
  80242d:	5d                   	pop    %ebp
  80242e:	c3                   	ret    

0080242f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80242f:	55                   	push   %ebp
  802430:	89 e5                	mov    %esp,%ebp
  802432:	83 ec 04             	sub    $0x4,%esp
  802435:	8b 45 10             	mov    0x10(%ebp),%eax
  802438:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80243b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80243e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	6a 00                	push   $0x0
  802447:	51                   	push   %ecx
  802448:	52                   	push   %edx
  802449:	ff 75 0c             	pushl  0xc(%ebp)
  80244c:	50                   	push   %eax
  80244d:	6a 00                	push   $0x0
  80244f:	e8 b0 ff ff ff       	call   802404 <syscall>
  802454:	83 c4 18             	add    $0x18,%esp
}
  802457:	90                   	nop
  802458:	c9                   	leave  
  802459:	c3                   	ret    

0080245a <sys_cgetc>:

int
sys_cgetc(void)
{
  80245a:	55                   	push   %ebp
  80245b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 02                	push   $0x2
  802469:	e8 96 ff ff ff       	call   802404 <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	c9                   	leave  
  802472:	c3                   	ret    

00802473 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802473:	55                   	push   %ebp
  802474:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	6a 00                	push   $0x0
  80247c:	6a 00                	push   $0x0
  80247e:	6a 00                	push   $0x0
  802480:	6a 03                	push   $0x3
  802482:	e8 7d ff ff ff       	call   802404 <syscall>
  802487:	83 c4 18             	add    $0x18,%esp
}
  80248a:	90                   	nop
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 04                	push   $0x4
  80249c:	e8 63 ff ff ff       	call   802404 <syscall>
  8024a1:	83 c4 18             	add    $0x18,%esp
}
  8024a4:	90                   	nop
  8024a5:	c9                   	leave  
  8024a6:	c3                   	ret    

008024a7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024a7:	55                   	push   %ebp
  8024a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	52                   	push   %edx
  8024b7:	50                   	push   %eax
  8024b8:	6a 08                	push   $0x8
  8024ba:	e8 45 ff ff ff       	call   802404 <syscall>
  8024bf:	83 c4 18             	add    $0x18,%esp
}
  8024c2:	c9                   	leave  
  8024c3:	c3                   	ret    

008024c4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024c4:	55                   	push   %ebp
  8024c5:	89 e5                	mov    %esp,%ebp
  8024c7:	56                   	push   %esi
  8024c8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024c9:	8b 75 18             	mov    0x18(%ebp),%esi
  8024cc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024cf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d8:	56                   	push   %esi
  8024d9:	53                   	push   %ebx
  8024da:	51                   	push   %ecx
  8024db:	52                   	push   %edx
  8024dc:	50                   	push   %eax
  8024dd:	6a 09                	push   $0x9
  8024df:	e8 20 ff ff ff       	call   802404 <syscall>
  8024e4:	83 c4 18             	add    $0x18,%esp
}
  8024e7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024ea:	5b                   	pop    %ebx
  8024eb:	5e                   	pop    %esi
  8024ec:	5d                   	pop    %ebp
  8024ed:	c3                   	ret    

008024ee <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024ee:	55                   	push   %ebp
  8024ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	6a 00                	push   $0x0
  8024f9:	ff 75 08             	pushl  0x8(%ebp)
  8024fc:	6a 0a                	push   $0xa
  8024fe:	e8 01 ff ff ff       	call   802404 <syscall>
  802503:	83 c4 18             	add    $0x18,%esp
}
  802506:	c9                   	leave  
  802507:	c3                   	ret    

00802508 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802508:	55                   	push   %ebp
  802509:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	ff 75 0c             	pushl  0xc(%ebp)
  802514:	ff 75 08             	pushl  0x8(%ebp)
  802517:	6a 0b                	push   $0xb
  802519:	e8 e6 fe ff ff       	call   802404 <syscall>
  80251e:	83 c4 18             	add    $0x18,%esp
}
  802521:	c9                   	leave  
  802522:	c3                   	ret    

00802523 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802523:	55                   	push   %ebp
  802524:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 0c                	push   $0xc
  802532:	e8 cd fe ff ff       	call   802404 <syscall>
  802537:	83 c4 18             	add    $0x18,%esp
}
  80253a:	c9                   	leave  
  80253b:	c3                   	ret    

0080253c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80253c:	55                   	push   %ebp
  80253d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	6a 0d                	push   $0xd
  80254b:	e8 b4 fe ff ff       	call   802404 <syscall>
  802550:	83 c4 18             	add    $0x18,%esp
}
  802553:	c9                   	leave  
  802554:	c3                   	ret    

00802555 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802555:	55                   	push   %ebp
  802556:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 0e                	push   $0xe
  802564:	e8 9b fe ff ff       	call   802404 <syscall>
  802569:	83 c4 18             	add    $0x18,%esp
}
  80256c:	c9                   	leave  
  80256d:	c3                   	ret    

0080256e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80256e:	55                   	push   %ebp
  80256f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 0f                	push   $0xf
  80257d:	e8 82 fe ff ff       	call   802404 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
}
  802585:	c9                   	leave  
  802586:	c3                   	ret    

00802587 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802587:	55                   	push   %ebp
  802588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	ff 75 08             	pushl  0x8(%ebp)
  802595:	6a 10                	push   $0x10
  802597:	e8 68 fe ff ff       	call   802404 <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 11                	push   $0x11
  8025b0:	e8 4f fe ff ff       	call   802404 <syscall>
  8025b5:	83 c4 18             	add    $0x18,%esp
}
  8025b8:	90                   	nop
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <sys_cputc>:

void
sys_cputc(const char c)
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
  8025be:	83 ec 04             	sub    $0x4,%esp
  8025c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025c7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	50                   	push   %eax
  8025d4:	6a 01                	push   $0x1
  8025d6:	e8 29 fe ff ff       	call   802404 <syscall>
  8025db:	83 c4 18             	add    $0x18,%esp
}
  8025de:	90                   	nop
  8025df:	c9                   	leave  
  8025e0:	c3                   	ret    

008025e1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025e1:	55                   	push   %ebp
  8025e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025e4:	6a 00                	push   $0x0
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 14                	push   $0x14
  8025f0:	e8 0f fe ff ff       	call   802404 <syscall>
  8025f5:	83 c4 18             	add    $0x18,%esp
}
  8025f8:	90                   	nop
  8025f9:	c9                   	leave  
  8025fa:	c3                   	ret    

008025fb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025fb:	55                   	push   %ebp
  8025fc:	89 e5                	mov    %esp,%ebp
  8025fe:	83 ec 04             	sub    $0x4,%esp
  802601:	8b 45 10             	mov    0x10(%ebp),%eax
  802604:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802607:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80260a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	6a 00                	push   $0x0
  802613:	51                   	push   %ecx
  802614:	52                   	push   %edx
  802615:	ff 75 0c             	pushl  0xc(%ebp)
  802618:	50                   	push   %eax
  802619:	6a 15                	push   $0x15
  80261b:	e8 e4 fd ff ff       	call   802404 <syscall>
  802620:	83 c4 18             	add    $0x18,%esp
}
  802623:	c9                   	leave  
  802624:	c3                   	ret    

00802625 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802625:	55                   	push   %ebp
  802626:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802628:	8b 55 10             	mov    0x10(%ebp),%edx
  80262b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	52                   	push   %edx
  802633:	50                   	push   %eax
  802634:	ff 75 08             	pushl  0x8(%ebp)
  802637:	6a 16                	push   $0x16
  802639:	e8 c6 fd ff ff       	call   802404 <syscall>
  80263e:	83 c4 18             	add    $0x18,%esp
}
  802641:	c9                   	leave  
  802642:	c3                   	ret    

00802643 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802643:	55                   	push   %ebp
  802644:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802646:	8b 55 0c             	mov    0xc(%ebp),%edx
  802649:	8b 45 08             	mov    0x8(%ebp),%eax
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	52                   	push   %edx
  802653:	50                   	push   %eax
  802654:	6a 17                	push   $0x17
  802656:	e8 a9 fd ff ff       	call   802404 <syscall>
  80265b:	83 c4 18             	add    $0x18,%esp
}
  80265e:	c9                   	leave  
  80265f:	c3                   	ret    

00802660 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802660:	55                   	push   %ebp
  802661:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802663:	8b 55 0c             	mov    0xc(%ebp),%edx
  802666:	8b 45 08             	mov    0x8(%ebp),%eax
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	52                   	push   %edx
  802670:	50                   	push   %eax
  802671:	6a 18                	push   $0x18
  802673:	e8 8c fd ff ff       	call   802404 <syscall>
  802678:	83 c4 18             	add    $0x18,%esp
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802680:	8b 45 08             	mov    0x8(%ebp),%eax
  802683:	6a 00                	push   $0x0
  802685:	ff 75 14             	pushl  0x14(%ebp)
  802688:	ff 75 10             	pushl  0x10(%ebp)
  80268b:	ff 75 0c             	pushl  0xc(%ebp)
  80268e:	50                   	push   %eax
  80268f:	6a 19                	push   $0x19
  802691:	e8 6e fd ff ff       	call   802404 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
}
  802699:	c9                   	leave  
  80269a:	c3                   	ret    

0080269b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80269b:	55                   	push   %ebp
  80269c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80269e:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	50                   	push   %eax
  8026aa:	6a 1a                	push   $0x1a
  8026ac:	e8 53 fd ff ff       	call   802404 <syscall>
  8026b1:	83 c4 18             	add    $0x18,%esp
}
  8026b4:	90                   	nop
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 00                	push   $0x0
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	50                   	push   %eax
  8026c6:	6a 1b                	push   $0x1b
  8026c8:	e8 37 fd ff ff       	call   802404 <syscall>
  8026cd:	83 c4 18             	add    $0x18,%esp
}
  8026d0:	c9                   	leave  
  8026d1:	c3                   	ret    

008026d2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026d2:	55                   	push   %ebp
  8026d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026d5:	6a 00                	push   $0x0
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 05                	push   $0x5
  8026e1:	e8 1e fd ff ff       	call   802404 <syscall>
  8026e6:	83 c4 18             	add    $0x18,%esp
}
  8026e9:	c9                   	leave  
  8026ea:	c3                   	ret    

008026eb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 06                	push   $0x6
  8026fa:	e8 05 fd ff ff       	call   802404 <syscall>
  8026ff:	83 c4 18             	add    $0x18,%esp
}
  802702:	c9                   	leave  
  802703:	c3                   	ret    

00802704 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802704:	55                   	push   %ebp
  802705:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 07                	push   $0x7
  802713:	e8 ec fc ff ff       	call   802404 <syscall>
  802718:	83 c4 18             	add    $0x18,%esp
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <sys_exit_env>:


void sys_exit_env(void)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802720:	6a 00                	push   $0x0
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 1c                	push   $0x1c
  80272c:	e8 d3 fc ff ff       	call   802404 <syscall>
  802731:	83 c4 18             	add    $0x18,%esp
}
  802734:	90                   	nop
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	ff 75 10             	pushl  0x10(%ebp)
  802741:	ff 75 0c             	pushl  0xc(%ebp)
  802744:	ff 75 08             	pushl  0x8(%ebp)
  802747:	6a 13                	push   $0x13
  802749:	e8 b6 fc ff ff       	call   802404 <syscall>
  80274e:	83 c4 18             	add    $0x18,%esp
	return ;
  802751:	90                   	nop
}
  802752:	c9                   	leave  
  802753:	c3                   	ret    

00802754 <sys_rcr2>:
uint32 sys_rcr2()
{
  802754:	55                   	push   %ebp
  802755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802757:	6a 00                	push   $0x0
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 1e                	push   $0x1e
  802763:	e8 9c fc ff ff       	call   802404 <syscall>
  802768:	83 c4 18             	add    $0x18,%esp
}
  80276b:	c9                   	leave  
  80276c:	c3                   	ret    

0080276d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80276d:	55                   	push   %ebp
  80276e:	89 e5                	mov    %esp,%ebp
  802770:	83 ec 04             	sub    $0x4,%esp
  802773:	8b 45 08             	mov    0x8(%ebp),%eax
  802776:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802779:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	50                   	push   %eax
  802786:	6a 1f                	push   $0x1f
  802788:	e8 77 fc ff ff       	call   802404 <syscall>
  80278d:	83 c4 18             	add    $0x18,%esp
	return ;
  802790:	90                   	nop
}
  802791:	c9                   	leave  
  802792:	c3                   	ret    

00802793 <rsttst>:
void rsttst()
{
  802793:	55                   	push   %ebp
  802794:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 21                	push   $0x21
  8027a2:	e8 5d fc ff ff       	call   802404 <syscall>
  8027a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027aa:	90                   	nop
}
  8027ab:	c9                   	leave  
  8027ac:	c3                   	ret    

008027ad <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027ad:	55                   	push   %ebp
  8027ae:	89 e5                	mov    %esp,%ebp
  8027b0:	83 ec 04             	sub    $0x4,%esp
  8027b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8027b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027b9:	8b 55 18             	mov    0x18(%ebp),%edx
  8027bc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027c0:	52                   	push   %edx
  8027c1:	50                   	push   %eax
  8027c2:	ff 75 10             	pushl  0x10(%ebp)
  8027c5:	ff 75 0c             	pushl  0xc(%ebp)
  8027c8:	ff 75 08             	pushl  0x8(%ebp)
  8027cb:	6a 20                	push   $0x20
  8027cd:	e8 32 fc ff ff       	call   802404 <syscall>
  8027d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d5:	90                   	nop
}
  8027d6:	c9                   	leave  
  8027d7:	c3                   	ret    

008027d8 <chktst>:
void chktst(uint32 n)
{
  8027d8:	55                   	push   %ebp
  8027d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027db:	6a 00                	push   $0x0
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	ff 75 08             	pushl  0x8(%ebp)
  8027e6:	6a 22                	push   $0x22
  8027e8:	e8 17 fc ff ff       	call   802404 <syscall>
  8027ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f0:	90                   	nop
}
  8027f1:	c9                   	leave  
  8027f2:	c3                   	ret    

008027f3 <inctst>:

void inctst()
{
  8027f3:	55                   	push   %ebp
  8027f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027f6:	6a 00                	push   $0x0
  8027f8:	6a 00                	push   $0x0
  8027fa:	6a 00                	push   $0x0
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 23                	push   $0x23
  802802:	e8 fd fb ff ff       	call   802404 <syscall>
  802807:	83 c4 18             	add    $0x18,%esp
	return ;
  80280a:	90                   	nop
}
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <gettst>:
uint32 gettst()
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 24                	push   $0x24
  80281c:	e8 e3 fb ff ff       	call   802404 <syscall>
  802821:	83 c4 18             	add    $0x18,%esp
}
  802824:	c9                   	leave  
  802825:	c3                   	ret    

00802826 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802826:	55                   	push   %ebp
  802827:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802829:	6a 00                	push   $0x0
  80282b:	6a 00                	push   $0x0
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 25                	push   $0x25
  802835:	e8 ca fb ff ff       	call   802404 <syscall>
  80283a:	83 c4 18             	add    $0x18,%esp
  80283d:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802842:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802847:	c9                   	leave  
  802848:	c3                   	ret    

00802849 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802849:	55                   	push   %ebp
  80284a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80284c:	8b 45 08             	mov    0x8(%ebp),%eax
  80284f:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802854:	6a 00                	push   $0x0
  802856:	6a 00                	push   $0x0
  802858:	6a 00                	push   $0x0
  80285a:	6a 00                	push   $0x0
  80285c:	ff 75 08             	pushl  0x8(%ebp)
  80285f:	6a 26                	push   $0x26
  802861:	e8 9e fb ff ff       	call   802404 <syscall>
  802866:	83 c4 18             	add    $0x18,%esp
	return ;
  802869:	90                   	nop
}
  80286a:	c9                   	leave  
  80286b:	c3                   	ret    

0080286c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80286c:	55                   	push   %ebp
  80286d:	89 e5                	mov    %esp,%ebp
  80286f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802870:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802873:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802876:	8b 55 0c             	mov    0xc(%ebp),%edx
  802879:	8b 45 08             	mov    0x8(%ebp),%eax
  80287c:	6a 00                	push   $0x0
  80287e:	53                   	push   %ebx
  80287f:	51                   	push   %ecx
  802880:	52                   	push   %edx
  802881:	50                   	push   %eax
  802882:	6a 27                	push   $0x27
  802884:	e8 7b fb ff ff       	call   802404 <syscall>
  802889:	83 c4 18             	add    $0x18,%esp
}
  80288c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80288f:	c9                   	leave  
  802890:	c3                   	ret    

00802891 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802891:	55                   	push   %ebp
  802892:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802894:	8b 55 0c             	mov    0xc(%ebp),%edx
  802897:	8b 45 08             	mov    0x8(%ebp),%eax
  80289a:	6a 00                	push   $0x0
  80289c:	6a 00                	push   $0x0
  80289e:	6a 00                	push   $0x0
  8028a0:	52                   	push   %edx
  8028a1:	50                   	push   %eax
  8028a2:	6a 28                	push   $0x28
  8028a4:	e8 5b fb ff ff       	call   802404 <syscall>
  8028a9:	83 c4 18             	add    $0x18,%esp
}
  8028ac:	c9                   	leave  
  8028ad:	c3                   	ret    

008028ae <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028ae:	55                   	push   %ebp
  8028af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028b1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ba:	6a 00                	push   $0x0
  8028bc:	51                   	push   %ecx
  8028bd:	ff 75 10             	pushl  0x10(%ebp)
  8028c0:	52                   	push   %edx
  8028c1:	50                   	push   %eax
  8028c2:	6a 29                	push   $0x29
  8028c4:	e8 3b fb ff ff       	call   802404 <syscall>
  8028c9:	83 c4 18             	add    $0x18,%esp
}
  8028cc:	c9                   	leave  
  8028cd:	c3                   	ret    

008028ce <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028ce:	55                   	push   %ebp
  8028cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028d1:	6a 00                	push   $0x0
  8028d3:	6a 00                	push   $0x0
  8028d5:	ff 75 10             	pushl  0x10(%ebp)
  8028d8:	ff 75 0c             	pushl  0xc(%ebp)
  8028db:	ff 75 08             	pushl  0x8(%ebp)
  8028de:	6a 12                	push   $0x12
  8028e0:	e8 1f fb ff ff       	call   802404 <syscall>
  8028e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e8:	90                   	nop
}
  8028e9:	c9                   	leave  
  8028ea:	c3                   	ret    

008028eb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028eb:	55                   	push   %ebp
  8028ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f4:	6a 00                	push   $0x0
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	52                   	push   %edx
  8028fb:	50                   	push   %eax
  8028fc:	6a 2a                	push   $0x2a
  8028fe:	e8 01 fb ff ff       	call   802404 <syscall>
  802903:	83 c4 18             	add    $0x18,%esp
	return;
  802906:	90                   	nop
}
  802907:	c9                   	leave  
  802908:	c3                   	ret    

00802909 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 2b                	push   $0x2b
  802918:	e8 e7 fa ff ff       	call   802404 <syscall>
  80291d:	83 c4 18             	add    $0x18,%esp
}
  802920:	c9                   	leave  
  802921:	c3                   	ret    

00802922 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802922:	55                   	push   %ebp
  802923:	89 e5                	mov    %esp,%ebp
  802925:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802928:	83 ec 04             	sub    $0x4,%esp
  80292b:	68 48 40 80 00       	push   $0x804048
  802930:	68 0a 01 00 00       	push   $0x10a
  802935:	68 58 40 80 00       	push   $0x804058
  80293a:	e8 99 e0 ff ff       	call   8009d8 <_panic>

0080293f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80293f:	55                   	push   %ebp
  802940:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	ff 75 0c             	pushl  0xc(%ebp)
  80294b:	ff 75 08             	pushl  0x8(%ebp)
  80294e:	6a 33                	push   $0x33
  802950:	e8 af fa ff ff       	call   802404 <syscall>
  802955:	83 c4 18             	add    $0x18,%esp
	return;
  802958:	90                   	nop
}
  802959:	c9                   	leave  
  80295a:	c3                   	ret    

0080295b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80295b:	55                   	push   %ebp
  80295c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	6a 00                	push   $0x0
  802964:	ff 75 0c             	pushl  0xc(%ebp)
  802967:	ff 75 08             	pushl  0x8(%ebp)
  80296a:	6a 34                	push   $0x34
  80296c:	e8 93 fa ff ff       	call   802404 <syscall>
  802971:	83 c4 18             	add    $0x18,%esp
	return ;
  802974:	90                   	nop
}
  802975:	c9                   	leave  
  802976:	c3                   	ret    

00802977 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802977:	55                   	push   %ebp
  802978:	89 e5                	mov    %esp,%ebp
  80297a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80297d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802984:	eb 36                	jmp    8029bc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802986:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802989:	c1 e0 04             	shl    $0x4,%eax
  80298c:	05 60 50 80 00       	add    $0x805060,%eax
  802991:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802997:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299a:	c1 e0 04             	shl    $0x4,%eax
  80299d:	05 64 50 80 00       	add    $0x805064,%eax
  8029a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ab:	c1 e0 04             	shl    $0x4,%eax
  8029ae:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029b9:	ff 45 fc             	incl   -0x4(%ebp)
  8029bc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029c0:	7e c4                	jle    802986 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029c2:	90                   	nop
  8029c3:	c9                   	leave  
  8029c4:	c3                   	ret    

008029c5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029c5:	55                   	push   %ebp
  8029c6:	89 e5                	mov    %esp,%ebp
  8029c8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029cb:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029d2:	eb 24                	jmp    8029f8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d7:	c1 e0 04             	shl    $0x4,%eax
  8029da:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029df:	8b 00                	mov    (%eax),%eax
  8029e1:	83 ec 04             	sub    $0x4,%esp
  8029e4:	50                   	push   %eax
  8029e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8029e8:	68 68 40 80 00       	push   $0x804068
  8029ed:	e8 b4 e2 ff ff       	call   800ca6 <cprintf>
  8029f2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029f5:	ff 45 f4             	incl   -0xc(%ebp)
  8029f8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029fc:	7e d6                	jle    8029d4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029fe:	90                   	nop
  8029ff:	c9                   	leave  
  802a00:	c3                   	ret    

00802a01 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a01:	55                   	push   %ebp
  802a02:	89 e5                	mov    %esp,%ebp
  802a04:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a07:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0a:	83 e8 0a             	sub    $0xa,%eax
  802a0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a16:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a19:	8a 00                	mov    (%eax),%al
  802a1b:	0f b6 c0             	movzbl %al,%eax
  802a1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a24:	ba 01 00 00 00       	mov    $0x1,%edx
  802a29:	88 c1                	mov    %al,%cl
  802a2b:	d3 e2                	shl    %cl,%edx
  802a2d:	89 d0                	mov    %edx,%eax

}
  802a2f:	c9                   	leave  
  802a30:	c3                   	ret    

00802a31 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a31:	55                   	push   %ebp
  802a32:	89 e5                	mov    %esp,%ebp
  802a34:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a37:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a3b:	75 0a                	jne    802a47 <alloc_block+0x16>
  802a3d:	b8 00 00 00 00       	mov    $0x0,%eax
  802a42:	e9 9e 04 00 00       	jmp    802ee5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a47:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4a:	83 c0 0a             	add    $0xa,%eax
  802a4d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a50:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a57:	eb 1e                	jmp    802a77 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5c:	ba 01 00 00 00       	mov    $0x1,%edx
  802a61:	88 c1                	mov    %al,%cl
  802a63:	d3 e2                	shl    %cl,%edx
  802a65:	89 d0                	mov    %edx,%eax
  802a67:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a6a:	72 08                	jb     802a74 <alloc_block+0x43>
			level=i;
  802a6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a72:	eb 09                	jmp    802a7d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a74:	ff 45 f0             	incl   -0x10(%ebp)
  802a77:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a7b:	7e dc                	jle    802a59 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a7d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a87:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a8a:	eb 23                	jmp    802aaf <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8f:	c1 e0 04             	shl    $0x4,%eax
  802a92:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a97:	8b 00                	mov    (%eax),%eax
  802a99:	85 c0                	test   %eax,%eax
  802a9b:	74 0f                	je     802aac <alloc_block+0x7b>
			found = 1;
  802a9d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802aa4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802aaa:	eb 09                	jmp    802ab5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aac:	ff 45 e4             	incl   -0x1c(%ebp)
  802aaf:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ab3:	7e d7                	jle    802a8c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ab5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ab9:	0f 85 4e 03 00 00    	jne    802e0d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802abf:	e8 57 f2 ff ff       	call   801d1b <create_buddy_space>
  802ac4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ac7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802acb:	75 0a                	jne    802ad7 <alloc_block+0xa6>
  802acd:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad2:	e9 0e 04 00 00       	jmp    802ee5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ad7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ada:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802add:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ae0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ae3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ae6:	05 00 08 00 00       	add    $0x800,%eax
  802aeb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802aee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802af1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802af4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802afb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802afe:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b01:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b04:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b08:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b0b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b0e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b12:	75 14                	jne    802b28 <alloc_block+0xf7>
  802b14:	83 ec 04             	sub    $0x4,%esp
  802b17:	68 78 40 80 00       	push   $0x804078
  802b1c:	6a 5a                	push   $0x5a
  802b1e:	68 9b 40 80 00       	push   $0x80409b
  802b23:	e8 b0 de ff ff       	call   8009d8 <_panic>
  802b28:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b2e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b31:	89 50 02             	mov    %edx,0x2(%eax)
  802b34:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b37:	8b 40 02             	mov    0x2(%eax),%eax
  802b3a:	85 c0                	test   %eax,%eax
  802b3c:	74 0d                	je     802b4b <alloc_block+0x11a>
  802b3e:	a1 10 51 80 00       	mov    0x805110,%eax
  802b43:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b46:	89 50 06             	mov    %edx,0x6(%eax)
  802b49:	eb 08                	jmp    802b53 <alloc_block+0x122>
  802b4b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b4e:	a3 14 51 80 00       	mov    %eax,0x805114
  802b53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b56:	a3 10 51 80 00       	mov    %eax,0x805110
  802b5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b5e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b65:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b6a:	40                   	inc    %eax
  802b6b:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b70:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b74:	75 14                	jne    802b8a <alloc_block+0x159>
  802b76:	83 ec 04             	sub    $0x4,%esp
  802b79:	68 78 40 80 00       	push   $0x804078
  802b7e:	6a 5b                	push   $0x5b
  802b80:	68 9b 40 80 00       	push   $0x80409b
  802b85:	e8 4e de ff ff       	call   8009d8 <_panic>
  802b8a:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b90:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b93:	89 50 02             	mov    %edx,0x2(%eax)
  802b96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b99:	8b 40 02             	mov    0x2(%eax),%eax
  802b9c:	85 c0                	test   %eax,%eax
  802b9e:	74 0d                	je     802bad <alloc_block+0x17c>
  802ba0:	a1 10 51 80 00       	mov    0x805110,%eax
  802ba5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ba8:	89 50 06             	mov    %edx,0x6(%eax)
  802bab:	eb 08                	jmp    802bb5 <alloc_block+0x184>
  802bad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb0:	a3 14 51 80 00       	mov    %eax,0x805114
  802bb5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb8:	a3 10 51 80 00       	mov    %eax,0x805110
  802bbd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bc7:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bcc:	40                   	inc    %eax
  802bcd:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bd2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bd9:	e9 2f 02 00 00       	jmp    802e0d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	05 60 50 80 00       	add    $0x805060,%eax
  802be9:	8b 00                	mov    (%eax),%eax
  802beb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bee:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bf2:	75 14                	jne    802c08 <alloc_block+0x1d7>
  802bf4:	83 ec 04             	sub    $0x4,%esp
  802bf7:	68 b3 40 80 00       	push   $0x8040b3
  802bfc:	6a 62                	push   $0x62
  802bfe:	68 9b 40 80 00       	push   $0x80409b
  802c03:	e8 d0 dd ff ff       	call   8009d8 <_panic>
  802c08:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0b:	8b 40 02             	mov    0x2(%eax),%eax
  802c0e:	85 c0                	test   %eax,%eax
  802c10:	74 11                	je     802c23 <alloc_block+0x1f2>
  802c12:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c15:	8b 40 02             	mov    0x2(%eax),%eax
  802c18:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c1b:	8b 52 06             	mov    0x6(%edx),%edx
  802c1e:	89 50 06             	mov    %edx,0x6(%eax)
  802c21:	eb 14                	jmp    802c37 <alloc_block+0x206>
  802c23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c26:	8b 40 06             	mov    0x6(%eax),%eax
  802c29:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2c:	c1 e2 04             	shl    $0x4,%edx
  802c2f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c35:	89 02                	mov    %eax,(%edx)
  802c37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c3a:	8b 40 06             	mov    0x6(%eax),%eax
  802c3d:	85 c0                	test   %eax,%eax
  802c3f:	74 11                	je     802c52 <alloc_block+0x221>
  802c41:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c44:	8b 40 06             	mov    0x6(%eax),%eax
  802c47:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4a:	8b 52 02             	mov    0x2(%edx),%edx
  802c4d:	89 50 02             	mov    %edx,0x2(%eax)
  802c50:	eb 14                	jmp    802c66 <alloc_block+0x235>
  802c52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c55:	8b 40 02             	mov    0x2(%eax),%eax
  802c58:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c5b:	c1 e2 04             	shl    $0x4,%edx
  802c5e:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c64:	89 02                	mov    %eax,(%edx)
  802c66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c69:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c73:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7d:	c1 e0 04             	shl    $0x4,%eax
  802c80:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c85:	8b 00                	mov    (%eax),%eax
  802c87:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8d:	c1 e0 04             	shl    $0x4,%eax
  802c90:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c95:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9a:	48                   	dec    %eax
  802c9b:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca0:	88 c1                	mov    %al,%cl
  802ca2:	d3 e2                	shl    %cl,%edx
  802ca4:	89 d0                	mov    %edx,%eax
  802ca6:	89 c2                	mov    %eax,%edx
  802ca8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cab:	31 d0                	xor    %edx,%eax
  802cad:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cb0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cbc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cbf:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cc1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cc8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ccf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cda:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cde:	75 14                	jne    802cf4 <alloc_block+0x2c3>
  802ce0:	83 ec 04             	sub    $0x4,%esp
  802ce3:	68 78 40 80 00       	push   $0x804078
  802ce8:	6a 69                	push   $0x69
  802cea:	68 9b 40 80 00       	push   $0x80409b
  802cef:	e8 e4 dc ff ff       	call   8009d8 <_panic>
  802cf4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf7:	48                   	dec    %eax
  802cf8:	c1 e0 04             	shl    $0x4,%eax
  802cfb:	05 60 50 80 00       	add    $0x805060,%eax
  802d00:	8b 10                	mov    (%eax),%edx
  802d02:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d05:	89 50 02             	mov    %edx,0x2(%eax)
  802d08:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d0b:	8b 40 02             	mov    0x2(%eax),%eax
  802d0e:	85 c0                	test   %eax,%eax
  802d10:	74 16                	je     802d28 <alloc_block+0x2f7>
  802d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d15:	48                   	dec    %eax
  802d16:	c1 e0 04             	shl    $0x4,%eax
  802d19:	05 60 50 80 00       	add    $0x805060,%eax
  802d1e:	8b 00                	mov    (%eax),%eax
  802d20:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d23:	89 50 06             	mov    %edx,0x6(%eax)
  802d26:	eb 12                	jmp    802d3a <alloc_block+0x309>
  802d28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2b:	48                   	dec    %eax
  802d2c:	c1 e0 04             	shl    $0x4,%eax
  802d2f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d35:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d38:	89 02                	mov    %eax,(%edx)
  802d3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3d:	48                   	dec    %eax
  802d3e:	c1 e0 04             	shl    $0x4,%eax
  802d41:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d47:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d4a:	89 02                	mov    %eax,(%edx)
  802d4c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d4f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d59:	48                   	dec    %eax
  802d5a:	89 c2                	mov    %eax,%edx
  802d5c:	c1 e2 04             	shl    $0x4,%edx
  802d5f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d65:	8b 12                	mov    (%edx),%edx
  802d67:	42                   	inc    %edx
  802d68:	c1 e0 04             	shl    $0x4,%eax
  802d6b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d70:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d72:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d76:	75 14                	jne    802d8c <alloc_block+0x35b>
  802d78:	83 ec 04             	sub    $0x4,%esp
  802d7b:	68 78 40 80 00       	push   $0x804078
  802d80:	6a 6a                	push   $0x6a
  802d82:	68 9b 40 80 00       	push   $0x80409b
  802d87:	e8 4c dc ff ff       	call   8009d8 <_panic>
  802d8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8f:	48                   	dec    %eax
  802d90:	c1 e0 04             	shl    $0x4,%eax
  802d93:	05 60 50 80 00       	add    $0x805060,%eax
  802d98:	8b 10                	mov    (%eax),%edx
  802d9a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9d:	89 50 02             	mov    %edx,0x2(%eax)
  802da0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da3:	8b 40 02             	mov    0x2(%eax),%eax
  802da6:	85 c0                	test   %eax,%eax
  802da8:	74 16                	je     802dc0 <alloc_block+0x38f>
  802daa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dad:	48                   	dec    %eax
  802dae:	c1 e0 04             	shl    $0x4,%eax
  802db1:	05 60 50 80 00       	add    $0x805060,%eax
  802db6:	8b 00                	mov    (%eax),%eax
  802db8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dbb:	89 50 06             	mov    %edx,0x6(%eax)
  802dbe:	eb 12                	jmp    802dd2 <alloc_block+0x3a1>
  802dc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc3:	48                   	dec    %eax
  802dc4:	c1 e0 04             	shl    $0x4,%eax
  802dc7:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dcd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd0:	89 02                	mov    %eax,(%edx)
  802dd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd5:	48                   	dec    %eax
  802dd6:	c1 e0 04             	shl    $0x4,%eax
  802dd9:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802ddf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de2:	89 02                	mov    %eax,(%edx)
  802de4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df1:	48                   	dec    %eax
  802df2:	89 c2                	mov    %eax,%edx
  802df4:	c1 e2 04             	shl    $0x4,%edx
  802df7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802dfd:	8b 12                	mov    (%edx),%edx
  802dff:	42                   	inc    %edx
  802e00:	c1 e0 04             	shl    $0x4,%eax
  802e03:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e08:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e0a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e10:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e13:	0f 87 c5 fd ff ff    	ja     802bde <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1c:	c1 e0 04             	shl    $0x4,%eax
  802e1f:	05 60 50 80 00       	add    $0x805060,%eax
  802e24:	8b 00                	mov    (%eax),%eax
  802e26:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e29:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e2d:	75 14                	jne    802e43 <alloc_block+0x412>
  802e2f:	83 ec 04             	sub    $0x4,%esp
  802e32:	68 b3 40 80 00       	push   $0x8040b3
  802e37:	6a 6e                	push   $0x6e
  802e39:	68 9b 40 80 00       	push   $0x80409b
  802e3e:	e8 95 db ff ff       	call   8009d8 <_panic>
  802e43:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e46:	8b 40 02             	mov    0x2(%eax),%eax
  802e49:	85 c0                	test   %eax,%eax
  802e4b:	74 11                	je     802e5e <alloc_block+0x42d>
  802e4d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e50:	8b 40 02             	mov    0x2(%eax),%eax
  802e53:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e56:	8b 52 06             	mov    0x6(%edx),%edx
  802e59:	89 50 06             	mov    %edx,0x6(%eax)
  802e5c:	eb 14                	jmp    802e72 <alloc_block+0x441>
  802e5e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e61:	8b 40 06             	mov    0x6(%eax),%eax
  802e64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e67:	c1 e2 04             	shl    $0x4,%edx
  802e6a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e70:	89 02                	mov    %eax,(%edx)
  802e72:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e75:	8b 40 06             	mov    0x6(%eax),%eax
  802e78:	85 c0                	test   %eax,%eax
  802e7a:	74 11                	je     802e8d <alloc_block+0x45c>
  802e7c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e7f:	8b 40 06             	mov    0x6(%eax),%eax
  802e82:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e85:	8b 52 02             	mov    0x2(%edx),%edx
  802e88:	89 50 02             	mov    %edx,0x2(%eax)
  802e8b:	eb 14                	jmp    802ea1 <alloc_block+0x470>
  802e8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e90:	8b 40 02             	mov    0x2(%eax),%eax
  802e93:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e96:	c1 e2 04             	shl    $0x4,%edx
  802e99:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e9f:	89 02                	mov    %eax,(%edx)
  802ea1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802eab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb8:	c1 e0 04             	shl    $0x4,%eax
  802ebb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ec0:	8b 00                	mov    (%eax),%eax
  802ec2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ec5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec8:	c1 e0 04             	shl    $0x4,%eax
  802ecb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ed0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ed2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ed9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802edc:	83 c0 0a             	add    $0xa,%eax
  802edf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ee2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ee5:	c9                   	leave  
  802ee6:	c3                   	ret    

00802ee7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ee7:	55                   	push   %ebp
  802ee8:	89 e5                	mov    %esp,%ebp
  802eea:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802eed:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef0:	83 e8 0a             	sub    $0xa,%eax
  802ef3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ef6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ef9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802efc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eff:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f03:	e9 1a 01 00 00       	jmp    803022 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0b:	83 c0 0a             	add    $0xa,%eax
  802f0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f11:	ff 75 ec             	pushl  -0x14(%ebp)
  802f14:	e8 e8 fa ff ff       	call   802a01 <get_block_size>
  802f19:	83 c4 04             	add    $0x4,%esp
  802f1c:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f1f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f22:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f25:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f28:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2b:	8a 40 01             	mov    0x1(%eax),%al
  802f2e:	3c 01                	cmp    $0x1,%al
  802f30:	0f 85 f9 00 00 00    	jne    80302f <free_block+0x148>
  802f36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f39:	8a 10                	mov    (%eax),%dl
  802f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3e:	8a 00                	mov    (%eax),%al
  802f40:	38 c2                	cmp    %al,%dl
  802f42:	0f 85 e7 00 00 00    	jne    80302f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f48:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f4b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f4e:	73 06                	jae    802f56 <free_block+0x6f>
  802f50:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f53:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f56:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f5a:	75 17                	jne    802f73 <free_block+0x8c>
  802f5c:	83 ec 04             	sub    $0x4,%esp
  802f5f:	68 b3 40 80 00       	push   $0x8040b3
  802f64:	68 83 00 00 00       	push   $0x83
  802f69:	68 9b 40 80 00       	push   $0x80409b
  802f6e:	e8 65 da ff ff       	call   8009d8 <_panic>
  802f73:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f76:	8b 40 02             	mov    0x2(%eax),%eax
  802f79:	85 c0                	test   %eax,%eax
  802f7b:	74 11                	je     802f8e <free_block+0xa7>
  802f7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f80:	8b 40 02             	mov    0x2(%eax),%eax
  802f83:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f86:	8b 52 06             	mov    0x6(%edx),%edx
  802f89:	89 50 06             	mov    %edx,0x6(%eax)
  802f8c:	eb 19                	jmp    802fa7 <free_block+0xc0>
  802f8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f91:	8a 00                	mov    (%eax),%al
  802f93:	0f b6 d0             	movzbl %al,%edx
  802f96:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f99:	8b 40 06             	mov    0x6(%eax),%eax
  802f9c:	c1 e2 04             	shl    $0x4,%edx
  802f9f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fa5:	89 02                	mov    %eax,(%edx)
  802fa7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802faa:	8b 40 06             	mov    0x6(%eax),%eax
  802fad:	85 c0                	test   %eax,%eax
  802faf:	74 11                	je     802fc2 <free_block+0xdb>
  802fb1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb4:	8b 40 06             	mov    0x6(%eax),%eax
  802fb7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fba:	8b 52 02             	mov    0x2(%edx),%edx
  802fbd:	89 50 02             	mov    %edx,0x2(%eax)
  802fc0:	eb 19                	jmp    802fdb <free_block+0xf4>
  802fc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc5:	8a 00                	mov    (%eax),%al
  802fc7:	0f b6 d0             	movzbl %al,%edx
  802fca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcd:	8b 40 02             	mov    0x2(%eax),%eax
  802fd0:	c1 e2 04             	shl    $0x4,%edx
  802fd3:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fd9:	89 02                	mov    %eax,(%edx)
  802fdb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fde:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fe5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff2:	8a 00                	mov    (%eax),%al
  802ff4:	0f b6 c0             	movzbl %al,%eax
  802ff7:	89 c2                	mov    %eax,%edx
  802ff9:	c1 e2 04             	shl    $0x4,%edx
  802ffc:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803002:	8b 12                	mov    (%edx),%edx
  803004:	4a                   	dec    %edx
  803005:	c1 e0 04             	shl    $0x4,%eax
  803008:	05 6c 50 80 00       	add    $0x80506c,%eax
  80300d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80300f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803012:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803015:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803018:	8a 00                	mov    (%eax),%al
  80301a:	8d 50 01             	lea    0x1(%eax),%edx
  80301d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803020:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803025:	8a 00                	mov    (%eax),%al
  803027:	3c 0b                	cmp    $0xb,%al
  803029:	0f 86 d9 fe ff ff    	jbe    802f08 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80302f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803032:	8a 00                	mov    (%eax),%al
  803034:	3c 0b                	cmp    $0xb,%al
  803036:	76 1c                	jbe    803054 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803038:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80303b:	83 c0 0a             	add    $0xa,%eax
  80303e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803041:	83 ec 0c             	sub    $0xc,%esp
  803044:	ff 75 e0             	pushl  -0x20(%ebp)
  803047:	e8 19 ed ff ff       	call   801d65 <delete_buddy_space>
  80304c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80304f:	e9 af 00 00 00       	jmp    803103 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803054:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803058:	75 17                	jne    803071 <free_block+0x18a>
  80305a:	83 ec 04             	sub    $0x4,%esp
  80305d:	68 78 40 80 00       	push   $0x804078
  803062:	68 8d 00 00 00       	push   $0x8d
  803067:	68 9b 40 80 00       	push   $0x80409b
  80306c:	e8 67 d9 ff ff       	call   8009d8 <_panic>
  803071:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803074:	8a 00                	mov    (%eax),%al
  803076:	0f b6 c0             	movzbl %al,%eax
  803079:	c1 e0 04             	shl    $0x4,%eax
  80307c:	05 60 50 80 00       	add    $0x805060,%eax
  803081:	8b 10                	mov    (%eax),%edx
  803083:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803086:	89 50 02             	mov    %edx,0x2(%eax)
  803089:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308c:	8b 40 02             	mov    0x2(%eax),%eax
  80308f:	85 c0                	test   %eax,%eax
  803091:	74 1a                	je     8030ad <free_block+0x1c6>
  803093:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803096:	8a 00                	mov    (%eax),%al
  803098:	0f b6 c0             	movzbl %al,%eax
  80309b:	c1 e0 04             	shl    $0x4,%eax
  80309e:	05 60 50 80 00       	add    $0x805060,%eax
  8030a3:	8b 00                	mov    (%eax),%eax
  8030a5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030a8:	89 50 06             	mov    %edx,0x6(%eax)
  8030ab:	eb 16                	jmp    8030c3 <free_block+0x1dc>
  8030ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b0:	8a 00                	mov    (%eax),%al
  8030b2:	0f b6 c0             	movzbl %al,%eax
  8030b5:	c1 e0 04             	shl    $0x4,%eax
  8030b8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c1:	89 02                	mov    %eax,(%edx)
  8030c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	0f b6 c0             	movzbl %al,%eax
  8030cb:	c1 e0 04             	shl    $0x4,%eax
  8030ce:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d7:	89 02                	mov    %eax,(%edx)
  8030d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030dc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e6:	8a 00                	mov    (%eax),%al
  8030e8:	0f b6 c0             	movzbl %al,%eax
  8030eb:	89 c2                	mov    %eax,%edx
  8030ed:	c1 e2 04             	shl    $0x4,%edx
  8030f0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030f6:	8b 12                	mov    (%edx),%edx
  8030f8:	42                   	inc    %edx
  8030f9:	c1 e0 04             	shl    $0x4,%eax
  8030fc:	05 6c 50 80 00       	add    $0x80506c,%eax
  803101:	89 10                	mov    %edx,(%eax)
}
  803103:	90                   	nop
  803104:	c9                   	leave  
  803105:	c3                   	ret    

00803106 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803106:	55                   	push   %ebp
  803107:	89 e5                	mov    %esp,%ebp
  803109:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80310c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803110:	75 13                	jne    803125 <realloc_block+0x1f>
  803112:	83 ec 0c             	sub    $0xc,%esp
  803115:	ff 75 0c             	pushl  0xc(%ebp)
  803118:	e8 14 f9 ff ff       	call   802a31 <alloc_block>
  80311d:	83 c4 10             	add    $0x10,%esp
  803120:	e9 a7 03 00 00       	jmp    8034cc <realloc_block+0x3c6>
	if(newSize==0){
  803125:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803129:	75 18                	jne    803143 <realloc_block+0x3d>
		free_block(va);
  80312b:	83 ec 0c             	sub    $0xc,%esp
  80312e:	ff 75 08             	pushl  0x8(%ebp)
  803131:	e8 b1 fd ff ff       	call   802ee7 <free_block>
  803136:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803139:	b8 00 00 00 00       	mov    $0x0,%eax
  80313e:	e9 89 03 00 00       	jmp    8034cc <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803143:	8b 45 08             	mov    0x8(%ebp),%eax
  803146:	83 e8 0a             	sub    $0xa,%eax
  803149:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80314c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80314f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803152:	8b 45 0c             	mov    0xc(%ebp),%eax
  803155:	83 c0 0a             	add    $0xa,%eax
  803158:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80315b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803162:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803169:	eb 1e                	jmp    803189 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80316b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316e:	ba 01 00 00 00       	mov    $0x1,%edx
  803173:	88 c1                	mov    %al,%cl
  803175:	d3 e2                	shl    %cl,%edx
  803177:	89 d0                	mov    %edx,%eax
  803179:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80317c:	72 08                	jb     803186 <realloc_block+0x80>
			needed_level=i;
  80317e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803181:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803184:	eb 09                	jmp    80318f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803186:	ff 45 f0             	incl   -0x10(%ebp)
  803189:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80318d:	7e dc                	jle    80316b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80318f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803193:	75 0a                	jne    80319f <realloc_block+0x99>
  803195:	b8 00 00 00 00       	mov    $0x0,%eax
  80319a:	e9 2d 03 00 00       	jmp    8034cc <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80319f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a2:	8a 00                	mov    (%eax),%al
  8031a4:	0f b6 c0             	movzbl %al,%eax
  8031a7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031aa:	0f 8c 0b 01 00 00    	jl     8032bb <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8031b0:	e9 ed 00 00 00       	jmp    8032a2 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8031b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b8:	8a 00                	mov    (%eax),%al
  8031ba:	0f b6 c0             	movzbl %al,%eax
  8031bd:	48                   	dec    %eax
  8031be:	ba 01 00 00 00       	mov    $0x1,%edx
  8031c3:	88 c1                	mov    %al,%cl
  8031c5:	d3 e2                	shl    %cl,%edx
  8031c7:	89 d0                	mov    %edx,%eax
  8031c9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031cc:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031cf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031d2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d8:	8a 00                	mov    (%eax),%al
  8031da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e5:	8a 10                	mov    (%eax),%dl
  8031e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ea:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ef:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031f3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031f7:	75 17                	jne    803210 <realloc_block+0x10a>
  8031f9:	83 ec 04             	sub    $0x4,%esp
  8031fc:	68 78 40 80 00       	push   $0x804078
  803201:	68 b4 00 00 00       	push   $0xb4
  803206:	68 9b 40 80 00       	push   $0x80409b
  80320b:	e8 c8 d7 ff ff       	call   8009d8 <_panic>
  803210:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803213:	8a 00                	mov    (%eax),%al
  803215:	0f b6 c0             	movzbl %al,%eax
  803218:	c1 e0 04             	shl    $0x4,%eax
  80321b:	05 60 50 80 00       	add    $0x805060,%eax
  803220:	8b 10                	mov    (%eax),%edx
  803222:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803225:	89 50 02             	mov    %edx,0x2(%eax)
  803228:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80322b:	8b 40 02             	mov    0x2(%eax),%eax
  80322e:	85 c0                	test   %eax,%eax
  803230:	74 1a                	je     80324c <realloc_block+0x146>
  803232:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803235:	8a 00                	mov    (%eax),%al
  803237:	0f b6 c0             	movzbl %al,%eax
  80323a:	c1 e0 04             	shl    $0x4,%eax
  80323d:	05 60 50 80 00       	add    $0x805060,%eax
  803242:	8b 00                	mov    (%eax),%eax
  803244:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803247:	89 50 06             	mov    %edx,0x6(%eax)
  80324a:	eb 16                	jmp    803262 <realloc_block+0x15c>
  80324c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80324f:	8a 00                	mov    (%eax),%al
  803251:	0f b6 c0             	movzbl %al,%eax
  803254:	c1 e0 04             	shl    $0x4,%eax
  803257:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80325d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803260:	89 02                	mov    %eax,(%edx)
  803262:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803265:	8a 00                	mov    (%eax),%al
  803267:	0f b6 c0             	movzbl %al,%eax
  80326a:	c1 e0 04             	shl    $0x4,%eax
  80326d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803273:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803276:	89 02                	mov    %eax,(%edx)
  803278:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80327b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803282:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803285:	8a 00                	mov    (%eax),%al
  803287:	0f b6 c0             	movzbl %al,%eax
  80328a:	89 c2                	mov    %eax,%edx
  80328c:	c1 e2 04             	shl    $0x4,%edx
  80328f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803295:	8b 12                	mov    (%edx),%edx
  803297:	42                   	inc    %edx
  803298:	c1 e0 04             	shl    $0x4,%eax
  80329b:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032a0:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8032a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a5:	8a 00                	mov    (%eax),%al
  8032a7:	0f b6 c0             	movzbl %al,%eax
  8032aa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032ad:	0f 8f 02 ff ff ff    	jg     8031b5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8032b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8032b6:	e9 11 02 00 00       	jmp    8034cc <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8032bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032be:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032c4:	8a 00                	mov    (%eax),%al
  8032c6:	0f b6 c0             	movzbl %al,%eax
  8032c9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032cc:	eb 42                	jmp    803310 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d1:	ba 01 00 00 00       	mov    $0x1,%edx
  8032d6:	88 c1                	mov    %al,%cl
  8032d8:	d3 e2                	shl    %cl,%edx
  8032da:	89 d0                	mov    %edx,%eax
  8032dc:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032df:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032e2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032e5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032e8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032eb:	8a 40 01             	mov    0x1(%eax),%al
  8032ee:	3c 01                	cmp    $0x1,%al
  8032f0:	75 26                	jne    803318 <realloc_block+0x212>
  8032f2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032f5:	8a 00                	mov    (%eax),%al
  8032f7:	0f b6 c0             	movzbl %al,%eax
  8032fa:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032fd:	75 19                	jne    803318 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8032ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803302:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803305:	73 06                	jae    80330d <realloc_block+0x207>
  803307:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80330a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80330d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803310:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803313:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803316:	7c b6                	jl     8032ce <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803318:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80331b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80331e:	0f 85 56 01 00 00    	jne    80347a <realloc_block+0x374>
		check_address=address;
  803324:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803327:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80332a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80332d:	8a 00                	mov    (%eax),%al
  80332f:	0f b6 c0             	movzbl %al,%eax
  803332:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803335:	e9 e4 00 00 00       	jmp    80341e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80333a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80333d:	ba 01 00 00 00       	mov    $0x1,%edx
  803342:	88 c1                	mov    %al,%cl
  803344:	d3 e2                	shl    %cl,%edx
  803346:	89 d0                	mov    %edx,%eax
  803348:	33 45 ec             	xor    -0x14(%ebp),%eax
  80334b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80334e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803351:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803354:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803358:	75 17                	jne    803371 <realloc_block+0x26b>
  80335a:	83 ec 04             	sub    $0x4,%esp
  80335d:	68 b3 40 80 00       	push   $0x8040b3
  803362:	68 ca 00 00 00       	push   $0xca
  803367:	68 9b 40 80 00       	push   $0x80409b
  80336c:	e8 67 d6 ff ff       	call   8009d8 <_panic>
  803371:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803374:	8b 40 02             	mov    0x2(%eax),%eax
  803377:	85 c0                	test   %eax,%eax
  803379:	74 11                	je     80338c <realloc_block+0x286>
  80337b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80337e:	8b 40 02             	mov    0x2(%eax),%eax
  803381:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803384:	8b 52 06             	mov    0x6(%edx),%edx
  803387:	89 50 06             	mov    %edx,0x6(%eax)
  80338a:	eb 19                	jmp    8033a5 <realloc_block+0x29f>
  80338c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80338f:	8a 00                	mov    (%eax),%al
  803391:	0f b6 d0             	movzbl %al,%edx
  803394:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803397:	8b 40 06             	mov    0x6(%eax),%eax
  80339a:	c1 e2 04             	shl    $0x4,%edx
  80339d:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8033a3:	89 02                	mov    %eax,(%edx)
  8033a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a8:	8b 40 06             	mov    0x6(%eax),%eax
  8033ab:	85 c0                	test   %eax,%eax
  8033ad:	74 11                	je     8033c0 <realloc_block+0x2ba>
  8033af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b2:	8b 40 06             	mov    0x6(%eax),%eax
  8033b5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033b8:	8b 52 02             	mov    0x2(%edx),%edx
  8033bb:	89 50 02             	mov    %edx,0x2(%eax)
  8033be:	eb 19                	jmp    8033d9 <realloc_block+0x2d3>
  8033c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c3:	8a 00                	mov    (%eax),%al
  8033c5:	0f b6 d0             	movzbl %al,%edx
  8033c8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033cb:	8b 40 02             	mov    0x2(%eax),%eax
  8033ce:	c1 e2 04             	shl    $0x4,%edx
  8033d1:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033d7:	89 02                	mov    %eax,(%edx)
  8033d9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033dc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033e3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033e6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033ed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033f0:	8a 00                	mov    (%eax),%al
  8033f2:	0f b6 c0             	movzbl %al,%eax
  8033f5:	89 c2                	mov    %eax,%edx
  8033f7:	c1 e2 04             	shl    $0x4,%edx
  8033fa:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803400:	8b 12                	mov    (%edx),%edx
  803402:	4a                   	dec    %edx
  803403:	c1 e0 04             	shl    $0x4,%eax
  803406:	05 6c 50 80 00       	add    $0x80506c,%eax
  80340b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80340d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803410:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803413:	73 06                	jae    80341b <realloc_block+0x315>
  803415:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803418:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80341b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80341e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803421:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803424:	0f 8c 10 ff ff ff    	jl     80333a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80342a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80342d:	83 c0 0a             	add    $0xa,%eax
  803430:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803433:	8b 45 08             	mov    0x8(%ebp),%eax
  803436:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803439:	74 23                	je     80345e <realloc_block+0x358>
  80343b:	83 ec 0c             	sub    $0xc,%esp
  80343e:	ff 75 08             	pushl  0x8(%ebp)
  803441:	e8 bb f5 ff ff       	call   802a01 <get_block_size>
  803446:	83 c4 10             	add    $0x10,%esp
  803449:	83 e8 0a             	sub    $0xa,%eax
  80344c:	83 ec 04             	sub    $0x4,%esp
  80344f:	50                   	push   %eax
  803450:	ff 75 08             	pushl  0x8(%ebp)
  803453:	ff 75 c0             	pushl  -0x40(%ebp)
  803456:	e8 2d e2 ff ff       	call   801688 <memmove>
  80345b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80345e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803461:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803464:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803467:	88 c2                	mov    %al,%dl
  803469:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80346c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80346e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803471:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803475:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803478:	eb 52                	jmp    8034cc <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80347a:	83 ec 0c             	sub    $0xc,%esp
  80347d:	ff 75 0c             	pushl  0xc(%ebp)
  803480:	e8 ac f5 ff ff       	call   802a31 <alloc_block>
  803485:	83 c4 10             	add    $0x10,%esp
  803488:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80348b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80348f:	74 36                	je     8034c7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803491:	83 ec 0c             	sub    $0xc,%esp
  803494:	ff 75 08             	pushl  0x8(%ebp)
  803497:	e8 65 f5 ff ff       	call   802a01 <get_block_size>
  80349c:	83 c4 10             	add    $0x10,%esp
  80349f:	83 e8 0a             	sub    $0xa,%eax
  8034a2:	83 ec 04             	sub    $0x4,%esp
  8034a5:	50                   	push   %eax
  8034a6:	ff 75 08             	pushl  0x8(%ebp)
  8034a9:	ff 75 b8             	pushl  -0x48(%ebp)
  8034ac:	e8 5f e1 ff ff       	call   801610 <memcpy>
  8034b1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8034b4:	83 ec 0c             	sub    $0xc,%esp
  8034b7:	ff 75 08             	pushl  0x8(%ebp)
  8034ba:	e8 28 fa ff ff       	call   802ee7 <free_block>
  8034bf:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034c2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034c5:	eb 05                	jmp    8034cc <realloc_block+0x3c6>
	}
	return NULL;
  8034c7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034cc:	c9                   	leave  
  8034cd:	c3                   	ret    
  8034ce:	66 90                	xchg   %ax,%ax

008034d0 <__udivdi3>:
  8034d0:	55                   	push   %ebp
  8034d1:	57                   	push   %edi
  8034d2:	56                   	push   %esi
  8034d3:	53                   	push   %ebx
  8034d4:	83 ec 1c             	sub    $0x1c,%esp
  8034d7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034db:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034df:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034e3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034e7:	89 ca                	mov    %ecx,%edx
  8034e9:	89 f8                	mov    %edi,%eax
  8034eb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034ef:	85 f6                	test   %esi,%esi
  8034f1:	75 2d                	jne    803520 <__udivdi3+0x50>
  8034f3:	39 cf                	cmp    %ecx,%edi
  8034f5:	77 65                	ja     80355c <__udivdi3+0x8c>
  8034f7:	89 fd                	mov    %edi,%ebp
  8034f9:	85 ff                	test   %edi,%edi
  8034fb:	75 0b                	jne    803508 <__udivdi3+0x38>
  8034fd:	b8 01 00 00 00       	mov    $0x1,%eax
  803502:	31 d2                	xor    %edx,%edx
  803504:	f7 f7                	div    %edi
  803506:	89 c5                	mov    %eax,%ebp
  803508:	31 d2                	xor    %edx,%edx
  80350a:	89 c8                	mov    %ecx,%eax
  80350c:	f7 f5                	div    %ebp
  80350e:	89 c1                	mov    %eax,%ecx
  803510:	89 d8                	mov    %ebx,%eax
  803512:	f7 f5                	div    %ebp
  803514:	89 cf                	mov    %ecx,%edi
  803516:	89 fa                	mov    %edi,%edx
  803518:	83 c4 1c             	add    $0x1c,%esp
  80351b:	5b                   	pop    %ebx
  80351c:	5e                   	pop    %esi
  80351d:	5f                   	pop    %edi
  80351e:	5d                   	pop    %ebp
  80351f:	c3                   	ret    
  803520:	39 ce                	cmp    %ecx,%esi
  803522:	77 28                	ja     80354c <__udivdi3+0x7c>
  803524:	0f bd fe             	bsr    %esi,%edi
  803527:	83 f7 1f             	xor    $0x1f,%edi
  80352a:	75 40                	jne    80356c <__udivdi3+0x9c>
  80352c:	39 ce                	cmp    %ecx,%esi
  80352e:	72 0a                	jb     80353a <__udivdi3+0x6a>
  803530:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803534:	0f 87 9e 00 00 00    	ja     8035d8 <__udivdi3+0x108>
  80353a:	b8 01 00 00 00       	mov    $0x1,%eax
  80353f:	89 fa                	mov    %edi,%edx
  803541:	83 c4 1c             	add    $0x1c,%esp
  803544:	5b                   	pop    %ebx
  803545:	5e                   	pop    %esi
  803546:	5f                   	pop    %edi
  803547:	5d                   	pop    %ebp
  803548:	c3                   	ret    
  803549:	8d 76 00             	lea    0x0(%esi),%esi
  80354c:	31 ff                	xor    %edi,%edi
  80354e:	31 c0                	xor    %eax,%eax
  803550:	89 fa                	mov    %edi,%edx
  803552:	83 c4 1c             	add    $0x1c,%esp
  803555:	5b                   	pop    %ebx
  803556:	5e                   	pop    %esi
  803557:	5f                   	pop    %edi
  803558:	5d                   	pop    %ebp
  803559:	c3                   	ret    
  80355a:	66 90                	xchg   %ax,%ax
  80355c:	89 d8                	mov    %ebx,%eax
  80355e:	f7 f7                	div    %edi
  803560:	31 ff                	xor    %edi,%edi
  803562:	89 fa                	mov    %edi,%edx
  803564:	83 c4 1c             	add    $0x1c,%esp
  803567:	5b                   	pop    %ebx
  803568:	5e                   	pop    %esi
  803569:	5f                   	pop    %edi
  80356a:	5d                   	pop    %ebp
  80356b:	c3                   	ret    
  80356c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803571:	89 eb                	mov    %ebp,%ebx
  803573:	29 fb                	sub    %edi,%ebx
  803575:	89 f9                	mov    %edi,%ecx
  803577:	d3 e6                	shl    %cl,%esi
  803579:	89 c5                	mov    %eax,%ebp
  80357b:	88 d9                	mov    %bl,%cl
  80357d:	d3 ed                	shr    %cl,%ebp
  80357f:	89 e9                	mov    %ebp,%ecx
  803581:	09 f1                	or     %esi,%ecx
  803583:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803587:	89 f9                	mov    %edi,%ecx
  803589:	d3 e0                	shl    %cl,%eax
  80358b:	89 c5                	mov    %eax,%ebp
  80358d:	89 d6                	mov    %edx,%esi
  80358f:	88 d9                	mov    %bl,%cl
  803591:	d3 ee                	shr    %cl,%esi
  803593:	89 f9                	mov    %edi,%ecx
  803595:	d3 e2                	shl    %cl,%edx
  803597:	8b 44 24 08          	mov    0x8(%esp),%eax
  80359b:	88 d9                	mov    %bl,%cl
  80359d:	d3 e8                	shr    %cl,%eax
  80359f:	09 c2                	or     %eax,%edx
  8035a1:	89 d0                	mov    %edx,%eax
  8035a3:	89 f2                	mov    %esi,%edx
  8035a5:	f7 74 24 0c          	divl   0xc(%esp)
  8035a9:	89 d6                	mov    %edx,%esi
  8035ab:	89 c3                	mov    %eax,%ebx
  8035ad:	f7 e5                	mul    %ebp
  8035af:	39 d6                	cmp    %edx,%esi
  8035b1:	72 19                	jb     8035cc <__udivdi3+0xfc>
  8035b3:	74 0b                	je     8035c0 <__udivdi3+0xf0>
  8035b5:	89 d8                	mov    %ebx,%eax
  8035b7:	31 ff                	xor    %edi,%edi
  8035b9:	e9 58 ff ff ff       	jmp    803516 <__udivdi3+0x46>
  8035be:	66 90                	xchg   %ax,%ax
  8035c0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8035c4:	89 f9                	mov    %edi,%ecx
  8035c6:	d3 e2                	shl    %cl,%edx
  8035c8:	39 c2                	cmp    %eax,%edx
  8035ca:	73 e9                	jae    8035b5 <__udivdi3+0xe5>
  8035cc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8035cf:	31 ff                	xor    %edi,%edi
  8035d1:	e9 40 ff ff ff       	jmp    803516 <__udivdi3+0x46>
  8035d6:	66 90                	xchg   %ax,%ax
  8035d8:	31 c0                	xor    %eax,%eax
  8035da:	e9 37 ff ff ff       	jmp    803516 <__udivdi3+0x46>
  8035df:	90                   	nop

008035e0 <__umoddi3>:
  8035e0:	55                   	push   %ebp
  8035e1:	57                   	push   %edi
  8035e2:	56                   	push   %esi
  8035e3:	53                   	push   %ebx
  8035e4:	83 ec 1c             	sub    $0x1c,%esp
  8035e7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035eb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035ef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035f3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035f7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035fb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035ff:	89 f3                	mov    %esi,%ebx
  803601:	89 fa                	mov    %edi,%edx
  803603:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803607:	89 34 24             	mov    %esi,(%esp)
  80360a:	85 c0                	test   %eax,%eax
  80360c:	75 1a                	jne    803628 <__umoddi3+0x48>
  80360e:	39 f7                	cmp    %esi,%edi
  803610:	0f 86 a2 00 00 00    	jbe    8036b8 <__umoddi3+0xd8>
  803616:	89 c8                	mov    %ecx,%eax
  803618:	89 f2                	mov    %esi,%edx
  80361a:	f7 f7                	div    %edi
  80361c:	89 d0                	mov    %edx,%eax
  80361e:	31 d2                	xor    %edx,%edx
  803620:	83 c4 1c             	add    $0x1c,%esp
  803623:	5b                   	pop    %ebx
  803624:	5e                   	pop    %esi
  803625:	5f                   	pop    %edi
  803626:	5d                   	pop    %ebp
  803627:	c3                   	ret    
  803628:	39 f0                	cmp    %esi,%eax
  80362a:	0f 87 ac 00 00 00    	ja     8036dc <__umoddi3+0xfc>
  803630:	0f bd e8             	bsr    %eax,%ebp
  803633:	83 f5 1f             	xor    $0x1f,%ebp
  803636:	0f 84 ac 00 00 00    	je     8036e8 <__umoddi3+0x108>
  80363c:	bf 20 00 00 00       	mov    $0x20,%edi
  803641:	29 ef                	sub    %ebp,%edi
  803643:	89 fe                	mov    %edi,%esi
  803645:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803649:	89 e9                	mov    %ebp,%ecx
  80364b:	d3 e0                	shl    %cl,%eax
  80364d:	89 d7                	mov    %edx,%edi
  80364f:	89 f1                	mov    %esi,%ecx
  803651:	d3 ef                	shr    %cl,%edi
  803653:	09 c7                	or     %eax,%edi
  803655:	89 e9                	mov    %ebp,%ecx
  803657:	d3 e2                	shl    %cl,%edx
  803659:	89 14 24             	mov    %edx,(%esp)
  80365c:	89 d8                	mov    %ebx,%eax
  80365e:	d3 e0                	shl    %cl,%eax
  803660:	89 c2                	mov    %eax,%edx
  803662:	8b 44 24 08          	mov    0x8(%esp),%eax
  803666:	d3 e0                	shl    %cl,%eax
  803668:	89 44 24 04          	mov    %eax,0x4(%esp)
  80366c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803670:	89 f1                	mov    %esi,%ecx
  803672:	d3 e8                	shr    %cl,%eax
  803674:	09 d0                	or     %edx,%eax
  803676:	d3 eb                	shr    %cl,%ebx
  803678:	89 da                	mov    %ebx,%edx
  80367a:	f7 f7                	div    %edi
  80367c:	89 d3                	mov    %edx,%ebx
  80367e:	f7 24 24             	mull   (%esp)
  803681:	89 c6                	mov    %eax,%esi
  803683:	89 d1                	mov    %edx,%ecx
  803685:	39 d3                	cmp    %edx,%ebx
  803687:	0f 82 87 00 00 00    	jb     803714 <__umoddi3+0x134>
  80368d:	0f 84 91 00 00 00    	je     803724 <__umoddi3+0x144>
  803693:	8b 54 24 04          	mov    0x4(%esp),%edx
  803697:	29 f2                	sub    %esi,%edx
  803699:	19 cb                	sbb    %ecx,%ebx
  80369b:	89 d8                	mov    %ebx,%eax
  80369d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8036a1:	d3 e0                	shl    %cl,%eax
  8036a3:	89 e9                	mov    %ebp,%ecx
  8036a5:	d3 ea                	shr    %cl,%edx
  8036a7:	09 d0                	or     %edx,%eax
  8036a9:	89 e9                	mov    %ebp,%ecx
  8036ab:	d3 eb                	shr    %cl,%ebx
  8036ad:	89 da                	mov    %ebx,%edx
  8036af:	83 c4 1c             	add    $0x1c,%esp
  8036b2:	5b                   	pop    %ebx
  8036b3:	5e                   	pop    %esi
  8036b4:	5f                   	pop    %edi
  8036b5:	5d                   	pop    %ebp
  8036b6:	c3                   	ret    
  8036b7:	90                   	nop
  8036b8:	89 fd                	mov    %edi,%ebp
  8036ba:	85 ff                	test   %edi,%edi
  8036bc:	75 0b                	jne    8036c9 <__umoddi3+0xe9>
  8036be:	b8 01 00 00 00       	mov    $0x1,%eax
  8036c3:	31 d2                	xor    %edx,%edx
  8036c5:	f7 f7                	div    %edi
  8036c7:	89 c5                	mov    %eax,%ebp
  8036c9:	89 f0                	mov    %esi,%eax
  8036cb:	31 d2                	xor    %edx,%edx
  8036cd:	f7 f5                	div    %ebp
  8036cf:	89 c8                	mov    %ecx,%eax
  8036d1:	f7 f5                	div    %ebp
  8036d3:	89 d0                	mov    %edx,%eax
  8036d5:	e9 44 ff ff ff       	jmp    80361e <__umoddi3+0x3e>
  8036da:	66 90                	xchg   %ax,%ax
  8036dc:	89 c8                	mov    %ecx,%eax
  8036de:	89 f2                	mov    %esi,%edx
  8036e0:	83 c4 1c             	add    $0x1c,%esp
  8036e3:	5b                   	pop    %ebx
  8036e4:	5e                   	pop    %esi
  8036e5:	5f                   	pop    %edi
  8036e6:	5d                   	pop    %ebp
  8036e7:	c3                   	ret    
  8036e8:	3b 04 24             	cmp    (%esp),%eax
  8036eb:	72 06                	jb     8036f3 <__umoddi3+0x113>
  8036ed:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036f1:	77 0f                	ja     803702 <__umoddi3+0x122>
  8036f3:	89 f2                	mov    %esi,%edx
  8036f5:	29 f9                	sub    %edi,%ecx
  8036f7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036fb:	89 14 24             	mov    %edx,(%esp)
  8036fe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803702:	8b 44 24 04          	mov    0x4(%esp),%eax
  803706:	8b 14 24             	mov    (%esp),%edx
  803709:	83 c4 1c             	add    $0x1c,%esp
  80370c:	5b                   	pop    %ebx
  80370d:	5e                   	pop    %esi
  80370e:	5f                   	pop    %edi
  80370f:	5d                   	pop    %ebp
  803710:	c3                   	ret    
  803711:	8d 76 00             	lea    0x0(%esi),%esi
  803714:	2b 04 24             	sub    (%esp),%eax
  803717:	19 fa                	sbb    %edi,%edx
  803719:	89 d1                	mov    %edx,%ecx
  80371b:	89 c6                	mov    %eax,%esi
  80371d:	e9 71 ff ff ff       	jmp    803693 <__umoddi3+0xb3>
  803722:	66 90                	xchg   %ax,%ax
  803724:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803728:	72 ea                	jb     803714 <__umoddi3+0x134>
  80372a:	89 d9                	mov    %ebx,%ecx
  80372c:	e9 62 ff ff ff       	jmp    803693 <__umoddi3+0xb3>
