
obj/user/ef_mergesort_noleakage:     file format elf32-i386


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
  800031:	e8 35 07 00 00       	call   80076b <libmain>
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
  800041:	e8 81 23 00 00       	call   8023c7 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 32 80 00       	push   $0x8032e0
  80004e:	e8 47 0c 00 00       	call   800c9a <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 32 80 00       	push   $0x8032e2
  80005e:	e8 37 0c 00 00       	call   800c9a <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 f8 32 80 00       	push   $0x8032f8
  80006e:	e8 27 0c 00 00       	call   800c9a <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 32 80 00       	push   $0x8032e2
  80007e:	e8 17 0c 00 00       	call   800c9a <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 32 80 00       	push   $0x8032e0
  80008e:	e8 07 0c 00 00       	call   800c9a <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		cprintf("Enter the number of elements: ");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 10 33 80 00       	push   $0x803310
  80009e:	e8 f7 0b 00 00       	call   800c9a <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 2000 ;
  8000a6:	c7 45 f0 d0 07 00 00 	movl   $0x7d0,-0x10(%ebp)
		cprintf("%d\n", NumOfElements) ;
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b3:	68 2f 33 80 00       	push   $0x80332f
  8000b8:	e8 dd 0b 00 00       	call   800c9a <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c3:	c1 e0 02             	shl    $0x2,%eax
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	50                   	push   %eax
  8000ca:	e8 bd 1c 00 00       	call   801d8c <malloc>
  8000cf:	83 c4 10             	add    $0x10,%esp
  8000d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	68 34 33 80 00       	push   $0x803334
  8000dd:	e8 b8 0b 00 00       	call   800c9a <cprintf>
  8000e2:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 56 33 80 00       	push   $0x803356
  8000ed:	e8 a8 0b 00 00       	call   800c9a <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000f5:	83 ec 0c             	sub    $0xc,%esp
  8000f8:	68 64 33 80 00       	push   $0x803364
  8000fd:	e8 98 0b 00 00       	call   800c9a <cprintf>
  800102:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 73 33 80 00       	push   $0x803373
  80010d:	e8 88 0b 00 00       	call   800c9a <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	68 83 33 80 00       	push   $0x803383
  80011d:	e8 78 0b 00 00       	call   800c9a <cprintf>
  800122:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'a';
  800125:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
			cputchar(Chose);
  800129:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	50                   	push   %eax
  800131:	e8 f3 05 00 00       	call   800729 <cputchar>
  800136:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800139:	83 ec 0c             	sub    $0xc,%esp
  80013c:	6a 0a                	push   $0xa
  80013e:	e8 e6 05 00 00       	call   800729 <cputchar>
  800143:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800146:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80014a:	74 0c                	je     800158 <_main+0x120>
  80014c:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800150:	74 06                	je     800158 <_main+0x120>
  800152:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800156:	75 bd                	jne    800115 <_main+0xdd>

		//2012: lock the interrupt
		sys_unlock_cons();
  800158:	e8 84 22 00 00       	call   8023e1 <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80015d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800161:	83 f8 62             	cmp    $0x62,%eax
  800164:	74 1d                	je     800183 <_main+0x14b>
  800166:	83 f8 63             	cmp    $0x63,%eax
  800169:	74 2b                	je     800196 <_main+0x15e>
  80016b:	83 f8 61             	cmp    $0x61,%eax
  80016e:	75 39                	jne    8001a9 <_main+0x171>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 f0             	pushl  -0x10(%ebp)
  800176:	ff 75 ec             	pushl  -0x14(%ebp)
  800179:	e8 f5 01 00 00       	call   800373 <InitializeAscending>
  80017e:	83 c4 10             	add    $0x10,%esp
			break ;
  800181:	eb 37                	jmp    8001ba <_main+0x182>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800183:	83 ec 08             	sub    $0x8,%esp
  800186:	ff 75 f0             	pushl  -0x10(%ebp)
  800189:	ff 75 ec             	pushl  -0x14(%ebp)
  80018c:	e8 13 02 00 00       	call   8003a4 <InitializeIdentical>
  800191:	83 c4 10             	add    $0x10,%esp
			break ;
  800194:	eb 24                	jmp    8001ba <_main+0x182>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800196:	83 ec 08             	sub    $0x8,%esp
  800199:	ff 75 f0             	pushl  -0x10(%ebp)
  80019c:	ff 75 ec             	pushl  -0x14(%ebp)
  80019f:	e8 35 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001a4:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a7:	eb 11                	jmp    8001ba <_main+0x182>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a9:	83 ec 08             	sub    $0x8,%esp
  8001ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8001af:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b2:	e8 22 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001b7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001ba:	83 ec 04             	sub    $0x4,%esp
  8001bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8001c0:	6a 01                	push   $0x1
  8001c2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001c5:	e8 ee 02 00 00       	call   8004b8 <MSort>
  8001ca:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001cd:	e8 f5 21 00 00       	call   8023c7 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	68 8c 33 80 00       	push   $0x80338c
  8001da:	e8 bb 0a 00 00       	call   800c9a <cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001e2:	e8 fa 21 00 00       	call   8023e1 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ed:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f0:	e8 d4 00 00 00       	call   8002c9 <CheckSorted>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001fb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ff:	75 14                	jne    800215 <_main+0x1dd>
  800201:	83 ec 04             	sub    $0x4,%esp
  800204:	68 c0 33 80 00       	push   $0x8033c0
  800209:	6a 4e                	push   $0x4e
  80020b:	68 e2 33 80 00       	push   $0x8033e2
  800210:	e8 b7 07 00 00       	call   8009cc <_panic>
		else
		{
			sys_lock_cons();
  800215:	e8 ad 21 00 00       	call   8023c7 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 00 34 80 00       	push   $0x803400
  800222:	e8 73 0a 00 00       	call   800c9a <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 34 34 80 00       	push   $0x803434
  800232:	e8 63 0a 00 00       	call   800c9a <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	68 68 34 80 00       	push   $0x803468
  800242:	e8 53 0a 00 00       	call   800c9a <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80024a:	e8 92 21 00 00       	call   8023e1 <sys_unlock_cons>
		}

		free(Elements) ;
  80024f:	83 ec 0c             	sub    $0xc,%esp
  800252:	ff 75 ec             	pushl  -0x14(%ebp)
  800255:	e8 78 1d 00 00       	call   801fd2 <free>
  80025a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80025d:	e8 65 21 00 00       	call   8023c7 <sys_lock_cons>
			Chose = 0 ;
  800262:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800266:	eb 3e                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	68 9a 34 80 00       	push   $0x80349a
  800270:	e8 25 0a 00 00       	call   800c9a <cprintf>
  800275:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800278:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 a0 04 00 00       	call   800729 <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 93 04 00 00       	call   800729 <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 86 04 00 00       	call   800729 <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b6                	jne    800268 <_main+0x230>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002b2:	e8 2a 21 00 00       	call   8023e1 <sys_unlock_cons>

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002c1:	e8 81 24 00 00       	call   802747 <inctst>

}
  8002c6:	90                   	nop
  8002c7:	c9                   	leave  
  8002c8:	c3                   	ret    

008002c9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c9:	55                   	push   %ebp
  8002ca:	89 e5                	mov    %esp,%ebp
  8002cc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002cf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002dd:	eb 33                	jmp    800312 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ec:	01 d0                	add    %edx,%eax
  8002ee:	8b 10                	mov    (%eax),%edx
  8002f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002f3:	40                   	inc    %eax
  8002f4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002fe:	01 c8                	add    %ecx,%eax
  800300:	8b 00                	mov    (%eax),%eax
  800302:	39 c2                	cmp    %eax,%edx
  800304:	7e 09                	jle    80030f <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800306:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  80030d:	eb 0c                	jmp    80031b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030f:	ff 45 f8             	incl   -0x8(%ebp)
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	48                   	dec    %eax
  800316:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800319:	7f c4                	jg     8002df <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80031b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80031e:	c9                   	leave  
  80031f:	c3                   	ret    

00800320 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800320:	55                   	push   %ebp
  800321:	89 e5                	mov    %esp,%ebp
  800323:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 d0                	add    %edx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80033a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 10             	mov    0x10(%ebp),%eax
  80034c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800353:	8b 45 08             	mov    0x8(%ebp),%eax
  800356:	01 c8                	add    %ecx,%eax
  800358:	8b 00                	mov    (%eax),%eax
  80035a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80035c:	8b 45 10             	mov    0x10(%ebp),%eax
  80035f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800366:	8b 45 08             	mov    0x8(%ebp),%eax
  800369:	01 c2                	add    %eax,%edx
  80036b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80036e:	89 02                	mov    %eax,(%edx)
}
  800370:	90                   	nop
  800371:	c9                   	leave  
  800372:	c3                   	ret    

00800373 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800373:	55                   	push   %ebp
  800374:	89 e5                	mov    %esp,%ebp
  800376:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800379:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800380:	eb 17                	jmp    800399 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800382:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800385:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80038c:	8b 45 08             	mov    0x8(%ebp),%eax
  80038f:	01 c2                	add    %eax,%edx
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	ff 45 fc             	incl   -0x4(%ebp)
  800399:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80039c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039f:	7c e1                	jl     800382 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003a1:	90                   	nop
  8003a2:	c9                   	leave  
  8003a3:	c3                   	ret    

008003a4 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003a4:	55                   	push   %ebp
  8003a5:	89 e5                	mov    %esp,%ebp
  8003a7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b1:	eb 1b                	jmp    8003ce <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c0:	01 c2                	add    %eax,%edx
  8003c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c8:	48                   	dec    %eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c dd                	jl     8003b3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003df:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003e2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e7:	f7 e9                	imul   %ecx
  8003e9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ec:	89 d0                	mov    %edx,%eax
  8003ee:	29 c8                	sub    %ecx,%eax
  8003f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003f3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003f7:	75 07                	jne    800400 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003f9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800407:	eb 1e                	jmp    800427 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800419:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041c:	99                   	cltd   
  80041d:	f7 7d f8             	idivl  -0x8(%ebp)
  800420:	89 d0                	mov    %edx,%eax
  800422:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800424:	ff 45 fc             	incl   -0x4(%ebp)
  800427:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80042a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80042d:	7c da                	jl     800409 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80042f:	90                   	nop
  800430:	c9                   	leave  
  800431:	c3                   	ret    

00800432 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800432:	55                   	push   %ebp
  800433:	89 e5                	mov    %esp,%ebp
  800435:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800438:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80043f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800446:	eb 42                	jmp    80048a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044b:	99                   	cltd   
  80044c:	f7 7d f0             	idivl  -0x10(%ebp)
  80044f:	89 d0                	mov    %edx,%eax
  800451:	85 c0                	test   %eax,%eax
  800453:	75 10                	jne    800465 <PrintElements+0x33>
			cprintf("\n");
  800455:	83 ec 0c             	sub    $0xc,%esp
  800458:	68 e0 32 80 00       	push   $0x8032e0
  80045d:	e8 38 08 00 00       	call   800c9a <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800465:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046f:	8b 45 08             	mov    0x8(%ebp),%eax
  800472:	01 d0                	add    %edx,%eax
  800474:	8b 00                	mov    (%eax),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	50                   	push   %eax
  80047a:	68 b8 34 80 00       	push   $0x8034b8
  80047f:	e8 16 08 00 00       	call   800c9a <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800487:	ff 45 f4             	incl   -0xc(%ebp)
  80048a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80048d:	48                   	dec    %eax
  80048e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800491:	7f b5                	jg     800448 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800493:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800496:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049d:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a0:	01 d0                	add    %edx,%eax
  8004a2:	8b 00                	mov    (%eax),%eax
  8004a4:	83 ec 08             	sub    $0x8,%esp
  8004a7:	50                   	push   %eax
  8004a8:	68 2f 33 80 00       	push   $0x80332f
  8004ad:	e8 e8 07 00 00       	call   800c9a <cprintf>
  8004b2:	83 c4 10             	add    $0x10,%esp

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004c4:	7d 54                	jge    80051a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	89 c2                	mov    %eax,%edx
  8004d0:	c1 ea 1f             	shr    $0x1f,%edx
  8004d3:	01 d0                	add    %edx,%eax
  8004d5:	d1 f8                	sar    %eax
  8004d7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004da:	83 ec 04             	sub    $0x4,%esp
  8004dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e0:	ff 75 0c             	pushl  0xc(%ebp)
  8004e3:	ff 75 08             	pushl  0x8(%ebp)
  8004e6:	e8 cd ff ff ff       	call   8004b8 <MSort>
  8004eb:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004f1:	40                   	inc    %eax
  8004f2:	83 ec 04             	sub    $0x4,%esp
  8004f5:	ff 75 10             	pushl  0x10(%ebp)
  8004f8:	50                   	push   %eax
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 b7 ff ff ff       	call   8004b8 <MSort>
  800501:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800504:	ff 75 10             	pushl  0x10(%ebp)
  800507:	ff 75 f4             	pushl  -0xc(%ebp)
  80050a:	ff 75 0c             	pushl  0xc(%ebp)
  80050d:	ff 75 08             	pushl  0x8(%ebp)
  800510:	e8 08 00 00 00       	call   80051d <Merge>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	eb 01                	jmp    80051b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80051a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80051b:	c9                   	leave  
  80051c:	c3                   	ret    

0080051d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80051d:	55                   	push   %ebp
  80051e:	89 e5                	mov    %esp,%ebp
  800520:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800523:	8b 45 10             	mov    0x10(%ebp),%eax
  800526:	2b 45 0c             	sub    0xc(%ebp),%eax
  800529:	40                   	inc    %eax
  80052a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80052d:	8b 45 14             	mov    0x14(%ebp),%eax
  800530:	2b 45 10             	sub    0x10(%ebp),%eax
  800533:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800536:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80053d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800544:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800547:	c1 e0 02             	shl    $0x2,%eax
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	50                   	push   %eax
  80054e:	e8 39 18 00 00       	call   801d8c <malloc>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800559:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80055c:	c1 e0 02             	shl    $0x2,%eax
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	50                   	push   %eax
  800563:	e8 24 18 00 00       	call   801d8c <malloc>
  800568:	83 c4 10             	add    $0x10,%esp
  80056b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80056e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800575:	eb 2f                	jmp    8005a6 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800581:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800584:	01 c2                	add    %eax,%edx
  800586:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800589:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058c:	01 c8                	add    %ecx,%eax
  80058e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800593:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	01 c8                	add    %ecx,%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	ff 45 ec             	incl   -0x14(%ebp)
  8005a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005a9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ac:	7c c9                	jl     800577 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005b5:	eb 2a                	jmp    8005e1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005c4:	01 c2                	add    %eax,%edx
  8005c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005cc:	01 c8                	add    %ecx,%eax
  8005ce:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	01 c8                	add    %ecx,%eax
  8005da:	8b 00                	mov    (%eax),%eax
  8005dc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005de:	ff 45 e8             	incl   -0x18(%ebp)
  8005e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005e4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e7:	7c ce                	jl     8005b7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005ef:	e9 0a 01 00 00       	jmp    8006fe <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005fa:	0f 8d 95 00 00 00    	jge    800695 <Merge+0x178>
  800600:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800603:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  800606:	0f 8d 89 00 00 00    	jge    800695 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80060c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80060f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800616:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800619:	01 d0                	add    %edx,%eax
  80061b:	8b 10                	mov    (%eax),%edx
  80061d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800620:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80062a:	01 c8                	add    %ecx,%eax
  80062c:	8b 00                	mov    (%eax),%eax
  80062e:	39 c2                	cmp    %eax,%edx
  800630:	7d 33                	jge    800665 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800632:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800635:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80063a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80064a:	8d 50 01             	lea    0x1(%eax),%edx
  80064d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800650:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800657:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80065a:	01 d0                	add    %edx,%eax
  80065c:	8b 00                	mov    (%eax),%eax
  80065e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800660:	e9 96 00 00 00       	jmp    8006fb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800668:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800674:	8b 45 08             	mov    0x8(%ebp),%eax
  800677:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067d:	8d 50 01             	lea    0x1(%eax),%edx
  800680:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800683:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80068d:	01 d0                	add    %edx,%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800693:	eb 66                	jmp    8006fb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800695:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800698:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80069b:	7d 30                	jge    8006cd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80069d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006a0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006b5:	8d 50 01             	lea    0x1(%eax),%edx
  8006b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006bb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006c5:	01 d0                	add    %edx,%eax
  8006c7:	8b 00                	mov    (%eax),%eax
  8006c9:	89 01                	mov    %eax,(%ecx)
  8006cb:	eb 2e                	jmp    8006fb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006df:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e5:	8d 50 01             	lea    0x1(%eax),%edx
  8006e8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006f5:	01 d0                	add    %edx,%eax
  8006f7:	8b 00                	mov    (%eax),%eax
  8006f9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006fb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800701:	3b 45 14             	cmp    0x14(%ebp),%eax
  800704:	0f 8e ea fe ff ff    	jle    8005f4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  80070a:	83 ec 0c             	sub    $0xc,%esp
  80070d:	ff 75 d8             	pushl  -0x28(%ebp)
  800710:	e8 bd 18 00 00       	call   801fd2 <free>
  800715:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800718:	83 ec 0c             	sub    $0xc,%esp
  80071b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80071e:	e8 af 18 00 00       	call   801fd2 <free>
  800723:	83 c4 10             	add    $0x10,%esp

}
  800726:	90                   	nop
  800727:	c9                   	leave  
  800728:	c3                   	ret    

00800729 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800729:	55                   	push   %ebp
  80072a:	89 e5                	mov    %esp,%ebp
  80072c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80072f:	8b 45 08             	mov    0x8(%ebp),%eax
  800732:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800735:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800739:	83 ec 0c             	sub    $0xc,%esp
  80073c:	50                   	push   %eax
  80073d:	e8 cd 1d 00 00       	call   80250f <sys_cputc>
  800742:	83 c4 10             	add    $0x10,%esp
}
  800745:	90                   	nop
  800746:	c9                   	leave  
  800747:	c3                   	ret    

00800748 <getchar>:


int
getchar(void)
{
  800748:	55                   	push   %ebp
  800749:	89 e5                	mov    %esp,%ebp
  80074b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80074e:	e8 5b 1c 00 00       	call   8023ae <sys_cgetc>
  800753:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800756:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80075a:	74 f2                	je     80074e <getchar+0x6>
	return c;
  80075c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <iscons>:

int iscons(int fdnum)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800764:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800769:	5d                   	pop    %ebp
  80076a:	c3                   	ret    

0080076b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80076b:	55                   	push   %ebp
  80076c:	89 e5                	mov    %esp,%ebp
  80076e:	57                   	push   %edi
  80076f:	56                   	push   %esi
  800770:	53                   	push   %ebx
  800771:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800777:	e8 c3 1e 00 00       	call   80263f <sys_getenvindex>
  80077c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80077f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800782:	89 d0                	mov    %edx,%eax
  800784:	c1 e0 03             	shl    $0x3,%eax
  800787:	01 d0                	add    %edx,%eax
  800789:	c1 e0 07             	shl    $0x7,%eax
  80078c:	01 d0                	add    %edx,%eax
  80078e:	c1 e0 02             	shl    $0x2,%eax
  800791:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800796:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80079b:	a1 24 40 80 00       	mov    0x804024,%eax
  8007a0:	8a 40 18             	mov    0x18(%eax),%al
  8007a3:	84 c0                	test   %al,%al
  8007a5:	74 0d                	je     8007b4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007a7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ac:	83 c0 18             	add    $0x18,%eax
  8007af:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007b8:	7e 0a                	jle    8007c4 <libmain+0x59>
		binaryname = argv[0];
  8007ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007c4:	83 ec 08             	sub    $0x8,%esp
  8007c7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ca:	ff 75 08             	pushl  0x8(%ebp)
  8007cd:	e8 66 f8 ff ff       	call   800038 <_main>
  8007d2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007d5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007da:	85 c0                	test   %eax,%eax
  8007dc:	0f 84 b8 01 00 00    	je     80099a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e8:	bb fc 35 80 00       	mov    $0x8035fc,%ebx
  8007ed:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007f2:	89 c7                	mov    %eax,%edi
  8007f4:	89 de                	mov    %ebx,%esi
  8007f6:	89 d1                	mov    %edx,%ecx
  8007f8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007fa:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800800:	b9 56 00 00 00       	mov    $0x56,%ecx
  800805:	b0 00                	mov    $0x0,%al
  800807:	89 d7                	mov    %edx,%edi
  800809:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80080b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800812:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	50                   	push   %eax
  800819:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80081f:	50                   	push   %eax
  800820:	e8 1a 20 00 00       	call   80283f <sys_utilities>
  800825:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800828:	e8 9a 1b 00 00       	call   8023c7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80082d:	83 ec 0c             	sub    $0xc,%esp
  800830:	68 d8 34 80 00       	push   $0x8034d8
  800835:	e8 60 04 00 00       	call   800c9a <cprintf>
  80083a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80083d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 58                	je     80089c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800844:	e8 14 20 00 00       	call   80285d <sys_get_optimal_num_faults>
  800849:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80084c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800852:	bb 60 36 80 00       	mov    $0x803660,%ebx
  800857:	ba 11 00 00 00       	mov    $0x11,%edx
  80085c:	89 c7                	mov    %eax,%edi
  80085e:	89 de                	mov    %ebx,%esi
  800860:	89 d1                	mov    %edx,%ecx
  800862:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800864:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800867:	b9 53 00 00 00       	mov    $0x53,%ecx
  80086c:	b0 00                	mov    $0x0,%al
  80086e:	89 d7                	mov    %edx,%edi
  800870:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 dc             	pushl  -0x24(%ebp)
  800878:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80087e:	50                   	push   %eax
  80087f:	e8 bb 1f 00 00       	call   80283f <sys_utilities>
  800884:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800887:	83 ec 08             	sub    $0x8,%esp
  80088a:	ff 75 dc             	pushl  -0x24(%ebp)
  80088d:	68 00 35 80 00       	push   $0x803500
  800892:	e8 03 04 00 00       	call   800c9a <cprintf>
  800897:	83 c4 10             	add    $0x10,%esp
  80089a:	eb 59                	jmp    8008f5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80089c:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8008a7:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008b2:	83 ec 04             	sub    $0x4,%esp
  8008b5:	52                   	push   %edx
  8008b6:	50                   	push   %eax
  8008b7:	68 24 35 80 00       	push   $0x803524
  8008bc:	e8 d9 03 00 00       	call   800c9a <cprintf>
  8008c1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008c4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008cf:	a1 24 40 80 00       	mov    0x804024,%eax
  8008d4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008da:	a1 24 40 80 00       	mov    0x804024,%eax
  8008df:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008e5:	51                   	push   %ecx
  8008e6:	52                   	push   %edx
  8008e7:	50                   	push   %eax
  8008e8:	68 4c 35 80 00       	push   $0x80354c
  8008ed:	e8 a8 03 00 00       	call   800c9a <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008f5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	50                   	push   %eax
  800904:	68 a4 35 80 00       	push   $0x8035a4
  800909:	e8 8c 03 00 00       	call   800c9a <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800911:	83 ec 0c             	sub    $0xc,%esp
  800914:	68 b8 35 80 00       	push   $0x8035b8
  800919:	e8 7c 03 00 00       	call   800c9a <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800928:	eb 29                	jmp    800953 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80092a:	a1 24 40 80 00       	mov    0x804024,%eax
  80092f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800932:	81 c2 74 04 00 00    	add    $0x474,%edx
  800938:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80093c:	83 ec 04             	sub    $0x4,%esp
  80093f:	50                   	push   %eax
  800940:	ff 75 e4             	pushl  -0x1c(%ebp)
  800943:	68 cf 35 80 00       	push   $0x8035cf
  800948:	e8 4d 03 00 00       	call   800c9a <cprintf>
  80094d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800950:	ff 45 e4             	incl   -0x1c(%ebp)
  800953:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800957:	7e d1                	jle    80092a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800959:	83 ec 0c             	sub    $0xc,%esp
  80095c:	68 de 35 80 00       	push   $0x8035de
  800961:	e8 34 03 00 00       	call   800c9a <cprintf>
  800966:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800969:	a1 24 40 80 00       	mov    0x804024,%eax
  80096e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800974:	83 ec 08             	sub    $0x8,%esp
  800977:	50                   	push   %eax
  800978:	68 e2 35 80 00       	push   $0x8035e2
  80097d:	e8 18 03 00 00       	call   800c9a <cprintf>
  800982:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800985:	83 ec 0c             	sub    $0xc,%esp
  800988:	68 d8 34 80 00       	push   $0x8034d8
  80098d:	e8 08 03 00 00       	call   800c9a <cprintf>
  800992:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800995:	e8 47 1a 00 00       	call   8023e1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80099a:	e8 1f 00 00 00       	call   8009be <exit>
}
  80099f:	90                   	nop
  8009a0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009a3:	5b                   	pop    %ebx
  8009a4:	5e                   	pop    %esi
  8009a5:	5f                   	pop    %edi
  8009a6:	5d                   	pop    %ebp
  8009a7:	c3                   	ret    

008009a8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009a8:	55                   	push   %ebp
  8009a9:	89 e5                	mov    %esp,%ebp
  8009ab:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009ae:	83 ec 0c             	sub    $0xc,%esp
  8009b1:	6a 00                	push   $0x0
  8009b3:	e8 53 1c 00 00       	call   80260b <sys_destroy_env>
  8009b8:	83 c4 10             	add    $0x10,%esp
}
  8009bb:	90                   	nop
  8009bc:	c9                   	leave  
  8009bd:	c3                   	ret    

008009be <exit>:

void
exit(void)
{
  8009be:	55                   	push   %ebp
  8009bf:	89 e5                	mov    %esp,%ebp
  8009c1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009c4:	e8 a8 1c 00 00       	call   802671 <sys_exit_env>
}
  8009c9:	90                   	nop
  8009ca:	c9                   	leave  
  8009cb:	c3                   	ret    

008009cc <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009cc:	55                   	push   %ebp
  8009cd:	89 e5                	mov    %esp,%ebp
  8009cf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009d2:	8d 45 10             	lea    0x10(%ebp),%eax
  8009d5:	83 c0 04             	add    $0x4,%eax
  8009d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009db:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009e0:	85 c0                	test   %eax,%eax
  8009e2:	74 16                	je     8009fa <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009e4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009e9:	83 ec 08             	sub    $0x8,%esp
  8009ec:	50                   	push   %eax
  8009ed:	68 c4 36 80 00       	push   $0x8036c4
  8009f2:	e8 a3 02 00 00       	call   800c9a <cprintf>
  8009f7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009fa:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ff:	83 ec 0c             	sub    $0xc,%esp
  800a02:	ff 75 0c             	pushl  0xc(%ebp)
  800a05:	ff 75 08             	pushl  0x8(%ebp)
  800a08:	50                   	push   %eax
  800a09:	68 cc 36 80 00       	push   $0x8036cc
  800a0e:	6a 74                	push   $0x74
  800a10:	e8 b2 02 00 00       	call   800cc7 <cprintf_colored>
  800a15:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a18:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 f4             	pushl  -0xc(%ebp)
  800a21:	50                   	push   %eax
  800a22:	e8 04 02 00 00       	call   800c2b <vcprintf>
  800a27:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a2a:	83 ec 08             	sub    $0x8,%esp
  800a2d:	6a 00                	push   $0x0
  800a2f:	68 f4 36 80 00       	push   $0x8036f4
  800a34:	e8 f2 01 00 00       	call   800c2b <vcprintf>
  800a39:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a3c:	e8 7d ff ff ff       	call   8009be <exit>

	// should not return here
	while (1) ;
  800a41:	eb fe                	jmp    800a41 <_panic+0x75>

00800a43 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a49:	a1 24 40 80 00       	mov    0x804024,%eax
  800a4e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a57:	39 c2                	cmp    %eax,%edx
  800a59:	74 14                	je     800a6f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a5b:	83 ec 04             	sub    $0x4,%esp
  800a5e:	68 f8 36 80 00       	push   $0x8036f8
  800a63:	6a 26                	push   $0x26
  800a65:	68 44 37 80 00       	push   $0x803744
  800a6a:	e8 5d ff ff ff       	call   8009cc <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a6f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a7d:	e9 c5 00 00 00       	jmp    800b47 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a85:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8f:	01 d0                	add    %edx,%eax
  800a91:	8b 00                	mov    (%eax),%eax
  800a93:	85 c0                	test   %eax,%eax
  800a95:	75 08                	jne    800a9f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a97:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a9a:	e9 a5 00 00 00       	jmp    800b44 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a9f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800aa6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800aad:	eb 69                	jmp    800b18 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800aaf:	a1 24 40 80 00       	mov    0x804024,%eax
  800ab4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aba:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800abd:	89 d0                	mov    %edx,%eax
  800abf:	01 c0                	add    %eax,%eax
  800ac1:	01 d0                	add    %edx,%eax
  800ac3:	c1 e0 03             	shl    $0x3,%eax
  800ac6:	01 c8                	add    %ecx,%eax
  800ac8:	8a 40 04             	mov    0x4(%eax),%al
  800acb:	84 c0                	test   %al,%al
  800acd:	75 46                	jne    800b15 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800acf:	a1 24 40 80 00       	mov    0x804024,%eax
  800ad4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ada:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800add:	89 d0                	mov    %edx,%eax
  800adf:	01 c0                	add    %eax,%eax
  800ae1:	01 d0                	add    %edx,%eax
  800ae3:	c1 e0 03             	shl    $0x3,%eax
  800ae6:	01 c8                	add    %ecx,%eax
  800ae8:	8b 00                	mov    (%eax),%eax
  800aea:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800aed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800af0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800af5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800af7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800afa:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	01 c8                	add    %ecx,%eax
  800b06:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b08:	39 c2                	cmp    %eax,%edx
  800b0a:	75 09                	jne    800b15 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b0c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b13:	eb 15                	jmp    800b2a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b15:	ff 45 e8             	incl   -0x18(%ebp)
  800b18:	a1 24 40 80 00       	mov    0x804024,%eax
  800b1d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b23:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b26:	39 c2                	cmp    %eax,%edx
  800b28:	77 85                	ja     800aaf <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b2a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b2e:	75 14                	jne    800b44 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b30:	83 ec 04             	sub    $0x4,%esp
  800b33:	68 50 37 80 00       	push   $0x803750
  800b38:	6a 3a                	push   $0x3a
  800b3a:	68 44 37 80 00       	push   $0x803744
  800b3f:	e8 88 fe ff ff       	call   8009cc <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b44:	ff 45 f0             	incl   -0x10(%ebp)
  800b47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b4a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b4d:	0f 8c 2f ff ff ff    	jl     800a82 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b53:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b5a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b61:	eb 26                	jmp    800b89 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b63:	a1 24 40 80 00       	mov    0x804024,%eax
  800b68:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b6e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b71:	89 d0                	mov    %edx,%eax
  800b73:	01 c0                	add    %eax,%eax
  800b75:	01 d0                	add    %edx,%eax
  800b77:	c1 e0 03             	shl    $0x3,%eax
  800b7a:	01 c8                	add    %ecx,%eax
  800b7c:	8a 40 04             	mov    0x4(%eax),%al
  800b7f:	3c 01                	cmp    $0x1,%al
  800b81:	75 03                	jne    800b86 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b83:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b86:	ff 45 e0             	incl   -0x20(%ebp)
  800b89:	a1 24 40 80 00       	mov    0x804024,%eax
  800b8e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b97:	39 c2                	cmp    %eax,%edx
  800b99:	77 c8                	ja     800b63 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b9e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800ba1:	74 14                	je     800bb7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800ba3:	83 ec 04             	sub    $0x4,%esp
  800ba6:	68 a4 37 80 00       	push   $0x8037a4
  800bab:	6a 44                	push   $0x44
  800bad:	68 44 37 80 00       	push   $0x803744
  800bb2:	e8 15 fe ff ff       	call   8009cc <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bb7:	90                   	nop
  800bb8:	c9                   	leave  
  800bb9:	c3                   	ret    

00800bba <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bba:	55                   	push   %ebp
  800bbb:	89 e5                	mov    %esp,%ebp
  800bbd:	53                   	push   %ebx
  800bbe:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc4:	8b 00                	mov    (%eax),%eax
  800bc6:	8d 48 01             	lea    0x1(%eax),%ecx
  800bc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bcc:	89 0a                	mov    %ecx,(%edx)
  800bce:	8b 55 08             	mov    0x8(%ebp),%edx
  800bd1:	88 d1                	mov    %dl,%cl
  800bd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdd:	8b 00                	mov    (%eax),%eax
  800bdf:	3d ff 00 00 00       	cmp    $0xff,%eax
  800be4:	75 30                	jne    800c16 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800be6:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bec:	a0 40 40 80 00       	mov    0x804040,%al
  800bf1:	0f b6 c0             	movzbl %al,%eax
  800bf4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bf7:	8b 09                	mov    (%ecx),%ecx
  800bf9:	89 cb                	mov    %ecx,%ebx
  800bfb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bfe:	83 c1 08             	add    $0x8,%ecx
  800c01:	52                   	push   %edx
  800c02:	50                   	push   %eax
  800c03:	53                   	push   %ebx
  800c04:	51                   	push   %ecx
  800c05:	e8 79 17 00 00       	call   802383 <sys_cputs>
  800c0a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c10:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c19:	8b 40 04             	mov    0x4(%eax),%eax
  800c1c:	8d 50 01             	lea    0x1(%eax),%edx
  800c1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c22:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c25:	90                   	nop
  800c26:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c29:	c9                   	leave  
  800c2a:	c3                   	ret    

00800c2b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c2b:	55                   	push   %ebp
  800c2c:	89 e5                	mov    %esp,%ebp
  800c2e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c34:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c3b:	00 00 00 
	b.cnt = 0;
  800c3e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c45:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c48:	ff 75 0c             	pushl  0xc(%ebp)
  800c4b:	ff 75 08             	pushl  0x8(%ebp)
  800c4e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c54:	50                   	push   %eax
  800c55:	68 ba 0b 80 00       	push   $0x800bba
  800c5a:	e8 5a 02 00 00       	call   800eb9 <vprintfmt>
  800c5f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c62:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c68:	a0 40 40 80 00       	mov    0x804040,%al
  800c6d:	0f b6 c0             	movzbl %al,%eax
  800c70:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c76:	52                   	push   %edx
  800c77:	50                   	push   %eax
  800c78:	51                   	push   %ecx
  800c79:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c7f:	83 c0 08             	add    $0x8,%eax
  800c82:	50                   	push   %eax
  800c83:	e8 fb 16 00 00       	call   802383 <sys_cputs>
  800c88:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c8b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c92:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c98:	c9                   	leave  
  800c99:	c3                   	ret    

00800c9a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c9a:	55                   	push   %ebp
  800c9b:	89 e5                	mov    %esp,%ebp
  800c9d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ca0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800ca7:	8d 45 0c             	lea    0xc(%ebp),%eax
  800caa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb0:	83 ec 08             	sub    $0x8,%esp
  800cb3:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb6:	50                   	push   %eax
  800cb7:	e8 6f ff ff ff       	call   800c2b <vcprintf>
  800cbc:	83 c4 10             	add    $0x10,%esp
  800cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cc5:	c9                   	leave  
  800cc6:	c3                   	ret    

00800cc7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
  800cca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ccd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd7:	c1 e0 08             	shl    $0x8,%eax
  800cda:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cdf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ce2:	83 c0 04             	add    $0x4,%eax
  800ce5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ce8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ceb:	83 ec 08             	sub    $0x8,%esp
  800cee:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf1:	50                   	push   %eax
  800cf2:	e8 34 ff ff ff       	call   800c2b <vcprintf>
  800cf7:	83 c4 10             	add    $0x10,%esp
  800cfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cfd:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800d04:	07 00 00 

	return cnt;
  800d07:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d0a:	c9                   	leave  
  800d0b:	c3                   	ret    

00800d0c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d0c:	55                   	push   %ebp
  800d0d:	89 e5                	mov    %esp,%ebp
  800d0f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d12:	e8 b0 16 00 00       	call   8023c7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d17:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d1a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d20:	83 ec 08             	sub    $0x8,%esp
  800d23:	ff 75 f4             	pushl  -0xc(%ebp)
  800d26:	50                   	push   %eax
  800d27:	e8 ff fe ff ff       	call   800c2b <vcprintf>
  800d2c:	83 c4 10             	add    $0x10,%esp
  800d2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d32:	e8 aa 16 00 00       	call   8023e1 <sys_unlock_cons>
	return cnt;
  800d37:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3a:	c9                   	leave  
  800d3b:	c3                   	ret    

00800d3c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d3c:	55                   	push   %ebp
  800d3d:	89 e5                	mov    %esp,%ebp
  800d3f:	53                   	push   %ebx
  800d40:	83 ec 14             	sub    $0x14,%esp
  800d43:	8b 45 10             	mov    0x10(%ebp),%eax
  800d46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d49:	8b 45 14             	mov    0x14(%ebp),%eax
  800d4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d4f:	8b 45 18             	mov    0x18(%ebp),%eax
  800d52:	ba 00 00 00 00       	mov    $0x0,%edx
  800d57:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d5a:	77 55                	ja     800db1 <printnum+0x75>
  800d5c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d5f:	72 05                	jb     800d66 <printnum+0x2a>
  800d61:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d64:	77 4b                	ja     800db1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d66:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d69:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d6c:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6f:	ba 00 00 00 00       	mov    $0x0,%edx
  800d74:	52                   	push   %edx
  800d75:	50                   	push   %eax
  800d76:	ff 75 f4             	pushl  -0xc(%ebp)
  800d79:	ff 75 f0             	pushl  -0x10(%ebp)
  800d7c:	e8 f7 22 00 00       	call   803078 <__udivdi3>
  800d81:	83 c4 10             	add    $0x10,%esp
  800d84:	83 ec 04             	sub    $0x4,%esp
  800d87:	ff 75 20             	pushl  0x20(%ebp)
  800d8a:	53                   	push   %ebx
  800d8b:	ff 75 18             	pushl  0x18(%ebp)
  800d8e:	52                   	push   %edx
  800d8f:	50                   	push   %eax
  800d90:	ff 75 0c             	pushl  0xc(%ebp)
  800d93:	ff 75 08             	pushl  0x8(%ebp)
  800d96:	e8 a1 ff ff ff       	call   800d3c <printnum>
  800d9b:	83 c4 20             	add    $0x20,%esp
  800d9e:	eb 1a                	jmp    800dba <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800da0:	83 ec 08             	sub    $0x8,%esp
  800da3:	ff 75 0c             	pushl  0xc(%ebp)
  800da6:	ff 75 20             	pushl  0x20(%ebp)
  800da9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dac:	ff d0                	call   *%eax
  800dae:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800db1:	ff 4d 1c             	decl   0x1c(%ebp)
  800db4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800db8:	7f e6                	jg     800da0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dba:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dbd:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc8:	53                   	push   %ebx
  800dc9:	51                   	push   %ecx
  800dca:	52                   	push   %edx
  800dcb:	50                   	push   %eax
  800dcc:	e8 b7 23 00 00       	call   803188 <__umoddi3>
  800dd1:	83 c4 10             	add    $0x10,%esp
  800dd4:	05 14 3a 80 00       	add    $0x803a14,%eax
  800dd9:	8a 00                	mov    (%eax),%al
  800ddb:	0f be c0             	movsbl %al,%eax
  800dde:	83 ec 08             	sub    $0x8,%esp
  800de1:	ff 75 0c             	pushl  0xc(%ebp)
  800de4:	50                   	push   %eax
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	ff d0                	call   *%eax
  800dea:	83 c4 10             	add    $0x10,%esp
}
  800ded:	90                   	nop
  800dee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800df1:	c9                   	leave  
  800df2:	c3                   	ret    

00800df3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800df6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dfa:	7e 1c                	jle    800e18 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dff:	8b 00                	mov    (%eax),%eax
  800e01:	8d 50 08             	lea    0x8(%eax),%edx
  800e04:	8b 45 08             	mov    0x8(%ebp),%eax
  800e07:	89 10                	mov    %edx,(%eax)
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	8b 00                	mov    (%eax),%eax
  800e0e:	83 e8 08             	sub    $0x8,%eax
  800e11:	8b 50 04             	mov    0x4(%eax),%edx
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	eb 40                	jmp    800e58 <getuint+0x65>
	else if (lflag)
  800e18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e1c:	74 1e                	je     800e3c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e21:	8b 00                	mov    (%eax),%eax
  800e23:	8d 50 04             	lea    0x4(%eax),%edx
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	89 10                	mov    %edx,(%eax)
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8b 00                	mov    (%eax),%eax
  800e30:	83 e8 04             	sub    $0x4,%eax
  800e33:	8b 00                	mov    (%eax),%eax
  800e35:	ba 00 00 00 00       	mov    $0x0,%edx
  800e3a:	eb 1c                	jmp    800e58 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3f:	8b 00                	mov    (%eax),%eax
  800e41:	8d 50 04             	lea    0x4(%eax),%edx
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	89 10                	mov    %edx,(%eax)
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	8b 00                	mov    (%eax),%eax
  800e4e:	83 e8 04             	sub    $0x4,%eax
  800e51:	8b 00                	mov    (%eax),%eax
  800e53:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e58:	5d                   	pop    %ebp
  800e59:	c3                   	ret    

00800e5a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e5a:	55                   	push   %ebp
  800e5b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e5d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e61:	7e 1c                	jle    800e7f <getint+0x25>
		return va_arg(*ap, long long);
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
  800e66:	8b 00                	mov    (%eax),%eax
  800e68:	8d 50 08             	lea    0x8(%eax),%edx
  800e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6e:	89 10                	mov    %edx,(%eax)
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	83 e8 08             	sub    $0x8,%eax
  800e78:	8b 50 04             	mov    0x4(%eax),%edx
  800e7b:	8b 00                	mov    (%eax),%eax
  800e7d:	eb 38                	jmp    800eb7 <getint+0x5d>
	else if (lflag)
  800e7f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e83:	74 1a                	je     800e9f <getint+0x45>
		return va_arg(*ap, long);
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8b 00                	mov    (%eax),%eax
  800e8a:	8d 50 04             	lea    0x4(%eax),%edx
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	89 10                	mov    %edx,(%eax)
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	8b 00                	mov    (%eax),%eax
  800e97:	83 e8 04             	sub    $0x4,%eax
  800e9a:	8b 00                	mov    (%eax),%eax
  800e9c:	99                   	cltd   
  800e9d:	eb 18                	jmp    800eb7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	8b 00                	mov    (%eax),%eax
  800ea4:	8d 50 04             	lea    0x4(%eax),%edx
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	89 10                	mov    %edx,(%eax)
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8b 00                	mov    (%eax),%eax
  800eb1:	83 e8 04             	sub    $0x4,%eax
  800eb4:	8b 00                	mov    (%eax),%eax
  800eb6:	99                   	cltd   
}
  800eb7:	5d                   	pop    %ebp
  800eb8:	c3                   	ret    

00800eb9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800eb9:	55                   	push   %ebp
  800eba:	89 e5                	mov    %esp,%ebp
  800ebc:	56                   	push   %esi
  800ebd:	53                   	push   %ebx
  800ebe:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec1:	eb 17                	jmp    800eda <vprintfmt+0x21>
			if (ch == '\0')
  800ec3:	85 db                	test   %ebx,%ebx
  800ec5:	0f 84 c1 03 00 00    	je     80128c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ecb:	83 ec 08             	sub    $0x8,%esp
  800ece:	ff 75 0c             	pushl  0xc(%ebp)
  800ed1:	53                   	push   %ebx
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	ff d0                	call   *%eax
  800ed7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eda:	8b 45 10             	mov    0x10(%ebp),%eax
  800edd:	8d 50 01             	lea    0x1(%eax),%edx
  800ee0:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee3:	8a 00                	mov    (%eax),%al
  800ee5:	0f b6 d8             	movzbl %al,%ebx
  800ee8:	83 fb 25             	cmp    $0x25,%ebx
  800eeb:	75 d6                	jne    800ec3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eed:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ef1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ef8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eff:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f06:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f0d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f10:	8d 50 01             	lea    0x1(%eax),%edx
  800f13:	89 55 10             	mov    %edx,0x10(%ebp)
  800f16:	8a 00                	mov    (%eax),%al
  800f18:	0f b6 d8             	movzbl %al,%ebx
  800f1b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f1e:	83 f8 5b             	cmp    $0x5b,%eax
  800f21:	0f 87 3d 03 00 00    	ja     801264 <vprintfmt+0x3ab>
  800f27:	8b 04 85 38 3a 80 00 	mov    0x803a38(,%eax,4),%eax
  800f2e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f30:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f34:	eb d7                	jmp    800f0d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f36:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f3a:	eb d1                	jmp    800f0d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f3c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f43:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f46:	89 d0                	mov    %edx,%eax
  800f48:	c1 e0 02             	shl    $0x2,%eax
  800f4b:	01 d0                	add    %edx,%eax
  800f4d:	01 c0                	add    %eax,%eax
  800f4f:	01 d8                	add    %ebx,%eax
  800f51:	83 e8 30             	sub    $0x30,%eax
  800f54:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f57:	8b 45 10             	mov    0x10(%ebp),%eax
  800f5a:	8a 00                	mov    (%eax),%al
  800f5c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f5f:	83 fb 2f             	cmp    $0x2f,%ebx
  800f62:	7e 3e                	jle    800fa2 <vprintfmt+0xe9>
  800f64:	83 fb 39             	cmp    $0x39,%ebx
  800f67:	7f 39                	jg     800fa2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f69:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f6c:	eb d5                	jmp    800f43 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800f71:	83 c0 04             	add    $0x4,%eax
  800f74:	89 45 14             	mov    %eax,0x14(%ebp)
  800f77:	8b 45 14             	mov    0x14(%ebp),%eax
  800f7a:	83 e8 04             	sub    $0x4,%eax
  800f7d:	8b 00                	mov    (%eax),%eax
  800f7f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f82:	eb 1f                	jmp    800fa3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f84:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f88:	79 83                	jns    800f0d <vprintfmt+0x54>
				width = 0;
  800f8a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f91:	e9 77 ff ff ff       	jmp    800f0d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f96:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f9d:	e9 6b ff ff ff       	jmp    800f0d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fa2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fa3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa7:	0f 89 60 ff ff ff    	jns    800f0d <vprintfmt+0x54>
				width = precision, precision = -1;
  800fad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fb0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fb3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fba:	e9 4e ff ff ff       	jmp    800f0d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fbf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fc2:	e9 46 ff ff ff       	jmp    800f0d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fc7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fca:	83 c0 04             	add    $0x4,%eax
  800fcd:	89 45 14             	mov    %eax,0x14(%ebp)
  800fd0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd3:	83 e8 04             	sub    $0x4,%eax
  800fd6:	8b 00                	mov    (%eax),%eax
  800fd8:	83 ec 08             	sub    $0x8,%esp
  800fdb:	ff 75 0c             	pushl  0xc(%ebp)
  800fde:	50                   	push   %eax
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	ff d0                	call   *%eax
  800fe4:	83 c4 10             	add    $0x10,%esp
			break;
  800fe7:	e9 9b 02 00 00       	jmp    801287 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fec:	8b 45 14             	mov    0x14(%ebp),%eax
  800fef:	83 c0 04             	add    $0x4,%eax
  800ff2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ff5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ff8:	83 e8 04             	sub    $0x4,%eax
  800ffb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ffd:	85 db                	test   %ebx,%ebx
  800fff:	79 02                	jns    801003 <vprintfmt+0x14a>
				err = -err;
  801001:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801003:	83 fb 64             	cmp    $0x64,%ebx
  801006:	7f 0b                	jg     801013 <vprintfmt+0x15a>
  801008:	8b 34 9d 80 38 80 00 	mov    0x803880(,%ebx,4),%esi
  80100f:	85 f6                	test   %esi,%esi
  801011:	75 19                	jne    80102c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801013:	53                   	push   %ebx
  801014:	68 25 3a 80 00       	push   $0x803a25
  801019:	ff 75 0c             	pushl  0xc(%ebp)
  80101c:	ff 75 08             	pushl  0x8(%ebp)
  80101f:	e8 70 02 00 00       	call   801294 <printfmt>
  801024:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801027:	e9 5b 02 00 00       	jmp    801287 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80102c:	56                   	push   %esi
  80102d:	68 2e 3a 80 00       	push   $0x803a2e
  801032:	ff 75 0c             	pushl  0xc(%ebp)
  801035:	ff 75 08             	pushl  0x8(%ebp)
  801038:	e8 57 02 00 00       	call   801294 <printfmt>
  80103d:	83 c4 10             	add    $0x10,%esp
			break;
  801040:	e9 42 02 00 00       	jmp    801287 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801045:	8b 45 14             	mov    0x14(%ebp),%eax
  801048:	83 c0 04             	add    $0x4,%eax
  80104b:	89 45 14             	mov    %eax,0x14(%ebp)
  80104e:	8b 45 14             	mov    0x14(%ebp),%eax
  801051:	83 e8 04             	sub    $0x4,%eax
  801054:	8b 30                	mov    (%eax),%esi
  801056:	85 f6                	test   %esi,%esi
  801058:	75 05                	jne    80105f <vprintfmt+0x1a6>
				p = "(null)";
  80105a:	be 31 3a 80 00       	mov    $0x803a31,%esi
			if (width > 0 && padc != '-')
  80105f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801063:	7e 6d                	jle    8010d2 <vprintfmt+0x219>
  801065:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801069:	74 67                	je     8010d2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80106b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80106e:	83 ec 08             	sub    $0x8,%esp
  801071:	50                   	push   %eax
  801072:	56                   	push   %esi
  801073:	e8 1e 03 00 00       	call   801396 <strnlen>
  801078:	83 c4 10             	add    $0x10,%esp
  80107b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80107e:	eb 16                	jmp    801096 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801080:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801084:	83 ec 08             	sub    $0x8,%esp
  801087:	ff 75 0c             	pushl  0xc(%ebp)
  80108a:	50                   	push   %eax
  80108b:	8b 45 08             	mov    0x8(%ebp),%eax
  80108e:	ff d0                	call   *%eax
  801090:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801093:	ff 4d e4             	decl   -0x1c(%ebp)
  801096:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80109a:	7f e4                	jg     801080 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80109c:	eb 34                	jmp    8010d2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80109e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010a2:	74 1c                	je     8010c0 <vprintfmt+0x207>
  8010a4:	83 fb 1f             	cmp    $0x1f,%ebx
  8010a7:	7e 05                	jle    8010ae <vprintfmt+0x1f5>
  8010a9:	83 fb 7e             	cmp    $0x7e,%ebx
  8010ac:	7e 12                	jle    8010c0 <vprintfmt+0x207>
					putch('?', putdat);
  8010ae:	83 ec 08             	sub    $0x8,%esp
  8010b1:	ff 75 0c             	pushl  0xc(%ebp)
  8010b4:	6a 3f                	push   $0x3f
  8010b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b9:	ff d0                	call   *%eax
  8010bb:	83 c4 10             	add    $0x10,%esp
  8010be:	eb 0f                	jmp    8010cf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010c0:	83 ec 08             	sub    $0x8,%esp
  8010c3:	ff 75 0c             	pushl  0xc(%ebp)
  8010c6:	53                   	push   %ebx
  8010c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ca:	ff d0                	call   *%eax
  8010cc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010cf:	ff 4d e4             	decl   -0x1c(%ebp)
  8010d2:	89 f0                	mov    %esi,%eax
  8010d4:	8d 70 01             	lea    0x1(%eax),%esi
  8010d7:	8a 00                	mov    (%eax),%al
  8010d9:	0f be d8             	movsbl %al,%ebx
  8010dc:	85 db                	test   %ebx,%ebx
  8010de:	74 24                	je     801104 <vprintfmt+0x24b>
  8010e0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010e4:	78 b8                	js     80109e <vprintfmt+0x1e5>
  8010e6:	ff 4d e0             	decl   -0x20(%ebp)
  8010e9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ed:	79 af                	jns    80109e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ef:	eb 13                	jmp    801104 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010f1:	83 ec 08             	sub    $0x8,%esp
  8010f4:	ff 75 0c             	pushl  0xc(%ebp)
  8010f7:	6a 20                	push   $0x20
  8010f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fc:	ff d0                	call   *%eax
  8010fe:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801101:	ff 4d e4             	decl   -0x1c(%ebp)
  801104:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801108:	7f e7                	jg     8010f1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80110a:	e9 78 01 00 00       	jmp    801287 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80110f:	83 ec 08             	sub    $0x8,%esp
  801112:	ff 75 e8             	pushl  -0x18(%ebp)
  801115:	8d 45 14             	lea    0x14(%ebp),%eax
  801118:	50                   	push   %eax
  801119:	e8 3c fd ff ff       	call   800e5a <getint>
  80111e:	83 c4 10             	add    $0x10,%esp
  801121:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801124:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801127:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80112a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80112d:	85 d2                	test   %edx,%edx
  80112f:	79 23                	jns    801154 <vprintfmt+0x29b>
				putch('-', putdat);
  801131:	83 ec 08             	sub    $0x8,%esp
  801134:	ff 75 0c             	pushl  0xc(%ebp)
  801137:	6a 2d                	push   $0x2d
  801139:	8b 45 08             	mov    0x8(%ebp),%eax
  80113c:	ff d0                	call   *%eax
  80113e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801141:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801144:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801147:	f7 d8                	neg    %eax
  801149:	83 d2 00             	adc    $0x0,%edx
  80114c:	f7 da                	neg    %edx
  80114e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801151:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801154:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80115b:	e9 bc 00 00 00       	jmp    80121c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801160:	83 ec 08             	sub    $0x8,%esp
  801163:	ff 75 e8             	pushl  -0x18(%ebp)
  801166:	8d 45 14             	lea    0x14(%ebp),%eax
  801169:	50                   	push   %eax
  80116a:	e8 84 fc ff ff       	call   800df3 <getuint>
  80116f:	83 c4 10             	add    $0x10,%esp
  801172:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801175:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801178:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80117f:	e9 98 00 00 00       	jmp    80121c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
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
			putch('X', putdat);
  8011a4:	83 ec 08             	sub    $0x8,%esp
  8011a7:	ff 75 0c             	pushl  0xc(%ebp)
  8011aa:	6a 58                	push   $0x58
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	ff d0                	call   *%eax
  8011b1:	83 c4 10             	add    $0x10,%esp
			break;
  8011b4:	e9 ce 00 00 00       	jmp    801287 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011b9:	83 ec 08             	sub    $0x8,%esp
  8011bc:	ff 75 0c             	pushl  0xc(%ebp)
  8011bf:	6a 30                	push   $0x30
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	ff d0                	call   *%eax
  8011c6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011c9:	83 ec 08             	sub    $0x8,%esp
  8011cc:	ff 75 0c             	pushl  0xc(%ebp)
  8011cf:	6a 78                	push   $0x78
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	ff d0                	call   *%eax
  8011d6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011dc:	83 c0 04             	add    $0x4,%eax
  8011df:	89 45 14             	mov    %eax,0x14(%ebp)
  8011e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e5:	83 e8 04             	sub    $0x4,%eax
  8011e8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011f4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011fb:	eb 1f                	jmp    80121c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011fd:	83 ec 08             	sub    $0x8,%esp
  801200:	ff 75 e8             	pushl  -0x18(%ebp)
  801203:	8d 45 14             	lea    0x14(%ebp),%eax
  801206:	50                   	push   %eax
  801207:	e8 e7 fb ff ff       	call   800df3 <getuint>
  80120c:	83 c4 10             	add    $0x10,%esp
  80120f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801212:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801215:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80121c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801220:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801223:	83 ec 04             	sub    $0x4,%esp
  801226:	52                   	push   %edx
  801227:	ff 75 e4             	pushl  -0x1c(%ebp)
  80122a:	50                   	push   %eax
  80122b:	ff 75 f4             	pushl  -0xc(%ebp)
  80122e:	ff 75 f0             	pushl  -0x10(%ebp)
  801231:	ff 75 0c             	pushl  0xc(%ebp)
  801234:	ff 75 08             	pushl  0x8(%ebp)
  801237:	e8 00 fb ff ff       	call   800d3c <printnum>
  80123c:	83 c4 20             	add    $0x20,%esp
			break;
  80123f:	eb 46                	jmp    801287 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 0c             	pushl  0xc(%ebp)
  801247:	53                   	push   %ebx
  801248:	8b 45 08             	mov    0x8(%ebp),%eax
  80124b:	ff d0                	call   *%eax
  80124d:	83 c4 10             	add    $0x10,%esp
			break;
  801250:	eb 35                	jmp    801287 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801252:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801259:	eb 2c                	jmp    801287 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80125b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801262:	eb 23                	jmp    801287 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801264:	83 ec 08             	sub    $0x8,%esp
  801267:	ff 75 0c             	pushl  0xc(%ebp)
  80126a:	6a 25                	push   $0x25
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	ff d0                	call   *%eax
  801271:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801274:	ff 4d 10             	decl   0x10(%ebp)
  801277:	eb 03                	jmp    80127c <vprintfmt+0x3c3>
  801279:	ff 4d 10             	decl   0x10(%ebp)
  80127c:	8b 45 10             	mov    0x10(%ebp),%eax
  80127f:	48                   	dec    %eax
  801280:	8a 00                	mov    (%eax),%al
  801282:	3c 25                	cmp    $0x25,%al
  801284:	75 f3                	jne    801279 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801286:	90                   	nop
		}
	}
  801287:	e9 35 fc ff ff       	jmp    800ec1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80128c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80128d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801290:	5b                   	pop    %ebx
  801291:	5e                   	pop    %esi
  801292:	5d                   	pop    %ebp
  801293:	c3                   	ret    

00801294 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801294:	55                   	push   %ebp
  801295:	89 e5                	mov    %esp,%ebp
  801297:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80129a:	8d 45 10             	lea    0x10(%ebp),%eax
  80129d:	83 c0 04             	add    $0x4,%eax
  8012a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8012a9:	50                   	push   %eax
  8012aa:	ff 75 0c             	pushl  0xc(%ebp)
  8012ad:	ff 75 08             	pushl  0x8(%ebp)
  8012b0:	e8 04 fc ff ff       	call   800eb9 <vprintfmt>
  8012b5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012b8:	90                   	nop
  8012b9:	c9                   	leave  
  8012ba:	c3                   	ret    

008012bb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012bb:	55                   	push   %ebp
  8012bc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	8b 40 08             	mov    0x8(%eax),%eax
  8012c4:	8d 50 01             	lea    0x1(%eax),%edx
  8012c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ca:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	8b 10                	mov    (%eax),%edx
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	8b 40 04             	mov    0x4(%eax),%eax
  8012d8:	39 c2                	cmp    %eax,%edx
  8012da:	73 12                	jae    8012ee <sprintputch+0x33>
		*b->buf++ = ch;
  8012dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012df:	8b 00                	mov    (%eax),%eax
  8012e1:	8d 48 01             	lea    0x1(%eax),%ecx
  8012e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012e7:	89 0a                	mov    %ecx,(%edx)
  8012e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ec:	88 10                	mov    %dl,(%eax)
}
  8012ee:	90                   	nop
  8012ef:	5d                   	pop    %ebp
  8012f0:	c3                   	ret    

008012f1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012f1:	55                   	push   %ebp
  8012f2:	89 e5                	mov    %esp,%ebp
  8012f4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801300:	8d 50 ff             	lea    -0x1(%eax),%edx
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	01 d0                	add    %edx,%eax
  801308:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80130b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801312:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801316:	74 06                	je     80131e <vsnprintf+0x2d>
  801318:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80131c:	7f 07                	jg     801325 <vsnprintf+0x34>
		return -E_INVAL;
  80131e:	b8 03 00 00 00       	mov    $0x3,%eax
  801323:	eb 20                	jmp    801345 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801325:	ff 75 14             	pushl  0x14(%ebp)
  801328:	ff 75 10             	pushl  0x10(%ebp)
  80132b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80132e:	50                   	push   %eax
  80132f:	68 bb 12 80 00       	push   $0x8012bb
  801334:	e8 80 fb ff ff       	call   800eb9 <vprintfmt>
  801339:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80133c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80133f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801342:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801345:	c9                   	leave  
  801346:	c3                   	ret    

00801347 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801347:	55                   	push   %ebp
  801348:	89 e5                	mov    %esp,%ebp
  80134a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80134d:	8d 45 10             	lea    0x10(%ebp),%eax
  801350:	83 c0 04             	add    $0x4,%eax
  801353:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801356:	8b 45 10             	mov    0x10(%ebp),%eax
  801359:	ff 75 f4             	pushl  -0xc(%ebp)
  80135c:	50                   	push   %eax
  80135d:	ff 75 0c             	pushl  0xc(%ebp)
  801360:	ff 75 08             	pushl  0x8(%ebp)
  801363:	e8 89 ff ff ff       	call   8012f1 <vsnprintf>
  801368:	83 c4 10             	add    $0x10,%esp
  80136b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80136e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801371:	c9                   	leave  
  801372:	c3                   	ret    

00801373 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801373:	55                   	push   %ebp
  801374:	89 e5                	mov    %esp,%ebp
  801376:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801379:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801380:	eb 06                	jmp    801388 <strlen+0x15>
		n++;
  801382:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801385:	ff 45 08             	incl   0x8(%ebp)
  801388:	8b 45 08             	mov    0x8(%ebp),%eax
  80138b:	8a 00                	mov    (%eax),%al
  80138d:	84 c0                	test   %al,%al
  80138f:	75 f1                	jne    801382 <strlen+0xf>
		n++;
	return n;
  801391:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801394:	c9                   	leave  
  801395:	c3                   	ret    

00801396 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801396:	55                   	push   %ebp
  801397:	89 e5                	mov    %esp,%ebp
  801399:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80139c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a3:	eb 09                	jmp    8013ae <strnlen+0x18>
		n++;
  8013a5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013a8:	ff 45 08             	incl   0x8(%ebp)
  8013ab:	ff 4d 0c             	decl   0xc(%ebp)
  8013ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013b2:	74 09                	je     8013bd <strnlen+0x27>
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	8a 00                	mov    (%eax),%al
  8013b9:	84 c0                	test   %al,%al
  8013bb:	75 e8                	jne    8013a5 <strnlen+0xf>
		n++;
	return n;
  8013bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013c0:	c9                   	leave  
  8013c1:	c3                   	ret    

008013c2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013c2:	55                   	push   %ebp
  8013c3:	89 e5                	mov    %esp,%ebp
  8013c5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013ce:	90                   	nop
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8d 50 01             	lea    0x1(%eax),%edx
  8013d5:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013de:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013e1:	8a 12                	mov    (%edx),%dl
  8013e3:	88 10                	mov    %dl,(%eax)
  8013e5:	8a 00                	mov    (%eax),%al
  8013e7:	84 c0                	test   %al,%al
  8013e9:	75 e4                	jne    8013cf <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ee:	c9                   	leave  
  8013ef:	c3                   	ret    

008013f0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013f0:	55                   	push   %ebp
  8013f1:	89 e5                	mov    %esp,%ebp
  8013f3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013fc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801403:	eb 1f                	jmp    801424 <strncpy+0x34>
		*dst++ = *src;
  801405:	8b 45 08             	mov    0x8(%ebp),%eax
  801408:	8d 50 01             	lea    0x1(%eax),%edx
  80140b:	89 55 08             	mov    %edx,0x8(%ebp)
  80140e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801411:	8a 12                	mov    (%edx),%dl
  801413:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801415:	8b 45 0c             	mov    0xc(%ebp),%eax
  801418:	8a 00                	mov    (%eax),%al
  80141a:	84 c0                	test   %al,%al
  80141c:	74 03                	je     801421 <strncpy+0x31>
			src++;
  80141e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801421:	ff 45 fc             	incl   -0x4(%ebp)
  801424:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801427:	3b 45 10             	cmp    0x10(%ebp),%eax
  80142a:	72 d9                	jb     801405 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80142c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80142f:	c9                   	leave  
  801430:	c3                   	ret    

00801431 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801431:	55                   	push   %ebp
  801432:	89 e5                	mov    %esp,%ebp
  801434:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801437:	8b 45 08             	mov    0x8(%ebp),%eax
  80143a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80143d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801441:	74 30                	je     801473 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801443:	eb 16                	jmp    80145b <strlcpy+0x2a>
			*dst++ = *src++;
  801445:	8b 45 08             	mov    0x8(%ebp),%eax
  801448:	8d 50 01             	lea    0x1(%eax),%edx
  80144b:	89 55 08             	mov    %edx,0x8(%ebp)
  80144e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801451:	8d 4a 01             	lea    0x1(%edx),%ecx
  801454:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801457:	8a 12                	mov    (%edx),%dl
  801459:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80145b:	ff 4d 10             	decl   0x10(%ebp)
  80145e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801462:	74 09                	je     80146d <strlcpy+0x3c>
  801464:	8b 45 0c             	mov    0xc(%ebp),%eax
  801467:	8a 00                	mov    (%eax),%al
  801469:	84 c0                	test   %al,%al
  80146b:	75 d8                	jne    801445 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801473:	8b 55 08             	mov    0x8(%ebp),%edx
  801476:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801479:	29 c2                	sub    %eax,%edx
  80147b:	89 d0                	mov    %edx,%eax
}
  80147d:	c9                   	leave  
  80147e:	c3                   	ret    

0080147f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80147f:	55                   	push   %ebp
  801480:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801482:	eb 06                	jmp    80148a <strcmp+0xb>
		p++, q++;
  801484:	ff 45 08             	incl   0x8(%ebp)
  801487:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80148a:	8b 45 08             	mov    0x8(%ebp),%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	84 c0                	test   %al,%al
  801491:	74 0e                	je     8014a1 <strcmp+0x22>
  801493:	8b 45 08             	mov    0x8(%ebp),%eax
  801496:	8a 10                	mov    (%eax),%dl
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	38 c2                	cmp    %al,%dl
  80149f:	74 e3                	je     801484 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	8a 00                	mov    (%eax),%al
  8014a6:	0f b6 d0             	movzbl %al,%edx
  8014a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	0f b6 c0             	movzbl %al,%eax
  8014b1:	29 c2                	sub    %eax,%edx
  8014b3:	89 d0                	mov    %edx,%eax
}
  8014b5:	5d                   	pop    %ebp
  8014b6:	c3                   	ret    

008014b7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014b7:	55                   	push   %ebp
  8014b8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014ba:	eb 09                	jmp    8014c5 <strncmp+0xe>
		n--, p++, q++;
  8014bc:	ff 4d 10             	decl   0x10(%ebp)
  8014bf:	ff 45 08             	incl   0x8(%ebp)
  8014c2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014c5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c9:	74 17                	je     8014e2 <strncmp+0x2b>
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8a 00                	mov    (%eax),%al
  8014d0:	84 c0                	test   %al,%al
  8014d2:	74 0e                	je     8014e2 <strncmp+0x2b>
  8014d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d7:	8a 10                	mov    (%eax),%dl
  8014d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014dc:	8a 00                	mov    (%eax),%al
  8014de:	38 c2                	cmp    %al,%dl
  8014e0:	74 da                	je     8014bc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014e2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e6:	75 07                	jne    8014ef <strncmp+0x38>
		return 0;
  8014e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ed:	eb 14                	jmp    801503 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f2:	8a 00                	mov    (%eax),%al
  8014f4:	0f b6 d0             	movzbl %al,%edx
  8014f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fa:	8a 00                	mov    (%eax),%al
  8014fc:	0f b6 c0             	movzbl %al,%eax
  8014ff:	29 c2                	sub    %eax,%edx
  801501:	89 d0                	mov    %edx,%eax
}
  801503:	5d                   	pop    %ebp
  801504:	c3                   	ret    

00801505 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 04             	sub    $0x4,%esp
  80150b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801511:	eb 12                	jmp    801525 <strchr+0x20>
		if (*s == c)
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	8a 00                	mov    (%eax),%al
  801518:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80151b:	75 05                	jne    801522 <strchr+0x1d>
			return (char *) s;
  80151d:	8b 45 08             	mov    0x8(%ebp),%eax
  801520:	eb 11                	jmp    801533 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801522:	ff 45 08             	incl   0x8(%ebp)
  801525:	8b 45 08             	mov    0x8(%ebp),%eax
  801528:	8a 00                	mov    (%eax),%al
  80152a:	84 c0                	test   %al,%al
  80152c:	75 e5                	jne    801513 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80152e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801533:	c9                   	leave  
  801534:	c3                   	ret    

00801535 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801535:	55                   	push   %ebp
  801536:	89 e5                	mov    %esp,%ebp
  801538:	83 ec 04             	sub    $0x4,%esp
  80153b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801541:	eb 0d                	jmp    801550 <strfind+0x1b>
		if (*s == c)
  801543:	8b 45 08             	mov    0x8(%ebp),%eax
  801546:	8a 00                	mov    (%eax),%al
  801548:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80154b:	74 0e                	je     80155b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80154d:	ff 45 08             	incl   0x8(%ebp)
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	8a 00                	mov    (%eax),%al
  801555:	84 c0                	test   %al,%al
  801557:	75 ea                	jne    801543 <strfind+0xe>
  801559:	eb 01                	jmp    80155c <strfind+0x27>
		if (*s == c)
			break;
  80155b:	90                   	nop
	return (char *) s;
  80155c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
  801564:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80156d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801571:	76 63                	jbe    8015d6 <memset+0x75>
		uint64 data_block = c;
  801573:	8b 45 0c             	mov    0xc(%ebp),%eax
  801576:	99                   	cltd   
  801577:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80157a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80157d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801580:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801583:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801587:	c1 e0 08             	shl    $0x8,%eax
  80158a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80158d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801590:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801593:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801596:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80159a:	c1 e0 10             	shl    $0x10,%eax
  80159d:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a9:	89 c2                	mov    %eax,%edx
  8015ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015b3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015b6:	eb 18                	jmp    8015d0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015b8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015bb:	8d 41 08             	lea    0x8(%ecx),%eax
  8015be:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c7:	89 01                	mov    %eax,(%ecx)
  8015c9:	89 51 04             	mov    %edx,0x4(%ecx)
  8015cc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015d0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015d4:	77 e2                	ja     8015b8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015da:	74 23                	je     8015ff <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015df:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015e2:	eb 0e                	jmp    8015f2 <memset+0x91>
			*p8++ = (uint8)c;
  8015e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015e7:	8d 50 01             	lea    0x1(%eax),%edx
  8015ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8015fb:	85 c0                	test   %eax,%eax
  8015fd:	75 e5                	jne    8015e4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
  801607:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80160a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801610:	8b 45 08             	mov    0x8(%ebp),%eax
  801613:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801616:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80161a:	76 24                	jbe    801640 <memcpy+0x3c>
		while(n >= 8){
  80161c:	eb 1c                	jmp    80163a <memcpy+0x36>
			*d64 = *s64;
  80161e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801621:	8b 50 04             	mov    0x4(%eax),%edx
  801624:	8b 00                	mov    (%eax),%eax
  801626:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801629:	89 01                	mov    %eax,(%ecx)
  80162b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80162e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801632:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801636:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80163a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80163e:	77 de                	ja     80161e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801640:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801644:	74 31                	je     801677 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801646:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801649:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80164c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80164f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801652:	eb 16                	jmp    80166a <memcpy+0x66>
			*d8++ = *s8++;
  801654:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801657:	8d 50 01             	lea    0x1(%eax),%edx
  80165a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80165d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801660:	8d 4a 01             	lea    0x1(%edx),%ecx
  801663:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801666:	8a 12                	mov    (%edx),%dl
  801668:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80166a:	8b 45 10             	mov    0x10(%ebp),%eax
  80166d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801670:	89 55 10             	mov    %edx,0x10(%ebp)
  801673:	85 c0                	test   %eax,%eax
  801675:	75 dd                	jne    801654 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80167a:	c9                   	leave  
  80167b:	c3                   	ret    

0080167c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80167c:	55                   	push   %ebp
  80167d:	89 e5                	mov    %esp,%ebp
  80167f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801682:	8b 45 0c             	mov    0xc(%ebp),%eax
  801685:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80168e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801691:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801694:	73 50                	jae    8016e6 <memmove+0x6a>
  801696:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801699:	8b 45 10             	mov    0x10(%ebp),%eax
  80169c:	01 d0                	add    %edx,%eax
  80169e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016a1:	76 43                	jbe    8016e6 <memmove+0x6a>
		s += n;
  8016a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ac:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016af:	eb 10                	jmp    8016c1 <memmove+0x45>
			*--d = *--s;
  8016b1:	ff 4d f8             	decl   -0x8(%ebp)
  8016b4:	ff 4d fc             	decl   -0x4(%ebp)
  8016b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ba:	8a 10                	mov    (%eax),%dl
  8016bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016bf:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ca:	85 c0                	test   %eax,%eax
  8016cc:	75 e3                	jne    8016b1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016ce:	eb 23                	jmp    8016f3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d3:	8d 50 01             	lea    0x1(%eax),%edx
  8016d6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016dc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016df:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016e2:	8a 12                	mov    (%edx),%dl
  8016e4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ef:	85 c0                	test   %eax,%eax
  8016f1:	75 dd                	jne    8016d0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
  8016fb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801704:	8b 45 0c             	mov    0xc(%ebp),%eax
  801707:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80170a:	eb 2a                	jmp    801736 <memcmp+0x3e>
		if (*s1 != *s2)
  80170c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170f:	8a 10                	mov    (%eax),%dl
  801711:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801714:	8a 00                	mov    (%eax),%al
  801716:	38 c2                	cmp    %al,%dl
  801718:	74 16                	je     801730 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80171a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171d:	8a 00                	mov    (%eax),%al
  80171f:	0f b6 d0             	movzbl %al,%edx
  801722:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801725:	8a 00                	mov    (%eax),%al
  801727:	0f b6 c0             	movzbl %al,%eax
  80172a:	29 c2                	sub    %eax,%edx
  80172c:	89 d0                	mov    %edx,%eax
  80172e:	eb 18                	jmp    801748 <memcmp+0x50>
		s1++, s2++;
  801730:	ff 45 fc             	incl   -0x4(%ebp)
  801733:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801736:	8b 45 10             	mov    0x10(%ebp),%eax
  801739:	8d 50 ff             	lea    -0x1(%eax),%edx
  80173c:	89 55 10             	mov    %edx,0x10(%ebp)
  80173f:	85 c0                	test   %eax,%eax
  801741:	75 c9                	jne    80170c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801743:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801748:	c9                   	leave  
  801749:	c3                   	ret    

0080174a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80174a:	55                   	push   %ebp
  80174b:	89 e5                	mov    %esp,%ebp
  80174d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801750:	8b 55 08             	mov    0x8(%ebp),%edx
  801753:	8b 45 10             	mov    0x10(%ebp),%eax
  801756:	01 d0                	add    %edx,%eax
  801758:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80175b:	eb 15                	jmp    801772 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	8a 00                	mov    (%eax),%al
  801762:	0f b6 d0             	movzbl %al,%edx
  801765:	8b 45 0c             	mov    0xc(%ebp),%eax
  801768:	0f b6 c0             	movzbl %al,%eax
  80176b:	39 c2                	cmp    %eax,%edx
  80176d:	74 0d                	je     80177c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80176f:	ff 45 08             	incl   0x8(%ebp)
  801772:	8b 45 08             	mov    0x8(%ebp),%eax
  801775:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801778:	72 e3                	jb     80175d <memfind+0x13>
  80177a:	eb 01                	jmp    80177d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80177c:	90                   	nop
	return (void *) s;
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
  801785:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801788:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80178f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801796:	eb 03                	jmp    80179b <strtol+0x19>
		s++;
  801798:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80179b:	8b 45 08             	mov    0x8(%ebp),%eax
  80179e:	8a 00                	mov    (%eax),%al
  8017a0:	3c 20                	cmp    $0x20,%al
  8017a2:	74 f4                	je     801798 <strtol+0x16>
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	8a 00                	mov    (%eax),%al
  8017a9:	3c 09                	cmp    $0x9,%al
  8017ab:	74 eb                	je     801798 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b0:	8a 00                	mov    (%eax),%al
  8017b2:	3c 2b                	cmp    $0x2b,%al
  8017b4:	75 05                	jne    8017bb <strtol+0x39>
		s++;
  8017b6:	ff 45 08             	incl   0x8(%ebp)
  8017b9:	eb 13                	jmp    8017ce <strtol+0x4c>
	else if (*s == '-')
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	8a 00                	mov    (%eax),%al
  8017c0:	3c 2d                	cmp    $0x2d,%al
  8017c2:	75 0a                	jne    8017ce <strtol+0x4c>
		s++, neg = 1;
  8017c4:	ff 45 08             	incl   0x8(%ebp)
  8017c7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017d2:	74 06                	je     8017da <strtol+0x58>
  8017d4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017d8:	75 20                	jne    8017fa <strtol+0x78>
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	8a 00                	mov    (%eax),%al
  8017df:	3c 30                	cmp    $0x30,%al
  8017e1:	75 17                	jne    8017fa <strtol+0x78>
  8017e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e6:	40                   	inc    %eax
  8017e7:	8a 00                	mov    (%eax),%al
  8017e9:	3c 78                	cmp    $0x78,%al
  8017eb:	75 0d                	jne    8017fa <strtol+0x78>
		s += 2, base = 16;
  8017ed:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017f1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017f8:	eb 28                	jmp    801822 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017fe:	75 15                	jne    801815 <strtol+0x93>
  801800:	8b 45 08             	mov    0x8(%ebp),%eax
  801803:	8a 00                	mov    (%eax),%al
  801805:	3c 30                	cmp    $0x30,%al
  801807:	75 0c                	jne    801815 <strtol+0x93>
		s++, base = 8;
  801809:	ff 45 08             	incl   0x8(%ebp)
  80180c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801813:	eb 0d                	jmp    801822 <strtol+0xa0>
	else if (base == 0)
  801815:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801819:	75 07                	jne    801822 <strtol+0xa0>
		base = 10;
  80181b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801822:	8b 45 08             	mov    0x8(%ebp),%eax
  801825:	8a 00                	mov    (%eax),%al
  801827:	3c 2f                	cmp    $0x2f,%al
  801829:	7e 19                	jle    801844 <strtol+0xc2>
  80182b:	8b 45 08             	mov    0x8(%ebp),%eax
  80182e:	8a 00                	mov    (%eax),%al
  801830:	3c 39                	cmp    $0x39,%al
  801832:	7f 10                	jg     801844 <strtol+0xc2>
			dig = *s - '0';
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	0f be c0             	movsbl %al,%eax
  80183c:	83 e8 30             	sub    $0x30,%eax
  80183f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801842:	eb 42                	jmp    801886 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801844:	8b 45 08             	mov    0x8(%ebp),%eax
  801847:	8a 00                	mov    (%eax),%al
  801849:	3c 60                	cmp    $0x60,%al
  80184b:	7e 19                	jle    801866 <strtol+0xe4>
  80184d:	8b 45 08             	mov    0x8(%ebp),%eax
  801850:	8a 00                	mov    (%eax),%al
  801852:	3c 7a                	cmp    $0x7a,%al
  801854:	7f 10                	jg     801866 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	8a 00                	mov    (%eax),%al
  80185b:	0f be c0             	movsbl %al,%eax
  80185e:	83 e8 57             	sub    $0x57,%eax
  801861:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801864:	eb 20                	jmp    801886 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801866:	8b 45 08             	mov    0x8(%ebp),%eax
  801869:	8a 00                	mov    (%eax),%al
  80186b:	3c 40                	cmp    $0x40,%al
  80186d:	7e 39                	jle    8018a8 <strtol+0x126>
  80186f:	8b 45 08             	mov    0x8(%ebp),%eax
  801872:	8a 00                	mov    (%eax),%al
  801874:	3c 5a                	cmp    $0x5a,%al
  801876:	7f 30                	jg     8018a8 <strtol+0x126>
			dig = *s - 'A' + 10;
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	0f be c0             	movsbl %al,%eax
  801880:	83 e8 37             	sub    $0x37,%eax
  801883:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801886:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801889:	3b 45 10             	cmp    0x10(%ebp),%eax
  80188c:	7d 19                	jge    8018a7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80188e:	ff 45 08             	incl   0x8(%ebp)
  801891:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801894:	0f af 45 10          	imul   0x10(%ebp),%eax
  801898:	89 c2                	mov    %eax,%edx
  80189a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189d:	01 d0                	add    %edx,%eax
  80189f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018a2:	e9 7b ff ff ff       	jmp    801822 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018a7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018a8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018ac:	74 08                	je     8018b6 <strtol+0x134>
		*endptr = (char *) s;
  8018ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b1:	8b 55 08             	mov    0x8(%ebp),%edx
  8018b4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018b6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018ba:	74 07                	je     8018c3 <strtol+0x141>
  8018bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018bf:	f7 d8                	neg    %eax
  8018c1:	eb 03                	jmp    8018c6 <strtol+0x144>
  8018c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018c6:	c9                   	leave  
  8018c7:	c3                   	ret    

008018c8 <ltostr>:

void
ltostr(long value, char *str)
{
  8018c8:	55                   	push   %ebp
  8018c9:	89 e5                	mov    %esp,%ebp
  8018cb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018d5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018e0:	79 13                	jns    8018f5 <ltostr+0x2d>
	{
		neg = 1;
  8018e2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ec:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018ef:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018f2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018fd:	99                   	cltd   
  8018fe:	f7 f9                	idiv   %ecx
  801900:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801903:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801906:	8d 50 01             	lea    0x1(%eax),%edx
  801909:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80190c:	89 c2                	mov    %eax,%edx
  80190e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801911:	01 d0                	add    %edx,%eax
  801913:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801916:	83 c2 30             	add    $0x30,%edx
  801919:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80191b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80191e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801923:	f7 e9                	imul   %ecx
  801925:	c1 fa 02             	sar    $0x2,%edx
  801928:	89 c8                	mov    %ecx,%eax
  80192a:	c1 f8 1f             	sar    $0x1f,%eax
  80192d:	29 c2                	sub    %eax,%edx
  80192f:	89 d0                	mov    %edx,%eax
  801931:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801934:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801938:	75 bb                	jne    8018f5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80193a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801941:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801944:	48                   	dec    %eax
  801945:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801948:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80194c:	74 3d                	je     80198b <ltostr+0xc3>
		start = 1 ;
  80194e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801955:	eb 34                	jmp    80198b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801957:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80195a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195d:	01 d0                	add    %edx,%eax
  80195f:	8a 00                	mov    (%eax),%al
  801961:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801964:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801967:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196a:	01 c2                	add    %eax,%edx
  80196c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80196f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801972:	01 c8                	add    %ecx,%eax
  801974:	8a 00                	mov    (%eax),%al
  801976:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801978:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80197b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197e:	01 c2                	add    %eax,%edx
  801980:	8a 45 eb             	mov    -0x15(%ebp),%al
  801983:	88 02                	mov    %al,(%edx)
		start++ ;
  801985:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801988:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80198b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80198e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801991:	7c c4                	jl     801957 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801993:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801996:	8b 45 0c             	mov    0xc(%ebp),%eax
  801999:	01 d0                	add    %edx,%eax
  80199b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80199e:	90                   	nop
  80199f:	c9                   	leave  
  8019a0:	c3                   	ret    

008019a1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019a1:	55                   	push   %ebp
  8019a2:	89 e5                	mov    %esp,%ebp
  8019a4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019a7:	ff 75 08             	pushl  0x8(%ebp)
  8019aa:	e8 c4 f9 ff ff       	call   801373 <strlen>
  8019af:	83 c4 04             	add    $0x4,%esp
  8019b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019b5:	ff 75 0c             	pushl  0xc(%ebp)
  8019b8:	e8 b6 f9 ff ff       	call   801373 <strlen>
  8019bd:	83 c4 04             	add    $0x4,%esp
  8019c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019c3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019d1:	eb 17                	jmp    8019ea <strcconcat+0x49>
		final[s] = str1[s] ;
  8019d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d9:	01 c2                	add    %eax,%edx
  8019db:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019de:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e1:	01 c8                	add    %ecx,%eax
  8019e3:	8a 00                	mov    (%eax),%al
  8019e5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019e7:	ff 45 fc             	incl   -0x4(%ebp)
  8019ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ed:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019f0:	7c e1                	jl     8019d3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019f2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019f9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a00:	eb 1f                	jmp    801a21 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a05:	8d 50 01             	lea    0x1(%eax),%edx
  801a08:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a0b:	89 c2                	mov    %eax,%edx
  801a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801a10:	01 c2                	add    %eax,%edx
  801a12:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a18:	01 c8                	add    %ecx,%eax
  801a1a:	8a 00                	mov    (%eax),%al
  801a1c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a1e:	ff 45 f8             	incl   -0x8(%ebp)
  801a21:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a24:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a27:	7c d9                	jl     801a02 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a29:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a2c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a2f:	01 d0                	add    %edx,%eax
  801a31:	c6 00 00             	movb   $0x0,(%eax)
}
  801a34:	90                   	nop
  801a35:	c9                   	leave  
  801a36:	c3                   	ret    

00801a37 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a37:	55                   	push   %ebp
  801a38:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a3a:	8b 45 14             	mov    0x14(%ebp),%eax
  801a3d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a43:	8b 45 14             	mov    0x14(%ebp),%eax
  801a46:	8b 00                	mov    (%eax),%eax
  801a48:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a4f:	8b 45 10             	mov    0x10(%ebp),%eax
  801a52:	01 d0                	add    %edx,%eax
  801a54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a5a:	eb 0c                	jmp    801a68 <strsplit+0x31>
			*string++ = 0;
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	8d 50 01             	lea    0x1(%eax),%edx
  801a62:	89 55 08             	mov    %edx,0x8(%ebp)
  801a65:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a68:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6b:	8a 00                	mov    (%eax),%al
  801a6d:	84 c0                	test   %al,%al
  801a6f:	74 18                	je     801a89 <strsplit+0x52>
  801a71:	8b 45 08             	mov    0x8(%ebp),%eax
  801a74:	8a 00                	mov    (%eax),%al
  801a76:	0f be c0             	movsbl %al,%eax
  801a79:	50                   	push   %eax
  801a7a:	ff 75 0c             	pushl  0xc(%ebp)
  801a7d:	e8 83 fa ff ff       	call   801505 <strchr>
  801a82:	83 c4 08             	add    $0x8,%esp
  801a85:	85 c0                	test   %eax,%eax
  801a87:	75 d3                	jne    801a5c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a89:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8c:	8a 00                	mov    (%eax),%al
  801a8e:	84 c0                	test   %al,%al
  801a90:	74 5a                	je     801aec <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a92:	8b 45 14             	mov    0x14(%ebp),%eax
  801a95:	8b 00                	mov    (%eax),%eax
  801a97:	83 f8 0f             	cmp    $0xf,%eax
  801a9a:	75 07                	jne    801aa3 <strsplit+0x6c>
		{
			return 0;
  801a9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801aa1:	eb 66                	jmp    801b09 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801aa3:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa6:	8b 00                	mov    (%eax),%eax
  801aa8:	8d 48 01             	lea    0x1(%eax),%ecx
  801aab:	8b 55 14             	mov    0x14(%ebp),%edx
  801aae:	89 0a                	mov    %ecx,(%edx)
  801ab0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ab7:	8b 45 10             	mov    0x10(%ebp),%eax
  801aba:	01 c2                	add    %eax,%edx
  801abc:	8b 45 08             	mov    0x8(%ebp),%eax
  801abf:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ac1:	eb 03                	jmp    801ac6 <strsplit+0x8f>
			string++;
  801ac3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac9:	8a 00                	mov    (%eax),%al
  801acb:	84 c0                	test   %al,%al
  801acd:	74 8b                	je     801a5a <strsplit+0x23>
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	8a 00                	mov    (%eax),%al
  801ad4:	0f be c0             	movsbl %al,%eax
  801ad7:	50                   	push   %eax
  801ad8:	ff 75 0c             	pushl  0xc(%ebp)
  801adb:	e8 25 fa ff ff       	call   801505 <strchr>
  801ae0:	83 c4 08             	add    $0x8,%esp
  801ae3:	85 c0                	test   %eax,%eax
  801ae5:	74 dc                	je     801ac3 <strsplit+0x8c>
			string++;
	}
  801ae7:	e9 6e ff ff ff       	jmp    801a5a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801aec:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801aed:	8b 45 14             	mov    0x14(%ebp),%eax
  801af0:	8b 00                	mov    (%eax),%eax
  801af2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801af9:	8b 45 10             	mov    0x10(%ebp),%eax
  801afc:	01 d0                	add    %edx,%eax
  801afe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b04:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b09:	c9                   	leave  
  801b0a:	c3                   	ret    

00801b0b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b0b:	55                   	push   %ebp
  801b0c:	89 e5                	mov    %esp,%ebp
  801b0e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b11:	8b 45 08             	mov    0x8(%ebp),%eax
  801b14:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b17:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b1e:	eb 4a                	jmp    801b6a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b23:	8b 45 08             	mov    0x8(%ebp),%eax
  801b26:	01 c2                	add    %eax,%edx
  801b28:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b2e:	01 c8                	add    %ecx,%eax
  801b30:	8a 00                	mov    (%eax),%al
  801b32:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b3a:	01 d0                	add    %edx,%eax
  801b3c:	8a 00                	mov    (%eax),%al
  801b3e:	3c 40                	cmp    $0x40,%al
  801b40:	7e 25                	jle    801b67 <str2lower+0x5c>
  801b42:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b48:	01 d0                	add    %edx,%eax
  801b4a:	8a 00                	mov    (%eax),%al
  801b4c:	3c 5a                	cmp    $0x5a,%al
  801b4e:	7f 17                	jg     801b67 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	01 d0                	add    %edx,%eax
  801b58:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b5b:	8b 55 08             	mov    0x8(%ebp),%edx
  801b5e:	01 ca                	add    %ecx,%edx
  801b60:	8a 12                	mov    (%edx),%dl
  801b62:	83 c2 20             	add    $0x20,%edx
  801b65:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b67:	ff 45 fc             	incl   -0x4(%ebp)
  801b6a:	ff 75 0c             	pushl  0xc(%ebp)
  801b6d:	e8 01 f8 ff ff       	call   801373 <strlen>
  801b72:	83 c4 04             	add    $0x4,%esp
  801b75:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b78:	7f a6                	jg     801b20 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b7d:	c9                   	leave  
  801b7e:	c3                   	ret    

00801b7f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b7f:	55                   	push   %ebp
  801b80:	89 e5                	mov    %esp,%ebp
  801b82:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b85:	a1 10 40 80 00       	mov    0x804010,%eax
  801b8a:	85 c0                	test   %eax,%eax
  801b8c:	74 2d                	je     801bbb <uheap_init+0x3c>
	{
		buddy_init();
  801b8e:	e8 38 0d 00 00       	call   8028cb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b93:	e8 e2 0b 00 00       	call   80277a <sys_get_uheap_strategy>
  801b98:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b9d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801ba4:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801ba7:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801bae:	00 00 80 
		__firstTimeFlag = 0;
  801bb1:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801bb8:	00 00 00 
	}
}
  801bbb:	90                   	nop
  801bbc:	c9                   	leave  
  801bbd:	c3                   	ret    

00801bbe <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bbe:	55                   	push   %ebp
  801bbf:	89 e5                	mov    %esp,%ebp
  801bc1:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bcd:	05 00 00 00 80       	add    $0x80000000,%eax
  801bd2:	c1 e8 0c             	shr    $0xc,%eax
  801bd5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bd8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bdb:	c9                   	leave  
  801bdc:	c3                   	ret    

00801bdd <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	05 00 00 08 00       	add    $0x80000,%eax
  801be8:	c1 e0 0c             	shl    $0xc,%eax
}
  801beb:	5d                   	pop    %ebp
  801bec:	c3                   	ret    

00801bed <uremgap>:

void uremgap(uint32 curgap)
{
  801bed:	55                   	push   %ebp
  801bee:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bfa:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bff:	74 1d                	je     801c1e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c01:	8b 45 08             	mov    0x8(%ebp),%eax
  801c04:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c0b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c0e:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801c15:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801c1c:	eb 0f                	jmp    801c2d <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c21:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c28:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c30:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c37:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c3c:	74 1d                	je     801c5b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c41:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c48:	8b 55 08             	mov    0x8(%ebp),%edx
  801c4b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c52:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c59:	eb 0f                	jmp    801c6a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c65:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c6d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c74:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c78:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c82:	00 00 00 a0 
}
  801c86:	90                   	nop
  801c87:	5d                   	pop    %ebp
  801c88:	c3                   	ret    

00801c89 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c89:	55                   	push   %ebp
  801c8a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8f:	8b 55 08             	mov    0x8(%ebp),%edx
  801c92:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c99:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801ca0:	75 1a                	jne    801cbc <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801ca2:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cab:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801cb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb5:	a3 08 40 80 00       	mov    %eax,0x804008
  801cba:	eb 21                	jmp    801cdd <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbf:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801cc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc9:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cd6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ce7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cec:	74 16                	je     801d04 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cee:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cf8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cfb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d02:	eb 08                	jmp    801d0c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d07:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801d0c:	90                   	nop
  801d0d:	5d                   	pop    %ebp
  801d0e:	c3                   	ret    

00801d0f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d0f:	55                   	push   %ebp
  801d10:	89 e5                	mov    %esp,%ebp
  801d12:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d15:	83 ec 0c             	sub    $0xc,%esp
  801d18:	68 00 10 00 00       	push   $0x1000
  801d1d:	e8 6a 00 00 00       	call   801d8c <malloc>
  801d22:	83 c4 10             	add    $0x10,%esp
  801d25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d28:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d2c:	75 07                	jne    801d35 <create_buddy_space+0x26>
  801d2e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d33:	eb 22                	jmp    801d57 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d35:	83 ec 0c             	sub    $0xc,%esp
  801d38:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3b:	e8 7e fe ff ff       	call   801bbe <ugetindex>
  801d40:	83 c4 10             	add    $0x10,%esp
  801d43:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d49:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d50:	01 00 00 00 
	return va;
  801d54:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d57:	c9                   	leave  
  801d58:	c3                   	ret    

00801d59 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d59:	55                   	push   %ebp
  801d5a:	89 e5                	mov    %esp,%ebp
  801d5c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d5f:	ff 75 08             	pushl  0x8(%ebp)
  801d62:	e8 57 fe ff ff       	call   801bbe <ugetindex>
  801d67:	83 c4 04             	add    $0x4,%esp
  801d6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d70:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d77:	00 00 00 00 
	free(va);
  801d7b:	83 ec 0c             	sub    $0xc,%esp
  801d7e:	ff 75 08             	pushl  0x8(%ebp)
  801d81:	e8 4c 02 00 00       	call   801fd2 <free>
  801d86:	83 c4 10             	add    $0x10,%esp
}
  801d89:	90                   	nop
  801d8a:	c9                   	leave  
  801d8b:	c3                   	ret    

00801d8c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
  801d8f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d92:	e8 e8 fd ff ff       	call   801b7f <uheap_init>
	if (size == 0) return NULL ;
  801d97:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d9b:	75 0a                	jne    801da7 <malloc+0x1b>
  801d9d:	b8 00 00 00 00       	mov    $0x0,%eax
  801da2:	e9 29 02 00 00       	jmp    801fd0 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801da7:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801dae:	77 13                	ja     801dc3 <malloc+0x37>
  801db0:	83 ec 0c             	sub    $0xc,%esp
  801db3:	ff 75 08             	pushl  0x8(%ebp)
  801db6:	e8 ca 0b 00 00       	call   802985 <alloc_block>
  801dbb:	83 c4 10             	add    $0x10,%esp
  801dbe:	e9 0d 02 00 00       	jmp    801fd0 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801dc3:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801dca:	76 0a                	jbe    801dd6 <malloc+0x4a>
  801dcc:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd1:	e9 fa 01 00 00       	jmp    801fd0 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801dd6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801ddd:	8b 55 08             	mov    0x8(%ebp),%edx
  801de0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801de3:	01 d0                	add    %edx,%eax
  801de5:	48                   	dec    %eax
  801de6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801de9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dec:	ba 00 00 00 00       	mov    $0x0,%edx
  801df1:	f7 75 ec             	divl   -0x14(%ebp)
  801df4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df7:	29 d0                	sub    %edx,%eax
  801df9:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dfc:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e03:	a1 08 40 80 00       	mov    0x804008,%eax
  801e08:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e0b:	eb 4b                	jmp    801e58 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801e0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e10:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e17:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e1a:	75 08                	jne    801e24 <malloc+0x98>
			mx = cur;
  801e1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e22:	eb 3d                	jmp    801e61 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e24:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e2b:	74 18                	je     801e45 <malloc+0xb9>
  801e2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e30:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e41:	39 c2                	cmp    %eax,%edx
  801e43:	73 06                	jae    801e4b <malloc+0xbf>
  801e45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e48:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e55:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e58:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e5f:	75 ac                	jne    801e0d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e61:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e68:	0f 84 a3 00 00 00    	je     801f11 <malloc+0x185>
  801e6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e71:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e78:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e7b:	0f 86 90 00 00 00    	jbe    801f11 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e81:	83 ec 0c             	sub    $0xc,%esp
  801e84:	ff 75 f0             	pushl  -0x10(%ebp)
  801e87:	e8 51 fd ff ff       	call   801bdd <ugetaddr>
  801e8c:	83 c4 10             	add    $0x10,%esp
  801e8f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e95:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e9c:	2b 45 08             	sub    0x8(%ebp),%eax
  801e9f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea5:	c1 e8 0c             	shr    $0xc,%eax
  801ea8:	89 c2                	mov    %eax,%edx
  801eaa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ead:	01 d0                	add    %edx,%eax
  801eaf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801eb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ebc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ebf:	83 ec 0c             	sub    $0xc,%esp
  801ec2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ec5:	e8 23 fd ff ff       	call   801bed <uremgap>
  801eca:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ecd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ed3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801eda:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801edd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ee0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801ee7:	83 ec 08             	sub    $0x8,%esp
  801eea:	ff 75 dc             	pushl  -0x24(%ebp)
  801eed:	ff 75 d8             	pushl  -0x28(%ebp)
  801ef0:	e8 94 fd ff ff       	call   801c89 <uaddgap>
  801ef5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ef8:	83 ec 08             	sub    $0x8,%esp
  801efb:	ff 75 08             	pushl  0x8(%ebp)
  801efe:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f01:	e8 a9 09 00 00       	call   8028af <sys_allocate_user_mem>
  801f06:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f0c:	e9 bf 00 00 00       	jmp    801fd0 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f11:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f18:	74 51                	je     801f6b <malloc+0x1df>
  801f1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f24:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f27:	75 42                	jne    801f6b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f29:	83 ec 0c             	sub    $0xc,%esp
  801f2c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f2f:	e8 a9 fc ff ff       	call   801bdd <ugetaddr>
  801f34:	83 c4 10             	add    $0x10,%esp
  801f37:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f3a:	83 ec 0c             	sub    $0xc,%esp
  801f3d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f40:	e8 a8 fc ff ff       	call   801bed <uremgap>
  801f45:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f4e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f55:	83 ec 08             	sub    $0x8,%esp
  801f58:	ff 75 08             	pushl  0x8(%ebp)
  801f5b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f5e:	e8 4c 09 00 00       	call   8028af <sys_allocate_user_mem>
  801f63:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f66:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f69:	eb 65                	jmp    801fd0 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f6b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f70:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f75:	29 c2                	sub    %eax,%edx
  801f77:	89 d0                	mov    %edx,%eax
  801f79:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f7c:	73 07                	jae    801f85 <malloc+0x1f9>
  801f7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801f83:	eb 4b                	jmp    801fd0 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f85:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f8a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f8d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f90:	83 ec 0c             	sub    $0xc,%esp
  801f93:	50                   	push   %eax
  801f94:	e8 25 fc ff ff       	call   801bbe <ugetindex>
  801f99:	83 c4 10             	add    $0x10,%esp
  801f9c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f9f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fa2:	8b 55 08             	mov    0x8(%ebp),%edx
  801fa5:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801fac:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb5:	01 d0                	add    %edx,%eax
  801fb7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801fbc:	83 ec 08             	sub    $0x8,%esp
  801fbf:	ff 75 08             	pushl  0x8(%ebp)
  801fc2:	ff 75 d0             	pushl  -0x30(%ebp)
  801fc5:	e8 e5 08 00 00       	call   8028af <sys_allocate_user_mem>
  801fca:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fcd:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fd0:	c9                   	leave  
  801fd1:	c3                   	ret    

00801fd2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fd2:	55                   	push   %ebp
  801fd3:	89 e5                	mov    %esp,%ebp
  801fd5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fe1:	85 c0                	test   %eax,%eax
  801fe3:	0f 89 fd 01 00 00    	jns    8021e6 <free+0x214>
  801fe9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fee:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801ff1:	0f 83 ef 01 00 00    	jae    8021e6 <free+0x214>
  801ff7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ffb:	0f 84 e5 01 00 00    	je     8021e6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802001:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802004:	50                   	push   %eax
  802005:	e8 b4 fb ff ff       	call   801bbe <ugetindex>
  80200a:	83 c4 04             	add    $0x4,%esp
  80200d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802010:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802013:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  80201a:	85 c0                	test   %eax,%eax
  80201c:	74 13                	je     802031 <free+0x5f>
		free_block(virtual_address);
  80201e:	83 ec 0c             	sub    $0xc,%esp
  802021:	ff 75 08             	pushl  0x8(%ebp)
  802024:	e8 12 0e 00 00       	call   802e3b <free_block>
  802029:	83 c4 10             	add    $0x10,%esp
		return;
  80202c:	e9 b9 01 00 00       	jmp    8021ea <free+0x218>
	}
	uint32 size = usz[index];
  802031:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802034:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80203b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80203e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802041:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802044:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80204b:	a1 08 40 80 00       	mov    0x804008,%eax
  802050:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802053:	eb 1b                	jmp    802070 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802058:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80205b:	73 1e                	jae    80207b <free+0xa9>
  80205d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802060:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802063:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802066:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80206d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802070:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802077:	75 dc                	jne    802055 <free+0x83>
  802079:	eb 01                	jmp    80207c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80207b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80207c:	83 ec 08             	sub    $0x8,%esp
  80207f:	ff 75 e0             	pushl  -0x20(%ebp)
  802082:	ff 75 f0             	pushl  -0x10(%ebp)
  802085:	e8 ff fb ff ff       	call   801c89 <uaddgap>
  80208a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80208d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802090:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802097:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80209a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80209d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8020a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020a7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020ae:	74 55                	je     802105 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020ba:	c1 e8 0c             	shr    $0xc,%eax
  8020bd:	89 c2                	mov    %eax,%edx
  8020bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c2:	01 d0                	add    %edx,%eax
  8020c4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020c7:	75 3c                	jne    802105 <free+0x133>
			usz[cur] += usz[nxt];
  8020c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cc:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020d3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020dd:	01 c2                	add    %eax,%edx
  8020df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ec:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020f3:	00 00 00 00 
			uremgap(nxt);
  8020f7:	83 ec 0c             	sub    $0xc,%esp
  8020fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8020fd:	e8 eb fa ff ff       	call   801bed <uremgap>
  802102:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802105:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80210c:	74 5b                	je     802169 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80210e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802111:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802118:	c1 e8 0c             	shr    $0xc,%eax
  80211b:	89 c2                	mov    %eax,%edx
  80211d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802120:	01 d0                	add    %edx,%eax
  802122:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802125:	75 42                	jne    802169 <free+0x197>
			usz[prv] += usz[cur];
  802127:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802131:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802134:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80213b:	01 c2                	add    %eax,%edx
  80213d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802140:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802147:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802151:	00 00 00 00 
			uremgap(cur);
  802155:	83 ec 0c             	sub    $0xc,%esp
  802158:	ff 75 e0             	pushl  -0x20(%ebp)
  80215b:	e8 8d fa ff ff       	call   801bed <uremgap>
  802160:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802163:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802166:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802169:	83 ec 08             	sub    $0x8,%esp
  80216c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80216f:	ff 75 ec             	pushl  -0x14(%ebp)
  802172:	e8 1c 07 00 00       	call   802893 <sys_free_user_mem>
  802177:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80217a:	eb 5c                	jmp    8021d8 <free+0x206>
		uint32 tmp = ULastGap;
  80217c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802181:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802184:	83 ec 0c             	sub    $0xc,%esp
  802187:	ff 75 d4             	pushl  -0x2c(%ebp)
  80218a:	e8 4e fa ff ff       	call   801bdd <ugetaddr>
  80218f:	83 c4 10             	add    $0x10,%esp
  802192:	89 c2                	mov    %eax,%edx
  802194:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802197:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80219e:	01 c2                	add    %eax,%edx
  8021a0:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021a5:	39 c2                	cmp    %eax,%edx
  8021a7:	75 40                	jne    8021e9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021a9:	83 ec 0c             	sub    $0xc,%esp
  8021ac:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021af:	e8 29 fa ff ff       	call   801bdd <ugetaddr>
  8021b4:	83 c4 10             	add    $0x10,%esp
  8021b7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  8021bc:	83 ec 0c             	sub    $0xc,%esp
  8021bf:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c2:	e8 26 fa ff ff       	call   801bed <uremgap>
  8021c7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021cd:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021d4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021d8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021dd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021e2:	75 98                	jne    80217c <free+0x1aa>
  8021e4:	eb 04                	jmp    8021ea <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021e6:	90                   	nop
  8021e7:	eb 01                	jmp    8021ea <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021e9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021ea:	c9                   	leave  
  8021eb:	c3                   	ret    

008021ec <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021ec:	55                   	push   %ebp
  8021ed:	89 e5                	mov    %esp,%ebp
  8021ef:	83 ec 38             	sub    $0x38,%esp
  8021f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f5:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021f8:	e8 82 f9 ff ff       	call   801b7f <uheap_init>
	if (size == 0) return NULL ;
  8021fd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802201:	75 0a                	jne    80220d <smalloc+0x21>
  802203:	b8 00 00 00 00       	mov    $0x0,%eax
  802208:	e9 87 00 00 00       	jmp    802294 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80220d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802214:	8b 55 0c             	mov    0xc(%ebp),%edx
  802217:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221a:	01 d0                	add    %edx,%eax
  80221c:	48                   	dec    %eax
  80221d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802220:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802223:	ba 00 00 00 00       	mov    $0x0,%edx
  802228:	f7 75 f4             	divl   -0xc(%ebp)
  80222b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80222e:	29 d0                	sub    %edx,%eax
  802230:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802233:	83 ec 0c             	sub    $0xc,%esp
  802236:	ff 75 ec             	pushl  -0x14(%ebp)
  802239:	e8 4e fb ff ff       	call   801d8c <malloc>
  80223e:	83 c4 10             	add    $0x10,%esp
  802241:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802244:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802248:	75 07                	jne    802251 <smalloc+0x65>
  80224a:	b8 00 00 00 00       	mov    $0x0,%eax
  80224f:	eb 43                	jmp    802294 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802251:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802255:	ff 75 e8             	pushl  -0x18(%ebp)
  802258:	50                   	push   %eax
  802259:	ff 75 0c             	pushl  0xc(%ebp)
  80225c:	ff 75 08             	pushl  0x8(%ebp)
  80225f:	e8 eb 02 00 00       	call   80254f <sys_create_shared_object>
  802264:	83 c4 10             	add    $0x10,%esp
  802267:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80226a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80226e:	74 0c                	je     80227c <smalloc+0x90>
  802270:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802274:	74 06                	je     80227c <smalloc+0x90>
  802276:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80227a:	75 15                	jne    802291 <smalloc+0xa5>
		free(va);
  80227c:	83 ec 0c             	sub    $0xc,%esp
  80227f:	ff 75 e8             	pushl  -0x18(%ebp)
  802282:	e8 4b fd ff ff       	call   801fd2 <free>
  802287:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80228a:	b8 00 00 00 00       	mov    $0x0,%eax
  80228f:	eb 03                	jmp    802294 <smalloc+0xa8>
	}
	return va;
  802291:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802294:	c9                   	leave  
  802295:	c3                   	ret    

00802296 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802296:	55                   	push   %ebp
  802297:	89 e5                	mov    %esp,%ebp
  802299:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80229c:	e8 de f8 ff ff       	call   801b7f <uheap_init>
	//==============================================================
	int size = 0;
  8022a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ab:	83 ec 04             	sub    $0x4,%esp
  8022ae:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022b1:	52                   	push   %edx
  8022b2:	ff 75 0c             	pushl  0xc(%ebp)
  8022b5:	50                   	push   %eax
  8022b6:	e8 be 02 00 00       	call   802579 <sys_get_share_info>
  8022bb:	83 c4 10             	add    $0x10,%esp
  8022be:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022c1:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022c5:	75 07                	jne    8022ce <sget+0x38>
  8022c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022cc:	eb 6b                	jmp    802339 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8022ce:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d8:	89 c2                	mov    %eax,%edx
  8022da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dd:	01 d0                	add    %edx,%eax
  8022df:	48                   	dec    %eax
  8022e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e6:	ba 00 00 00 00       	mov    $0x0,%edx
  8022eb:	f7 75 f0             	divl   -0x10(%ebp)
  8022ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022f1:	29 d0                	sub    %edx,%eax
  8022f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f9:	83 ec 0c             	sub    $0xc,%esp
  8022fc:	50                   	push   %eax
  8022fd:	e8 8a fa ff ff       	call   801d8c <malloc>
  802302:	83 c4 10             	add    $0x10,%esp
  802305:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802308:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80230c:	75 07                	jne    802315 <sget+0x7f>
  80230e:	b8 00 00 00 00       	mov    $0x0,%eax
  802313:	eb 24                	jmp    802339 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802315:	83 ec 08             	sub    $0x8,%esp
  802318:	ff 75 e8             	pushl  -0x18(%ebp)
  80231b:	ff 75 f4             	pushl  -0xc(%ebp)
  80231e:	e8 74 02 00 00       	call   802597 <sys_get_shared_object>
  802323:	83 c4 10             	add    $0x10,%esp
  802326:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802329:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80232d:	75 05                	jne    802334 <sget+0x9e>
  80232f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802332:	eb 05                	jmp    802339 <sget+0xa3>
	else return NULL;
  802334:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802339:	c9                   	leave  
  80233a:	c3                   	ret    

0080233b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80233b:	55                   	push   %ebp
  80233c:	89 e5                	mov    %esp,%ebp
  80233e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802341:	83 ec 04             	sub    $0x4,%esp
  802344:	68 a8 3b 80 00       	push   $0x803ba8
  802349:	68 0b 01 00 00       	push   $0x10b
  80234e:	68 cc 3b 80 00       	push   $0x803bcc
  802353:	e8 74 e6 ff ff       	call   8009cc <_panic>

00802358 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802358:	55                   	push   %ebp
  802359:	89 e5                	mov    %esp,%ebp
  80235b:	57                   	push   %edi
  80235c:	56                   	push   %esi
  80235d:	53                   	push   %ebx
  80235e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802361:	8b 45 08             	mov    0x8(%ebp),%eax
  802364:	8b 55 0c             	mov    0xc(%ebp),%edx
  802367:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80236a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80236d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802370:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802373:	cd 30                	int    $0x30
  802375:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802378:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80237b:	83 c4 10             	add    $0x10,%esp
  80237e:	5b                   	pop    %ebx
  80237f:	5e                   	pop    %esi
  802380:	5f                   	pop    %edi
  802381:	5d                   	pop    %ebp
  802382:	c3                   	ret    

00802383 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802383:	55                   	push   %ebp
  802384:	89 e5                	mov    %esp,%ebp
  802386:	83 ec 04             	sub    $0x4,%esp
  802389:	8b 45 10             	mov    0x10(%ebp),%eax
  80238c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80238f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802392:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802396:	8b 45 08             	mov    0x8(%ebp),%eax
  802399:	6a 00                	push   $0x0
  80239b:	51                   	push   %ecx
  80239c:	52                   	push   %edx
  80239d:	ff 75 0c             	pushl  0xc(%ebp)
  8023a0:	50                   	push   %eax
  8023a1:	6a 00                	push   $0x0
  8023a3:	e8 b0 ff ff ff       	call   802358 <syscall>
  8023a8:	83 c4 18             	add    $0x18,%esp
}
  8023ab:	90                   	nop
  8023ac:	c9                   	leave  
  8023ad:	c3                   	ret    

008023ae <sys_cgetc>:

int
sys_cgetc(void)
{
  8023ae:	55                   	push   %ebp
  8023af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 02                	push   $0x2
  8023bd:	e8 96 ff ff ff       	call   802358 <syscall>
  8023c2:	83 c4 18             	add    $0x18,%esp
}
  8023c5:	c9                   	leave  
  8023c6:	c3                   	ret    

008023c7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023c7:	55                   	push   %ebp
  8023c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 03                	push   $0x3
  8023d6:	e8 7d ff ff ff       	call   802358 <syscall>
  8023db:	83 c4 18             	add    $0x18,%esp
}
  8023de:	90                   	nop
  8023df:	c9                   	leave  
  8023e0:	c3                   	ret    

008023e1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023e1:	55                   	push   %ebp
  8023e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023e4:	6a 00                	push   $0x0
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 00                	push   $0x0
  8023ee:	6a 04                	push   $0x4
  8023f0:	e8 63 ff ff ff       	call   802358 <syscall>
  8023f5:	83 c4 18             	add    $0x18,%esp
}
  8023f8:	90                   	nop
  8023f9:	c9                   	leave  
  8023fa:	c3                   	ret    

008023fb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023fb:	55                   	push   %ebp
  8023fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	52                   	push   %edx
  80240b:	50                   	push   %eax
  80240c:	6a 08                	push   $0x8
  80240e:	e8 45 ff ff ff       	call   802358 <syscall>
  802413:	83 c4 18             	add    $0x18,%esp
}
  802416:	c9                   	leave  
  802417:	c3                   	ret    

00802418 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802418:	55                   	push   %ebp
  802419:	89 e5                	mov    %esp,%ebp
  80241b:	56                   	push   %esi
  80241c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80241d:	8b 75 18             	mov    0x18(%ebp),%esi
  802420:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802423:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802426:	8b 55 0c             	mov    0xc(%ebp),%edx
  802429:	8b 45 08             	mov    0x8(%ebp),%eax
  80242c:	56                   	push   %esi
  80242d:	53                   	push   %ebx
  80242e:	51                   	push   %ecx
  80242f:	52                   	push   %edx
  802430:	50                   	push   %eax
  802431:	6a 09                	push   $0x9
  802433:	e8 20 ff ff ff       	call   802358 <syscall>
  802438:	83 c4 18             	add    $0x18,%esp
}
  80243b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80243e:	5b                   	pop    %ebx
  80243f:	5e                   	pop    %esi
  802440:	5d                   	pop    %ebp
  802441:	c3                   	ret    

00802442 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802442:	55                   	push   %ebp
  802443:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	ff 75 08             	pushl  0x8(%ebp)
  802450:	6a 0a                	push   $0xa
  802452:	e8 01 ff ff ff       	call   802358 <syscall>
  802457:	83 c4 18             	add    $0x18,%esp
}
  80245a:	c9                   	leave  
  80245b:	c3                   	ret    

0080245c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80245c:	55                   	push   %ebp
  80245d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	ff 75 0c             	pushl  0xc(%ebp)
  802468:	ff 75 08             	pushl  0x8(%ebp)
  80246b:	6a 0b                	push   $0xb
  80246d:	e8 e6 fe ff ff       	call   802358 <syscall>
  802472:	83 c4 18             	add    $0x18,%esp
}
  802475:	c9                   	leave  
  802476:	c3                   	ret    

00802477 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802477:	55                   	push   %ebp
  802478:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80247a:	6a 00                	push   $0x0
  80247c:	6a 00                	push   $0x0
  80247e:	6a 00                	push   $0x0
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 0c                	push   $0xc
  802486:	e8 cd fe ff ff       	call   802358 <syscall>
  80248b:	83 c4 18             	add    $0x18,%esp
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 0d                	push   $0xd
  80249f:	e8 b4 fe ff ff       	call   802358 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 00                	push   $0x0
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 0e                	push   $0xe
  8024b8:	e8 9b fe ff ff       	call   802358 <syscall>
  8024bd:	83 c4 18             	add    $0x18,%esp
}
  8024c0:	c9                   	leave  
  8024c1:	c3                   	ret    

008024c2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024c2:	55                   	push   %ebp
  8024c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 0f                	push   $0xf
  8024d1:	e8 82 fe ff ff       	call   802358 <syscall>
  8024d6:	83 c4 18             	add    $0x18,%esp
}
  8024d9:	c9                   	leave  
  8024da:	c3                   	ret    

008024db <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024db:	55                   	push   %ebp
  8024dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	ff 75 08             	pushl  0x8(%ebp)
  8024e9:	6a 10                	push   $0x10
  8024eb:	e8 68 fe ff ff       	call   802358 <syscall>
  8024f0:	83 c4 18             	add    $0x18,%esp
}
  8024f3:	c9                   	leave  
  8024f4:	c3                   	ret    

008024f5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024f5:	55                   	push   %ebp
  8024f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	6a 11                	push   $0x11
  802504:	e8 4f fe ff ff       	call   802358 <syscall>
  802509:	83 c4 18             	add    $0x18,%esp
}
  80250c:	90                   	nop
  80250d:	c9                   	leave  
  80250e:	c3                   	ret    

0080250f <sys_cputc>:

void
sys_cputc(const char c)
{
  80250f:	55                   	push   %ebp
  802510:	89 e5                	mov    %esp,%ebp
  802512:	83 ec 04             	sub    $0x4,%esp
  802515:	8b 45 08             	mov    0x8(%ebp),%eax
  802518:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80251b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 00                	push   $0x0
  802525:	6a 00                	push   $0x0
  802527:	50                   	push   %eax
  802528:	6a 01                	push   $0x1
  80252a:	e8 29 fe ff ff       	call   802358 <syscall>
  80252f:	83 c4 18             	add    $0x18,%esp
}
  802532:	90                   	nop
  802533:	c9                   	leave  
  802534:	c3                   	ret    

00802535 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802535:	55                   	push   %ebp
  802536:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	6a 00                	push   $0x0
  802542:	6a 14                	push   $0x14
  802544:	e8 0f fe ff ff       	call   802358 <syscall>
  802549:	83 c4 18             	add    $0x18,%esp
}
  80254c:	90                   	nop
  80254d:	c9                   	leave  
  80254e:	c3                   	ret    

0080254f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80254f:	55                   	push   %ebp
  802550:	89 e5                	mov    %esp,%ebp
  802552:	83 ec 04             	sub    $0x4,%esp
  802555:	8b 45 10             	mov    0x10(%ebp),%eax
  802558:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80255b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80255e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802562:	8b 45 08             	mov    0x8(%ebp),%eax
  802565:	6a 00                	push   $0x0
  802567:	51                   	push   %ecx
  802568:	52                   	push   %edx
  802569:	ff 75 0c             	pushl  0xc(%ebp)
  80256c:	50                   	push   %eax
  80256d:	6a 15                	push   $0x15
  80256f:	e8 e4 fd ff ff       	call   802358 <syscall>
  802574:	83 c4 18             	add    $0x18,%esp
}
  802577:	c9                   	leave  
  802578:	c3                   	ret    

00802579 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802579:	55                   	push   %ebp
  80257a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80257c:	8b 55 10             	mov    0x10(%ebp),%edx
  80257f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	52                   	push   %edx
  802587:	50                   	push   %eax
  802588:	ff 75 08             	pushl  0x8(%ebp)
  80258b:	6a 16                	push   $0x16
  80258d:	e8 c6 fd ff ff       	call   802358 <syscall>
  802592:	83 c4 18             	add    $0x18,%esp
}
  802595:	c9                   	leave  
  802596:	c3                   	ret    

00802597 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802597:	55                   	push   %ebp
  802598:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80259a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80259d:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a0:	6a 00                	push   $0x0
  8025a2:	6a 00                	push   $0x0
  8025a4:	6a 00                	push   $0x0
  8025a6:	52                   	push   %edx
  8025a7:	50                   	push   %eax
  8025a8:	6a 17                	push   $0x17
  8025aa:	e8 a9 fd ff ff       	call   802358 <syscall>
  8025af:	83 c4 18             	add    $0x18,%esp
}
  8025b2:	c9                   	leave  
  8025b3:	c3                   	ret    

008025b4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025b4:	55                   	push   %ebp
  8025b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	52                   	push   %edx
  8025c4:	50                   	push   %eax
  8025c5:	6a 18                	push   $0x18
  8025c7:	e8 8c fd ff ff       	call   802358 <syscall>
  8025cc:	83 c4 18             	add    $0x18,%esp
}
  8025cf:	c9                   	leave  
  8025d0:	c3                   	ret    

008025d1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025d1:	55                   	push   %ebp
  8025d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d7:	6a 00                	push   $0x0
  8025d9:	ff 75 14             	pushl  0x14(%ebp)
  8025dc:	ff 75 10             	pushl  0x10(%ebp)
  8025df:	ff 75 0c             	pushl  0xc(%ebp)
  8025e2:	50                   	push   %eax
  8025e3:	6a 19                	push   $0x19
  8025e5:	e8 6e fd ff ff       	call   802358 <syscall>
  8025ea:	83 c4 18             	add    $0x18,%esp
}
  8025ed:	c9                   	leave  
  8025ee:	c3                   	ret    

008025ef <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	50                   	push   %eax
  8025fe:	6a 1a                	push   $0x1a
  802600:	e8 53 fd ff ff       	call   802358 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	90                   	nop
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	50                   	push   %eax
  80261a:	6a 1b                	push   $0x1b
  80261c:	e8 37 fd ff ff       	call   802358 <syscall>
  802621:	83 c4 18             	add    $0x18,%esp
}
  802624:	c9                   	leave  
  802625:	c3                   	ret    

00802626 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802626:	55                   	push   %ebp
  802627:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 05                	push   $0x5
  802635:	e8 1e fd ff ff       	call   802358 <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
}
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802642:	6a 00                	push   $0x0
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 06                	push   $0x6
  80264e:	e8 05 fd ff ff       	call   802358 <syscall>
  802653:	83 c4 18             	add    $0x18,%esp
}
  802656:	c9                   	leave  
  802657:	c3                   	ret    

00802658 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802658:	55                   	push   %ebp
  802659:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80265b:	6a 00                	push   $0x0
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	6a 00                	push   $0x0
  802665:	6a 07                	push   $0x7
  802667:	e8 ec fc ff ff       	call   802358 <syscall>
  80266c:	83 c4 18             	add    $0x18,%esp
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sys_exit_env>:


void sys_exit_env(void)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802674:	6a 00                	push   $0x0
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 1c                	push   $0x1c
  802680:	e8 d3 fc ff ff       	call   802358 <syscall>
  802685:	83 c4 18             	add    $0x18,%esp
}
  802688:	90                   	nop
  802689:	c9                   	leave  
  80268a:	c3                   	ret    

0080268b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80268b:	55                   	push   %ebp
  80268c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80268e:	6a 00                	push   $0x0
  802690:	6a 00                	push   $0x0
  802692:	ff 75 10             	pushl  0x10(%ebp)
  802695:	ff 75 0c             	pushl  0xc(%ebp)
  802698:	ff 75 08             	pushl  0x8(%ebp)
  80269b:	6a 13                	push   $0x13
  80269d:	e8 b6 fc ff ff       	call   802358 <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8026a5:	90                   	nop
}
  8026a6:	c9                   	leave  
  8026a7:	c3                   	ret    

008026a8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8026a8:	55                   	push   %ebp
  8026a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 1e                	push   $0x1e
  8026b7:	e8 9c fc ff ff       	call   802358 <syscall>
  8026bc:	83 c4 18             	add    $0x18,%esp
}
  8026bf:	c9                   	leave  
  8026c0:	c3                   	ret    

008026c1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026c1:	55                   	push   %ebp
  8026c2:	89 e5                	mov    %esp,%ebp
  8026c4:	83 ec 04             	sub    $0x4,%esp
  8026c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026cd:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 00                	push   $0x0
  8026d5:	6a 00                	push   $0x0
  8026d7:	6a 00                	push   $0x0
  8026d9:	50                   	push   %eax
  8026da:	6a 1f                	push   $0x1f
  8026dc:	e8 77 fc ff ff       	call   802358 <syscall>
  8026e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026e4:	90                   	nop
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <rsttst>:
void rsttst()
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 21                	push   $0x21
  8026f6:	e8 5d fc ff ff       	call   802358 <syscall>
  8026fb:	83 c4 18             	add    $0x18,%esp
	return ;
  8026fe:	90                   	nop
}
  8026ff:	c9                   	leave  
  802700:	c3                   	ret    

00802701 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802701:	55                   	push   %ebp
  802702:	89 e5                	mov    %esp,%ebp
  802704:	83 ec 04             	sub    $0x4,%esp
  802707:	8b 45 14             	mov    0x14(%ebp),%eax
  80270a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80270d:	8b 55 18             	mov    0x18(%ebp),%edx
  802710:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802714:	52                   	push   %edx
  802715:	50                   	push   %eax
  802716:	ff 75 10             	pushl  0x10(%ebp)
  802719:	ff 75 0c             	pushl  0xc(%ebp)
  80271c:	ff 75 08             	pushl  0x8(%ebp)
  80271f:	6a 20                	push   $0x20
  802721:	e8 32 fc ff ff       	call   802358 <syscall>
  802726:	83 c4 18             	add    $0x18,%esp
	return ;
  802729:	90                   	nop
}
  80272a:	c9                   	leave  
  80272b:	c3                   	ret    

0080272c <chktst>:
void chktst(uint32 n)
{
  80272c:	55                   	push   %ebp
  80272d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	ff 75 08             	pushl  0x8(%ebp)
  80273a:	6a 22                	push   $0x22
  80273c:	e8 17 fc ff ff       	call   802358 <syscall>
  802741:	83 c4 18             	add    $0x18,%esp
	return ;
  802744:	90                   	nop
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <inctst>:

void inctst()
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 23                	push   $0x23
  802756:	e8 fd fb ff ff       	call   802358 <syscall>
  80275b:	83 c4 18             	add    $0x18,%esp
	return ;
  80275e:	90                   	nop
}
  80275f:	c9                   	leave  
  802760:	c3                   	ret    

00802761 <gettst>:
uint32 gettst()
{
  802761:	55                   	push   %ebp
  802762:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 24                	push   $0x24
  802770:	e8 e3 fb ff ff       	call   802358 <syscall>
  802775:	83 c4 18             	add    $0x18,%esp
}
  802778:	c9                   	leave  
  802779:	c3                   	ret    

0080277a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80277a:	55                   	push   %ebp
  80277b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 25                	push   $0x25
  802789:	e8 ca fb ff ff       	call   802358 <syscall>
  80278e:	83 c4 18             	add    $0x18,%esp
  802791:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802796:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80279b:	c9                   	leave  
  80279c:	c3                   	ret    

0080279d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80279d:	55                   	push   %ebp
  80279e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8027a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a3:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	ff 75 08             	pushl  0x8(%ebp)
  8027b3:	6a 26                	push   $0x26
  8027b5:	e8 9e fb ff ff       	call   802358 <syscall>
  8027ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8027bd:	90                   	nop
}
  8027be:	c9                   	leave  
  8027bf:	c3                   	ret    

008027c0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027c0:	55                   	push   %ebp
  8027c1:	89 e5                	mov    %esp,%ebp
  8027c3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027c4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027c7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d0:	6a 00                	push   $0x0
  8027d2:	53                   	push   %ebx
  8027d3:	51                   	push   %ecx
  8027d4:	52                   	push   %edx
  8027d5:	50                   	push   %eax
  8027d6:	6a 27                	push   $0x27
  8027d8:	e8 7b fb ff ff       	call   802358 <syscall>
  8027dd:	83 c4 18             	add    $0x18,%esp
}
  8027e0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027e3:	c9                   	leave  
  8027e4:	c3                   	ret    

008027e5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027e5:	55                   	push   %ebp
  8027e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	52                   	push   %edx
  8027f5:	50                   	push   %eax
  8027f6:	6a 28                	push   $0x28
  8027f8:	e8 5b fb ff ff       	call   802358 <syscall>
  8027fd:	83 c4 18             	add    $0x18,%esp
}
  802800:	c9                   	leave  
  802801:	c3                   	ret    

00802802 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802802:	55                   	push   %ebp
  802803:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802805:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802808:	8b 55 0c             	mov    0xc(%ebp),%edx
  80280b:	8b 45 08             	mov    0x8(%ebp),%eax
  80280e:	6a 00                	push   $0x0
  802810:	51                   	push   %ecx
  802811:	ff 75 10             	pushl  0x10(%ebp)
  802814:	52                   	push   %edx
  802815:	50                   	push   %eax
  802816:	6a 29                	push   $0x29
  802818:	e8 3b fb ff ff       	call   802358 <syscall>
  80281d:	83 c4 18             	add    $0x18,%esp
}
  802820:	c9                   	leave  
  802821:	c3                   	ret    

00802822 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802822:	55                   	push   %ebp
  802823:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802825:	6a 00                	push   $0x0
  802827:	6a 00                	push   $0x0
  802829:	ff 75 10             	pushl  0x10(%ebp)
  80282c:	ff 75 0c             	pushl  0xc(%ebp)
  80282f:	ff 75 08             	pushl  0x8(%ebp)
  802832:	6a 12                	push   $0x12
  802834:	e8 1f fb ff ff       	call   802358 <syscall>
  802839:	83 c4 18             	add    $0x18,%esp
	return ;
  80283c:	90                   	nop
}
  80283d:	c9                   	leave  
  80283e:	c3                   	ret    

0080283f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80283f:	55                   	push   %ebp
  802840:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802842:	8b 55 0c             	mov    0xc(%ebp),%edx
  802845:	8b 45 08             	mov    0x8(%ebp),%eax
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	52                   	push   %edx
  80284f:	50                   	push   %eax
  802850:	6a 2a                	push   $0x2a
  802852:	e8 01 fb ff ff       	call   802358 <syscall>
  802857:	83 c4 18             	add    $0x18,%esp
	return;
  80285a:	90                   	nop
}
  80285b:	c9                   	leave  
  80285c:	c3                   	ret    

0080285d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80285d:	55                   	push   %ebp
  80285e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802860:	6a 00                	push   $0x0
  802862:	6a 00                	push   $0x0
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	6a 2b                	push   $0x2b
  80286c:	e8 e7 fa ff ff       	call   802358 <syscall>
  802871:	83 c4 18             	add    $0x18,%esp
}
  802874:	c9                   	leave  
  802875:	c3                   	ret    

00802876 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802876:	55                   	push   %ebp
  802877:	89 e5                	mov    %esp,%ebp
  802879:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80287c:	83 ec 04             	sub    $0x4,%esp
  80287f:	68 d8 3b 80 00       	push   $0x803bd8
  802884:	68 0a 01 00 00       	push   $0x10a
  802889:	68 e8 3b 80 00       	push   $0x803be8
  80288e:	e8 39 e1 ff ff       	call   8009cc <_panic>

00802893 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802896:	6a 00                	push   $0x0
  802898:	6a 00                	push   $0x0
  80289a:	6a 00                	push   $0x0
  80289c:	ff 75 0c             	pushl  0xc(%ebp)
  80289f:	ff 75 08             	pushl  0x8(%ebp)
  8028a2:	6a 33                	push   $0x33
  8028a4:	e8 af fa ff ff       	call   802358 <syscall>
  8028a9:	83 c4 18             	add    $0x18,%esp
	return;
  8028ac:	90                   	nop
}
  8028ad:	c9                   	leave  
  8028ae:	c3                   	ret    

008028af <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8028af:	55                   	push   %ebp
  8028b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028b2:	6a 00                	push   $0x0
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	ff 75 0c             	pushl  0xc(%ebp)
  8028bb:	ff 75 08             	pushl  0x8(%ebp)
  8028be:	6a 34                	push   $0x34
  8028c0:	e8 93 fa ff ff       	call   802358 <syscall>
  8028c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028c8:	90                   	nop
}
  8028c9:	c9                   	leave  
  8028ca:	c3                   	ret    

008028cb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028cb:	55                   	push   %ebp
  8028cc:	89 e5                	mov    %esp,%ebp
  8028ce:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028d1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028d8:	eb 36                	jmp    802910 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028dd:	c1 e0 04             	shl    $0x4,%eax
  8028e0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ee:	c1 e0 04             	shl    $0x4,%eax
  8028f1:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8028f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ff:	c1 e0 04             	shl    $0x4,%eax
  802902:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802907:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80290d:	ff 45 fc             	incl   -0x4(%ebp)
  802910:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802914:	7e c4                	jle    8028da <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802916:	90                   	nop
  802917:	c9                   	leave  
  802918:	c3                   	ret    

00802919 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802919:	55                   	push   %ebp
  80291a:	89 e5                	mov    %esp,%ebp
  80291c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80291f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802926:	eb 24                	jmp    80294c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802928:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292b:	c1 e0 04             	shl    $0x4,%eax
  80292e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802933:	8b 00                	mov    (%eax),%eax
  802935:	83 ec 04             	sub    $0x4,%esp
  802938:	50                   	push   %eax
  802939:	ff 75 f4             	pushl  -0xc(%ebp)
  80293c:	68 f8 3b 80 00       	push   $0x803bf8
  802941:	e8 54 e3 ff ff       	call   800c9a <cprintf>
  802946:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802949:	ff 45 f4             	incl   -0xc(%ebp)
  80294c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802950:	7e d6                	jle    802928 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802952:	90                   	nop
  802953:	c9                   	leave  
  802954:	c3                   	ret    

00802955 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802955:	55                   	push   %ebp
  802956:	89 e5                	mov    %esp,%ebp
  802958:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80295b:	8b 45 08             	mov    0x8(%ebp),%eax
  80295e:	83 e8 0a             	sub    $0xa,%eax
  802961:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802964:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802967:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80296a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80296d:	8a 00                	mov    (%eax),%al
  80296f:	0f b6 c0             	movzbl %al,%eax
  802972:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802975:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802978:	ba 01 00 00 00       	mov    $0x1,%edx
  80297d:	88 c1                	mov    %al,%cl
  80297f:	d3 e2                	shl    %cl,%edx
  802981:	89 d0                	mov    %edx,%eax

}
  802983:	c9                   	leave  
  802984:	c3                   	ret    

00802985 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802985:	55                   	push   %ebp
  802986:	89 e5                	mov    %esp,%ebp
  802988:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80298b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80298f:	75 0a                	jne    80299b <alloc_block+0x16>
  802991:	b8 00 00 00 00       	mov    $0x0,%eax
  802996:	e9 9e 04 00 00       	jmp    802e39 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80299b:	8b 45 08             	mov    0x8(%ebp),%eax
  80299e:	83 c0 0a             	add    $0xa,%eax
  8029a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029a4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029ab:	eb 1e                	jmp    8029cb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8029ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b0:	ba 01 00 00 00       	mov    $0x1,%edx
  8029b5:	88 c1                	mov    %al,%cl
  8029b7:	d3 e2                	shl    %cl,%edx
  8029b9:	89 d0                	mov    %edx,%eax
  8029bb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029be:	72 08                	jb     8029c8 <alloc_block+0x43>
			level=i;
  8029c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029c6:	eb 09                	jmp    8029d1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029c8:	ff 45 f0             	incl   -0x10(%ebp)
  8029cb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029cf:	7e dc                	jle    8029ad <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029d1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029de:	eb 23                	jmp    802a03 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e3:	c1 e0 04             	shl    $0x4,%eax
  8029e6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029eb:	8b 00                	mov    (%eax),%eax
  8029ed:	85 c0                	test   %eax,%eax
  8029ef:	74 0f                	je     802a00 <alloc_block+0x7b>
			found = 1;
  8029f1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029fe:	eb 09                	jmp    802a09 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a00:	ff 45 e4             	incl   -0x1c(%ebp)
  802a03:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a07:	7e d7                	jle    8029e0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a09:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a0d:	0f 85 4e 03 00 00    	jne    802d61 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a13:	e8 f7 f2 ff ff       	call   801d0f <create_buddy_space>
  802a18:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a1b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a1f:	75 0a                	jne    802a2b <alloc_block+0xa6>
  802a21:	b8 00 00 00 00       	mov    $0x0,%eax
  802a26:	e9 0e 04 00 00       	jmp    802e39 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a2b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a2e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a31:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a34:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a37:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a3a:	05 00 08 00 00       	add    $0x800,%eax
  802a3f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a42:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a45:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a52:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a55:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a58:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a5c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a5f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a62:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a66:	75 14                	jne    802a7c <alloc_block+0xf7>
  802a68:	83 ec 04             	sub    $0x4,%esp
  802a6b:	68 08 3c 80 00       	push   $0x803c08
  802a70:	6a 5a                	push   $0x5a
  802a72:	68 2b 3c 80 00       	push   $0x803c2b
  802a77:	e8 50 df ff ff       	call   8009cc <_panic>
  802a7c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a82:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a85:	89 50 02             	mov    %edx,0x2(%eax)
  802a88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a8b:	8b 40 02             	mov    0x2(%eax),%eax
  802a8e:	85 c0                	test   %eax,%eax
  802a90:	74 0d                	je     802a9f <alloc_block+0x11a>
  802a92:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a97:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a9a:	89 50 06             	mov    %edx,0x6(%eax)
  802a9d:	eb 08                	jmp    802aa7 <alloc_block+0x122>
  802a9f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aa2:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802aa7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aaa:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802aaf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ab2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ab9:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802abe:	40                   	inc    %eax
  802abf:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ac4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ac8:	75 14                	jne    802ade <alloc_block+0x159>
  802aca:	83 ec 04             	sub    $0x4,%esp
  802acd:	68 08 3c 80 00       	push   $0x803c08
  802ad2:	6a 5b                	push   $0x5b
  802ad4:	68 2b 3c 80 00       	push   $0x803c2b
  802ad9:	e8 ee de ff ff       	call   8009cc <_panic>
  802ade:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802ae4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae7:	89 50 02             	mov    %edx,0x2(%eax)
  802aea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aed:	8b 40 02             	mov    0x2(%eax),%eax
  802af0:	85 c0                	test   %eax,%eax
  802af2:	74 0d                	je     802b01 <alloc_block+0x17c>
  802af4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802af9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802afc:	89 50 06             	mov    %edx,0x6(%eax)
  802aff:	eb 08                	jmp    802b09 <alloc_block+0x184>
  802b01:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b04:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b09:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b0c:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b1b:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b20:	40                   	inc    %eax
  802b21:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b26:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b2d:	e9 2f 02 00 00       	jmp    802d61 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b35:	c1 e0 04             	shl    $0x4,%eax
  802b38:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b3d:	8b 00                	mov    (%eax),%eax
  802b3f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b42:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b46:	75 14                	jne    802b5c <alloc_block+0x1d7>
  802b48:	83 ec 04             	sub    $0x4,%esp
  802b4b:	68 43 3c 80 00       	push   $0x803c43
  802b50:	6a 62                	push   $0x62
  802b52:	68 2b 3c 80 00       	push   $0x803c2b
  802b57:	e8 70 de ff ff       	call   8009cc <_panic>
  802b5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5f:	8b 40 02             	mov    0x2(%eax),%eax
  802b62:	85 c0                	test   %eax,%eax
  802b64:	74 11                	je     802b77 <alloc_block+0x1f2>
  802b66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b69:	8b 40 02             	mov    0x2(%eax),%eax
  802b6c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b6f:	8b 52 06             	mov    0x6(%edx),%edx
  802b72:	89 50 06             	mov    %edx,0x6(%eax)
  802b75:	eb 14                	jmp    802b8b <alloc_block+0x206>
  802b77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7a:	8b 40 06             	mov    0x6(%eax),%eax
  802b7d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b80:	c1 e2 04             	shl    $0x4,%edx
  802b83:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802b89:	89 02                	mov    %eax,(%edx)
  802b8b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8e:	8b 40 06             	mov    0x6(%eax),%eax
  802b91:	85 c0                	test   %eax,%eax
  802b93:	74 11                	je     802ba6 <alloc_block+0x221>
  802b95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b98:	8b 40 06             	mov    0x6(%eax),%eax
  802b9b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b9e:	8b 52 02             	mov    0x2(%edx),%edx
  802ba1:	89 50 02             	mov    %edx,0x2(%eax)
  802ba4:	eb 14                	jmp    802bba <alloc_block+0x235>
  802ba6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba9:	8b 40 02             	mov    0x2(%eax),%eax
  802bac:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802baf:	c1 e2 04             	shl    $0x4,%edx
  802bb2:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802bb8:	89 02                	mov    %eax,(%edx)
  802bba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bbd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd1:	c1 e0 04             	shl    $0x4,%eax
  802bd4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bd9:	8b 00                	mov    (%eax),%eax
  802bdb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802be9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802beb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bee:	48                   	dec    %eax
  802bef:	ba 01 00 00 00       	mov    $0x1,%edx
  802bf4:	88 c1                	mov    %al,%cl
  802bf6:	d3 e2                	shl    %cl,%edx
  802bf8:	89 d0                	mov    %edx,%eax
  802bfa:	89 c2                	mov    %eax,%edx
  802bfc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bff:	31 d0                	xor    %edx,%eax
  802c01:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c04:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c07:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c0d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c10:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c13:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c15:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c18:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c1c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c26:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c29:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c2e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c32:	75 14                	jne    802c48 <alloc_block+0x2c3>
  802c34:	83 ec 04             	sub    $0x4,%esp
  802c37:	68 08 3c 80 00       	push   $0x803c08
  802c3c:	6a 69                	push   $0x69
  802c3e:	68 2b 3c 80 00       	push   $0x803c2b
  802c43:	e8 84 dd ff ff       	call   8009cc <_panic>
  802c48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4b:	48                   	dec    %eax
  802c4c:	c1 e0 04             	shl    $0x4,%eax
  802c4f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c54:	8b 10                	mov    (%eax),%edx
  802c56:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c59:	89 50 02             	mov    %edx,0x2(%eax)
  802c5c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c5f:	8b 40 02             	mov    0x2(%eax),%eax
  802c62:	85 c0                	test   %eax,%eax
  802c64:	74 16                	je     802c7c <alloc_block+0x2f7>
  802c66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c69:	48                   	dec    %eax
  802c6a:	c1 e0 04             	shl    $0x4,%eax
  802c6d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c72:	8b 00                	mov    (%eax),%eax
  802c74:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c77:	89 50 06             	mov    %edx,0x6(%eax)
  802c7a:	eb 12                	jmp    802c8e <alloc_block+0x309>
  802c7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7f:	48                   	dec    %eax
  802c80:	c1 e0 04             	shl    $0x4,%eax
  802c83:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c89:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c8c:	89 02                	mov    %eax,(%edx)
  802c8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c91:	48                   	dec    %eax
  802c92:	c1 e0 04             	shl    $0x4,%eax
  802c95:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c9b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c9e:	89 02                	mov    %eax,(%edx)
  802ca0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ca3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802caa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cad:	48                   	dec    %eax
  802cae:	89 c2                	mov    %eax,%edx
  802cb0:	c1 e2 04             	shl    $0x4,%edx
  802cb3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802cb9:	8b 12                	mov    (%edx),%edx
  802cbb:	42                   	inc    %edx
  802cbc:	c1 e0 04             	shl    $0x4,%eax
  802cbf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802cc4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802cc6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cca:	75 14                	jne    802ce0 <alloc_block+0x35b>
  802ccc:	83 ec 04             	sub    $0x4,%esp
  802ccf:	68 08 3c 80 00       	push   $0x803c08
  802cd4:	6a 6a                	push   $0x6a
  802cd6:	68 2b 3c 80 00       	push   $0x803c2b
  802cdb:	e8 ec dc ff ff       	call   8009cc <_panic>
  802ce0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce3:	48                   	dec    %eax
  802ce4:	c1 e0 04             	shl    $0x4,%eax
  802ce7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cec:	8b 10                	mov    (%eax),%edx
  802cee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf1:	89 50 02             	mov    %edx,0x2(%eax)
  802cf4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf7:	8b 40 02             	mov    0x2(%eax),%eax
  802cfa:	85 c0                	test   %eax,%eax
  802cfc:	74 16                	je     802d14 <alloc_block+0x38f>
  802cfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d01:	48                   	dec    %eax
  802d02:	c1 e0 04             	shl    $0x4,%eax
  802d05:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d0a:	8b 00                	mov    (%eax),%eax
  802d0c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d0f:	89 50 06             	mov    %edx,0x6(%eax)
  802d12:	eb 12                	jmp    802d26 <alloc_block+0x3a1>
  802d14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d17:	48                   	dec    %eax
  802d18:	c1 e0 04             	shl    $0x4,%eax
  802d1b:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d24:	89 02                	mov    %eax,(%edx)
  802d26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d29:	48                   	dec    %eax
  802d2a:	c1 e0 04             	shl    $0x4,%eax
  802d2d:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d36:	89 02                	mov    %eax,(%edx)
  802d38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d45:	48                   	dec    %eax
  802d46:	89 c2                	mov    %eax,%edx
  802d48:	c1 e2 04             	shl    $0x4,%edx
  802d4b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d51:	8b 12                	mov    (%edx),%edx
  802d53:	42                   	inc    %edx
  802d54:	c1 e0 04             	shl    $0x4,%eax
  802d57:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d5c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d5e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d64:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d67:	0f 87 c5 fd ff ff    	ja     802b32 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d70:	c1 e0 04             	shl    $0x4,%eax
  802d73:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d78:	8b 00                	mov    (%eax),%eax
  802d7a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d7d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d81:	75 14                	jne    802d97 <alloc_block+0x412>
  802d83:	83 ec 04             	sub    $0x4,%esp
  802d86:	68 43 3c 80 00       	push   $0x803c43
  802d8b:	6a 6e                	push   $0x6e
  802d8d:	68 2b 3c 80 00       	push   $0x803c2b
  802d92:	e8 35 dc ff ff       	call   8009cc <_panic>
  802d97:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d9a:	8b 40 02             	mov    0x2(%eax),%eax
  802d9d:	85 c0                	test   %eax,%eax
  802d9f:	74 11                	je     802db2 <alloc_block+0x42d>
  802da1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da4:	8b 40 02             	mov    0x2(%eax),%eax
  802da7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802daa:	8b 52 06             	mov    0x6(%edx),%edx
  802dad:	89 50 06             	mov    %edx,0x6(%eax)
  802db0:	eb 14                	jmp    802dc6 <alloc_block+0x441>
  802db2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db5:	8b 40 06             	mov    0x6(%eax),%eax
  802db8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dbb:	c1 e2 04             	shl    $0x4,%edx
  802dbe:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802dc4:	89 02                	mov    %eax,(%edx)
  802dc6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc9:	8b 40 06             	mov    0x6(%eax),%eax
  802dcc:	85 c0                	test   %eax,%eax
  802dce:	74 11                	je     802de1 <alloc_block+0x45c>
  802dd0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd3:	8b 40 06             	mov    0x6(%eax),%eax
  802dd6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dd9:	8b 52 02             	mov    0x2(%edx),%edx
  802ddc:	89 50 02             	mov    %edx,0x2(%eax)
  802ddf:	eb 14                	jmp    802df5 <alloc_block+0x470>
  802de1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de4:	8b 40 02             	mov    0x2(%eax),%eax
  802de7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dea:	c1 e2 04             	shl    $0x4,%edx
  802ded:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802df3:	89 02                	mov    %eax,(%edx)
  802df5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e02:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0c:	c1 e0 04             	shl    $0x4,%eax
  802e0f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e14:	8b 00                	mov    (%eax),%eax
  802e16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1c:	c1 e0 04             	shl    $0x4,%eax
  802e1f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e24:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e26:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e29:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e2d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e30:	83 c0 0a             	add    $0xa,%eax
  802e33:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e36:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e39:	c9                   	leave  
  802e3a:	c3                   	ret    

00802e3b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e3b:	55                   	push   %ebp
  802e3c:	89 e5                	mov    %esp,%ebp
  802e3e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e41:	8b 45 08             	mov    0x8(%ebp),%eax
  802e44:	83 e8 0a             	sub    $0xa,%eax
  802e47:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e53:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e57:	e9 1a 01 00 00       	jmp    802f76 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e5f:	83 c0 0a             	add    $0xa,%eax
  802e62:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e65:	ff 75 ec             	pushl  -0x14(%ebp)
  802e68:	e8 e8 fa ff ff       	call   802955 <get_block_size>
  802e6d:	83 c4 04             	add    $0x4,%esp
  802e70:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e73:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e76:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e79:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e7c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e7f:	8a 40 01             	mov    0x1(%eax),%al
  802e82:	3c 01                	cmp    $0x1,%al
  802e84:	0f 85 f9 00 00 00    	jne    802f83 <free_block+0x148>
  802e8a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e8d:	8a 10                	mov    (%eax),%dl
  802e8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e92:	8a 00                	mov    (%eax),%al
  802e94:	38 c2                	cmp    %al,%dl
  802e96:	0f 85 e7 00 00 00    	jne    802f83 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e9c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e9f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ea2:	73 06                	jae    802eaa <free_block+0x6f>
  802ea4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802eaa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802eae:	75 17                	jne    802ec7 <free_block+0x8c>
  802eb0:	83 ec 04             	sub    $0x4,%esp
  802eb3:	68 43 3c 80 00       	push   $0x803c43
  802eb8:	68 83 00 00 00       	push   $0x83
  802ebd:	68 2b 3c 80 00       	push   $0x803c2b
  802ec2:	e8 05 db ff ff       	call   8009cc <_panic>
  802ec7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eca:	8b 40 02             	mov    0x2(%eax),%eax
  802ecd:	85 c0                	test   %eax,%eax
  802ecf:	74 11                	je     802ee2 <free_block+0xa7>
  802ed1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed4:	8b 40 02             	mov    0x2(%eax),%eax
  802ed7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802eda:	8b 52 06             	mov    0x6(%edx),%edx
  802edd:	89 50 06             	mov    %edx,0x6(%eax)
  802ee0:	eb 19                	jmp    802efb <free_block+0xc0>
  802ee2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee5:	8a 00                	mov    (%eax),%al
  802ee7:	0f b6 d0             	movzbl %al,%edx
  802eea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eed:	8b 40 06             	mov    0x6(%eax),%eax
  802ef0:	c1 e2 04             	shl    $0x4,%edx
  802ef3:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ef9:	89 02                	mov    %eax,(%edx)
  802efb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802efe:	8b 40 06             	mov    0x6(%eax),%eax
  802f01:	85 c0                	test   %eax,%eax
  802f03:	74 11                	je     802f16 <free_block+0xdb>
  802f05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f08:	8b 40 06             	mov    0x6(%eax),%eax
  802f0b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f0e:	8b 52 02             	mov    0x2(%edx),%edx
  802f11:	89 50 02             	mov    %edx,0x2(%eax)
  802f14:	eb 19                	jmp    802f2f <free_block+0xf4>
  802f16:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f19:	8a 00                	mov    (%eax),%al
  802f1b:	0f b6 d0             	movzbl %al,%edx
  802f1e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f21:	8b 40 02             	mov    0x2(%eax),%eax
  802f24:	c1 e2 04             	shl    $0x4,%edx
  802f27:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802f2d:	89 02                	mov    %eax,(%edx)
  802f2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f32:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f46:	8a 00                	mov    (%eax),%al
  802f48:	0f b6 c0             	movzbl %al,%eax
  802f4b:	89 c2                	mov    %eax,%edx
  802f4d:	c1 e2 04             	shl    $0x4,%edx
  802f50:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f56:	8b 12                	mov    (%edx),%edx
  802f58:	4a                   	dec    %edx
  802f59:	c1 e0 04             	shl    $0x4,%eax
  802f5c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f61:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f66:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f69:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6c:	8a 00                	mov    (%eax),%al
  802f6e:	8d 50 01             	lea    0x1(%eax),%edx
  802f71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f74:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f79:	8a 00                	mov    (%eax),%al
  802f7b:	3c 0b                	cmp    $0xb,%al
  802f7d:	0f 86 d9 fe ff ff    	jbe    802e5c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f86:	8a 00                	mov    (%eax),%al
  802f88:	3c 0b                	cmp    $0xb,%al
  802f8a:	76 1c                	jbe    802fa8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8f:	83 c0 0a             	add    $0xa,%eax
  802f92:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f95:	83 ec 0c             	sub    $0xc,%esp
  802f98:	ff 75 e0             	pushl  -0x20(%ebp)
  802f9b:	e8 b9 ed ff ff       	call   801d59 <delete_buddy_space>
  802fa0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802fa3:	e9 af 00 00 00       	jmp    803057 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802fa8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fac:	75 17                	jne    802fc5 <free_block+0x18a>
  802fae:	83 ec 04             	sub    $0x4,%esp
  802fb1:	68 08 3c 80 00       	push   $0x803c08
  802fb6:	68 8d 00 00 00       	push   $0x8d
  802fbb:	68 2b 3c 80 00       	push   $0x803c2b
  802fc0:	e8 07 da ff ff       	call   8009cc <_panic>
  802fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc8:	8a 00                	mov    (%eax),%al
  802fca:	0f b6 c0             	movzbl %al,%eax
  802fcd:	c1 e0 04             	shl    $0x4,%eax
  802fd0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fd5:	8b 10                	mov    (%eax),%edx
  802fd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fda:	89 50 02             	mov    %edx,0x2(%eax)
  802fdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe0:	8b 40 02             	mov    0x2(%eax),%eax
  802fe3:	85 c0                	test   %eax,%eax
  802fe5:	74 1a                	je     803001 <free_block+0x1c6>
  802fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fea:	8a 00                	mov    (%eax),%al
  802fec:	0f b6 c0             	movzbl %al,%eax
  802fef:	c1 e0 04             	shl    $0x4,%eax
  802ff2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ff7:	8b 00                	mov    (%eax),%eax
  802ff9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ffc:	89 50 06             	mov    %edx,0x6(%eax)
  802fff:	eb 16                	jmp    803017 <free_block+0x1dc>
  803001:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803004:	8a 00                	mov    (%eax),%al
  803006:	0f b6 c0             	movzbl %al,%eax
  803009:	c1 e0 04             	shl    $0x4,%eax
  80300c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  803012:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803015:	89 02                	mov    %eax,(%edx)
  803017:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301a:	8a 00                	mov    (%eax),%al
  80301c:	0f b6 c0             	movzbl %al,%eax
  80301f:	c1 e0 04             	shl    $0x4,%eax
  803022:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803028:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302b:	89 02                	mov    %eax,(%edx)
  80302d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803030:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303a:	8a 00                	mov    (%eax),%al
  80303c:	0f b6 c0             	movzbl %al,%eax
  80303f:	89 c2                	mov    %eax,%edx
  803041:	c1 e2 04             	shl    $0x4,%edx
  803044:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80304a:	8b 12                	mov    (%edx),%edx
  80304c:	42                   	inc    %edx
  80304d:	c1 e0 04             	shl    $0x4,%eax
  803050:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803055:	89 10                	mov    %edx,(%eax)
}
  803057:	90                   	nop
  803058:	c9                   	leave  
  803059:	c3                   	ret    

0080305a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80305a:	55                   	push   %ebp
  80305b:	89 e5                	mov    %esp,%ebp
  80305d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803060:	83 ec 04             	sub    $0x4,%esp
  803063:	68 64 3c 80 00       	push   $0x803c64
  803068:	68 9c 00 00 00       	push   $0x9c
  80306d:	68 2b 3c 80 00       	push   $0x803c2b
  803072:	e8 55 d9 ff ff       	call   8009cc <_panic>
  803077:	90                   	nop

00803078 <__udivdi3>:
  803078:	55                   	push   %ebp
  803079:	57                   	push   %edi
  80307a:	56                   	push   %esi
  80307b:	53                   	push   %ebx
  80307c:	83 ec 1c             	sub    $0x1c,%esp
  80307f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803083:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803087:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80308b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80308f:	89 ca                	mov    %ecx,%edx
  803091:	89 f8                	mov    %edi,%eax
  803093:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803097:	85 f6                	test   %esi,%esi
  803099:	75 2d                	jne    8030c8 <__udivdi3+0x50>
  80309b:	39 cf                	cmp    %ecx,%edi
  80309d:	77 65                	ja     803104 <__udivdi3+0x8c>
  80309f:	89 fd                	mov    %edi,%ebp
  8030a1:	85 ff                	test   %edi,%edi
  8030a3:	75 0b                	jne    8030b0 <__udivdi3+0x38>
  8030a5:	b8 01 00 00 00       	mov    $0x1,%eax
  8030aa:	31 d2                	xor    %edx,%edx
  8030ac:	f7 f7                	div    %edi
  8030ae:	89 c5                	mov    %eax,%ebp
  8030b0:	31 d2                	xor    %edx,%edx
  8030b2:	89 c8                	mov    %ecx,%eax
  8030b4:	f7 f5                	div    %ebp
  8030b6:	89 c1                	mov    %eax,%ecx
  8030b8:	89 d8                	mov    %ebx,%eax
  8030ba:	f7 f5                	div    %ebp
  8030bc:	89 cf                	mov    %ecx,%edi
  8030be:	89 fa                	mov    %edi,%edx
  8030c0:	83 c4 1c             	add    $0x1c,%esp
  8030c3:	5b                   	pop    %ebx
  8030c4:	5e                   	pop    %esi
  8030c5:	5f                   	pop    %edi
  8030c6:	5d                   	pop    %ebp
  8030c7:	c3                   	ret    
  8030c8:	39 ce                	cmp    %ecx,%esi
  8030ca:	77 28                	ja     8030f4 <__udivdi3+0x7c>
  8030cc:	0f bd fe             	bsr    %esi,%edi
  8030cf:	83 f7 1f             	xor    $0x1f,%edi
  8030d2:	75 40                	jne    803114 <__udivdi3+0x9c>
  8030d4:	39 ce                	cmp    %ecx,%esi
  8030d6:	72 0a                	jb     8030e2 <__udivdi3+0x6a>
  8030d8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030dc:	0f 87 9e 00 00 00    	ja     803180 <__udivdi3+0x108>
  8030e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030e7:	89 fa                	mov    %edi,%edx
  8030e9:	83 c4 1c             	add    $0x1c,%esp
  8030ec:	5b                   	pop    %ebx
  8030ed:	5e                   	pop    %esi
  8030ee:	5f                   	pop    %edi
  8030ef:	5d                   	pop    %ebp
  8030f0:	c3                   	ret    
  8030f1:	8d 76 00             	lea    0x0(%esi),%esi
  8030f4:	31 ff                	xor    %edi,%edi
  8030f6:	31 c0                	xor    %eax,%eax
  8030f8:	89 fa                	mov    %edi,%edx
  8030fa:	83 c4 1c             	add    $0x1c,%esp
  8030fd:	5b                   	pop    %ebx
  8030fe:	5e                   	pop    %esi
  8030ff:	5f                   	pop    %edi
  803100:	5d                   	pop    %ebp
  803101:	c3                   	ret    
  803102:	66 90                	xchg   %ax,%ax
  803104:	89 d8                	mov    %ebx,%eax
  803106:	f7 f7                	div    %edi
  803108:	31 ff                	xor    %edi,%edi
  80310a:	89 fa                	mov    %edi,%edx
  80310c:	83 c4 1c             	add    $0x1c,%esp
  80310f:	5b                   	pop    %ebx
  803110:	5e                   	pop    %esi
  803111:	5f                   	pop    %edi
  803112:	5d                   	pop    %ebp
  803113:	c3                   	ret    
  803114:	bd 20 00 00 00       	mov    $0x20,%ebp
  803119:	89 eb                	mov    %ebp,%ebx
  80311b:	29 fb                	sub    %edi,%ebx
  80311d:	89 f9                	mov    %edi,%ecx
  80311f:	d3 e6                	shl    %cl,%esi
  803121:	89 c5                	mov    %eax,%ebp
  803123:	88 d9                	mov    %bl,%cl
  803125:	d3 ed                	shr    %cl,%ebp
  803127:	89 e9                	mov    %ebp,%ecx
  803129:	09 f1                	or     %esi,%ecx
  80312b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80312f:	89 f9                	mov    %edi,%ecx
  803131:	d3 e0                	shl    %cl,%eax
  803133:	89 c5                	mov    %eax,%ebp
  803135:	89 d6                	mov    %edx,%esi
  803137:	88 d9                	mov    %bl,%cl
  803139:	d3 ee                	shr    %cl,%esi
  80313b:	89 f9                	mov    %edi,%ecx
  80313d:	d3 e2                	shl    %cl,%edx
  80313f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803143:	88 d9                	mov    %bl,%cl
  803145:	d3 e8                	shr    %cl,%eax
  803147:	09 c2                	or     %eax,%edx
  803149:	89 d0                	mov    %edx,%eax
  80314b:	89 f2                	mov    %esi,%edx
  80314d:	f7 74 24 0c          	divl   0xc(%esp)
  803151:	89 d6                	mov    %edx,%esi
  803153:	89 c3                	mov    %eax,%ebx
  803155:	f7 e5                	mul    %ebp
  803157:	39 d6                	cmp    %edx,%esi
  803159:	72 19                	jb     803174 <__udivdi3+0xfc>
  80315b:	74 0b                	je     803168 <__udivdi3+0xf0>
  80315d:	89 d8                	mov    %ebx,%eax
  80315f:	31 ff                	xor    %edi,%edi
  803161:	e9 58 ff ff ff       	jmp    8030be <__udivdi3+0x46>
  803166:	66 90                	xchg   %ax,%ax
  803168:	8b 54 24 08          	mov    0x8(%esp),%edx
  80316c:	89 f9                	mov    %edi,%ecx
  80316e:	d3 e2                	shl    %cl,%edx
  803170:	39 c2                	cmp    %eax,%edx
  803172:	73 e9                	jae    80315d <__udivdi3+0xe5>
  803174:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803177:	31 ff                	xor    %edi,%edi
  803179:	e9 40 ff ff ff       	jmp    8030be <__udivdi3+0x46>
  80317e:	66 90                	xchg   %ax,%ax
  803180:	31 c0                	xor    %eax,%eax
  803182:	e9 37 ff ff ff       	jmp    8030be <__udivdi3+0x46>
  803187:	90                   	nop

00803188 <__umoddi3>:
  803188:	55                   	push   %ebp
  803189:	57                   	push   %edi
  80318a:	56                   	push   %esi
  80318b:	53                   	push   %ebx
  80318c:	83 ec 1c             	sub    $0x1c,%esp
  80318f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803193:	8b 74 24 34          	mov    0x34(%esp),%esi
  803197:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80319b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80319f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8031a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8031a7:	89 f3                	mov    %esi,%ebx
  8031a9:	89 fa                	mov    %edi,%edx
  8031ab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031af:	89 34 24             	mov    %esi,(%esp)
  8031b2:	85 c0                	test   %eax,%eax
  8031b4:	75 1a                	jne    8031d0 <__umoddi3+0x48>
  8031b6:	39 f7                	cmp    %esi,%edi
  8031b8:	0f 86 a2 00 00 00    	jbe    803260 <__umoddi3+0xd8>
  8031be:	89 c8                	mov    %ecx,%eax
  8031c0:	89 f2                	mov    %esi,%edx
  8031c2:	f7 f7                	div    %edi
  8031c4:	89 d0                	mov    %edx,%eax
  8031c6:	31 d2                	xor    %edx,%edx
  8031c8:	83 c4 1c             	add    $0x1c,%esp
  8031cb:	5b                   	pop    %ebx
  8031cc:	5e                   	pop    %esi
  8031cd:	5f                   	pop    %edi
  8031ce:	5d                   	pop    %ebp
  8031cf:	c3                   	ret    
  8031d0:	39 f0                	cmp    %esi,%eax
  8031d2:	0f 87 ac 00 00 00    	ja     803284 <__umoddi3+0xfc>
  8031d8:	0f bd e8             	bsr    %eax,%ebp
  8031db:	83 f5 1f             	xor    $0x1f,%ebp
  8031de:	0f 84 ac 00 00 00    	je     803290 <__umoddi3+0x108>
  8031e4:	bf 20 00 00 00       	mov    $0x20,%edi
  8031e9:	29 ef                	sub    %ebp,%edi
  8031eb:	89 fe                	mov    %edi,%esi
  8031ed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031f1:	89 e9                	mov    %ebp,%ecx
  8031f3:	d3 e0                	shl    %cl,%eax
  8031f5:	89 d7                	mov    %edx,%edi
  8031f7:	89 f1                	mov    %esi,%ecx
  8031f9:	d3 ef                	shr    %cl,%edi
  8031fb:	09 c7                	or     %eax,%edi
  8031fd:	89 e9                	mov    %ebp,%ecx
  8031ff:	d3 e2                	shl    %cl,%edx
  803201:	89 14 24             	mov    %edx,(%esp)
  803204:	89 d8                	mov    %ebx,%eax
  803206:	d3 e0                	shl    %cl,%eax
  803208:	89 c2                	mov    %eax,%edx
  80320a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80320e:	d3 e0                	shl    %cl,%eax
  803210:	89 44 24 04          	mov    %eax,0x4(%esp)
  803214:	8b 44 24 08          	mov    0x8(%esp),%eax
  803218:	89 f1                	mov    %esi,%ecx
  80321a:	d3 e8                	shr    %cl,%eax
  80321c:	09 d0                	or     %edx,%eax
  80321e:	d3 eb                	shr    %cl,%ebx
  803220:	89 da                	mov    %ebx,%edx
  803222:	f7 f7                	div    %edi
  803224:	89 d3                	mov    %edx,%ebx
  803226:	f7 24 24             	mull   (%esp)
  803229:	89 c6                	mov    %eax,%esi
  80322b:	89 d1                	mov    %edx,%ecx
  80322d:	39 d3                	cmp    %edx,%ebx
  80322f:	0f 82 87 00 00 00    	jb     8032bc <__umoddi3+0x134>
  803235:	0f 84 91 00 00 00    	je     8032cc <__umoddi3+0x144>
  80323b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80323f:	29 f2                	sub    %esi,%edx
  803241:	19 cb                	sbb    %ecx,%ebx
  803243:	89 d8                	mov    %ebx,%eax
  803245:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803249:	d3 e0                	shl    %cl,%eax
  80324b:	89 e9                	mov    %ebp,%ecx
  80324d:	d3 ea                	shr    %cl,%edx
  80324f:	09 d0                	or     %edx,%eax
  803251:	89 e9                	mov    %ebp,%ecx
  803253:	d3 eb                	shr    %cl,%ebx
  803255:	89 da                	mov    %ebx,%edx
  803257:	83 c4 1c             	add    $0x1c,%esp
  80325a:	5b                   	pop    %ebx
  80325b:	5e                   	pop    %esi
  80325c:	5f                   	pop    %edi
  80325d:	5d                   	pop    %ebp
  80325e:	c3                   	ret    
  80325f:	90                   	nop
  803260:	89 fd                	mov    %edi,%ebp
  803262:	85 ff                	test   %edi,%edi
  803264:	75 0b                	jne    803271 <__umoddi3+0xe9>
  803266:	b8 01 00 00 00       	mov    $0x1,%eax
  80326b:	31 d2                	xor    %edx,%edx
  80326d:	f7 f7                	div    %edi
  80326f:	89 c5                	mov    %eax,%ebp
  803271:	89 f0                	mov    %esi,%eax
  803273:	31 d2                	xor    %edx,%edx
  803275:	f7 f5                	div    %ebp
  803277:	89 c8                	mov    %ecx,%eax
  803279:	f7 f5                	div    %ebp
  80327b:	89 d0                	mov    %edx,%eax
  80327d:	e9 44 ff ff ff       	jmp    8031c6 <__umoddi3+0x3e>
  803282:	66 90                	xchg   %ax,%ax
  803284:	89 c8                	mov    %ecx,%eax
  803286:	89 f2                	mov    %esi,%edx
  803288:	83 c4 1c             	add    $0x1c,%esp
  80328b:	5b                   	pop    %ebx
  80328c:	5e                   	pop    %esi
  80328d:	5f                   	pop    %edi
  80328e:	5d                   	pop    %ebp
  80328f:	c3                   	ret    
  803290:	3b 04 24             	cmp    (%esp),%eax
  803293:	72 06                	jb     80329b <__umoddi3+0x113>
  803295:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803299:	77 0f                	ja     8032aa <__umoddi3+0x122>
  80329b:	89 f2                	mov    %esi,%edx
  80329d:	29 f9                	sub    %edi,%ecx
  80329f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8032a3:	89 14 24             	mov    %edx,(%esp)
  8032a6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8032ae:	8b 14 24             	mov    (%esp),%edx
  8032b1:	83 c4 1c             	add    $0x1c,%esp
  8032b4:	5b                   	pop    %ebx
  8032b5:	5e                   	pop    %esi
  8032b6:	5f                   	pop    %edi
  8032b7:	5d                   	pop    %ebp
  8032b8:	c3                   	ret    
  8032b9:	8d 76 00             	lea    0x0(%esi),%esi
  8032bc:	2b 04 24             	sub    (%esp),%eax
  8032bf:	19 fa                	sbb    %edi,%edx
  8032c1:	89 d1                	mov    %edx,%ecx
  8032c3:	89 c6                	mov    %eax,%esi
  8032c5:	e9 71 ff ff ff       	jmp    80323b <__umoddi3+0xb3>
  8032ca:	66 90                	xchg   %ax,%ax
  8032cc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032d0:	72 ea                	jb     8032bc <__umoddi3+0x134>
  8032d2:	89 d9                	mov    %ebx,%ecx
  8032d4:	e9 62 ff ff ff       	jmp    80323b <__umoddi3+0xb3>
