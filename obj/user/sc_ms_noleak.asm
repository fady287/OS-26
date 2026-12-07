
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
  800041:	e8 3e 24 00 00       	call   802484 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 37 80 00       	push   $0x803760
  80004e:	e8 53 0c 00 00       	call   800ca6 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 37 80 00       	push   $0x803762
  80005e:	e8 43 0c 00 00       	call   800ca6 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 78 37 80 00       	push   $0x803778
  80006e:	e8 33 0c 00 00       	call   800ca6 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 37 80 00       	push   $0x803762
  80007e:	e8 23 0c 00 00       	call   800ca6 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 37 80 00       	push   $0x803760
  80008e:	e8 13 0c 00 00       	call   800ca6 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 90 37 80 00       	push   $0x803790
  8000a8:	e8 f9 0b 00 00       	call   800ca6 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 b4 37 80 00       	push   $0x8037b4
  8000b8:	e8 e9 0b 00 00       	call   800ca6 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 d6 37 80 00       	push   $0x8037d6
  8000c8:	e8 d9 0b 00 00       	call   800ca6 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 e4 37 80 00       	push   $0x8037e4
  8000d8:	e8 c9 0b 00 00       	call   800ca6 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 f3 37 80 00       	push   $0x8037f3
  8000e8:	e8 b9 0b 00 00       	call   800ca6 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 03 38 80 00       	push   $0x803803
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
  800133:	e8 66 23 00 00       	call   80249e <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 62 1c 00 00       	call   801da9 <malloc>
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
  8001bd:	e8 c2 22 00 00       	call   802484 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 0c 38 80 00       	push   $0x80380c
  8001ca:	e8 d7 0a 00 00       	call   800ca6 <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 c7 22 00 00       	call   80249e <sys_unlock_cons>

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
  8001f4:	68 40 38 80 00       	push   $0x803840
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 62 38 80 00       	push   $0x803862
  800200:	e8 d3 07 00 00       	call   8009d8 <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 7a 22 00 00       	call   802484 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 78 38 80 00       	push   $0x803878
  800212:	e8 8f 0a 00 00       	call   800ca6 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 ac 38 80 00       	push   $0x8038ac
  800222:	e8 7f 0a 00 00       	call   800ca6 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 e0 38 80 00       	push   $0x8038e0
  800232:	e8 6f 0a 00 00       	call   800ca6 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 5f 22 00 00       	call   80249e <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 a9 1d 00 00       	call   801ff3 <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 32 22 00 00       	call   802484 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 12 39 80 00       	push   $0x803912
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
  8002a2:	e8 f7 21 00 00       	call   80249e <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 4e 25 00 00       	call   802804 <inctst>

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
  800448:	68 60 37 80 00       	push   $0x803760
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
  80046a:	68 30 39 80 00       	push   $0x803930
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
  800498:	68 35 39 80 00       	push   $0x803935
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
  80053e:	e8 66 18 00 00       	call   801da9 <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 51 18 00 00       	call   801da9 <malloc>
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
  800700:	e8 ee 18 00 00       	call   801ff3 <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 e0 18 00 00       	call   801ff3 <free>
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
  80072d:	e8 9a 1e 00 00       	call   8025cc <sys_cputc>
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
  80073e:	e8 28 1d 00 00       	call   80246b <sys_cgetc>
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
  800767:	e8 90 1f 00 00       	call   8026fc <sys_getenvindex>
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
  8007d8:	bb b7 3a 80 00       	mov    $0x803ab7,%ebx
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
  800810:	e8 e7 20 00 00       	call   8028fc <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 67 1c 00 00       	call   802484 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 54 39 80 00       	push   $0x803954
  800825:	e8 7c 04 00 00       	call   800ca6 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 e1 20 00 00       	call   80291a <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb 1b 3b 80 00       	mov    $0x803b1b,%ebx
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
  80086f:	e8 88 20 00 00       	call   8028fc <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 7c 39 80 00       	push   $0x80397c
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
  8008a7:	68 a0 39 80 00       	push   $0x8039a0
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
  8008d8:	68 cc 39 80 00       	push   $0x8039cc
  8008dd:	e8 c4 03 00 00       	call   800ca6 <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ea:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 29 3a 80 00       	push   $0x803a29
  8008f9:	e8 a8 03 00 00       	call   800ca6 <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 42 3a 80 00       	push   $0x803a42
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
  800933:	68 5e 3a 80 00       	push   $0x803a5e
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
  80094c:	68 6d 3a 80 00       	push   $0x803a6d
  800951:	e8 50 03 00 00       	call   800ca6 <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800959:	a1 24 50 80 00       	mov    0x805024,%eax
  80095e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800964:	83 ec 08             	sub    $0x8,%esp
  800967:	50                   	push   %eax
  800968:	68 74 3a 80 00       	push   $0x803a74
  80096d:	e8 34 03 00 00       	call   800ca6 <cprintf>
  800972:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800975:	a1 24 50 80 00       	mov    0x805024,%eax
  80097a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800980:	83 ec 08             	sub    $0x8,%esp
  800983:	50                   	push   %eax
  800984:	68 94 3a 80 00       	push   $0x803a94
  800989:	e8 18 03 00 00       	call   800ca6 <cprintf>
  80098e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800991:	83 ec 0c             	sub    $0xc,%esp
  800994:	68 54 39 80 00       	push   $0x803954
  800999:	e8 08 03 00 00       	call   800ca6 <cprintf>
  80099e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009a1:	e8 f8 1a 00 00       	call   80249e <sys_unlock_cons>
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
  8009bf:	e8 04 1d 00 00       	call   8026c8 <sys_destroy_env>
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
  8009d0:	e8 59 1d 00 00       	call   80272e <sys_exit_env>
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
  8009f9:	68 80 3b 80 00       	push   $0x803b80
  8009fe:	e8 a3 02 00 00       	call   800ca6 <cprintf>
  800a03:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a06:	a1 04 50 80 00       	mov    0x805004,%eax
  800a0b:	83 ec 0c             	sub    $0xc,%esp
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	ff 75 08             	pushl  0x8(%ebp)
  800a14:	50                   	push   %eax
  800a15:	68 88 3b 80 00       	push   $0x803b88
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
  800a3b:	68 b0 3b 80 00       	push   $0x803bb0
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
  800a6a:	68 b4 3b 80 00       	push   $0x803bb4
  800a6f:	6a 26                	push   $0x26
  800a71:	68 00 3c 80 00       	push   $0x803c00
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
  800b3f:	68 0c 3c 80 00       	push   $0x803c0c
  800b44:	6a 3a                	push   $0x3a
  800b46:	68 00 3c 80 00       	push   $0x803c00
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
  800bb2:	68 60 3c 80 00       	push   $0x803c60
  800bb7:	6a 44                	push   $0x44
  800bb9:	68 00 3c 80 00       	push   $0x803c00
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
  800c11:	e8 2a 18 00 00       	call   802440 <sys_cputs>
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
  800c8f:	e8 ac 17 00 00       	call   802440 <sys_cputs>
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
  800d1e:	e8 61 17 00 00       	call   802484 <sys_lock_cons>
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
  800d3e:	e8 5b 17 00 00       	call   80249e <sys_unlock_cons>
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
  800d88:	e8 53 27 00 00       	call   8034e0 <__udivdi3>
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
  800dd8:	e8 13 28 00 00       	call   8035f0 <__umoddi3>
  800ddd:	83 c4 10             	add    $0x10,%esp
  800de0:	05 d4 3e 80 00       	add    $0x803ed4,%eax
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
  800f33:	8b 04 85 f8 3e 80 00 	mov    0x803ef8(,%eax,4),%eax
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
  801014:	8b 34 9d 40 3d 80 00 	mov    0x803d40(,%ebx,4),%esi
  80101b:	85 f6                	test   %esi,%esi
  80101d:	75 19                	jne    801038 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80101f:	53                   	push   %ebx
  801020:	68 e5 3e 80 00       	push   $0x803ee5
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
  801039:	68 ee 3e 80 00       	push   $0x803eee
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
  801066:	be f1 3e 80 00       	mov    $0x803ef1,%esi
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
  801b9a:	e8 e9 0d 00 00       	call   802988 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b9f:	e8 93 0c 00 00       	call   802837 <sys_get_uheap_strategy>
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
  801d29:	e8 7b 00 00 00       	call   801da9 <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d74:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801d79:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801d7c:	ff 75 08             	pushl  0x8(%ebp)
  801d7f:	e8 46 fe ff ff       	call   801bca <ugetindex>
  801d84:	83 c4 04             	add    $0x4,%esp
  801d87:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801d8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d8d:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d94:	00 00 00 00 
	free(va);
  801d98:	83 ec 0c             	sub    $0xc,%esp
  801d9b:	ff 75 08             	pushl  0x8(%ebp)
  801d9e:	e8 50 02 00 00       	call   801ff3 <free>
  801da3:	83 c4 10             	add    $0x10,%esp
}
  801da6:	90                   	nop
  801da7:	c9                   	leave  
  801da8:	c3                   	ret    

00801da9 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801da9:	55                   	push   %ebp
  801daa:	89 e5                	mov    %esp,%ebp
  801dac:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801daf:	e8 d7 fd ff ff       	call   801b8b <uheap_init>
	if (size == 0) return NULL ;
  801db4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db8:	75 0a                	jne    801dc4 <malloc+0x1b>
  801dba:	b8 00 00 00 00       	mov    $0x0,%eax
  801dbf:	e9 2d 02 00 00       	jmp    801ff1 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc7:	83 c0 0a             	add    $0xa,%eax
  801dca:	3d 00 08 00 00       	cmp    $0x800,%eax
  801dcf:	77 13                	ja     801de4 <malloc+0x3b>
  801dd1:	83 ec 0c             	sub    $0xc,%esp
  801dd4:	ff 75 08             	pushl  0x8(%ebp)
  801dd7:	e8 66 0c 00 00       	call   802a42 <alloc_block>
  801ddc:	83 c4 10             	add    $0x10,%esp
  801ddf:	e9 0d 02 00 00       	jmp    801ff1 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801de4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801deb:	8b 55 08             	mov    0x8(%ebp),%edx
  801dee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801df1:	01 d0                	add    %edx,%eax
  801df3:	48                   	dec    %eax
  801df4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801df7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dfa:	ba 00 00 00 00       	mov    $0x0,%edx
  801dff:	f7 75 ec             	divl   -0x14(%ebp)
  801e02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e05:	29 d0                	sub    %edx,%eax
  801e07:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e0a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e11:	76 0a                	jbe    801e1d <malloc+0x74>
  801e13:	b8 00 00 00 00       	mov    $0x0,%eax
  801e18:	e9 d4 01 00 00       	jmp    801ff1 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e1d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e24:	a1 08 50 80 00       	mov    0x805008,%eax
  801e29:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e2c:	eb 4b                	jmp    801e79 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e31:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e38:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e3b:	75 08                	jne    801e45 <malloc+0x9c>
			mx = cur;
  801e3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e40:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e43:	eb 3d                	jmp    801e82 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e45:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e4c:	74 18                	je     801e66 <malloc+0xbd>
  801e4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e51:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e62:	39 c2                	cmp    %eax,%edx
  801e64:	73 06                	jae    801e6c <malloc+0xc3>
  801e66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e69:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e6f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e76:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e79:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e80:	75 ac                	jne    801e2e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e82:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e89:	0f 84 a3 00 00 00    	je     801f32 <malloc+0x189>
  801e8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e92:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e99:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e9c:	0f 86 90 00 00 00    	jbe    801f32 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801ea2:	83 ec 0c             	sub    $0xc,%esp
  801ea5:	ff 75 f0             	pushl  -0x10(%ebp)
  801ea8:	e8 3c fd ff ff       	call   801be9 <ugetaddr>
  801ead:	83 c4 10             	add    $0x10,%esp
  801eb0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ebd:	2b 45 08             	sub    0x8(%ebp),%eax
  801ec0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec6:	c1 e8 0c             	shr    $0xc,%eax
  801ec9:	89 c2                	mov    %eax,%edx
  801ecb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ece:	01 d0                	add    %edx,%eax
  801ed0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ed3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed6:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801edd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ee0:	83 ec 0c             	sub    $0xc,%esp
  801ee3:	ff 75 f0             	pushl  -0x10(%ebp)
  801ee6:	e8 0e fd ff ff       	call   801bf9 <uremgap>
  801eeb:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801eee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef1:	8b 55 08             	mov    0x8(%ebp),%edx
  801ef4:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801efb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801efe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f01:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801f08:	83 ec 08             	sub    $0x8,%esp
  801f0b:	ff 75 dc             	pushl  -0x24(%ebp)
  801f0e:	ff 75 d8             	pushl  -0x28(%ebp)
  801f11:	e8 7f fd ff ff       	call   801c95 <uaddgap>
  801f16:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f19:	83 ec 08             	sub    $0x8,%esp
  801f1c:	ff 75 08             	pushl  0x8(%ebp)
  801f1f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f22:	e8 45 0a 00 00       	call   80296c <sys_allocate_user_mem>
  801f27:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f2d:	e9 bf 00 00 00       	jmp    801ff1 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f32:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f39:	74 51                	je     801f8c <malloc+0x1e3>
  801f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f45:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f48:	75 42                	jne    801f8c <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f4a:	83 ec 0c             	sub    $0xc,%esp
  801f4d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f50:	e8 94 fc ff ff       	call   801be9 <ugetaddr>
  801f55:	83 c4 10             	add    $0x10,%esp
  801f58:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f5b:	83 ec 0c             	sub    $0xc,%esp
  801f5e:	ff 75 f0             	pushl  -0x10(%ebp)
  801f61:	e8 93 fc ff ff       	call   801bf9 <uremgap>
  801f66:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f6c:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6f:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f76:	83 ec 08             	sub    $0x8,%esp
  801f79:	ff 75 08             	pushl  0x8(%ebp)
  801f7c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f7f:	e8 e8 09 00 00       	call   80296c <sys_allocate_user_mem>
  801f84:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f8a:	eb 65                	jmp    801ff1 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f8c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f91:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f96:	29 c2                	sub    %eax,%edx
  801f98:	89 d0                	mov    %edx,%eax
  801f9a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f9d:	73 07                	jae    801fa6 <malloc+0x1fd>
  801f9f:	b8 00 00 00 00       	mov    $0x0,%eax
  801fa4:	eb 4b                	jmp    801ff1 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801fa6:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fab:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fae:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fb1:	83 ec 0c             	sub    $0xc,%esp
  801fb4:	50                   	push   %eax
  801fb5:	e8 10 fc ff ff       	call   801bca <ugetindex>
  801fba:	83 c4 10             	add    $0x10,%esp
  801fbd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fc0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fc3:	8b 55 08             	mov    0x8(%ebp),%edx
  801fc6:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801fcd:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd6:	01 d0                	add    %edx,%eax
  801fd8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fdd:	83 ec 08             	sub    $0x8,%esp
  801fe0:	ff 75 08             	pushl  0x8(%ebp)
  801fe3:	ff 75 d0             	pushl  -0x30(%ebp)
  801fe6:	e8 81 09 00 00       	call   80296c <sys_allocate_user_mem>
  801feb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fee:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801ff1:	c9                   	leave  
  801ff2:	c3                   	ret    

00801ff3 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801ff3:	55                   	push   %ebp
  801ff4:	89 e5                	mov    %esp,%ebp
  801ff6:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802002:	85 c0                	test   %eax,%eax
  802004:	0f 89 fd 01 00 00    	jns    802207 <free+0x214>
  80200a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80200f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802012:	0f 83 ef 01 00 00    	jae    802207 <free+0x214>
  802018:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80201c:	0f 84 e5 01 00 00    	je     802207 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802022:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802025:	50                   	push   %eax
  802026:	e8 9f fb ff ff       	call   801bca <ugetindex>
  80202b:	83 c4 04             	add    $0x4,%esp
  80202e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802031:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802034:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80203b:	85 c0                	test   %eax,%eax
  80203d:	74 13                	je     802052 <free+0x5f>
		free_block(virtual_address);
  80203f:	83 ec 0c             	sub    $0xc,%esp
  802042:	ff 75 08             	pushl  0x8(%ebp)
  802045:	e8 ae 0e 00 00       	call   802ef8 <free_block>
  80204a:	83 c4 10             	add    $0x10,%esp
		return;
  80204d:	e9 b9 01 00 00       	jmp    80220b <free+0x218>
	}
	uint32 size = usz[index];
  802052:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802055:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80205c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80205f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802062:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802065:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80206c:	a1 08 50 80 00       	mov    0x805008,%eax
  802071:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802074:	eb 1b                	jmp    802091 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802076:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802079:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80207c:	73 1e                	jae    80209c <free+0xa9>
  80207e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802081:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802084:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802087:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80208e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802091:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802098:	75 dc                	jne    802076 <free+0x83>
  80209a:	eb 01                	jmp    80209d <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80209c:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80209d:	83 ec 08             	sub    $0x8,%esp
  8020a0:	ff 75 e0             	pushl  -0x20(%ebp)
  8020a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8020a6:	e8 ea fb ff ff       	call   801c95 <uaddgap>
  8020ab:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b1:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020b8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020be:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020c5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020c8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020cf:	74 55                	je     802126 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d4:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020db:	c1 e8 0c             	shr    $0xc,%eax
  8020de:	89 c2                	mov    %eax,%edx
  8020e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e3:	01 d0                	add    %edx,%eax
  8020e5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020e8:	75 3c                	jne    802126 <free+0x133>
			usz[cur] += usz[nxt];
  8020ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ed:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020fe:	01 c2                	add    %eax,%edx
  802100:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802103:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80210a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210d:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802114:	00 00 00 00 
			uremgap(nxt);
  802118:	83 ec 0c             	sub    $0xc,%esp
  80211b:	ff 75 dc             	pushl  -0x24(%ebp)
  80211e:	e8 d6 fa ff ff       	call   801bf9 <uremgap>
  802123:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802126:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80212d:	74 5b                	je     80218a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80212f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802132:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802139:	c1 e8 0c             	shr    $0xc,%eax
  80213c:	89 c2                	mov    %eax,%edx
  80213e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802141:	01 d0                	add    %edx,%eax
  802143:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802146:	75 42                	jne    80218a <free+0x197>
			usz[prv] += usz[cur];
  802148:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80214b:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802152:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802155:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80215c:	01 c2                	add    %eax,%edx
  80215e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802161:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802168:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216b:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802172:	00 00 00 00 
			uremgap(cur);
  802176:	83 ec 0c             	sub    $0xc,%esp
  802179:	ff 75 e0             	pushl  -0x20(%ebp)
  80217c:	e8 78 fa ff ff       	call   801bf9 <uremgap>
  802181:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802184:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802187:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80218a:	83 ec 08             	sub    $0x8,%esp
  80218d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802190:	ff 75 ec             	pushl  -0x14(%ebp)
  802193:	e8 b8 07 00 00       	call   802950 <sys_free_user_mem>
  802198:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80219b:	eb 5c                	jmp    8021f9 <free+0x206>
		uint32 tmp = ULastGap;
  80219d:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021a2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021a5:	83 ec 0c             	sub    $0xc,%esp
  8021a8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021ab:	e8 39 fa ff ff       	call   801be9 <ugetaddr>
  8021b0:	83 c4 10             	add    $0x10,%esp
  8021b3:	89 c2                	mov    %eax,%edx
  8021b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021b8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021bf:	01 c2                	add    %eax,%edx
  8021c1:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021c6:	39 c2                	cmp    %eax,%edx
  8021c8:	75 40                	jne    80220a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021ca:	83 ec 0c             	sub    $0xc,%esp
  8021cd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021d0:	e8 14 fa ff ff       	call   801be9 <ugetaddr>
  8021d5:	83 c4 10             	add    $0x10,%esp
  8021d8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021dd:	83 ec 0c             	sub    $0xc,%esp
  8021e0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021e3:	e8 11 fa ff ff       	call   801bf9 <uremgap>
  8021e8:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021ee:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021f5:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021f9:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021fe:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802203:	75 98                	jne    80219d <free+0x1aa>
  802205:	eb 04                	jmp    80220b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802207:	90                   	nop
  802208:	eb 01                	jmp    80220b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80220a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80220b:	c9                   	leave  
  80220c:	c3                   	ret    

0080220d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80220d:	55                   	push   %ebp
  80220e:	89 e5                	mov    %esp,%ebp
  802210:	83 ec 38             	sub    $0x38,%esp
  802213:	8b 45 10             	mov    0x10(%ebp),%eax
  802216:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802219:	e8 6d f9 ff ff       	call   801b8b <uheap_init>
	if (size == 0) return NULL ;
  80221e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802222:	75 0a                	jne    80222e <smalloc+0x21>
  802224:	b8 00 00 00 00       	mov    $0x0,%eax
  802229:	e9 93 00 00 00       	jmp    8022c1 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80222e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802235:	8b 55 0c             	mov    0xc(%ebp),%edx
  802238:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223b:	01 d0                	add    %edx,%eax
  80223d:	48                   	dec    %eax
  80223e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802241:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802244:	ba 00 00 00 00       	mov    $0x0,%edx
  802249:	f7 75 f4             	divl   -0xc(%ebp)
  80224c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224f:	29 d0                	sub    %edx,%eax
  802251:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802254:	83 ec 0c             	sub    $0xc,%esp
  802257:	ff 75 ec             	pushl  -0x14(%ebp)
  80225a:	e8 4a fb ff ff       	call   801da9 <malloc>
  80225f:	83 c4 10             	add    $0x10,%esp
  802262:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802265:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802269:	75 07                	jne    802272 <smalloc+0x65>
  80226b:	b8 00 00 00 00       	mov    $0x0,%eax
  802270:	eb 4f                	jmp    8022c1 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802272:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802276:	ff 75 e8             	pushl  -0x18(%ebp)
  802279:	50                   	push   %eax
  80227a:	ff 75 0c             	pushl  0xc(%ebp)
  80227d:	ff 75 08             	pushl  0x8(%ebp)
  802280:	e8 87 03 00 00       	call   80260c <sys_create_shared_object>
  802285:	83 c4 10             	add    $0x10,%esp
  802288:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80228b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80228f:	7f 15                	jg     8022a6 <smalloc+0x99>
		free(va);
  802291:	83 ec 0c             	sub    $0xc,%esp
  802294:	ff 75 e8             	pushl  -0x18(%ebp)
  802297:	e8 57 fd ff ff       	call   801ff3 <free>
  80229c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80229f:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a4:	eb 1b                	jmp    8022c1 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8022a6:	83 ec 0c             	sub    $0xc,%esp
  8022a9:	ff 75 e8             	pushl  -0x18(%ebp)
  8022ac:	e8 19 f9 ff ff       	call   801bca <ugetindex>
  8022b1:	83 c4 10             	add    $0x10,%esp
  8022b4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022b7:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8022be:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022c1:	c9                   	leave  
  8022c2:	c3                   	ret    

008022c3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022c3:	55                   	push   %ebp
  8022c4:	89 e5                	mov    %esp,%ebp
  8022c6:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022c9:	e8 bd f8 ff ff       	call   801b8b <uheap_init>
	//==============================================================
	int size = 0;
  8022ce:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d8:	83 ec 04             	sub    $0x4,%esp
  8022db:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022de:	52                   	push   %edx
  8022df:	ff 75 0c             	pushl  0xc(%ebp)
  8022e2:	50                   	push   %eax
  8022e3:	e8 4e 03 00 00       	call   802636 <sys_get_share_info>
  8022e8:	83 c4 10             	add    $0x10,%esp
  8022eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022ee:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022f2:	7f 0a                	jg     8022fe <sget+0x3b>
  8022f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f9:	e9 91 00 00 00       	jmp    80238f <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022fe:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802305:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802308:	89 c2                	mov    %eax,%edx
  80230a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230d:	01 d0                	add    %edx,%eax
  80230f:	48                   	dec    %eax
  802310:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802313:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802316:	ba 00 00 00 00       	mov    $0x0,%edx
  80231b:	f7 75 f0             	divl   -0x10(%ebp)
  80231e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802321:	29 d0                	sub    %edx,%eax
  802323:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802326:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802329:	83 ec 0c             	sub    $0xc,%esp
  80232c:	50                   	push   %eax
  80232d:	e8 77 fa ff ff       	call   801da9 <malloc>
  802332:	83 c4 10             	add    $0x10,%esp
  802335:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802338:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80233c:	75 07                	jne    802345 <sget+0x82>
  80233e:	b8 00 00 00 00       	mov    $0x0,%eax
  802343:	eb 4a                	jmp    80238f <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802345:	83 ec 08             	sub    $0x8,%esp
  802348:	ff 75 e8             	pushl  -0x18(%ebp)
  80234b:	ff 75 f4             	pushl  -0xc(%ebp)
  80234e:	e8 01 03 00 00       	call   802654 <sys_get_shared_object>
  802353:	83 c4 10             	add    $0x10,%esp
  802356:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802359:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80235d:	74 15                	je     802374 <sget+0xb1>
		free(va);
  80235f:	83 ec 0c             	sub    $0xc,%esp
  802362:	ff 75 e8             	pushl  -0x18(%ebp)
  802365:	e8 89 fc ff ff       	call   801ff3 <free>
  80236a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80236d:	b8 00 00 00 00       	mov    $0x0,%eax
  802372:	eb 1b                	jmp    80238f <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802374:	83 ec 0c             	sub    $0xc,%esp
  802377:	ff 75 e8             	pushl  -0x18(%ebp)
  80237a:	e8 4b f8 ff ff       	call   801bca <ugetindex>
  80237f:	83 c4 10             	add    $0x10,%esp
  802382:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802385:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80238c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80238f:	c9                   	leave  
  802390:	c3                   	ret    

00802391 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802391:	55                   	push   %ebp
  802392:	89 e5                	mov    %esp,%ebp
  802394:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802397:	8b 45 08             	mov    0x8(%ebp),%eax
  80239a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80239d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a0:	85 c0                	test   %eax,%eax
  8023a2:	79 6b                	jns    80240f <sfree+0x7e>
  8023a4:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8023a9:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8023ac:	73 61                	jae    80240f <sfree+0x7e>
  8023ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b1:	25 ff 0f 00 00       	and    $0xfff,%eax
  8023b6:	85 c0                	test   %eax,%eax
  8023b8:	75 55                	jne    80240f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8023ba:	ff 75 08             	pushl  0x8(%ebp)
  8023bd:	e8 08 f8 ff ff       	call   801bca <ugetindex>
  8023c2:	83 c4 04             	add    $0x4,%esp
  8023c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8023c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023cb:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023d5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023d9:	74 37                	je     802412 <sfree+0x81>
  8023db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023de:	83 ec 08             	sub    $0x8,%esp
  8023e1:	ff 75 08             	pushl  0x8(%ebp)
  8023e4:	50                   	push   %eax
  8023e5:	e8 87 02 00 00       	call   802671 <sys_delete_shared_object>
  8023ea:	83 c4 10             	add    $0x10,%esp
  8023ed:	85 c0                	test   %eax,%eax
  8023ef:	75 21                	jne    802412 <sfree+0x81>
	Shared_ID[i]=0;
  8023f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f4:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023fb:	00 00 00 00 
	free(virtual_address);
  8023ff:	83 ec 0c             	sub    $0xc,%esp
  802402:	ff 75 08             	pushl  0x8(%ebp)
  802405:	e8 e9 fb ff ff       	call   801ff3 <free>
  80240a:	83 c4 10             	add    $0x10,%esp
  80240d:	eb 04                	jmp    802413 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80240f:	90                   	nop
  802410:	eb 01                	jmp    802413 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802412:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802413:	c9                   	leave  
  802414:	c3                   	ret    

00802415 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802415:	55                   	push   %ebp
  802416:	89 e5                	mov    %esp,%ebp
  802418:	57                   	push   %edi
  802419:	56                   	push   %esi
  80241a:	53                   	push   %ebx
  80241b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	8b 55 0c             	mov    0xc(%ebp),%edx
  802424:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802427:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80242a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80242d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802430:	cd 30                	int    $0x30
  802432:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802435:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802438:	83 c4 10             	add    $0x10,%esp
  80243b:	5b                   	pop    %ebx
  80243c:	5e                   	pop    %esi
  80243d:	5f                   	pop    %edi
  80243e:	5d                   	pop    %ebp
  80243f:	c3                   	ret    

00802440 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802440:	55                   	push   %ebp
  802441:	89 e5                	mov    %esp,%ebp
  802443:	83 ec 04             	sub    $0x4,%esp
  802446:	8b 45 10             	mov    0x10(%ebp),%eax
  802449:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80244c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80244f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802453:	8b 45 08             	mov    0x8(%ebp),%eax
  802456:	6a 00                	push   $0x0
  802458:	51                   	push   %ecx
  802459:	52                   	push   %edx
  80245a:	ff 75 0c             	pushl  0xc(%ebp)
  80245d:	50                   	push   %eax
  80245e:	6a 00                	push   $0x0
  802460:	e8 b0 ff ff ff       	call   802415 <syscall>
  802465:	83 c4 18             	add    $0x18,%esp
}
  802468:	90                   	nop
  802469:	c9                   	leave  
  80246a:	c3                   	ret    

0080246b <sys_cgetc>:

int
sys_cgetc(void)
{
  80246b:	55                   	push   %ebp
  80246c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80246e:	6a 00                	push   $0x0
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 02                	push   $0x2
  80247a:	e8 96 ff ff ff       	call   802415 <syscall>
  80247f:	83 c4 18             	add    $0x18,%esp
}
  802482:	c9                   	leave  
  802483:	c3                   	ret    

00802484 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802484:	55                   	push   %ebp
  802485:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 03                	push   $0x3
  802493:	e8 7d ff ff ff       	call   802415 <syscall>
  802498:	83 c4 18             	add    $0x18,%esp
}
  80249b:	90                   	nop
  80249c:	c9                   	leave  
  80249d:	c3                   	ret    

0080249e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80249e:	55                   	push   %ebp
  80249f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024a1:	6a 00                	push   $0x0
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 04                	push   $0x4
  8024ad:	e8 63 ff ff ff       	call   802415 <syscall>
  8024b2:	83 c4 18             	add    $0x18,%esp
}
  8024b5:	90                   	nop
  8024b6:	c9                   	leave  
  8024b7:	c3                   	ret    

008024b8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024b8:	55                   	push   %ebp
  8024b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024be:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	52                   	push   %edx
  8024c8:	50                   	push   %eax
  8024c9:	6a 08                	push   $0x8
  8024cb:	e8 45 ff ff ff       	call   802415 <syscall>
  8024d0:	83 c4 18             	add    $0x18,%esp
}
  8024d3:	c9                   	leave  
  8024d4:	c3                   	ret    

008024d5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024d5:	55                   	push   %ebp
  8024d6:	89 e5                	mov    %esp,%ebp
  8024d8:	56                   	push   %esi
  8024d9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024da:	8b 75 18             	mov    0x18(%ebp),%esi
  8024dd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e9:	56                   	push   %esi
  8024ea:	53                   	push   %ebx
  8024eb:	51                   	push   %ecx
  8024ec:	52                   	push   %edx
  8024ed:	50                   	push   %eax
  8024ee:	6a 09                	push   $0x9
  8024f0:	e8 20 ff ff ff       	call   802415 <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024fb:	5b                   	pop    %ebx
  8024fc:	5e                   	pop    %esi
  8024fd:	5d                   	pop    %ebp
  8024fe:	c3                   	ret    

008024ff <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 00                	push   $0x0
  80250a:	ff 75 08             	pushl  0x8(%ebp)
  80250d:	6a 0a                	push   $0xa
  80250f:	e8 01 ff ff ff       	call   802415 <syscall>
  802514:	83 c4 18             	add    $0x18,%esp
}
  802517:	c9                   	leave  
  802518:	c3                   	ret    

00802519 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802519:	55                   	push   %ebp
  80251a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	ff 75 0c             	pushl  0xc(%ebp)
  802525:	ff 75 08             	pushl  0x8(%ebp)
  802528:	6a 0b                	push   $0xb
  80252a:	e8 e6 fe ff ff       	call   802415 <syscall>
  80252f:	83 c4 18             	add    $0x18,%esp
}
  802532:	c9                   	leave  
  802533:	c3                   	ret    

00802534 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802534:	55                   	push   %ebp
  802535:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 0c                	push   $0xc
  802543:	e8 cd fe ff ff       	call   802415 <syscall>
  802548:	83 c4 18             	add    $0x18,%esp
}
  80254b:	c9                   	leave  
  80254c:	c3                   	ret    

0080254d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80254d:	55                   	push   %ebp
  80254e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 0d                	push   $0xd
  80255c:	e8 b4 fe ff ff       	call   802415 <syscall>
  802561:	83 c4 18             	add    $0x18,%esp
}
  802564:	c9                   	leave  
  802565:	c3                   	ret    

00802566 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802566:	55                   	push   %ebp
  802567:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802569:	6a 00                	push   $0x0
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 0e                	push   $0xe
  802575:	e8 9b fe ff ff       	call   802415 <syscall>
  80257a:	83 c4 18             	add    $0x18,%esp
}
  80257d:	c9                   	leave  
  80257e:	c3                   	ret    

0080257f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80257f:	55                   	push   %ebp
  802580:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 0f                	push   $0xf
  80258e:	e8 82 fe ff ff       	call   802415 <syscall>
  802593:	83 c4 18             	add    $0x18,%esp
}
  802596:	c9                   	leave  
  802597:	c3                   	ret    

00802598 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802598:	55                   	push   %ebp
  802599:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	ff 75 08             	pushl  0x8(%ebp)
  8025a6:	6a 10                	push   $0x10
  8025a8:	e8 68 fe ff ff       	call   802415 <syscall>
  8025ad:	83 c4 18             	add    $0x18,%esp
}
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 00                	push   $0x0
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 11                	push   $0x11
  8025c1:	e8 4f fe ff ff       	call   802415 <syscall>
  8025c6:	83 c4 18             	add    $0x18,%esp
}
  8025c9:	90                   	nop
  8025ca:	c9                   	leave  
  8025cb:	c3                   	ret    

008025cc <sys_cputc>:

void
sys_cputc(const char c)
{
  8025cc:	55                   	push   %ebp
  8025cd:	89 e5                	mov    %esp,%ebp
  8025cf:	83 ec 04             	sub    $0x4,%esp
  8025d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025d8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	50                   	push   %eax
  8025e5:	6a 01                	push   $0x1
  8025e7:	e8 29 fe ff ff       	call   802415 <syscall>
  8025ec:	83 c4 18             	add    $0x18,%esp
}
  8025ef:	90                   	nop
  8025f0:	c9                   	leave  
  8025f1:	c3                   	ret    

008025f2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025f2:	55                   	push   %ebp
  8025f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 14                	push   $0x14
  802601:	e8 0f fe ff ff       	call   802415 <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
}
  802609:	90                   	nop
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
  80260f:	83 ec 04             	sub    $0x4,%esp
  802612:	8b 45 10             	mov    0x10(%ebp),%eax
  802615:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802618:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80261b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80261f:	8b 45 08             	mov    0x8(%ebp),%eax
  802622:	6a 00                	push   $0x0
  802624:	51                   	push   %ecx
  802625:	52                   	push   %edx
  802626:	ff 75 0c             	pushl  0xc(%ebp)
  802629:	50                   	push   %eax
  80262a:	6a 15                	push   $0x15
  80262c:	e8 e4 fd ff ff       	call   802415 <syscall>
  802631:	83 c4 18             	add    $0x18,%esp
}
  802634:	c9                   	leave  
  802635:	c3                   	ret    

00802636 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802636:	55                   	push   %ebp
  802637:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802639:	8b 55 10             	mov    0x10(%ebp),%edx
  80263c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	52                   	push   %edx
  802644:	50                   	push   %eax
  802645:	ff 75 08             	pushl  0x8(%ebp)
  802648:	6a 16                	push   $0x16
  80264a:	e8 c6 fd ff ff       	call   802415 <syscall>
  80264f:	83 c4 18             	add    $0x18,%esp
}
  802652:	c9                   	leave  
  802653:	c3                   	ret    

00802654 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802654:	55                   	push   %ebp
  802655:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802657:	8b 55 0c             	mov    0xc(%ebp),%edx
  80265a:	8b 45 08             	mov    0x8(%ebp),%eax
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	52                   	push   %edx
  802664:	50                   	push   %eax
  802665:	6a 17                	push   $0x17
  802667:	e8 a9 fd ff ff       	call   802415 <syscall>
  80266c:	83 c4 18             	add    $0x18,%esp
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802674:	8b 55 0c             	mov    0xc(%ebp),%edx
  802677:	8b 45 08             	mov    0x8(%ebp),%eax
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	52                   	push   %edx
  802681:	50                   	push   %eax
  802682:	6a 18                	push   $0x18
  802684:	e8 8c fd ff ff       	call   802415 <syscall>
  802689:	83 c4 18             	add    $0x18,%esp
}
  80268c:	c9                   	leave  
  80268d:	c3                   	ret    

0080268e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80268e:	55                   	push   %ebp
  80268f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802691:	8b 45 08             	mov    0x8(%ebp),%eax
  802694:	6a 00                	push   $0x0
  802696:	ff 75 14             	pushl  0x14(%ebp)
  802699:	ff 75 10             	pushl  0x10(%ebp)
  80269c:	ff 75 0c             	pushl  0xc(%ebp)
  80269f:	50                   	push   %eax
  8026a0:	6a 19                	push   $0x19
  8026a2:	e8 6e fd ff ff       	call   802415 <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026af:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	50                   	push   %eax
  8026bb:	6a 1a                	push   $0x1a
  8026bd:	e8 53 fd ff ff       	call   802415 <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	90                   	nop
  8026c6:	c9                   	leave  
  8026c7:	c3                   	ret    

008026c8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026c8:	55                   	push   %ebp
  8026c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	50                   	push   %eax
  8026d7:	6a 1b                	push   $0x1b
  8026d9:	e8 37 fd ff ff       	call   802415 <syscall>
  8026de:	83 c4 18             	add    $0x18,%esp
}
  8026e1:	c9                   	leave  
  8026e2:	c3                   	ret    

008026e3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026e3:	55                   	push   %ebp
  8026e4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 05                	push   $0x5
  8026f2:	e8 1e fd ff ff       	call   802415 <syscall>
  8026f7:	83 c4 18             	add    $0x18,%esp
}
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 06                	push   $0x6
  80270b:	e8 05 fd ff ff       	call   802415 <syscall>
  802710:	83 c4 18             	add    $0x18,%esp
}
  802713:	c9                   	leave  
  802714:	c3                   	ret    

00802715 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802715:	55                   	push   %ebp
  802716:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 00                	push   $0x0
  802720:	6a 00                	push   $0x0
  802722:	6a 07                	push   $0x7
  802724:	e8 ec fc ff ff       	call   802415 <syscall>
  802729:	83 c4 18             	add    $0x18,%esp
}
  80272c:	c9                   	leave  
  80272d:	c3                   	ret    

0080272e <sys_exit_env>:


void sys_exit_env(void)
{
  80272e:	55                   	push   %ebp
  80272f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	6a 00                	push   $0x0
  802739:	6a 00                	push   $0x0
  80273b:	6a 1c                	push   $0x1c
  80273d:	e8 d3 fc ff ff       	call   802415 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
}
  802745:	90                   	nop
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	ff 75 10             	pushl  0x10(%ebp)
  802752:	ff 75 0c             	pushl  0xc(%ebp)
  802755:	ff 75 08             	pushl  0x8(%ebp)
  802758:	6a 13                	push   $0x13
  80275a:	e8 b6 fc ff ff       	call   802415 <syscall>
  80275f:	83 c4 18             	add    $0x18,%esp
	return ;
  802762:	90                   	nop
}
  802763:	c9                   	leave  
  802764:	c3                   	ret    

00802765 <sys_rcr2>:
uint32 sys_rcr2()
{
  802765:	55                   	push   %ebp
  802766:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 1e                	push   $0x1e
  802774:	e8 9c fc ff ff       	call   802415 <syscall>
  802779:	83 c4 18             	add    $0x18,%esp
}
  80277c:	c9                   	leave  
  80277d:	c3                   	ret    

0080277e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80277e:	55                   	push   %ebp
  80277f:	89 e5                	mov    %esp,%ebp
  802781:	83 ec 04             	sub    $0x4,%esp
  802784:	8b 45 08             	mov    0x8(%ebp),%eax
  802787:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80278a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	50                   	push   %eax
  802797:	6a 1f                	push   $0x1f
  802799:	e8 77 fc ff ff       	call   802415 <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a1:	90                   	nop
}
  8027a2:	c9                   	leave  
  8027a3:	c3                   	ret    

008027a4 <rsttst>:
void rsttst()
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027a7:	6a 00                	push   $0x0
  8027a9:	6a 00                	push   $0x0
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 21                	push   $0x21
  8027b3:	e8 5d fc ff ff       	call   802415 <syscall>
  8027b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8027bb:	90                   	nop
}
  8027bc:	c9                   	leave  
  8027bd:	c3                   	ret    

008027be <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027be:	55                   	push   %ebp
  8027bf:	89 e5                	mov    %esp,%ebp
  8027c1:	83 ec 04             	sub    $0x4,%esp
  8027c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8027c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027ca:	8b 55 18             	mov    0x18(%ebp),%edx
  8027cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027d1:	52                   	push   %edx
  8027d2:	50                   	push   %eax
  8027d3:	ff 75 10             	pushl  0x10(%ebp)
  8027d6:	ff 75 0c             	pushl  0xc(%ebp)
  8027d9:	ff 75 08             	pushl  0x8(%ebp)
  8027dc:	6a 20                	push   $0x20
  8027de:	e8 32 fc ff ff       	call   802415 <syscall>
  8027e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e6:	90                   	nop
}
  8027e7:	c9                   	leave  
  8027e8:	c3                   	ret    

008027e9 <chktst>:
void chktst(uint32 n)
{
  8027e9:	55                   	push   %ebp
  8027ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	ff 75 08             	pushl  0x8(%ebp)
  8027f7:	6a 22                	push   $0x22
  8027f9:	e8 17 fc ff ff       	call   802415 <syscall>
  8027fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802801:	90                   	nop
}
  802802:	c9                   	leave  
  802803:	c3                   	ret    

00802804 <inctst>:

void inctst()
{
  802804:	55                   	push   %ebp
  802805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 23                	push   $0x23
  802813:	e8 fd fb ff ff       	call   802415 <syscall>
  802818:	83 c4 18             	add    $0x18,%esp
	return ;
  80281b:	90                   	nop
}
  80281c:	c9                   	leave  
  80281d:	c3                   	ret    

0080281e <gettst>:
uint32 gettst()
{
  80281e:	55                   	push   %ebp
  80281f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 00                	push   $0x0
  802827:	6a 00                	push   $0x0
  802829:	6a 00                	push   $0x0
  80282b:	6a 24                	push   $0x24
  80282d:	e8 e3 fb ff ff       	call   802415 <syscall>
  802832:	83 c4 18             	add    $0x18,%esp
}
  802835:	c9                   	leave  
  802836:	c3                   	ret    

00802837 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802837:	55                   	push   %ebp
  802838:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	6a 25                	push   $0x25
  802846:	e8 ca fb ff ff       	call   802415 <syscall>
  80284b:	83 c4 18             	add    $0x18,%esp
  80284e:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802853:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802858:	c9                   	leave  
  802859:	c3                   	ret    

0080285a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80285a:	55                   	push   %ebp
  80285b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80285d:	8b 45 08             	mov    0x8(%ebp),%eax
  802860:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	ff 75 08             	pushl  0x8(%ebp)
  802870:	6a 26                	push   $0x26
  802872:	e8 9e fb ff ff       	call   802415 <syscall>
  802877:	83 c4 18             	add    $0x18,%esp
	return ;
  80287a:	90                   	nop
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802881:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802884:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802887:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288a:	8b 45 08             	mov    0x8(%ebp),%eax
  80288d:	6a 00                	push   $0x0
  80288f:	53                   	push   %ebx
  802890:	51                   	push   %ecx
  802891:	52                   	push   %edx
  802892:	50                   	push   %eax
  802893:	6a 27                	push   $0x27
  802895:	e8 7b fb ff ff       	call   802415 <syscall>
  80289a:	83 c4 18             	add    $0x18,%esp
}
  80289d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	52                   	push   %edx
  8028b2:	50                   	push   %eax
  8028b3:	6a 28                	push   $0x28
  8028b5:	e8 5b fb ff ff       	call   802415 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cb:	6a 00                	push   $0x0
  8028cd:	51                   	push   %ecx
  8028ce:	ff 75 10             	pushl  0x10(%ebp)
  8028d1:	52                   	push   %edx
  8028d2:	50                   	push   %eax
  8028d3:	6a 29                	push   $0x29
  8028d5:	e8 3b fb ff ff       	call   802415 <syscall>
  8028da:	83 c4 18             	add    $0x18,%esp
}
  8028dd:	c9                   	leave  
  8028de:	c3                   	ret    

008028df <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028df:	55                   	push   %ebp
  8028e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028e2:	6a 00                	push   $0x0
  8028e4:	6a 00                	push   $0x0
  8028e6:	ff 75 10             	pushl  0x10(%ebp)
  8028e9:	ff 75 0c             	pushl  0xc(%ebp)
  8028ec:	ff 75 08             	pushl  0x8(%ebp)
  8028ef:	6a 12                	push   $0x12
  8028f1:	e8 1f fb ff ff       	call   802415 <syscall>
  8028f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f9:	90                   	nop
}
  8028fa:	c9                   	leave  
  8028fb:	c3                   	ret    

008028fc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028fc:	55                   	push   %ebp
  8028fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802902:	8b 45 08             	mov    0x8(%ebp),%eax
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	6a 00                	push   $0x0
  80290b:	52                   	push   %edx
  80290c:	50                   	push   %eax
  80290d:	6a 2a                	push   $0x2a
  80290f:	e8 01 fb ff ff       	call   802415 <syscall>
  802914:	83 c4 18             	add    $0x18,%esp
	return;
  802917:	90                   	nop
}
  802918:	c9                   	leave  
  802919:	c3                   	ret    

0080291a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80291a:	55                   	push   %ebp
  80291b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 00                	push   $0x0
  802925:	6a 00                	push   $0x0
  802927:	6a 2b                	push   $0x2b
  802929:	e8 e7 fa ff ff       	call   802415 <syscall>
  80292e:	83 c4 18             	add    $0x18,%esp
}
  802931:	c9                   	leave  
  802932:	c3                   	ret    

00802933 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802933:	55                   	push   %ebp
  802934:	89 e5                	mov    %esp,%ebp
  802936:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802939:	83 ec 04             	sub    $0x4,%esp
  80293c:	68 68 40 80 00       	push   $0x804068
  802941:	68 0a 01 00 00       	push   $0x10a
  802946:	68 78 40 80 00       	push   $0x804078
  80294b:	e8 88 e0 ff ff       	call   8009d8 <_panic>

00802950 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802950:	55                   	push   %ebp
  802951:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	ff 75 0c             	pushl  0xc(%ebp)
  80295c:	ff 75 08             	pushl  0x8(%ebp)
  80295f:	6a 33                	push   $0x33
  802961:	e8 af fa ff ff       	call   802415 <syscall>
  802966:	83 c4 18             	add    $0x18,%esp
	return;
  802969:	90                   	nop
}
  80296a:	c9                   	leave  
  80296b:	c3                   	ret    

0080296c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80296c:	55                   	push   %ebp
  80296d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80296f:	6a 00                	push   $0x0
  802971:	6a 00                	push   $0x0
  802973:	6a 00                	push   $0x0
  802975:	ff 75 0c             	pushl  0xc(%ebp)
  802978:	ff 75 08             	pushl  0x8(%ebp)
  80297b:	6a 34                	push   $0x34
  80297d:	e8 93 fa ff ff       	call   802415 <syscall>
  802982:	83 c4 18             	add    $0x18,%esp
	return ;
  802985:	90                   	nop
}
  802986:	c9                   	leave  
  802987:	c3                   	ret    

00802988 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802988:	55                   	push   %ebp
  802989:	89 e5                	mov    %esp,%ebp
  80298b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80298e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802995:	eb 36                	jmp    8029cd <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802997:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299a:	c1 e0 04             	shl    $0x4,%eax
  80299d:	05 60 50 80 00       	add    $0x805060,%eax
  8029a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ab:	c1 e0 04             	shl    $0x4,%eax
  8029ae:	05 64 50 80 00       	add    $0x805064,%eax
  8029b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bc:	c1 e0 04             	shl    $0x4,%eax
  8029bf:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029ca:	ff 45 fc             	incl   -0x4(%ebp)
  8029cd:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029d1:	7e c4                	jle    802997 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029d3:	90                   	nop
  8029d4:	c9                   	leave  
  8029d5:	c3                   	ret    

008029d6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029d6:	55                   	push   %ebp
  8029d7:	89 e5                	mov    %esp,%ebp
  8029d9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029dc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029e3:	eb 24                	jmp    802a09 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029e8:	c1 e0 04             	shl    $0x4,%eax
  8029eb:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029f0:	8b 00                	mov    (%eax),%eax
  8029f2:	83 ec 04             	sub    $0x4,%esp
  8029f5:	50                   	push   %eax
  8029f6:	ff 75 f4             	pushl  -0xc(%ebp)
  8029f9:	68 88 40 80 00       	push   $0x804088
  8029fe:	e8 a3 e2 ff ff       	call   800ca6 <cprintf>
  802a03:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a06:	ff 45 f4             	incl   -0xc(%ebp)
  802a09:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a0d:	7e d6                	jle    8029e5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a0f:	90                   	nop
  802a10:	c9                   	leave  
  802a11:	c3                   	ret    

00802a12 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a12:	55                   	push   %ebp
  802a13:	89 e5                	mov    %esp,%ebp
  802a15:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a18:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1b:	83 e8 0a             	sub    $0xa,%eax
  802a1e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a24:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a2a:	8a 00                	mov    (%eax),%al
  802a2c:	0f b6 c0             	movzbl %al,%eax
  802a2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a35:	ba 01 00 00 00       	mov    $0x1,%edx
  802a3a:	88 c1                	mov    %al,%cl
  802a3c:	d3 e2                	shl    %cl,%edx
  802a3e:	89 d0                	mov    %edx,%eax

}
  802a40:	c9                   	leave  
  802a41:	c3                   	ret    

00802a42 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a42:	55                   	push   %ebp
  802a43:	89 e5                	mov    %esp,%ebp
  802a45:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a48:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a4c:	75 0a                	jne    802a58 <alloc_block+0x16>
  802a4e:	b8 00 00 00 00       	mov    $0x0,%eax
  802a53:	e9 9e 04 00 00       	jmp    802ef6 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a58:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5b:	83 c0 0a             	add    $0xa,%eax
  802a5e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a61:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a68:	eb 1e                	jmp    802a88 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6d:	ba 01 00 00 00       	mov    $0x1,%edx
  802a72:	88 c1                	mov    %al,%cl
  802a74:	d3 e2                	shl    %cl,%edx
  802a76:	89 d0                	mov    %edx,%eax
  802a78:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a7b:	72 08                	jb     802a85 <alloc_block+0x43>
			level=i;
  802a7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a80:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a83:	eb 09                	jmp    802a8e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a85:	ff 45 f0             	incl   -0x10(%ebp)
  802a88:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a8c:	7e dc                	jle    802a6a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a8e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a9b:	eb 23                	jmp    802ac0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa0:	c1 e0 04             	shl    $0x4,%eax
  802aa3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802aa8:	8b 00                	mov    (%eax),%eax
  802aaa:	85 c0                	test   %eax,%eax
  802aac:	74 0f                	je     802abd <alloc_block+0x7b>
			found = 1;
  802aae:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ab5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802abb:	eb 09                	jmp    802ac6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802abd:	ff 45 e4             	incl   -0x1c(%ebp)
  802ac0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ac4:	7e d7                	jle    802a9d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ac6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aca:	0f 85 4e 03 00 00    	jne    802e1e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ad0:	e8 46 f2 ff ff       	call   801d1b <create_buddy_space>
  802ad5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ad8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802adc:	75 0a                	jne    802ae8 <alloc_block+0xa6>
  802ade:	b8 00 00 00 00       	mov    $0x0,%eax
  802ae3:	e9 0e 04 00 00       	jmp    802ef6 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ae8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aeb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802aee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802af4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af7:	05 00 08 00 00       	add    $0x800,%eax
  802afc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802aff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b02:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b05:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b0c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b0f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b12:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b15:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b19:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b1c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b1f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b23:	75 14                	jne    802b39 <alloc_block+0xf7>
  802b25:	83 ec 04             	sub    $0x4,%esp
  802b28:	68 98 40 80 00       	push   $0x804098
  802b2d:	6a 5a                	push   $0x5a
  802b2f:	68 bb 40 80 00       	push   $0x8040bb
  802b34:	e8 9f de ff ff       	call   8009d8 <_panic>
  802b39:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b3f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b42:	89 50 02             	mov    %edx,0x2(%eax)
  802b45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b48:	8b 40 02             	mov    0x2(%eax),%eax
  802b4b:	85 c0                	test   %eax,%eax
  802b4d:	74 0d                	je     802b5c <alloc_block+0x11a>
  802b4f:	a1 10 51 80 00       	mov    0x805110,%eax
  802b54:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b57:	89 50 06             	mov    %edx,0x6(%eax)
  802b5a:	eb 08                	jmp    802b64 <alloc_block+0x122>
  802b5c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b5f:	a3 14 51 80 00       	mov    %eax,0x805114
  802b64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b67:	a3 10 51 80 00       	mov    %eax,0x805110
  802b6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b76:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b7b:	40                   	inc    %eax
  802b7c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b81:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b85:	75 14                	jne    802b9b <alloc_block+0x159>
  802b87:	83 ec 04             	sub    $0x4,%esp
  802b8a:	68 98 40 80 00       	push   $0x804098
  802b8f:	6a 5b                	push   $0x5b
  802b91:	68 bb 40 80 00       	push   $0x8040bb
  802b96:	e8 3d de ff ff       	call   8009d8 <_panic>
  802b9b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ba1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba4:	89 50 02             	mov    %edx,0x2(%eax)
  802ba7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802baa:	8b 40 02             	mov    0x2(%eax),%eax
  802bad:	85 c0                	test   %eax,%eax
  802baf:	74 0d                	je     802bbe <alloc_block+0x17c>
  802bb1:	a1 10 51 80 00       	mov    0x805110,%eax
  802bb6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bb9:	89 50 06             	mov    %edx,0x6(%eax)
  802bbc:	eb 08                	jmp    802bc6 <alloc_block+0x184>
  802bbe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc1:	a3 14 51 80 00       	mov    %eax,0x805114
  802bc6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc9:	a3 10 51 80 00       	mov    %eax,0x805110
  802bce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bd8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bdd:	40                   	inc    %eax
  802bde:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802be3:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bea:	e9 2f 02 00 00       	jmp    802e1e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf2:	c1 e0 04             	shl    $0x4,%eax
  802bf5:	05 60 50 80 00       	add    $0x805060,%eax
  802bfa:	8b 00                	mov    (%eax),%eax
  802bfc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bff:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c03:	75 14                	jne    802c19 <alloc_block+0x1d7>
  802c05:	83 ec 04             	sub    $0x4,%esp
  802c08:	68 d3 40 80 00       	push   $0x8040d3
  802c0d:	6a 62                	push   $0x62
  802c0f:	68 bb 40 80 00       	push   $0x8040bb
  802c14:	e8 bf dd ff ff       	call   8009d8 <_panic>
  802c19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1c:	8b 40 02             	mov    0x2(%eax),%eax
  802c1f:	85 c0                	test   %eax,%eax
  802c21:	74 11                	je     802c34 <alloc_block+0x1f2>
  802c23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c26:	8b 40 02             	mov    0x2(%eax),%eax
  802c29:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c2c:	8b 52 06             	mov    0x6(%edx),%edx
  802c2f:	89 50 06             	mov    %edx,0x6(%eax)
  802c32:	eb 14                	jmp    802c48 <alloc_block+0x206>
  802c34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c37:	8b 40 06             	mov    0x6(%eax),%eax
  802c3a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c3d:	c1 e2 04             	shl    $0x4,%edx
  802c40:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c46:	89 02                	mov    %eax,(%edx)
  802c48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c4b:	8b 40 06             	mov    0x6(%eax),%eax
  802c4e:	85 c0                	test   %eax,%eax
  802c50:	74 11                	je     802c63 <alloc_block+0x221>
  802c52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c55:	8b 40 06             	mov    0x6(%eax),%eax
  802c58:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c5b:	8b 52 02             	mov    0x2(%edx),%edx
  802c5e:	89 50 02             	mov    %edx,0x2(%eax)
  802c61:	eb 14                	jmp    802c77 <alloc_block+0x235>
  802c63:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c66:	8b 40 02             	mov    0x2(%eax),%eax
  802c69:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c6c:	c1 e2 04             	shl    $0x4,%edx
  802c6f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c75:	89 02                	mov    %eax,(%edx)
  802c77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8e:	c1 e0 04             	shl    $0x4,%eax
  802c91:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c96:	8b 00                	mov    (%eax),%eax
  802c98:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9e:	c1 e0 04             	shl    $0x4,%eax
  802ca1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ca6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ca8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cab:	48                   	dec    %eax
  802cac:	ba 01 00 00 00       	mov    $0x1,%edx
  802cb1:	88 c1                	mov    %al,%cl
  802cb3:	d3 e2                	shl    %cl,%edx
  802cb5:	89 d0                	mov    %edx,%eax
  802cb7:	89 c2                	mov    %eax,%edx
  802cb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbc:	31 d0                	xor    %edx,%eax
  802cbe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cc1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cd2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cd9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cdc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ce0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce9:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ceb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cef:	75 14                	jne    802d05 <alloc_block+0x2c3>
  802cf1:	83 ec 04             	sub    $0x4,%esp
  802cf4:	68 98 40 80 00       	push   $0x804098
  802cf9:	6a 69                	push   $0x69
  802cfb:	68 bb 40 80 00       	push   $0x8040bb
  802d00:	e8 d3 dc ff ff       	call   8009d8 <_panic>
  802d05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d08:	48                   	dec    %eax
  802d09:	c1 e0 04             	shl    $0x4,%eax
  802d0c:	05 60 50 80 00       	add    $0x805060,%eax
  802d11:	8b 10                	mov    (%eax),%edx
  802d13:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d16:	89 50 02             	mov    %edx,0x2(%eax)
  802d19:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d1c:	8b 40 02             	mov    0x2(%eax),%eax
  802d1f:	85 c0                	test   %eax,%eax
  802d21:	74 16                	je     802d39 <alloc_block+0x2f7>
  802d23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d26:	48                   	dec    %eax
  802d27:	c1 e0 04             	shl    $0x4,%eax
  802d2a:	05 60 50 80 00       	add    $0x805060,%eax
  802d2f:	8b 00                	mov    (%eax),%eax
  802d31:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d34:	89 50 06             	mov    %edx,0x6(%eax)
  802d37:	eb 12                	jmp    802d4b <alloc_block+0x309>
  802d39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3c:	48                   	dec    %eax
  802d3d:	c1 e0 04             	shl    $0x4,%eax
  802d40:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d46:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d49:	89 02                	mov    %eax,(%edx)
  802d4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4e:	48                   	dec    %eax
  802d4f:	c1 e0 04             	shl    $0x4,%eax
  802d52:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d58:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d5b:	89 02                	mov    %eax,(%edx)
  802d5d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d60:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d6a:	48                   	dec    %eax
  802d6b:	89 c2                	mov    %eax,%edx
  802d6d:	c1 e2 04             	shl    $0x4,%edx
  802d70:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d76:	8b 12                	mov    (%edx),%edx
  802d78:	42                   	inc    %edx
  802d79:	c1 e0 04             	shl    $0x4,%eax
  802d7c:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d81:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d83:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d87:	75 14                	jne    802d9d <alloc_block+0x35b>
  802d89:	83 ec 04             	sub    $0x4,%esp
  802d8c:	68 98 40 80 00       	push   $0x804098
  802d91:	6a 6a                	push   $0x6a
  802d93:	68 bb 40 80 00       	push   $0x8040bb
  802d98:	e8 3b dc ff ff       	call   8009d8 <_panic>
  802d9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da0:	48                   	dec    %eax
  802da1:	c1 e0 04             	shl    $0x4,%eax
  802da4:	05 60 50 80 00       	add    $0x805060,%eax
  802da9:	8b 10                	mov    (%eax),%edx
  802dab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dae:	89 50 02             	mov    %edx,0x2(%eax)
  802db1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db4:	8b 40 02             	mov    0x2(%eax),%eax
  802db7:	85 c0                	test   %eax,%eax
  802db9:	74 16                	je     802dd1 <alloc_block+0x38f>
  802dbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbe:	48                   	dec    %eax
  802dbf:	c1 e0 04             	shl    $0x4,%eax
  802dc2:	05 60 50 80 00       	add    $0x805060,%eax
  802dc7:	8b 00                	mov    (%eax),%eax
  802dc9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dcc:	89 50 06             	mov    %edx,0x6(%eax)
  802dcf:	eb 12                	jmp    802de3 <alloc_block+0x3a1>
  802dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd4:	48                   	dec    %eax
  802dd5:	c1 e0 04             	shl    $0x4,%eax
  802dd8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de1:	89 02                	mov    %eax,(%edx)
  802de3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de6:	48                   	dec    %eax
  802de7:	c1 e0 04             	shl    $0x4,%eax
  802dea:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802df0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df3:	89 02                	mov    %eax,(%edx)
  802df5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e02:	48                   	dec    %eax
  802e03:	89 c2                	mov    %eax,%edx
  802e05:	c1 e2 04             	shl    $0x4,%edx
  802e08:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e0e:	8b 12                	mov    (%edx),%edx
  802e10:	42                   	inc    %edx
  802e11:	c1 e0 04             	shl    $0x4,%eax
  802e14:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e19:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e1b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e24:	0f 87 c5 fd ff ff    	ja     802bef <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2d:	c1 e0 04             	shl    $0x4,%eax
  802e30:	05 60 50 80 00       	add    $0x805060,%eax
  802e35:	8b 00                	mov    (%eax),%eax
  802e37:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e3a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e3e:	75 14                	jne    802e54 <alloc_block+0x412>
  802e40:	83 ec 04             	sub    $0x4,%esp
  802e43:	68 d3 40 80 00       	push   $0x8040d3
  802e48:	6a 6e                	push   $0x6e
  802e4a:	68 bb 40 80 00       	push   $0x8040bb
  802e4f:	e8 84 db ff ff       	call   8009d8 <_panic>
  802e54:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e57:	8b 40 02             	mov    0x2(%eax),%eax
  802e5a:	85 c0                	test   %eax,%eax
  802e5c:	74 11                	je     802e6f <alloc_block+0x42d>
  802e5e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e61:	8b 40 02             	mov    0x2(%eax),%eax
  802e64:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e67:	8b 52 06             	mov    0x6(%edx),%edx
  802e6a:	89 50 06             	mov    %edx,0x6(%eax)
  802e6d:	eb 14                	jmp    802e83 <alloc_block+0x441>
  802e6f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e72:	8b 40 06             	mov    0x6(%eax),%eax
  802e75:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e78:	c1 e2 04             	shl    $0x4,%edx
  802e7b:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e81:	89 02                	mov    %eax,(%edx)
  802e83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e86:	8b 40 06             	mov    0x6(%eax),%eax
  802e89:	85 c0                	test   %eax,%eax
  802e8b:	74 11                	je     802e9e <alloc_block+0x45c>
  802e8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e90:	8b 40 06             	mov    0x6(%eax),%eax
  802e93:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e96:	8b 52 02             	mov    0x2(%edx),%edx
  802e99:	89 50 02             	mov    %edx,0x2(%eax)
  802e9c:	eb 14                	jmp    802eb2 <alloc_block+0x470>
  802e9e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea1:	8b 40 02             	mov    0x2(%eax),%eax
  802ea4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea7:	c1 e2 04             	shl    $0x4,%edx
  802eaa:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802eb0:	89 02                	mov    %eax,(%edx)
  802eb2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ebc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec9:	c1 e0 04             	shl    $0x4,%eax
  802ecc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ed1:	8b 00                	mov    (%eax),%eax
  802ed3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed9:	c1 e0 04             	shl    $0x4,%eax
  802edc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ee1:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ee3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802eea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eed:	83 c0 0a             	add    $0xa,%eax
  802ef0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ef3:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ef6:	c9                   	leave  
  802ef7:	c3                   	ret    

00802ef8 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ef8:	55                   	push   %ebp
  802ef9:	89 e5                	mov    %esp,%ebp
  802efb:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802efe:	8b 45 08             	mov    0x8(%ebp),%eax
  802f01:	83 e8 0a             	sub    $0xa,%eax
  802f04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f10:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f14:	e9 1a 01 00 00       	jmp    803033 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1c:	83 c0 0a             	add    $0xa,%eax
  802f1f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f22:	ff 75 ec             	pushl  -0x14(%ebp)
  802f25:	e8 e8 fa ff ff       	call   802a12 <get_block_size>
  802f2a:	83 c4 04             	add    $0x4,%esp
  802f2d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f30:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f33:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f36:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3c:	8a 40 01             	mov    0x1(%eax),%al
  802f3f:	3c 01                	cmp    $0x1,%al
  802f41:	0f 85 f9 00 00 00    	jne    803040 <free_block+0x148>
  802f47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4a:	8a 10                	mov    (%eax),%dl
  802f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4f:	8a 00                	mov    (%eax),%al
  802f51:	38 c2                	cmp    %al,%dl
  802f53:	0f 85 e7 00 00 00    	jne    803040 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f5f:	73 06                	jae    802f67 <free_block+0x6f>
  802f61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f64:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f67:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f6b:	75 17                	jne    802f84 <free_block+0x8c>
  802f6d:	83 ec 04             	sub    $0x4,%esp
  802f70:	68 d3 40 80 00       	push   $0x8040d3
  802f75:	68 83 00 00 00       	push   $0x83
  802f7a:	68 bb 40 80 00       	push   $0x8040bb
  802f7f:	e8 54 da ff ff       	call   8009d8 <_panic>
  802f84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f87:	8b 40 02             	mov    0x2(%eax),%eax
  802f8a:	85 c0                	test   %eax,%eax
  802f8c:	74 11                	je     802f9f <free_block+0xa7>
  802f8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f91:	8b 40 02             	mov    0x2(%eax),%eax
  802f94:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f97:	8b 52 06             	mov    0x6(%edx),%edx
  802f9a:	89 50 06             	mov    %edx,0x6(%eax)
  802f9d:	eb 19                	jmp    802fb8 <free_block+0xc0>
  802f9f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa2:	8a 00                	mov    (%eax),%al
  802fa4:	0f b6 d0             	movzbl %al,%edx
  802fa7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802faa:	8b 40 06             	mov    0x6(%eax),%eax
  802fad:	c1 e2 04             	shl    $0x4,%edx
  802fb0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fb6:	89 02                	mov    %eax,(%edx)
  802fb8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fbb:	8b 40 06             	mov    0x6(%eax),%eax
  802fbe:	85 c0                	test   %eax,%eax
  802fc0:	74 11                	je     802fd3 <free_block+0xdb>
  802fc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc5:	8b 40 06             	mov    0x6(%eax),%eax
  802fc8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fcb:	8b 52 02             	mov    0x2(%edx),%edx
  802fce:	89 50 02             	mov    %edx,0x2(%eax)
  802fd1:	eb 19                	jmp    802fec <free_block+0xf4>
  802fd3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd6:	8a 00                	mov    (%eax),%al
  802fd8:	0f b6 d0             	movzbl %al,%edx
  802fdb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fde:	8b 40 02             	mov    0x2(%eax),%eax
  802fe1:	c1 e2 04             	shl    $0x4,%edx
  802fe4:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fea:	89 02                	mov    %eax,(%edx)
  802fec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fef:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ff6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803000:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	0f b6 c0             	movzbl %al,%eax
  803008:	89 c2                	mov    %eax,%edx
  80300a:	c1 e2 04             	shl    $0x4,%edx
  80300d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803013:	8b 12                	mov    (%edx),%edx
  803015:	4a                   	dec    %edx
  803016:	c1 e0 04             	shl    $0x4,%eax
  803019:	05 6c 50 80 00       	add    $0x80506c,%eax
  80301e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803020:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803023:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803026:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803029:	8a 00                	mov    (%eax),%al
  80302b:	8d 50 01             	lea    0x1(%eax),%edx
  80302e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803031:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803033:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803036:	8a 00                	mov    (%eax),%al
  803038:	3c 0b                	cmp    $0xb,%al
  80303a:	0f 86 d9 fe ff ff    	jbe    802f19 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803043:	8a 00                	mov    (%eax),%al
  803045:	3c 0b                	cmp    $0xb,%al
  803047:	76 1c                	jbe    803065 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803049:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80304c:	83 c0 0a             	add    $0xa,%eax
  80304f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803052:	83 ec 0c             	sub    $0xc,%esp
  803055:	ff 75 e0             	pushl  -0x20(%ebp)
  803058:	e8 08 ed ff ff       	call   801d65 <delete_buddy_space>
  80305d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803060:	e9 af 00 00 00       	jmp    803114 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803065:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803069:	75 17                	jne    803082 <free_block+0x18a>
  80306b:	83 ec 04             	sub    $0x4,%esp
  80306e:	68 98 40 80 00       	push   $0x804098
  803073:	68 8d 00 00 00       	push   $0x8d
  803078:	68 bb 40 80 00       	push   $0x8040bb
  80307d:	e8 56 d9 ff ff       	call   8009d8 <_panic>
  803082:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	0f b6 c0             	movzbl %al,%eax
  80308a:	c1 e0 04             	shl    $0x4,%eax
  80308d:	05 60 50 80 00       	add    $0x805060,%eax
  803092:	8b 10                	mov    (%eax),%edx
  803094:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803097:	89 50 02             	mov    %edx,0x2(%eax)
  80309a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309d:	8b 40 02             	mov    0x2(%eax),%eax
  8030a0:	85 c0                	test   %eax,%eax
  8030a2:	74 1a                	je     8030be <free_block+0x1c6>
  8030a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a7:	8a 00                	mov    (%eax),%al
  8030a9:	0f b6 c0             	movzbl %al,%eax
  8030ac:	c1 e0 04             	shl    $0x4,%eax
  8030af:	05 60 50 80 00       	add    $0x805060,%eax
  8030b4:	8b 00                	mov    (%eax),%eax
  8030b6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030b9:	89 50 06             	mov    %edx,0x6(%eax)
  8030bc:	eb 16                	jmp    8030d4 <free_block+0x1dc>
  8030be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c1:	8a 00                	mov    (%eax),%al
  8030c3:	0f b6 c0             	movzbl %al,%eax
  8030c6:	c1 e0 04             	shl    $0x4,%eax
  8030c9:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d2:	89 02                	mov    %eax,(%edx)
  8030d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f b6 c0             	movzbl %al,%eax
  8030dc:	c1 e0 04             	shl    $0x4,%eax
  8030df:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e8:	89 02                	mov    %eax,(%edx)
  8030ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f7:	8a 00                	mov    (%eax),%al
  8030f9:	0f b6 c0             	movzbl %al,%eax
  8030fc:	89 c2                	mov    %eax,%edx
  8030fe:	c1 e2 04             	shl    $0x4,%edx
  803101:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803107:	8b 12                	mov    (%edx),%edx
  803109:	42                   	inc    %edx
  80310a:	c1 e0 04             	shl    $0x4,%eax
  80310d:	05 6c 50 80 00       	add    $0x80506c,%eax
  803112:	89 10                	mov    %edx,(%eax)
}
  803114:	90                   	nop
  803115:	c9                   	leave  
  803116:	c3                   	ret    

00803117 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803117:	55                   	push   %ebp
  803118:	89 e5                	mov    %esp,%ebp
  80311a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80311d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803121:	75 13                	jne    803136 <realloc_block+0x1f>
  803123:	83 ec 0c             	sub    $0xc,%esp
  803126:	ff 75 0c             	pushl  0xc(%ebp)
  803129:	e8 14 f9 ff ff       	call   802a42 <alloc_block>
  80312e:	83 c4 10             	add    $0x10,%esp
  803131:	e9 a7 03 00 00       	jmp    8034dd <realloc_block+0x3c6>
	if(newSize==0){
  803136:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80313a:	75 18                	jne    803154 <realloc_block+0x3d>
		free_block(va);
  80313c:	83 ec 0c             	sub    $0xc,%esp
  80313f:	ff 75 08             	pushl  0x8(%ebp)
  803142:	e8 b1 fd ff ff       	call   802ef8 <free_block>
  803147:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80314a:	b8 00 00 00 00       	mov    $0x0,%eax
  80314f:	e9 89 03 00 00       	jmp    8034dd <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803154:	8b 45 08             	mov    0x8(%ebp),%eax
  803157:	83 e8 0a             	sub    $0xa,%eax
  80315a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80315d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803160:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803163:	8b 45 0c             	mov    0xc(%ebp),%eax
  803166:	83 c0 0a             	add    $0xa,%eax
  803169:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80316c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803173:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80317a:	eb 1e                	jmp    80319a <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80317c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317f:	ba 01 00 00 00       	mov    $0x1,%edx
  803184:	88 c1                	mov    %al,%cl
  803186:	d3 e2                	shl    %cl,%edx
  803188:	89 d0                	mov    %edx,%eax
  80318a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80318d:	72 08                	jb     803197 <realloc_block+0x80>
			needed_level=i;
  80318f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803192:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803195:	eb 09                	jmp    8031a0 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803197:	ff 45 f0             	incl   -0x10(%ebp)
  80319a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80319e:	7e dc                	jle    80317c <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8031a0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8031a4:	75 0a                	jne    8031b0 <realloc_block+0x99>
  8031a6:	b8 00 00 00 00       	mov    $0x0,%eax
  8031ab:	e9 2d 03 00 00       	jmp    8034dd <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8031b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b3:	8a 00                	mov    (%eax),%al
  8031b5:	0f b6 c0             	movzbl %al,%eax
  8031b8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031bb:	0f 8c 0b 01 00 00    	jl     8032cc <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8031c1:	e9 ed 00 00 00       	jmp    8032b3 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8031c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c9:	8a 00                	mov    (%eax),%al
  8031cb:	0f b6 c0             	movzbl %al,%eax
  8031ce:	48                   	dec    %eax
  8031cf:	ba 01 00 00 00       	mov    $0x1,%edx
  8031d4:	88 c1                	mov    %al,%cl
  8031d6:	d3 e2                	shl    %cl,%edx
  8031d8:	89 d0                	mov    %edx,%eax
  8031da:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031dd:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031e0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031e3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e9:	8a 00                	mov    (%eax),%al
  8031eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f1:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f6:	8a 10                	mov    (%eax),%dl
  8031f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031fb:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803200:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803204:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803208:	75 17                	jne    803221 <realloc_block+0x10a>
  80320a:	83 ec 04             	sub    $0x4,%esp
  80320d:	68 98 40 80 00       	push   $0x804098
  803212:	68 b4 00 00 00       	push   $0xb4
  803217:	68 bb 40 80 00       	push   $0x8040bb
  80321c:	e8 b7 d7 ff ff       	call   8009d8 <_panic>
  803221:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803224:	8a 00                	mov    (%eax),%al
  803226:	0f b6 c0             	movzbl %al,%eax
  803229:	c1 e0 04             	shl    $0x4,%eax
  80322c:	05 60 50 80 00       	add    $0x805060,%eax
  803231:	8b 10                	mov    (%eax),%edx
  803233:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803236:	89 50 02             	mov    %edx,0x2(%eax)
  803239:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80323c:	8b 40 02             	mov    0x2(%eax),%eax
  80323f:	85 c0                	test   %eax,%eax
  803241:	74 1a                	je     80325d <realloc_block+0x146>
  803243:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803246:	8a 00                	mov    (%eax),%al
  803248:	0f b6 c0             	movzbl %al,%eax
  80324b:	c1 e0 04             	shl    $0x4,%eax
  80324e:	05 60 50 80 00       	add    $0x805060,%eax
  803253:	8b 00                	mov    (%eax),%eax
  803255:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803258:	89 50 06             	mov    %edx,0x6(%eax)
  80325b:	eb 16                	jmp    803273 <realloc_block+0x15c>
  80325d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803260:	8a 00                	mov    (%eax),%al
  803262:	0f b6 c0             	movzbl %al,%eax
  803265:	c1 e0 04             	shl    $0x4,%eax
  803268:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80326e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803271:	89 02                	mov    %eax,(%edx)
  803273:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803276:	8a 00                	mov    (%eax),%al
  803278:	0f b6 c0             	movzbl %al,%eax
  80327b:	c1 e0 04             	shl    $0x4,%eax
  80327e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803284:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803287:	89 02                	mov    %eax,(%edx)
  803289:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80328c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803293:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803296:	8a 00                	mov    (%eax),%al
  803298:	0f b6 c0             	movzbl %al,%eax
  80329b:	89 c2                	mov    %eax,%edx
  80329d:	c1 e2 04             	shl    $0x4,%edx
  8032a0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032a6:	8b 12                	mov    (%edx),%edx
  8032a8:	42                   	inc    %edx
  8032a9:	c1 e0 04             	shl    $0x4,%eax
  8032ac:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032b1:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8032b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b6:	8a 00                	mov    (%eax),%al
  8032b8:	0f b6 c0             	movzbl %al,%eax
  8032bb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032be:	0f 8f 02 ff ff ff    	jg     8031c6 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8032c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c7:	e9 11 02 00 00       	jmp    8034dd <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8032cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032cf:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032d5:	8a 00                	mov    (%eax),%al
  8032d7:	0f b6 c0             	movzbl %al,%eax
  8032da:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032dd:	eb 42                	jmp    803321 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032e2:	ba 01 00 00 00       	mov    $0x1,%edx
  8032e7:	88 c1                	mov    %al,%cl
  8032e9:	d3 e2                	shl    %cl,%edx
  8032eb:	89 d0                	mov    %edx,%eax
  8032ed:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032f0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032f3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032f6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032f9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032fc:	8a 40 01             	mov    0x1(%eax),%al
  8032ff:	3c 01                	cmp    $0x1,%al
  803301:	75 26                	jne    803329 <realloc_block+0x212>
  803303:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803306:	8a 00                	mov    (%eax),%al
  803308:	0f b6 c0             	movzbl %al,%eax
  80330b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80330e:	75 19                	jne    803329 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803310:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803313:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803316:	73 06                	jae    80331e <realloc_block+0x207>
  803318:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80331b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80331e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803321:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803324:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803327:	7c b6                	jl     8032df <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803329:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80332f:	0f 85 56 01 00 00    	jne    80348b <realloc_block+0x374>
		check_address=address;
  803335:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803338:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80333b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80333e:	8a 00                	mov    (%eax),%al
  803340:	0f b6 c0             	movzbl %al,%eax
  803343:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803346:	e9 e4 00 00 00       	jmp    80342f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80334b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334e:	ba 01 00 00 00       	mov    $0x1,%edx
  803353:	88 c1                	mov    %al,%cl
  803355:	d3 e2                	shl    %cl,%edx
  803357:	89 d0                	mov    %edx,%eax
  803359:	33 45 ec             	xor    -0x14(%ebp),%eax
  80335c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80335f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803362:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803365:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803369:	75 17                	jne    803382 <realloc_block+0x26b>
  80336b:	83 ec 04             	sub    $0x4,%esp
  80336e:	68 d3 40 80 00       	push   $0x8040d3
  803373:	68 ca 00 00 00       	push   $0xca
  803378:	68 bb 40 80 00       	push   $0x8040bb
  80337d:	e8 56 d6 ff ff       	call   8009d8 <_panic>
  803382:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803385:	8b 40 02             	mov    0x2(%eax),%eax
  803388:	85 c0                	test   %eax,%eax
  80338a:	74 11                	je     80339d <realloc_block+0x286>
  80338c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80338f:	8b 40 02             	mov    0x2(%eax),%eax
  803392:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803395:	8b 52 06             	mov    0x6(%edx),%edx
  803398:	89 50 06             	mov    %edx,0x6(%eax)
  80339b:	eb 19                	jmp    8033b6 <realloc_block+0x29f>
  80339d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a0:	8a 00                	mov    (%eax),%al
  8033a2:	0f b6 d0             	movzbl %al,%edx
  8033a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a8:	8b 40 06             	mov    0x6(%eax),%eax
  8033ab:	c1 e2 04             	shl    $0x4,%edx
  8033ae:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8033b4:	89 02                	mov    %eax,(%edx)
  8033b6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b9:	8b 40 06             	mov    0x6(%eax),%eax
  8033bc:	85 c0                	test   %eax,%eax
  8033be:	74 11                	je     8033d1 <realloc_block+0x2ba>
  8033c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c3:	8b 40 06             	mov    0x6(%eax),%eax
  8033c6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033c9:	8b 52 02             	mov    0x2(%edx),%edx
  8033cc:	89 50 02             	mov    %edx,0x2(%eax)
  8033cf:	eb 19                	jmp    8033ea <realloc_block+0x2d3>
  8033d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d4:	8a 00                	mov    (%eax),%al
  8033d6:	0f b6 d0             	movzbl %al,%edx
  8033d9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033dc:	8b 40 02             	mov    0x2(%eax),%eax
  8033df:	c1 e2 04             	shl    $0x4,%edx
  8033e2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033e8:	89 02                	mov    %eax,(%edx)
  8033ea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033f4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033fe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803401:	8a 00                	mov    (%eax),%al
  803403:	0f b6 c0             	movzbl %al,%eax
  803406:	89 c2                	mov    %eax,%edx
  803408:	c1 e2 04             	shl    $0x4,%edx
  80340b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803411:	8b 12                	mov    (%edx),%edx
  803413:	4a                   	dec    %edx
  803414:	c1 e0 04             	shl    $0x4,%eax
  803417:	05 6c 50 80 00       	add    $0x80506c,%eax
  80341c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80341e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803421:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803424:	73 06                	jae    80342c <realloc_block+0x315>
  803426:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803429:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80342c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80342f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803432:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803435:	0f 8c 10 ff ff ff    	jl     80334b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80343b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80343e:	83 c0 0a             	add    $0xa,%eax
  803441:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803444:	8b 45 08             	mov    0x8(%ebp),%eax
  803447:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80344a:	74 23                	je     80346f <realloc_block+0x358>
  80344c:	83 ec 0c             	sub    $0xc,%esp
  80344f:	ff 75 08             	pushl  0x8(%ebp)
  803452:	e8 bb f5 ff ff       	call   802a12 <get_block_size>
  803457:	83 c4 10             	add    $0x10,%esp
  80345a:	83 e8 0a             	sub    $0xa,%eax
  80345d:	83 ec 04             	sub    $0x4,%esp
  803460:	50                   	push   %eax
  803461:	ff 75 08             	pushl  0x8(%ebp)
  803464:	ff 75 c0             	pushl  -0x40(%ebp)
  803467:	e8 1c e2 ff ff       	call   801688 <memmove>
  80346c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80346f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803472:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803475:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803478:	88 c2                	mov    %al,%dl
  80347a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80347d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80347f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803482:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803486:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803489:	eb 52                	jmp    8034dd <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80348b:	83 ec 0c             	sub    $0xc,%esp
  80348e:	ff 75 0c             	pushl  0xc(%ebp)
  803491:	e8 ac f5 ff ff       	call   802a42 <alloc_block>
  803496:	83 c4 10             	add    $0x10,%esp
  803499:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80349c:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8034a0:	74 36                	je     8034d8 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034a2:	83 ec 0c             	sub    $0xc,%esp
  8034a5:	ff 75 08             	pushl  0x8(%ebp)
  8034a8:	e8 65 f5 ff ff       	call   802a12 <get_block_size>
  8034ad:	83 c4 10             	add    $0x10,%esp
  8034b0:	83 e8 0a             	sub    $0xa,%eax
  8034b3:	83 ec 04             	sub    $0x4,%esp
  8034b6:	50                   	push   %eax
  8034b7:	ff 75 08             	pushl  0x8(%ebp)
  8034ba:	ff 75 b8             	pushl  -0x48(%ebp)
  8034bd:	e8 4e e1 ff ff       	call   801610 <memcpy>
  8034c2:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8034c5:	83 ec 0c             	sub    $0xc,%esp
  8034c8:	ff 75 08             	pushl  0x8(%ebp)
  8034cb:	e8 28 fa ff ff       	call   802ef8 <free_block>
  8034d0:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034d3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034d6:	eb 05                	jmp    8034dd <realloc_block+0x3c6>
	}
	return NULL;
  8034d8:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034dd:	c9                   	leave  
  8034de:	c3                   	ret    
  8034df:	90                   	nop

008034e0 <__udivdi3>:
  8034e0:	55                   	push   %ebp
  8034e1:	57                   	push   %edi
  8034e2:	56                   	push   %esi
  8034e3:	53                   	push   %ebx
  8034e4:	83 ec 1c             	sub    $0x1c,%esp
  8034e7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034eb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034ef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034f3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034f7:	89 ca                	mov    %ecx,%edx
  8034f9:	89 f8                	mov    %edi,%eax
  8034fb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034ff:	85 f6                	test   %esi,%esi
  803501:	75 2d                	jne    803530 <__udivdi3+0x50>
  803503:	39 cf                	cmp    %ecx,%edi
  803505:	77 65                	ja     80356c <__udivdi3+0x8c>
  803507:	89 fd                	mov    %edi,%ebp
  803509:	85 ff                	test   %edi,%edi
  80350b:	75 0b                	jne    803518 <__udivdi3+0x38>
  80350d:	b8 01 00 00 00       	mov    $0x1,%eax
  803512:	31 d2                	xor    %edx,%edx
  803514:	f7 f7                	div    %edi
  803516:	89 c5                	mov    %eax,%ebp
  803518:	31 d2                	xor    %edx,%edx
  80351a:	89 c8                	mov    %ecx,%eax
  80351c:	f7 f5                	div    %ebp
  80351e:	89 c1                	mov    %eax,%ecx
  803520:	89 d8                	mov    %ebx,%eax
  803522:	f7 f5                	div    %ebp
  803524:	89 cf                	mov    %ecx,%edi
  803526:	89 fa                	mov    %edi,%edx
  803528:	83 c4 1c             	add    $0x1c,%esp
  80352b:	5b                   	pop    %ebx
  80352c:	5e                   	pop    %esi
  80352d:	5f                   	pop    %edi
  80352e:	5d                   	pop    %ebp
  80352f:	c3                   	ret    
  803530:	39 ce                	cmp    %ecx,%esi
  803532:	77 28                	ja     80355c <__udivdi3+0x7c>
  803534:	0f bd fe             	bsr    %esi,%edi
  803537:	83 f7 1f             	xor    $0x1f,%edi
  80353a:	75 40                	jne    80357c <__udivdi3+0x9c>
  80353c:	39 ce                	cmp    %ecx,%esi
  80353e:	72 0a                	jb     80354a <__udivdi3+0x6a>
  803540:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803544:	0f 87 9e 00 00 00    	ja     8035e8 <__udivdi3+0x108>
  80354a:	b8 01 00 00 00       	mov    $0x1,%eax
  80354f:	89 fa                	mov    %edi,%edx
  803551:	83 c4 1c             	add    $0x1c,%esp
  803554:	5b                   	pop    %ebx
  803555:	5e                   	pop    %esi
  803556:	5f                   	pop    %edi
  803557:	5d                   	pop    %ebp
  803558:	c3                   	ret    
  803559:	8d 76 00             	lea    0x0(%esi),%esi
  80355c:	31 ff                	xor    %edi,%edi
  80355e:	31 c0                	xor    %eax,%eax
  803560:	89 fa                	mov    %edi,%edx
  803562:	83 c4 1c             	add    $0x1c,%esp
  803565:	5b                   	pop    %ebx
  803566:	5e                   	pop    %esi
  803567:	5f                   	pop    %edi
  803568:	5d                   	pop    %ebp
  803569:	c3                   	ret    
  80356a:	66 90                	xchg   %ax,%ax
  80356c:	89 d8                	mov    %ebx,%eax
  80356e:	f7 f7                	div    %edi
  803570:	31 ff                	xor    %edi,%edi
  803572:	89 fa                	mov    %edi,%edx
  803574:	83 c4 1c             	add    $0x1c,%esp
  803577:	5b                   	pop    %ebx
  803578:	5e                   	pop    %esi
  803579:	5f                   	pop    %edi
  80357a:	5d                   	pop    %ebp
  80357b:	c3                   	ret    
  80357c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803581:	89 eb                	mov    %ebp,%ebx
  803583:	29 fb                	sub    %edi,%ebx
  803585:	89 f9                	mov    %edi,%ecx
  803587:	d3 e6                	shl    %cl,%esi
  803589:	89 c5                	mov    %eax,%ebp
  80358b:	88 d9                	mov    %bl,%cl
  80358d:	d3 ed                	shr    %cl,%ebp
  80358f:	89 e9                	mov    %ebp,%ecx
  803591:	09 f1                	or     %esi,%ecx
  803593:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803597:	89 f9                	mov    %edi,%ecx
  803599:	d3 e0                	shl    %cl,%eax
  80359b:	89 c5                	mov    %eax,%ebp
  80359d:	89 d6                	mov    %edx,%esi
  80359f:	88 d9                	mov    %bl,%cl
  8035a1:	d3 ee                	shr    %cl,%esi
  8035a3:	89 f9                	mov    %edi,%ecx
  8035a5:	d3 e2                	shl    %cl,%edx
  8035a7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035ab:	88 d9                	mov    %bl,%cl
  8035ad:	d3 e8                	shr    %cl,%eax
  8035af:	09 c2                	or     %eax,%edx
  8035b1:	89 d0                	mov    %edx,%eax
  8035b3:	89 f2                	mov    %esi,%edx
  8035b5:	f7 74 24 0c          	divl   0xc(%esp)
  8035b9:	89 d6                	mov    %edx,%esi
  8035bb:	89 c3                	mov    %eax,%ebx
  8035bd:	f7 e5                	mul    %ebp
  8035bf:	39 d6                	cmp    %edx,%esi
  8035c1:	72 19                	jb     8035dc <__udivdi3+0xfc>
  8035c3:	74 0b                	je     8035d0 <__udivdi3+0xf0>
  8035c5:	89 d8                	mov    %ebx,%eax
  8035c7:	31 ff                	xor    %edi,%edi
  8035c9:	e9 58 ff ff ff       	jmp    803526 <__udivdi3+0x46>
  8035ce:	66 90                	xchg   %ax,%ax
  8035d0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8035d4:	89 f9                	mov    %edi,%ecx
  8035d6:	d3 e2                	shl    %cl,%edx
  8035d8:	39 c2                	cmp    %eax,%edx
  8035da:	73 e9                	jae    8035c5 <__udivdi3+0xe5>
  8035dc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8035df:	31 ff                	xor    %edi,%edi
  8035e1:	e9 40 ff ff ff       	jmp    803526 <__udivdi3+0x46>
  8035e6:	66 90                	xchg   %ax,%ax
  8035e8:	31 c0                	xor    %eax,%eax
  8035ea:	e9 37 ff ff ff       	jmp    803526 <__udivdi3+0x46>
  8035ef:	90                   	nop

008035f0 <__umoddi3>:
  8035f0:	55                   	push   %ebp
  8035f1:	57                   	push   %edi
  8035f2:	56                   	push   %esi
  8035f3:	53                   	push   %ebx
  8035f4:	83 ec 1c             	sub    $0x1c,%esp
  8035f7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035fb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035ff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803603:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803607:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80360b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80360f:	89 f3                	mov    %esi,%ebx
  803611:	89 fa                	mov    %edi,%edx
  803613:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803617:	89 34 24             	mov    %esi,(%esp)
  80361a:	85 c0                	test   %eax,%eax
  80361c:	75 1a                	jne    803638 <__umoddi3+0x48>
  80361e:	39 f7                	cmp    %esi,%edi
  803620:	0f 86 a2 00 00 00    	jbe    8036c8 <__umoddi3+0xd8>
  803626:	89 c8                	mov    %ecx,%eax
  803628:	89 f2                	mov    %esi,%edx
  80362a:	f7 f7                	div    %edi
  80362c:	89 d0                	mov    %edx,%eax
  80362e:	31 d2                	xor    %edx,%edx
  803630:	83 c4 1c             	add    $0x1c,%esp
  803633:	5b                   	pop    %ebx
  803634:	5e                   	pop    %esi
  803635:	5f                   	pop    %edi
  803636:	5d                   	pop    %ebp
  803637:	c3                   	ret    
  803638:	39 f0                	cmp    %esi,%eax
  80363a:	0f 87 ac 00 00 00    	ja     8036ec <__umoddi3+0xfc>
  803640:	0f bd e8             	bsr    %eax,%ebp
  803643:	83 f5 1f             	xor    $0x1f,%ebp
  803646:	0f 84 ac 00 00 00    	je     8036f8 <__umoddi3+0x108>
  80364c:	bf 20 00 00 00       	mov    $0x20,%edi
  803651:	29 ef                	sub    %ebp,%edi
  803653:	89 fe                	mov    %edi,%esi
  803655:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803659:	89 e9                	mov    %ebp,%ecx
  80365b:	d3 e0                	shl    %cl,%eax
  80365d:	89 d7                	mov    %edx,%edi
  80365f:	89 f1                	mov    %esi,%ecx
  803661:	d3 ef                	shr    %cl,%edi
  803663:	09 c7                	or     %eax,%edi
  803665:	89 e9                	mov    %ebp,%ecx
  803667:	d3 e2                	shl    %cl,%edx
  803669:	89 14 24             	mov    %edx,(%esp)
  80366c:	89 d8                	mov    %ebx,%eax
  80366e:	d3 e0                	shl    %cl,%eax
  803670:	89 c2                	mov    %eax,%edx
  803672:	8b 44 24 08          	mov    0x8(%esp),%eax
  803676:	d3 e0                	shl    %cl,%eax
  803678:	89 44 24 04          	mov    %eax,0x4(%esp)
  80367c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803680:	89 f1                	mov    %esi,%ecx
  803682:	d3 e8                	shr    %cl,%eax
  803684:	09 d0                	or     %edx,%eax
  803686:	d3 eb                	shr    %cl,%ebx
  803688:	89 da                	mov    %ebx,%edx
  80368a:	f7 f7                	div    %edi
  80368c:	89 d3                	mov    %edx,%ebx
  80368e:	f7 24 24             	mull   (%esp)
  803691:	89 c6                	mov    %eax,%esi
  803693:	89 d1                	mov    %edx,%ecx
  803695:	39 d3                	cmp    %edx,%ebx
  803697:	0f 82 87 00 00 00    	jb     803724 <__umoddi3+0x134>
  80369d:	0f 84 91 00 00 00    	je     803734 <__umoddi3+0x144>
  8036a3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8036a7:	29 f2                	sub    %esi,%edx
  8036a9:	19 cb                	sbb    %ecx,%ebx
  8036ab:	89 d8                	mov    %ebx,%eax
  8036ad:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8036b1:	d3 e0                	shl    %cl,%eax
  8036b3:	89 e9                	mov    %ebp,%ecx
  8036b5:	d3 ea                	shr    %cl,%edx
  8036b7:	09 d0                	or     %edx,%eax
  8036b9:	89 e9                	mov    %ebp,%ecx
  8036bb:	d3 eb                	shr    %cl,%ebx
  8036bd:	89 da                	mov    %ebx,%edx
  8036bf:	83 c4 1c             	add    $0x1c,%esp
  8036c2:	5b                   	pop    %ebx
  8036c3:	5e                   	pop    %esi
  8036c4:	5f                   	pop    %edi
  8036c5:	5d                   	pop    %ebp
  8036c6:	c3                   	ret    
  8036c7:	90                   	nop
  8036c8:	89 fd                	mov    %edi,%ebp
  8036ca:	85 ff                	test   %edi,%edi
  8036cc:	75 0b                	jne    8036d9 <__umoddi3+0xe9>
  8036ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8036d3:	31 d2                	xor    %edx,%edx
  8036d5:	f7 f7                	div    %edi
  8036d7:	89 c5                	mov    %eax,%ebp
  8036d9:	89 f0                	mov    %esi,%eax
  8036db:	31 d2                	xor    %edx,%edx
  8036dd:	f7 f5                	div    %ebp
  8036df:	89 c8                	mov    %ecx,%eax
  8036e1:	f7 f5                	div    %ebp
  8036e3:	89 d0                	mov    %edx,%eax
  8036e5:	e9 44 ff ff ff       	jmp    80362e <__umoddi3+0x3e>
  8036ea:	66 90                	xchg   %ax,%ax
  8036ec:	89 c8                	mov    %ecx,%eax
  8036ee:	89 f2                	mov    %esi,%edx
  8036f0:	83 c4 1c             	add    $0x1c,%esp
  8036f3:	5b                   	pop    %ebx
  8036f4:	5e                   	pop    %esi
  8036f5:	5f                   	pop    %edi
  8036f6:	5d                   	pop    %ebp
  8036f7:	c3                   	ret    
  8036f8:	3b 04 24             	cmp    (%esp),%eax
  8036fb:	72 06                	jb     803703 <__umoddi3+0x113>
  8036fd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803701:	77 0f                	ja     803712 <__umoddi3+0x122>
  803703:	89 f2                	mov    %esi,%edx
  803705:	29 f9                	sub    %edi,%ecx
  803707:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80370b:	89 14 24             	mov    %edx,(%esp)
  80370e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803712:	8b 44 24 04          	mov    0x4(%esp),%eax
  803716:	8b 14 24             	mov    (%esp),%edx
  803719:	83 c4 1c             	add    $0x1c,%esp
  80371c:	5b                   	pop    %ebx
  80371d:	5e                   	pop    %esi
  80371e:	5f                   	pop    %edi
  80371f:	5d                   	pop    %ebp
  803720:	c3                   	ret    
  803721:	8d 76 00             	lea    0x0(%esi),%esi
  803724:	2b 04 24             	sub    (%esp),%eax
  803727:	19 fa                	sbb    %edi,%edx
  803729:	89 d1                	mov    %edx,%ecx
  80372b:	89 c6                	mov    %eax,%esi
  80372d:	e9 71 ff ff ff       	jmp    8036a3 <__umoddi3+0xb3>
  803732:	66 90                	xchg   %ax,%ax
  803734:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803738:	72 ea                	jb     803724 <__umoddi3+0x134>
  80373a:	89 d9                	mov    %ebx,%ecx
  80373c:	e9 62 ff ff ff       	jmp    8036a3 <__umoddi3+0xb3>
