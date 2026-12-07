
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
  800041:	e8 3d 24 00 00       	call   802483 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 37 80 00       	push   $0x803760
  80004e:	e8 63 0c 00 00       	call   800cb6 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 37 80 00       	push   $0x803762
  80005e:	e8 53 0c 00 00       	call   800cb6 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 78 37 80 00       	push   $0x803778
  80006e:	e8 43 0c 00 00       	call   800cb6 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 37 80 00       	push   $0x803762
  80007e:	e8 33 0c 00 00       	call   800cb6 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 37 80 00       	push   $0x803760
  80008e:	e8 23 0c 00 00       	call   800cb6 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		cprintf("Enter the number of elements: ");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 90 37 80 00       	push   $0x803790
  80009e:	e8 13 0c 00 00       	call   800cb6 <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 2000 ;
  8000a6:	c7 45 f0 d0 07 00 00 	movl   $0x7d0,-0x10(%ebp)
		cprintf("%d\n", NumOfElements) ;
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b3:	68 af 37 80 00       	push   $0x8037af
  8000b8:	e8 f9 0b 00 00       	call   800cb6 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c3:	c1 e0 02             	shl    $0x2,%eax
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	50                   	push   %eax
  8000ca:	e8 d9 1c 00 00       	call   801da8 <malloc>
  8000cf:	83 c4 10             	add    $0x10,%esp
  8000d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	68 b4 37 80 00       	push   $0x8037b4
  8000dd:	e8 d4 0b 00 00       	call   800cb6 <cprintf>
  8000e2:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 d6 37 80 00       	push   $0x8037d6
  8000ed:	e8 c4 0b 00 00       	call   800cb6 <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000f5:	83 ec 0c             	sub    $0xc,%esp
  8000f8:	68 e4 37 80 00       	push   $0x8037e4
  8000fd:	e8 b4 0b 00 00       	call   800cb6 <cprintf>
  800102:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 f3 37 80 00       	push   $0x8037f3
  80010d:	e8 a4 0b 00 00       	call   800cb6 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	68 03 38 80 00       	push   $0x803803
  80011d:	e8 94 0b 00 00       	call   800cb6 <cprintf>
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
  800158:	e8 40 23 00 00       	call   80249d <sys_unlock_cons>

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
  8001cd:	e8 b1 22 00 00       	call   802483 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	68 0c 38 80 00       	push   $0x80380c
  8001da:	e8 d7 0a 00 00       	call   800cb6 <cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001e2:	e8 b6 22 00 00       	call   80249d <sys_unlock_cons>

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
  800204:	68 40 38 80 00       	push   $0x803840
  800209:	6a 4e                	push   $0x4e
  80020b:	68 62 38 80 00       	push   $0x803862
  800210:	e8 d3 07 00 00       	call   8009e8 <_panic>
		else
		{
			sys_lock_cons();
  800215:	e8 69 22 00 00       	call   802483 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 80 38 80 00       	push   $0x803880
  800222:	e8 8f 0a 00 00       	call   800cb6 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 b4 38 80 00       	push   $0x8038b4
  800232:	e8 7f 0a 00 00       	call   800cb6 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	68 e8 38 80 00       	push   $0x8038e8
  800242:	e8 6f 0a 00 00       	call   800cb6 <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80024a:	e8 4e 22 00 00       	call   80249d <sys_unlock_cons>
		}

		free(Elements) ;
  80024f:	83 ec 0c             	sub    $0xc,%esp
  800252:	ff 75 ec             	pushl  -0x14(%ebp)
  800255:	e8 98 1d 00 00       	call   801ff2 <free>
  80025a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80025d:	e8 21 22 00 00       	call   802483 <sys_lock_cons>
			Chose = 0 ;
  800262:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800266:	eb 3e                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	68 1a 39 80 00       	push   $0x80391a
  800270:	e8 41 0a 00 00       	call   800cb6 <cprintf>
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
  8002b2:	e8 e6 21 00 00       	call   80249d <sys_unlock_cons>

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002c1:	e8 3d 25 00 00       	call   802803 <inctst>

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
  800458:	68 60 37 80 00       	push   $0x803760
  80045d:	e8 54 08 00 00       	call   800cb6 <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800465:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046f:	8b 45 08             	mov    0x8(%ebp),%eax
  800472:	01 d0                	add    %edx,%eax
  800474:	8b 00                	mov    (%eax),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	50                   	push   %eax
  80047a:	68 38 39 80 00       	push   $0x803938
  80047f:	e8 32 08 00 00       	call   800cb6 <cprintf>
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
  8004a8:	68 af 37 80 00       	push   $0x8037af
  8004ad:	e8 04 08 00 00       	call   800cb6 <cprintf>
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
  80054e:	e8 55 18 00 00       	call   801da8 <malloc>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800559:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80055c:	c1 e0 02             	shl    $0x2,%eax
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	50                   	push   %eax
  800563:	e8 40 18 00 00       	call   801da8 <malloc>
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
  800710:	e8 dd 18 00 00       	call   801ff2 <free>
  800715:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800718:	83 ec 0c             	sub    $0xc,%esp
  80071b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80071e:	e8 cf 18 00 00       	call   801ff2 <free>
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
  80073d:	e8 89 1e 00 00       	call   8025cb <sys_cputc>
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
  80074e:	e8 17 1d 00 00       	call   80246a <sys_cgetc>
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
  800777:	e8 7f 1f 00 00       	call   8026fb <sys_getenvindex>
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
  800796:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80079b:	a1 24 50 80 00       	mov    0x805024,%eax
  8007a0:	8a 40 18             	mov    0x18(%eax),%al
  8007a3:	84 c0                	test   %al,%al
  8007a5:	74 0d                	je     8007b4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007a7:	a1 24 50 80 00       	mov    0x805024,%eax
  8007ac:	83 c0 18             	add    $0x18,%eax
  8007af:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007b8:	7e 0a                	jle    8007c4 <libmain+0x59>
		binaryname = argv[0];
  8007ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007c4:	83 ec 08             	sub    $0x8,%esp
  8007c7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ca:	ff 75 08             	pushl  0x8(%ebp)
  8007cd:	e8 66 f8 ff ff       	call   800038 <_main>
  8007d2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007d5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007da:	85 c0                	test   %eax,%eax
  8007dc:	0f 84 d4 01 00 00    	je     8009b6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e8:	bb bb 3a 80 00       	mov    $0x803abb,%ebx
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
  800820:	e8 d6 20 00 00       	call   8028fb <sys_utilities>
  800825:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800828:	e8 56 1c 00 00       	call   802483 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80082d:	83 ec 0c             	sub    $0xc,%esp
  800830:	68 58 39 80 00       	push   $0x803958
  800835:	e8 7c 04 00 00       	call   800cb6 <cprintf>
  80083a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80083d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 58                	je     80089c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800844:	e8 d0 20 00 00       	call   802919 <sys_get_optimal_num_faults>
  800849:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80084c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800852:	bb 1f 3b 80 00       	mov    $0x803b1f,%ebx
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
  80087f:	e8 77 20 00 00       	call   8028fb <sys_utilities>
  800884:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800887:	83 ec 08             	sub    $0x8,%esp
  80088a:	ff 75 dc             	pushl  -0x24(%ebp)
  80088d:	68 80 39 80 00       	push   $0x803980
  800892:	e8 1f 04 00 00       	call   800cb6 <cprintf>
  800897:	83 c4 10             	add    $0x10,%esp
  80089a:	eb 59                	jmp    8008f5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80089c:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8008a7:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008b2:	83 ec 04             	sub    $0x4,%esp
  8008b5:	52                   	push   %edx
  8008b6:	50                   	push   %eax
  8008b7:	68 a4 39 80 00       	push   $0x8039a4
  8008bc:	e8 f5 03 00 00       	call   800cb6 <cprintf>
  8008c1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008c4:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008cf:	a1 24 50 80 00       	mov    0x805024,%eax
  8008d4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008da:	a1 24 50 80 00       	mov    0x805024,%eax
  8008df:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008e5:	51                   	push   %ecx
  8008e6:	52                   	push   %edx
  8008e7:	50                   	push   %eax
  8008e8:	68 d0 39 80 00       	push   $0x8039d0
  8008ed:	e8 c4 03 00 00       	call   800cb6 <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008f5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	50                   	push   %eax
  800904:	68 2d 3a 80 00       	push   $0x803a2d
  800909:	e8 a8 03 00 00       	call   800cb6 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800911:	83 ec 0c             	sub    $0xc,%esp
  800914:	68 46 3a 80 00       	push   $0x803a46
  800919:	e8 98 03 00 00       	call   800cb6 <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800928:	eb 29                	jmp    800953 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80092a:	a1 24 50 80 00       	mov    0x805024,%eax
  80092f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800932:	81 c2 74 04 00 00    	add    $0x474,%edx
  800938:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80093c:	83 ec 04             	sub    $0x4,%esp
  80093f:	50                   	push   %eax
  800940:	ff 75 e4             	pushl  -0x1c(%ebp)
  800943:	68 62 3a 80 00       	push   $0x803a62
  800948:	e8 69 03 00 00       	call   800cb6 <cprintf>
  80094d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800950:	ff 45 e4             	incl   -0x1c(%ebp)
  800953:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800957:	7e d1                	jle    80092a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800959:	83 ec 0c             	sub    $0xc,%esp
  80095c:	68 71 3a 80 00       	push   $0x803a71
  800961:	e8 50 03 00 00       	call   800cb6 <cprintf>
  800966:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800969:	a1 24 50 80 00       	mov    0x805024,%eax
  80096e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800974:	83 ec 08             	sub    $0x8,%esp
  800977:	50                   	push   %eax
  800978:	68 78 3a 80 00       	push   $0x803a78
  80097d:	e8 34 03 00 00       	call   800cb6 <cprintf>
  800982:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800985:	a1 24 50 80 00       	mov    0x805024,%eax
  80098a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800990:	83 ec 08             	sub    $0x8,%esp
  800993:	50                   	push   %eax
  800994:	68 98 3a 80 00       	push   $0x803a98
  800999:	e8 18 03 00 00       	call   800cb6 <cprintf>
  80099e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009a1:	83 ec 0c             	sub    $0xc,%esp
  8009a4:	68 58 39 80 00       	push   $0x803958
  8009a9:	e8 08 03 00 00       	call   800cb6 <cprintf>
  8009ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009b1:	e8 e7 1a 00 00       	call   80249d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009b6:	e8 1f 00 00 00       	call   8009da <exit>
}
  8009bb:	90                   	nop
  8009bc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009bf:	5b                   	pop    %ebx
  8009c0:	5e                   	pop    %esi
  8009c1:	5f                   	pop    %edi
  8009c2:	5d                   	pop    %ebp
  8009c3:	c3                   	ret    

008009c4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009c4:	55                   	push   %ebp
  8009c5:	89 e5                	mov    %esp,%ebp
  8009c7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009ca:	83 ec 0c             	sub    $0xc,%esp
  8009cd:	6a 00                	push   $0x0
  8009cf:	e8 f3 1c 00 00       	call   8026c7 <sys_destroy_env>
  8009d4:	83 c4 10             	add    $0x10,%esp
}
  8009d7:	90                   	nop
  8009d8:	c9                   	leave  
  8009d9:	c3                   	ret    

008009da <exit>:

void
exit(void)
{
  8009da:	55                   	push   %ebp
  8009db:	89 e5                	mov    %esp,%ebp
  8009dd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009e0:	e8 48 1d 00 00       	call   80272d <sys_exit_env>
}
  8009e5:	90                   	nop
  8009e6:	c9                   	leave  
  8009e7:	c3                   	ret    

008009e8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009e8:	55                   	push   %ebp
  8009e9:	89 e5                	mov    %esp,%ebp
  8009eb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009ee:	8d 45 10             	lea    0x10(%ebp),%eax
  8009f1:	83 c0 04             	add    $0x4,%eax
  8009f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009f7:	a1 28 51 80 00       	mov    0x805128,%eax
  8009fc:	85 c0                	test   %eax,%eax
  8009fe:	74 16                	je     800a16 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a00:	a1 28 51 80 00       	mov    0x805128,%eax
  800a05:	83 ec 08             	sub    $0x8,%esp
  800a08:	50                   	push   %eax
  800a09:	68 84 3b 80 00       	push   $0x803b84
  800a0e:	e8 a3 02 00 00       	call   800cb6 <cprintf>
  800a13:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a16:	a1 04 50 80 00       	mov    0x805004,%eax
  800a1b:	83 ec 0c             	sub    $0xc,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	ff 75 08             	pushl  0x8(%ebp)
  800a24:	50                   	push   %eax
  800a25:	68 8c 3b 80 00       	push   $0x803b8c
  800a2a:	6a 74                	push   $0x74
  800a2c:	e8 b2 02 00 00       	call   800ce3 <cprintf_colored>
  800a31:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a34:	8b 45 10             	mov    0x10(%ebp),%eax
  800a37:	83 ec 08             	sub    $0x8,%esp
  800a3a:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3d:	50                   	push   %eax
  800a3e:	e8 04 02 00 00       	call   800c47 <vcprintf>
  800a43:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a46:	83 ec 08             	sub    $0x8,%esp
  800a49:	6a 00                	push   $0x0
  800a4b:	68 b4 3b 80 00       	push   $0x803bb4
  800a50:	e8 f2 01 00 00       	call   800c47 <vcprintf>
  800a55:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a58:	e8 7d ff ff ff       	call   8009da <exit>

	// should not return here
	while (1) ;
  800a5d:	eb fe                	jmp    800a5d <_panic+0x75>

00800a5f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a5f:	55                   	push   %ebp
  800a60:	89 e5                	mov    %esp,%ebp
  800a62:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a65:	a1 24 50 80 00       	mov    0x805024,%eax
  800a6a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a73:	39 c2                	cmp    %eax,%edx
  800a75:	74 14                	je     800a8b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a77:	83 ec 04             	sub    $0x4,%esp
  800a7a:	68 b8 3b 80 00       	push   $0x803bb8
  800a7f:	6a 26                	push   $0x26
  800a81:	68 04 3c 80 00       	push   $0x803c04
  800a86:	e8 5d ff ff ff       	call   8009e8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a8b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a92:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a99:	e9 c5 00 00 00       	jmp    800b63 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aab:	01 d0                	add    %edx,%eax
  800aad:	8b 00                	mov    (%eax),%eax
  800aaf:	85 c0                	test   %eax,%eax
  800ab1:	75 08                	jne    800abb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800ab3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ab6:	e9 a5 00 00 00       	jmp    800b60 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800abb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ac2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ac9:	eb 69                	jmp    800b34 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800acb:	a1 24 50 80 00       	mov    0x805024,%eax
  800ad0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ad6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ad9:	89 d0                	mov    %edx,%eax
  800adb:	01 c0                	add    %eax,%eax
  800add:	01 d0                	add    %edx,%eax
  800adf:	c1 e0 03             	shl    $0x3,%eax
  800ae2:	01 c8                	add    %ecx,%eax
  800ae4:	8a 40 04             	mov    0x4(%eax),%al
  800ae7:	84 c0                	test   %al,%al
  800ae9:	75 46                	jne    800b31 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aeb:	a1 24 50 80 00       	mov    0x805024,%eax
  800af0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800af6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af9:	89 d0                	mov    %edx,%eax
  800afb:	01 c0                	add    %eax,%eax
  800afd:	01 d0                	add    %edx,%eax
  800aff:	c1 e0 03             	shl    $0x3,%eax
  800b02:	01 c8                	add    %ecx,%eax
  800b04:	8b 00                	mov    (%eax),%eax
  800b06:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b09:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b0c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b11:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b16:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b20:	01 c8                	add    %ecx,%eax
  800b22:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b24:	39 c2                	cmp    %eax,%edx
  800b26:	75 09                	jne    800b31 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b28:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b2f:	eb 15                	jmp    800b46 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b31:	ff 45 e8             	incl   -0x18(%ebp)
  800b34:	a1 24 50 80 00       	mov    0x805024,%eax
  800b39:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b42:	39 c2                	cmp    %eax,%edx
  800b44:	77 85                	ja     800acb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b46:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b4a:	75 14                	jne    800b60 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b4c:	83 ec 04             	sub    $0x4,%esp
  800b4f:	68 10 3c 80 00       	push   $0x803c10
  800b54:	6a 3a                	push   $0x3a
  800b56:	68 04 3c 80 00       	push   $0x803c04
  800b5b:	e8 88 fe ff ff       	call   8009e8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b60:	ff 45 f0             	incl   -0x10(%ebp)
  800b63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b66:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b69:	0f 8c 2f ff ff ff    	jl     800a9e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b6f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b76:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b7d:	eb 26                	jmp    800ba5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b7f:	a1 24 50 80 00       	mov    0x805024,%eax
  800b84:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b8a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b8d:	89 d0                	mov    %edx,%eax
  800b8f:	01 c0                	add    %eax,%eax
  800b91:	01 d0                	add    %edx,%eax
  800b93:	c1 e0 03             	shl    $0x3,%eax
  800b96:	01 c8                	add    %ecx,%eax
  800b98:	8a 40 04             	mov    0x4(%eax),%al
  800b9b:	3c 01                	cmp    $0x1,%al
  800b9d:	75 03                	jne    800ba2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b9f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ba2:	ff 45 e0             	incl   -0x20(%ebp)
  800ba5:	a1 24 50 80 00       	mov    0x805024,%eax
  800baa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800bb0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bb3:	39 c2                	cmp    %eax,%edx
  800bb5:	77 c8                	ja     800b7f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bba:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bbd:	74 14                	je     800bd3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bbf:	83 ec 04             	sub    $0x4,%esp
  800bc2:	68 64 3c 80 00       	push   $0x803c64
  800bc7:	6a 44                	push   $0x44
  800bc9:	68 04 3c 80 00       	push   $0x803c04
  800bce:	e8 15 fe ff ff       	call   8009e8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bd3:	90                   	nop
  800bd4:	c9                   	leave  
  800bd5:	c3                   	ret    

00800bd6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bd6:	55                   	push   %ebp
  800bd7:	89 e5                	mov    %esp,%ebp
  800bd9:	53                   	push   %ebx
  800bda:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be0:	8b 00                	mov    (%eax),%eax
  800be2:	8d 48 01             	lea    0x1(%eax),%ecx
  800be5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be8:	89 0a                	mov    %ecx,(%edx)
  800bea:	8b 55 08             	mov    0x8(%ebp),%edx
  800bed:	88 d1                	mov    %dl,%cl
  800bef:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf9:	8b 00                	mov    (%eax),%eax
  800bfb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c00:	75 30                	jne    800c32 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c02:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c08:	a0 40 50 80 00       	mov    0x805040,%al
  800c0d:	0f b6 c0             	movzbl %al,%eax
  800c10:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c13:	8b 09                	mov    (%ecx),%ecx
  800c15:	89 cb                	mov    %ecx,%ebx
  800c17:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c1a:	83 c1 08             	add    $0x8,%ecx
  800c1d:	52                   	push   %edx
  800c1e:	50                   	push   %eax
  800c1f:	53                   	push   %ebx
  800c20:	51                   	push   %ecx
  800c21:	e8 19 18 00 00       	call   80243f <sys_cputs>
  800c26:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c35:	8b 40 04             	mov    0x4(%eax),%eax
  800c38:	8d 50 01             	lea    0x1(%eax),%edx
  800c3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c41:	90                   	nop
  800c42:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c45:	c9                   	leave  
  800c46:	c3                   	ret    

00800c47 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c50:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c57:	00 00 00 
	b.cnt = 0;
  800c5a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c61:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c64:	ff 75 0c             	pushl  0xc(%ebp)
  800c67:	ff 75 08             	pushl  0x8(%ebp)
  800c6a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c70:	50                   	push   %eax
  800c71:	68 d6 0b 80 00       	push   $0x800bd6
  800c76:	e8 5a 02 00 00       	call   800ed5 <vprintfmt>
  800c7b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c7e:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c84:	a0 40 50 80 00       	mov    0x805040,%al
  800c89:	0f b6 c0             	movzbl %al,%eax
  800c8c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c92:	52                   	push   %edx
  800c93:	50                   	push   %eax
  800c94:	51                   	push   %ecx
  800c95:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c9b:	83 c0 08             	add    $0x8,%eax
  800c9e:	50                   	push   %eax
  800c9f:	e8 9b 17 00 00       	call   80243f <sys_cputs>
  800ca4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ca7:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800cae:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cb4:	c9                   	leave  
  800cb5:	c3                   	ret    

00800cb6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cb6:	55                   	push   %ebp
  800cb7:	89 e5                	mov    %esp,%ebp
  800cb9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbc:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800cc3:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	83 ec 08             	sub    $0x8,%esp
  800ccf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd2:	50                   	push   %eax
  800cd3:	e8 6f ff ff ff       	call   800c47 <vcprintf>
  800cd8:	83 c4 10             	add    $0x10,%esp
  800cdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cde:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ce1:	c9                   	leave  
  800ce2:	c3                   	ret    

00800ce3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ce3:	55                   	push   %ebp
  800ce4:	89 e5                	mov    %esp,%ebp
  800ce6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ce9:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	c1 e0 08             	shl    $0x8,%eax
  800cf6:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800cfb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfe:	83 c0 04             	add    $0x4,%eax
  800d01:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d07:	83 ec 08             	sub    $0x8,%esp
  800d0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0d:	50                   	push   %eax
  800d0e:	e8 34 ff ff ff       	call   800c47 <vcprintf>
  800d13:	83 c4 10             	add    $0x10,%esp
  800d16:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d19:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800d20:	07 00 00 

	return cnt;
  800d23:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d26:	c9                   	leave  
  800d27:	c3                   	ret    

00800d28 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d28:	55                   	push   %ebp
  800d29:	89 e5                	mov    %esp,%ebp
  800d2b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d2e:	e8 50 17 00 00       	call   802483 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d33:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d36:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d39:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3c:	83 ec 08             	sub    $0x8,%esp
  800d3f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d42:	50                   	push   %eax
  800d43:	e8 ff fe ff ff       	call   800c47 <vcprintf>
  800d48:	83 c4 10             	add    $0x10,%esp
  800d4b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d4e:	e8 4a 17 00 00       	call   80249d <sys_unlock_cons>
	return cnt;
  800d53:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d56:	c9                   	leave  
  800d57:	c3                   	ret    

00800d58 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d58:	55                   	push   %ebp
  800d59:	89 e5                	mov    %esp,%ebp
  800d5b:	53                   	push   %ebx
  800d5c:	83 ec 14             	sub    $0x14,%esp
  800d5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d65:	8b 45 14             	mov    0x14(%ebp),%eax
  800d68:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d6b:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6e:	ba 00 00 00 00       	mov    $0x0,%edx
  800d73:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d76:	77 55                	ja     800dcd <printnum+0x75>
  800d78:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d7b:	72 05                	jb     800d82 <printnum+0x2a>
  800d7d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d80:	77 4b                	ja     800dcd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d82:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d85:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d88:	8b 45 18             	mov    0x18(%ebp),%eax
  800d8b:	ba 00 00 00 00       	mov    $0x0,%edx
  800d90:	52                   	push   %edx
  800d91:	50                   	push   %eax
  800d92:	ff 75 f4             	pushl  -0xc(%ebp)
  800d95:	ff 75 f0             	pushl  -0x10(%ebp)
  800d98:	e8 43 27 00 00       	call   8034e0 <__udivdi3>
  800d9d:	83 c4 10             	add    $0x10,%esp
  800da0:	83 ec 04             	sub    $0x4,%esp
  800da3:	ff 75 20             	pushl  0x20(%ebp)
  800da6:	53                   	push   %ebx
  800da7:	ff 75 18             	pushl  0x18(%ebp)
  800daa:	52                   	push   %edx
  800dab:	50                   	push   %eax
  800dac:	ff 75 0c             	pushl  0xc(%ebp)
  800daf:	ff 75 08             	pushl  0x8(%ebp)
  800db2:	e8 a1 ff ff ff       	call   800d58 <printnum>
  800db7:	83 c4 20             	add    $0x20,%esp
  800dba:	eb 1a                	jmp    800dd6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dbc:	83 ec 08             	sub    $0x8,%esp
  800dbf:	ff 75 0c             	pushl  0xc(%ebp)
  800dc2:	ff 75 20             	pushl  0x20(%ebp)
  800dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc8:	ff d0                	call   *%eax
  800dca:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dcd:	ff 4d 1c             	decl   0x1c(%ebp)
  800dd0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dd4:	7f e6                	jg     800dbc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dd6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dd9:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800de4:	53                   	push   %ebx
  800de5:	51                   	push   %ecx
  800de6:	52                   	push   %edx
  800de7:	50                   	push   %eax
  800de8:	e8 03 28 00 00       	call   8035f0 <__umoddi3>
  800ded:	83 c4 10             	add    $0x10,%esp
  800df0:	05 d4 3e 80 00       	add    $0x803ed4,%eax
  800df5:	8a 00                	mov    (%eax),%al
  800df7:	0f be c0             	movsbl %al,%eax
  800dfa:	83 ec 08             	sub    $0x8,%esp
  800dfd:	ff 75 0c             	pushl  0xc(%ebp)
  800e00:	50                   	push   %eax
  800e01:	8b 45 08             	mov    0x8(%ebp),%eax
  800e04:	ff d0                	call   *%eax
  800e06:	83 c4 10             	add    $0x10,%esp
}
  800e09:	90                   	nop
  800e0a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e0d:	c9                   	leave  
  800e0e:	c3                   	ret    

00800e0f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e0f:	55                   	push   %ebp
  800e10:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e12:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e16:	7e 1c                	jle    800e34 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	8b 00                	mov    (%eax),%eax
  800e1d:	8d 50 08             	lea    0x8(%eax),%edx
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	89 10                	mov    %edx,(%eax)
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	8b 00                	mov    (%eax),%eax
  800e2a:	83 e8 08             	sub    $0x8,%eax
  800e2d:	8b 50 04             	mov    0x4(%eax),%edx
  800e30:	8b 00                	mov    (%eax),%eax
  800e32:	eb 40                	jmp    800e74 <getuint+0x65>
	else if (lflag)
  800e34:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e38:	74 1e                	je     800e58 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3d:	8b 00                	mov    (%eax),%eax
  800e3f:	8d 50 04             	lea    0x4(%eax),%edx
  800e42:	8b 45 08             	mov    0x8(%ebp),%eax
  800e45:	89 10                	mov    %edx,(%eax)
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8b 00                	mov    (%eax),%eax
  800e4c:	83 e8 04             	sub    $0x4,%eax
  800e4f:	8b 00                	mov    (%eax),%eax
  800e51:	ba 00 00 00 00       	mov    $0x0,%edx
  800e56:	eb 1c                	jmp    800e74 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	8b 00                	mov    (%eax),%eax
  800e5d:	8d 50 04             	lea    0x4(%eax),%edx
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	89 10                	mov    %edx,(%eax)
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	83 e8 04             	sub    $0x4,%eax
  800e6d:	8b 00                	mov    (%eax),%eax
  800e6f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e74:	5d                   	pop    %ebp
  800e75:	c3                   	ret    

00800e76 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e76:	55                   	push   %ebp
  800e77:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e79:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e7d:	7e 1c                	jle    800e9b <getint+0x25>
		return va_arg(*ap, long long);
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e82:	8b 00                	mov    (%eax),%eax
  800e84:	8d 50 08             	lea    0x8(%eax),%edx
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	89 10                	mov    %edx,(%eax)
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8b 00                	mov    (%eax),%eax
  800e91:	83 e8 08             	sub    $0x8,%eax
  800e94:	8b 50 04             	mov    0x4(%eax),%edx
  800e97:	8b 00                	mov    (%eax),%eax
  800e99:	eb 38                	jmp    800ed3 <getint+0x5d>
	else if (lflag)
  800e9b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e9f:	74 1a                	je     800ebb <getint+0x45>
		return va_arg(*ap, long);
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8b 00                	mov    (%eax),%eax
  800ea6:	8d 50 04             	lea    0x4(%eax),%edx
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	89 10                	mov    %edx,(%eax)
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	8b 00                	mov    (%eax),%eax
  800eb3:	83 e8 04             	sub    $0x4,%eax
  800eb6:	8b 00                	mov    (%eax),%eax
  800eb8:	99                   	cltd   
  800eb9:	eb 18                	jmp    800ed3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8b 00                	mov    (%eax),%eax
  800ec0:	8d 50 04             	lea    0x4(%eax),%edx
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	89 10                	mov    %edx,(%eax)
  800ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecb:	8b 00                	mov    (%eax),%eax
  800ecd:	83 e8 04             	sub    $0x4,%eax
  800ed0:	8b 00                	mov    (%eax),%eax
  800ed2:	99                   	cltd   
}
  800ed3:	5d                   	pop    %ebp
  800ed4:	c3                   	ret    

00800ed5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ed5:	55                   	push   %ebp
  800ed6:	89 e5                	mov    %esp,%ebp
  800ed8:	56                   	push   %esi
  800ed9:	53                   	push   %ebx
  800eda:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800edd:	eb 17                	jmp    800ef6 <vprintfmt+0x21>
			if (ch == '\0')
  800edf:	85 db                	test   %ebx,%ebx
  800ee1:	0f 84 c1 03 00 00    	je     8012a8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ee7:	83 ec 08             	sub    $0x8,%esp
  800eea:	ff 75 0c             	pushl  0xc(%ebp)
  800eed:	53                   	push   %ebx
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	ff d0                	call   *%eax
  800ef3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef9:	8d 50 01             	lea    0x1(%eax),%edx
  800efc:	89 55 10             	mov    %edx,0x10(%ebp)
  800eff:	8a 00                	mov    (%eax),%al
  800f01:	0f b6 d8             	movzbl %al,%ebx
  800f04:	83 fb 25             	cmp    $0x25,%ebx
  800f07:	75 d6                	jne    800edf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f09:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f0d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f14:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f1b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f22:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f29:	8b 45 10             	mov    0x10(%ebp),%eax
  800f2c:	8d 50 01             	lea    0x1(%eax),%edx
  800f2f:	89 55 10             	mov    %edx,0x10(%ebp)
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	0f b6 d8             	movzbl %al,%ebx
  800f37:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f3a:	83 f8 5b             	cmp    $0x5b,%eax
  800f3d:	0f 87 3d 03 00 00    	ja     801280 <vprintfmt+0x3ab>
  800f43:	8b 04 85 f8 3e 80 00 	mov    0x803ef8(,%eax,4),%eax
  800f4a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f4c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f50:	eb d7                	jmp    800f29 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f52:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f56:	eb d1                	jmp    800f29 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f58:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f5f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f62:	89 d0                	mov    %edx,%eax
  800f64:	c1 e0 02             	shl    $0x2,%eax
  800f67:	01 d0                	add    %edx,%eax
  800f69:	01 c0                	add    %eax,%eax
  800f6b:	01 d8                	add    %ebx,%eax
  800f6d:	83 e8 30             	sub    $0x30,%eax
  800f70:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f73:	8b 45 10             	mov    0x10(%ebp),%eax
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f7b:	83 fb 2f             	cmp    $0x2f,%ebx
  800f7e:	7e 3e                	jle    800fbe <vprintfmt+0xe9>
  800f80:	83 fb 39             	cmp    $0x39,%ebx
  800f83:	7f 39                	jg     800fbe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f85:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f88:	eb d5                	jmp    800f5f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f8a:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8d:	83 c0 04             	add    $0x4,%eax
  800f90:	89 45 14             	mov    %eax,0x14(%ebp)
  800f93:	8b 45 14             	mov    0x14(%ebp),%eax
  800f96:	83 e8 04             	sub    $0x4,%eax
  800f99:	8b 00                	mov    (%eax),%eax
  800f9b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f9e:	eb 1f                	jmp    800fbf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800fa0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa4:	79 83                	jns    800f29 <vprintfmt+0x54>
				width = 0;
  800fa6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fad:	e9 77 ff ff ff       	jmp    800f29 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fb2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fb9:	e9 6b ff ff ff       	jmp    800f29 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fbe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fbf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fc3:	0f 89 60 ff ff ff    	jns    800f29 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fc9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fcc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fcf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fd6:	e9 4e ff ff ff       	jmp    800f29 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fdb:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fde:	e9 46 ff ff ff       	jmp    800f29 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fe3:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe6:	83 c0 04             	add    $0x4,%eax
  800fe9:	89 45 14             	mov    %eax,0x14(%ebp)
  800fec:	8b 45 14             	mov    0x14(%ebp),%eax
  800fef:	83 e8 04             	sub    $0x4,%eax
  800ff2:	8b 00                	mov    (%eax),%eax
  800ff4:	83 ec 08             	sub    $0x8,%esp
  800ff7:	ff 75 0c             	pushl  0xc(%ebp)
  800ffa:	50                   	push   %eax
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	ff d0                	call   *%eax
  801000:	83 c4 10             	add    $0x10,%esp
			break;
  801003:	e9 9b 02 00 00       	jmp    8012a3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801008:	8b 45 14             	mov    0x14(%ebp),%eax
  80100b:	83 c0 04             	add    $0x4,%eax
  80100e:	89 45 14             	mov    %eax,0x14(%ebp)
  801011:	8b 45 14             	mov    0x14(%ebp),%eax
  801014:	83 e8 04             	sub    $0x4,%eax
  801017:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801019:	85 db                	test   %ebx,%ebx
  80101b:	79 02                	jns    80101f <vprintfmt+0x14a>
				err = -err;
  80101d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80101f:	83 fb 64             	cmp    $0x64,%ebx
  801022:	7f 0b                	jg     80102f <vprintfmt+0x15a>
  801024:	8b 34 9d 40 3d 80 00 	mov    0x803d40(,%ebx,4),%esi
  80102b:	85 f6                	test   %esi,%esi
  80102d:	75 19                	jne    801048 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102f:	53                   	push   %ebx
  801030:	68 e5 3e 80 00       	push   $0x803ee5
  801035:	ff 75 0c             	pushl  0xc(%ebp)
  801038:	ff 75 08             	pushl  0x8(%ebp)
  80103b:	e8 70 02 00 00       	call   8012b0 <printfmt>
  801040:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801043:	e9 5b 02 00 00       	jmp    8012a3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801048:	56                   	push   %esi
  801049:	68 ee 3e 80 00       	push   $0x803eee
  80104e:	ff 75 0c             	pushl  0xc(%ebp)
  801051:	ff 75 08             	pushl  0x8(%ebp)
  801054:	e8 57 02 00 00       	call   8012b0 <printfmt>
  801059:	83 c4 10             	add    $0x10,%esp
			break;
  80105c:	e9 42 02 00 00       	jmp    8012a3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801061:	8b 45 14             	mov    0x14(%ebp),%eax
  801064:	83 c0 04             	add    $0x4,%eax
  801067:	89 45 14             	mov    %eax,0x14(%ebp)
  80106a:	8b 45 14             	mov    0x14(%ebp),%eax
  80106d:	83 e8 04             	sub    $0x4,%eax
  801070:	8b 30                	mov    (%eax),%esi
  801072:	85 f6                	test   %esi,%esi
  801074:	75 05                	jne    80107b <vprintfmt+0x1a6>
				p = "(null)";
  801076:	be f1 3e 80 00       	mov    $0x803ef1,%esi
			if (width > 0 && padc != '-')
  80107b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107f:	7e 6d                	jle    8010ee <vprintfmt+0x219>
  801081:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801085:	74 67                	je     8010ee <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801087:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80108a:	83 ec 08             	sub    $0x8,%esp
  80108d:	50                   	push   %eax
  80108e:	56                   	push   %esi
  80108f:	e8 1e 03 00 00       	call   8013b2 <strnlen>
  801094:	83 c4 10             	add    $0x10,%esp
  801097:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80109a:	eb 16                	jmp    8010b2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80109c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010a0:	83 ec 08             	sub    $0x8,%esp
  8010a3:	ff 75 0c             	pushl  0xc(%ebp)
  8010a6:	50                   	push   %eax
  8010a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010aa:	ff d0                	call   *%eax
  8010ac:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010af:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b6:	7f e4                	jg     80109c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b8:	eb 34                	jmp    8010ee <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010ba:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010be:	74 1c                	je     8010dc <vprintfmt+0x207>
  8010c0:	83 fb 1f             	cmp    $0x1f,%ebx
  8010c3:	7e 05                	jle    8010ca <vprintfmt+0x1f5>
  8010c5:	83 fb 7e             	cmp    $0x7e,%ebx
  8010c8:	7e 12                	jle    8010dc <vprintfmt+0x207>
					putch('?', putdat);
  8010ca:	83 ec 08             	sub    $0x8,%esp
  8010cd:	ff 75 0c             	pushl  0xc(%ebp)
  8010d0:	6a 3f                	push   $0x3f
  8010d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d5:	ff d0                	call   *%eax
  8010d7:	83 c4 10             	add    $0x10,%esp
  8010da:	eb 0f                	jmp    8010eb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010dc:	83 ec 08             	sub    $0x8,%esp
  8010df:	ff 75 0c             	pushl  0xc(%ebp)
  8010e2:	53                   	push   %ebx
  8010e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e6:	ff d0                	call   *%eax
  8010e8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010eb:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ee:	89 f0                	mov    %esi,%eax
  8010f0:	8d 70 01             	lea    0x1(%eax),%esi
  8010f3:	8a 00                	mov    (%eax),%al
  8010f5:	0f be d8             	movsbl %al,%ebx
  8010f8:	85 db                	test   %ebx,%ebx
  8010fa:	74 24                	je     801120 <vprintfmt+0x24b>
  8010fc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801100:	78 b8                	js     8010ba <vprintfmt+0x1e5>
  801102:	ff 4d e0             	decl   -0x20(%ebp)
  801105:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801109:	79 af                	jns    8010ba <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110b:	eb 13                	jmp    801120 <vprintfmt+0x24b>
				putch(' ', putdat);
  80110d:	83 ec 08             	sub    $0x8,%esp
  801110:	ff 75 0c             	pushl  0xc(%ebp)
  801113:	6a 20                	push   $0x20
  801115:	8b 45 08             	mov    0x8(%ebp),%eax
  801118:	ff d0                	call   *%eax
  80111a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80111d:	ff 4d e4             	decl   -0x1c(%ebp)
  801120:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801124:	7f e7                	jg     80110d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801126:	e9 78 01 00 00       	jmp    8012a3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80112b:	83 ec 08             	sub    $0x8,%esp
  80112e:	ff 75 e8             	pushl  -0x18(%ebp)
  801131:	8d 45 14             	lea    0x14(%ebp),%eax
  801134:	50                   	push   %eax
  801135:	e8 3c fd ff ff       	call   800e76 <getint>
  80113a:	83 c4 10             	add    $0x10,%esp
  80113d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801140:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801146:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801149:	85 d2                	test   %edx,%edx
  80114b:	79 23                	jns    801170 <vprintfmt+0x29b>
				putch('-', putdat);
  80114d:	83 ec 08             	sub    $0x8,%esp
  801150:	ff 75 0c             	pushl  0xc(%ebp)
  801153:	6a 2d                	push   $0x2d
  801155:	8b 45 08             	mov    0x8(%ebp),%eax
  801158:	ff d0                	call   *%eax
  80115a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80115d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801160:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801163:	f7 d8                	neg    %eax
  801165:	83 d2 00             	adc    $0x0,%edx
  801168:	f7 da                	neg    %edx
  80116a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80116d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801170:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801177:	e9 bc 00 00 00       	jmp    801238 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80117c:	83 ec 08             	sub    $0x8,%esp
  80117f:	ff 75 e8             	pushl  -0x18(%ebp)
  801182:	8d 45 14             	lea    0x14(%ebp),%eax
  801185:	50                   	push   %eax
  801186:	e8 84 fc ff ff       	call   800e0f <getuint>
  80118b:	83 c4 10             	add    $0x10,%esp
  80118e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801191:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801194:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80119b:	e9 98 00 00 00       	jmp    801238 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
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
			putch('X', putdat);
  8011c0:	83 ec 08             	sub    $0x8,%esp
  8011c3:	ff 75 0c             	pushl  0xc(%ebp)
  8011c6:	6a 58                	push   $0x58
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	ff d0                	call   *%eax
  8011cd:	83 c4 10             	add    $0x10,%esp
			break;
  8011d0:	e9 ce 00 00 00       	jmp    8012a3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011d5:	83 ec 08             	sub    $0x8,%esp
  8011d8:	ff 75 0c             	pushl  0xc(%ebp)
  8011db:	6a 30                	push   $0x30
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	ff d0                	call   *%eax
  8011e2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011e5:	83 ec 08             	sub    $0x8,%esp
  8011e8:	ff 75 0c             	pushl  0xc(%ebp)
  8011eb:	6a 78                	push   $0x78
  8011ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f0:	ff d0                	call   *%eax
  8011f2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f8:	83 c0 04             	add    $0x4,%eax
  8011fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8011fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801201:	83 e8 04             	sub    $0x4,%eax
  801204:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801206:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801209:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801210:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801217:	eb 1f                	jmp    801238 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801219:	83 ec 08             	sub    $0x8,%esp
  80121c:	ff 75 e8             	pushl  -0x18(%ebp)
  80121f:	8d 45 14             	lea    0x14(%ebp),%eax
  801222:	50                   	push   %eax
  801223:	e8 e7 fb ff ff       	call   800e0f <getuint>
  801228:	83 c4 10             	add    $0x10,%esp
  80122b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801231:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801238:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80123c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80123f:	83 ec 04             	sub    $0x4,%esp
  801242:	52                   	push   %edx
  801243:	ff 75 e4             	pushl  -0x1c(%ebp)
  801246:	50                   	push   %eax
  801247:	ff 75 f4             	pushl  -0xc(%ebp)
  80124a:	ff 75 f0             	pushl  -0x10(%ebp)
  80124d:	ff 75 0c             	pushl  0xc(%ebp)
  801250:	ff 75 08             	pushl  0x8(%ebp)
  801253:	e8 00 fb ff ff       	call   800d58 <printnum>
  801258:	83 c4 20             	add    $0x20,%esp
			break;
  80125b:	eb 46                	jmp    8012a3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80125d:	83 ec 08             	sub    $0x8,%esp
  801260:	ff 75 0c             	pushl  0xc(%ebp)
  801263:	53                   	push   %ebx
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	ff d0                	call   *%eax
  801269:	83 c4 10             	add    $0x10,%esp
			break;
  80126c:	eb 35                	jmp    8012a3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80126e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801275:	eb 2c                	jmp    8012a3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801277:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80127e:	eb 23                	jmp    8012a3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801280:	83 ec 08             	sub    $0x8,%esp
  801283:	ff 75 0c             	pushl  0xc(%ebp)
  801286:	6a 25                	push   $0x25
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	ff d0                	call   *%eax
  80128d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801290:	ff 4d 10             	decl   0x10(%ebp)
  801293:	eb 03                	jmp    801298 <vprintfmt+0x3c3>
  801295:	ff 4d 10             	decl   0x10(%ebp)
  801298:	8b 45 10             	mov    0x10(%ebp),%eax
  80129b:	48                   	dec    %eax
  80129c:	8a 00                	mov    (%eax),%al
  80129e:	3c 25                	cmp    $0x25,%al
  8012a0:	75 f3                	jne    801295 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012a2:	90                   	nop
		}
	}
  8012a3:	e9 35 fc ff ff       	jmp    800edd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012a8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012a9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012ac:	5b                   	pop    %ebx
  8012ad:	5e                   	pop    %esi
  8012ae:	5d                   	pop    %ebp
  8012af:	c3                   	ret    

008012b0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012b0:	55                   	push   %ebp
  8012b1:	89 e5                	mov    %esp,%ebp
  8012b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012b6:	8d 45 10             	lea    0x10(%ebp),%eax
  8012b9:	83 c0 04             	add    $0x4,%eax
  8012bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c5:	50                   	push   %eax
  8012c6:	ff 75 0c             	pushl  0xc(%ebp)
  8012c9:	ff 75 08             	pushl  0x8(%ebp)
  8012cc:	e8 04 fc ff ff       	call   800ed5 <vprintfmt>
  8012d1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012d4:	90                   	nop
  8012d5:	c9                   	leave  
  8012d6:	c3                   	ret    

008012d7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012d7:	55                   	push   %ebp
  8012d8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dd:	8b 40 08             	mov    0x8(%eax),%eax
  8012e0:	8d 50 01             	lea    0x1(%eax),%edx
  8012e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ec:	8b 10                	mov    (%eax),%edx
  8012ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f1:	8b 40 04             	mov    0x4(%eax),%eax
  8012f4:	39 c2                	cmp    %eax,%edx
  8012f6:	73 12                	jae    80130a <sprintputch+0x33>
		*b->buf++ = ch;
  8012f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fb:	8b 00                	mov    (%eax),%eax
  8012fd:	8d 48 01             	lea    0x1(%eax),%ecx
  801300:	8b 55 0c             	mov    0xc(%ebp),%edx
  801303:	89 0a                	mov    %ecx,(%edx)
  801305:	8b 55 08             	mov    0x8(%ebp),%edx
  801308:	88 10                	mov    %dl,(%eax)
}
  80130a:	90                   	nop
  80130b:	5d                   	pop    %ebp
  80130c:	c3                   	ret    

0080130d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80130d:	55                   	push   %ebp
  80130e:	89 e5                	mov    %esp,%ebp
  801310:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801319:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80131f:	8b 45 08             	mov    0x8(%ebp),%eax
  801322:	01 d0                	add    %edx,%eax
  801324:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801327:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80132e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801332:	74 06                	je     80133a <vsnprintf+0x2d>
  801334:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801338:	7f 07                	jg     801341 <vsnprintf+0x34>
		return -E_INVAL;
  80133a:	b8 03 00 00 00       	mov    $0x3,%eax
  80133f:	eb 20                	jmp    801361 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801341:	ff 75 14             	pushl  0x14(%ebp)
  801344:	ff 75 10             	pushl  0x10(%ebp)
  801347:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80134a:	50                   	push   %eax
  80134b:	68 d7 12 80 00       	push   $0x8012d7
  801350:	e8 80 fb ff ff       	call   800ed5 <vprintfmt>
  801355:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801358:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80135b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80135e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801361:	c9                   	leave  
  801362:	c3                   	ret    

00801363 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801363:	55                   	push   %ebp
  801364:	89 e5                	mov    %esp,%ebp
  801366:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801369:	8d 45 10             	lea    0x10(%ebp),%eax
  80136c:	83 c0 04             	add    $0x4,%eax
  80136f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801372:	8b 45 10             	mov    0x10(%ebp),%eax
  801375:	ff 75 f4             	pushl  -0xc(%ebp)
  801378:	50                   	push   %eax
  801379:	ff 75 0c             	pushl  0xc(%ebp)
  80137c:	ff 75 08             	pushl  0x8(%ebp)
  80137f:	e8 89 ff ff ff       	call   80130d <vsnprintf>
  801384:	83 c4 10             	add    $0x10,%esp
  801387:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80138a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80138d:	c9                   	leave  
  80138e:	c3                   	ret    

0080138f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80138f:	55                   	push   %ebp
  801390:	89 e5                	mov    %esp,%ebp
  801392:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801395:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80139c:	eb 06                	jmp    8013a4 <strlen+0x15>
		n++;
  80139e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013a1:	ff 45 08             	incl   0x8(%ebp)
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	84 c0                	test   %al,%al
  8013ab:	75 f1                	jne    80139e <strlen+0xf>
		n++;
	return n;
  8013ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
  8013b5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013bf:	eb 09                	jmp    8013ca <strnlen+0x18>
		n++;
  8013c1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013c4:	ff 45 08             	incl   0x8(%ebp)
  8013c7:	ff 4d 0c             	decl   0xc(%ebp)
  8013ca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ce:	74 09                	je     8013d9 <strnlen+0x27>
  8013d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d3:	8a 00                	mov    (%eax),%al
  8013d5:	84 c0                	test   %al,%al
  8013d7:	75 e8                	jne    8013c1 <strnlen+0xf>
		n++;
	return n;
  8013d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013dc:	c9                   	leave  
  8013dd:	c3                   	ret    

008013de <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013de:	55                   	push   %ebp
  8013df:	89 e5                	mov    %esp,%ebp
  8013e1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013ea:	90                   	nop
  8013eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ee:	8d 50 01             	lea    0x1(%eax),%edx
  8013f1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013fa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013fd:	8a 12                	mov    (%edx),%dl
  8013ff:	88 10                	mov    %dl,(%eax)
  801401:	8a 00                	mov    (%eax),%al
  801403:	84 c0                	test   %al,%al
  801405:	75 e4                	jne    8013eb <strcpy+0xd>
		/* do nothing */;
	return ret;
  801407:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80140a:	c9                   	leave  
  80140b:	c3                   	ret    

0080140c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80140c:	55                   	push   %ebp
  80140d:	89 e5                	mov    %esp,%ebp
  80140f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801412:	8b 45 08             	mov    0x8(%ebp),%eax
  801415:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801418:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141f:	eb 1f                	jmp    801440 <strncpy+0x34>
		*dst++ = *src;
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
  801424:	8d 50 01             	lea    0x1(%eax),%edx
  801427:	89 55 08             	mov    %edx,0x8(%ebp)
  80142a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80142d:	8a 12                	mov    (%edx),%dl
  80142f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801431:	8b 45 0c             	mov    0xc(%ebp),%eax
  801434:	8a 00                	mov    (%eax),%al
  801436:	84 c0                	test   %al,%al
  801438:	74 03                	je     80143d <strncpy+0x31>
			src++;
  80143a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80143d:	ff 45 fc             	incl   -0x4(%ebp)
  801440:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801443:	3b 45 10             	cmp    0x10(%ebp),%eax
  801446:	72 d9                	jb     801421 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801448:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80144b:	c9                   	leave  
  80144c:	c3                   	ret    

0080144d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80144d:	55                   	push   %ebp
  80144e:	89 e5                	mov    %esp,%ebp
  801450:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801453:	8b 45 08             	mov    0x8(%ebp),%eax
  801456:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801459:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145d:	74 30                	je     80148f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80145f:	eb 16                	jmp    801477 <strlcpy+0x2a>
			*dst++ = *src++;
  801461:	8b 45 08             	mov    0x8(%ebp),%eax
  801464:	8d 50 01             	lea    0x1(%eax),%edx
  801467:	89 55 08             	mov    %edx,0x8(%ebp)
  80146a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801470:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801473:	8a 12                	mov    (%edx),%dl
  801475:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801477:	ff 4d 10             	decl   0x10(%ebp)
  80147a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80147e:	74 09                	je     801489 <strlcpy+0x3c>
  801480:	8b 45 0c             	mov    0xc(%ebp),%eax
  801483:	8a 00                	mov    (%eax),%al
  801485:	84 c0                	test   %al,%al
  801487:	75 d8                	jne    801461 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80148f:	8b 55 08             	mov    0x8(%ebp),%edx
  801492:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801495:	29 c2                	sub    %eax,%edx
  801497:	89 d0                	mov    %edx,%eax
}
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80149e:	eb 06                	jmp    8014a6 <strcmp+0xb>
		p++, q++;
  8014a0:	ff 45 08             	incl   0x8(%ebp)
  8014a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a9:	8a 00                	mov    (%eax),%al
  8014ab:	84 c0                	test   %al,%al
  8014ad:	74 0e                	je     8014bd <strcmp+0x22>
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	8a 10                	mov    (%eax),%dl
  8014b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	38 c2                	cmp    %al,%dl
  8014bb:	74 e3                	je     8014a0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c0:	8a 00                	mov    (%eax),%al
  8014c2:	0f b6 d0             	movzbl %al,%edx
  8014c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c8:	8a 00                	mov    (%eax),%al
  8014ca:	0f b6 c0             	movzbl %al,%eax
  8014cd:	29 c2                	sub    %eax,%edx
  8014cf:	89 d0                	mov    %edx,%eax
}
  8014d1:	5d                   	pop    %ebp
  8014d2:	c3                   	ret    

008014d3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014d3:	55                   	push   %ebp
  8014d4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014d6:	eb 09                	jmp    8014e1 <strncmp+0xe>
		n--, p++, q++;
  8014d8:	ff 4d 10             	decl   0x10(%ebp)
  8014db:	ff 45 08             	incl   0x8(%ebp)
  8014de:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e5:	74 17                	je     8014fe <strncmp+0x2b>
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	84 c0                	test   %al,%al
  8014ee:	74 0e                	je     8014fe <strncmp+0x2b>
  8014f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f3:	8a 10                	mov    (%eax),%dl
  8014f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	38 c2                	cmp    %al,%dl
  8014fc:	74 da                	je     8014d8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801502:	75 07                	jne    80150b <strncmp+0x38>
		return 0;
  801504:	b8 00 00 00 00       	mov    $0x0,%eax
  801509:	eb 14                	jmp    80151f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80150b:	8b 45 08             	mov    0x8(%ebp),%eax
  80150e:	8a 00                	mov    (%eax),%al
  801510:	0f b6 d0             	movzbl %al,%edx
  801513:	8b 45 0c             	mov    0xc(%ebp),%eax
  801516:	8a 00                	mov    (%eax),%al
  801518:	0f b6 c0             	movzbl %al,%eax
  80151b:	29 c2                	sub    %eax,%edx
  80151d:	89 d0                	mov    %edx,%eax
}
  80151f:	5d                   	pop    %ebp
  801520:	c3                   	ret    

00801521 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801521:	55                   	push   %ebp
  801522:	89 e5                	mov    %esp,%ebp
  801524:	83 ec 04             	sub    $0x4,%esp
  801527:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152d:	eb 12                	jmp    801541 <strchr+0x20>
		if (*s == c)
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	8a 00                	mov    (%eax),%al
  801534:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801537:	75 05                	jne    80153e <strchr+0x1d>
			return (char *) s;
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	eb 11                	jmp    80154f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80153e:	ff 45 08             	incl   0x8(%ebp)
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	8a 00                	mov    (%eax),%al
  801546:	84 c0                	test   %al,%al
  801548:	75 e5                	jne    80152f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80154a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80154f:	c9                   	leave  
  801550:	c3                   	ret    

00801551 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801551:	55                   	push   %ebp
  801552:	89 e5                	mov    %esp,%ebp
  801554:	83 ec 04             	sub    $0x4,%esp
  801557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80155d:	eb 0d                	jmp    80156c <strfind+0x1b>
		if (*s == c)
  80155f:	8b 45 08             	mov    0x8(%ebp),%eax
  801562:	8a 00                	mov    (%eax),%al
  801564:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801567:	74 0e                	je     801577 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801569:	ff 45 08             	incl   0x8(%ebp)
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	84 c0                	test   %al,%al
  801573:	75 ea                	jne    80155f <strfind+0xe>
  801575:	eb 01                	jmp    801578 <strfind+0x27>
		if (*s == c)
			break;
  801577:	90                   	nop
	return (char *) s;
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80157b:	c9                   	leave  
  80157c:	c3                   	ret    

0080157d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80157d:	55                   	push   %ebp
  80157e:	89 e5                	mov    %esp,%ebp
  801580:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801589:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80158d:	76 63                	jbe    8015f2 <memset+0x75>
		uint64 data_block = c;
  80158f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801592:	99                   	cltd   
  801593:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801596:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801599:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015a3:	c1 e0 08             	shl    $0x8,%eax
  8015a6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015b6:	c1 e0 10             	shl    $0x10,%eax
  8015b9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015bc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c5:	89 c2                	mov    %eax,%edx
  8015c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8015cc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015cf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015d2:	eb 18                	jmp    8015ec <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015d4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015d7:	8d 41 08             	lea    0x8(%ecx),%eax
  8015da:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e3:	89 01                	mov    %eax,(%ecx)
  8015e5:	89 51 04             	mov    %edx,0x4(%ecx)
  8015e8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015ec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015f0:	77 e2                	ja     8015d4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f6:	74 23                	je     80161b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015fe:	eb 0e                	jmp    80160e <memset+0x91>
			*p8++ = (uint8)c;
  801600:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801603:	8d 50 01             	lea    0x1(%eax),%edx
  801606:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801609:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80160e:	8b 45 10             	mov    0x10(%ebp),%eax
  801611:	8d 50 ff             	lea    -0x1(%eax),%edx
  801614:	89 55 10             	mov    %edx,0x10(%ebp)
  801617:	85 c0                	test   %eax,%eax
  801619:	75 e5                	jne    801600 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161e:	c9                   	leave  
  80161f:	c3                   	ret    

00801620 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801620:	55                   	push   %ebp
  801621:	89 e5                	mov    %esp,%ebp
  801623:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801626:	8b 45 0c             	mov    0xc(%ebp),%eax
  801629:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801632:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801636:	76 24                	jbe    80165c <memcpy+0x3c>
		while(n >= 8){
  801638:	eb 1c                	jmp    801656 <memcpy+0x36>
			*d64 = *s64;
  80163a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80163d:	8b 50 04             	mov    0x4(%eax),%edx
  801640:	8b 00                	mov    (%eax),%eax
  801642:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801645:	89 01                	mov    %eax,(%ecx)
  801647:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80164a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80164e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801652:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801656:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80165a:	77 de                	ja     80163a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80165c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801660:	74 31                	je     801693 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801662:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801665:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801668:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80166b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80166e:	eb 16                	jmp    801686 <memcpy+0x66>
			*d8++ = *s8++;
  801670:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801673:	8d 50 01             	lea    0x1(%eax),%edx
  801676:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801679:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80167c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801682:	8a 12                	mov    (%edx),%dl
  801684:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801686:	8b 45 10             	mov    0x10(%ebp),%eax
  801689:	8d 50 ff             	lea    -0x1(%eax),%edx
  80168c:	89 55 10             	mov    %edx,0x10(%ebp)
  80168f:	85 c0                	test   %eax,%eax
  801691:	75 dd                	jne    801670 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
  80169b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80169e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ad:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016b0:	73 50                	jae    801702 <memmove+0x6a>
  8016b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b8:	01 d0                	add    %edx,%eax
  8016ba:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016bd:	76 43                	jbe    801702 <memmove+0x6a>
		s += n;
  8016bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016cb:	eb 10                	jmp    8016dd <memmove+0x45>
			*--d = *--s;
  8016cd:	ff 4d f8             	decl   -0x8(%ebp)
  8016d0:	ff 4d fc             	decl   -0x4(%ebp)
  8016d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d6:	8a 10                	mov    (%eax),%dl
  8016d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016db:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e6:	85 c0                	test   %eax,%eax
  8016e8:	75 e3                	jne    8016cd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016ea:	eb 23                	jmp    80170f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ef:	8d 50 01             	lea    0x1(%eax),%edx
  8016f2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016fb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016fe:	8a 12                	mov    (%edx),%dl
  801700:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801702:	8b 45 10             	mov    0x10(%ebp),%eax
  801705:	8d 50 ff             	lea    -0x1(%eax),%edx
  801708:	89 55 10             	mov    %edx,0x10(%ebp)
  80170b:	85 c0                	test   %eax,%eax
  80170d:	75 dd                	jne    8016ec <memmove+0x54>
			*d++ = *s++;

	return dst;
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801712:	c9                   	leave  
  801713:	c3                   	ret    

00801714 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801714:	55                   	push   %ebp
  801715:	89 e5                	mov    %esp,%ebp
  801717:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80171a:	8b 45 08             	mov    0x8(%ebp),%eax
  80171d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801720:	8b 45 0c             	mov    0xc(%ebp),%eax
  801723:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801726:	eb 2a                	jmp    801752 <memcmp+0x3e>
		if (*s1 != *s2)
  801728:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172b:	8a 10                	mov    (%eax),%dl
  80172d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	38 c2                	cmp    %al,%dl
  801734:	74 16                	je     80174c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801736:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801739:	8a 00                	mov    (%eax),%al
  80173b:	0f b6 d0             	movzbl %al,%edx
  80173e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801741:	8a 00                	mov    (%eax),%al
  801743:	0f b6 c0             	movzbl %al,%eax
  801746:	29 c2                	sub    %eax,%edx
  801748:	89 d0                	mov    %edx,%eax
  80174a:	eb 18                	jmp    801764 <memcmp+0x50>
		s1++, s2++;
  80174c:	ff 45 fc             	incl   -0x4(%ebp)
  80174f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801752:	8b 45 10             	mov    0x10(%ebp),%eax
  801755:	8d 50 ff             	lea    -0x1(%eax),%edx
  801758:	89 55 10             	mov    %edx,0x10(%ebp)
  80175b:	85 c0                	test   %eax,%eax
  80175d:	75 c9                	jne    801728 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80175f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801764:	c9                   	leave  
  801765:	c3                   	ret    

00801766 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
  801769:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80176c:	8b 55 08             	mov    0x8(%ebp),%edx
  80176f:	8b 45 10             	mov    0x10(%ebp),%eax
  801772:	01 d0                	add    %edx,%eax
  801774:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801777:	eb 15                	jmp    80178e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801779:	8b 45 08             	mov    0x8(%ebp),%eax
  80177c:	8a 00                	mov    (%eax),%al
  80177e:	0f b6 d0             	movzbl %al,%edx
  801781:	8b 45 0c             	mov    0xc(%ebp),%eax
  801784:	0f b6 c0             	movzbl %al,%eax
  801787:	39 c2                	cmp    %eax,%edx
  801789:	74 0d                	je     801798 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80178b:	ff 45 08             	incl   0x8(%ebp)
  80178e:	8b 45 08             	mov    0x8(%ebp),%eax
  801791:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801794:	72 e3                	jb     801779 <memfind+0x13>
  801796:	eb 01                	jmp    801799 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801798:	90                   	nop
	return (void *) s;
  801799:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
  8017a1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017ab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b2:	eb 03                	jmp    8017b7 <strtol+0x19>
		s++;
  8017b4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ba:	8a 00                	mov    (%eax),%al
  8017bc:	3c 20                	cmp    $0x20,%al
  8017be:	74 f4                	je     8017b4 <strtol+0x16>
  8017c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c3:	8a 00                	mov    (%eax),%al
  8017c5:	3c 09                	cmp    $0x9,%al
  8017c7:	74 eb                	je     8017b4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	8a 00                	mov    (%eax),%al
  8017ce:	3c 2b                	cmp    $0x2b,%al
  8017d0:	75 05                	jne    8017d7 <strtol+0x39>
		s++;
  8017d2:	ff 45 08             	incl   0x8(%ebp)
  8017d5:	eb 13                	jmp    8017ea <strtol+0x4c>
	else if (*s == '-')
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	8a 00                	mov    (%eax),%al
  8017dc:	3c 2d                	cmp    $0x2d,%al
  8017de:	75 0a                	jne    8017ea <strtol+0x4c>
		s++, neg = 1;
  8017e0:	ff 45 08             	incl   0x8(%ebp)
  8017e3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ee:	74 06                	je     8017f6 <strtol+0x58>
  8017f0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017f4:	75 20                	jne    801816 <strtol+0x78>
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	8a 00                	mov    (%eax),%al
  8017fb:	3c 30                	cmp    $0x30,%al
  8017fd:	75 17                	jne    801816 <strtol+0x78>
  8017ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801802:	40                   	inc    %eax
  801803:	8a 00                	mov    (%eax),%al
  801805:	3c 78                	cmp    $0x78,%al
  801807:	75 0d                	jne    801816 <strtol+0x78>
		s += 2, base = 16;
  801809:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80180d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801814:	eb 28                	jmp    80183e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801816:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80181a:	75 15                	jne    801831 <strtol+0x93>
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	8a 00                	mov    (%eax),%al
  801821:	3c 30                	cmp    $0x30,%al
  801823:	75 0c                	jne    801831 <strtol+0x93>
		s++, base = 8;
  801825:	ff 45 08             	incl   0x8(%ebp)
  801828:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80182f:	eb 0d                	jmp    80183e <strtol+0xa0>
	else if (base == 0)
  801831:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801835:	75 07                	jne    80183e <strtol+0xa0>
		base = 10;
  801837:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8a 00                	mov    (%eax),%al
  801843:	3c 2f                	cmp    $0x2f,%al
  801845:	7e 19                	jle    801860 <strtol+0xc2>
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
  80184a:	8a 00                	mov    (%eax),%al
  80184c:	3c 39                	cmp    $0x39,%al
  80184e:	7f 10                	jg     801860 <strtol+0xc2>
			dig = *s - '0';
  801850:	8b 45 08             	mov    0x8(%ebp),%eax
  801853:	8a 00                	mov    (%eax),%al
  801855:	0f be c0             	movsbl %al,%eax
  801858:	83 e8 30             	sub    $0x30,%eax
  80185b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185e:	eb 42                	jmp    8018a2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	8a 00                	mov    (%eax),%al
  801865:	3c 60                	cmp    $0x60,%al
  801867:	7e 19                	jle    801882 <strtol+0xe4>
  801869:	8b 45 08             	mov    0x8(%ebp),%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	3c 7a                	cmp    $0x7a,%al
  801870:	7f 10                	jg     801882 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801872:	8b 45 08             	mov    0x8(%ebp),%eax
  801875:	8a 00                	mov    (%eax),%al
  801877:	0f be c0             	movsbl %al,%eax
  80187a:	83 e8 57             	sub    $0x57,%eax
  80187d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801880:	eb 20                	jmp    8018a2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801882:	8b 45 08             	mov    0x8(%ebp),%eax
  801885:	8a 00                	mov    (%eax),%al
  801887:	3c 40                	cmp    $0x40,%al
  801889:	7e 39                	jle    8018c4 <strtol+0x126>
  80188b:	8b 45 08             	mov    0x8(%ebp),%eax
  80188e:	8a 00                	mov    (%eax),%al
  801890:	3c 5a                	cmp    $0x5a,%al
  801892:	7f 30                	jg     8018c4 <strtol+0x126>
			dig = *s - 'A' + 10;
  801894:	8b 45 08             	mov    0x8(%ebp),%eax
  801897:	8a 00                	mov    (%eax),%al
  801899:	0f be c0             	movsbl %al,%eax
  80189c:	83 e8 37             	sub    $0x37,%eax
  80189f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018a8:	7d 19                	jge    8018c3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018aa:	ff 45 08             	incl   0x8(%ebp)
  8018ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018b4:	89 c2                	mov    %eax,%edx
  8018b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b9:	01 d0                	add    %edx,%eax
  8018bb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018be:	e9 7b ff ff ff       	jmp    80183e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018c3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018c4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018c8:	74 08                	je     8018d2 <strtol+0x134>
		*endptr = (char *) s;
  8018ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8018d0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018d6:	74 07                	je     8018df <strtol+0x141>
  8018d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018db:	f7 d8                	neg    %eax
  8018dd:	eb 03                	jmp    8018e2 <strtol+0x144>
  8018df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018e2:	c9                   	leave  
  8018e3:	c3                   	ret    

008018e4 <ltostr>:

void
ltostr(long value, char *str)
{
  8018e4:	55                   	push   %ebp
  8018e5:	89 e5                	mov    %esp,%ebp
  8018e7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018ea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018f8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fc:	79 13                	jns    801911 <ltostr+0x2d>
	{
		neg = 1;
  8018fe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801905:	8b 45 0c             	mov    0xc(%ebp),%eax
  801908:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80190b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80190e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801911:	8b 45 08             	mov    0x8(%ebp),%eax
  801914:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801919:	99                   	cltd   
  80191a:	f7 f9                	idiv   %ecx
  80191c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80191f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801922:	8d 50 01             	lea    0x1(%eax),%edx
  801925:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801928:	89 c2                	mov    %eax,%edx
  80192a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192d:	01 d0                	add    %edx,%eax
  80192f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801932:	83 c2 30             	add    $0x30,%edx
  801935:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801937:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80193a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80193f:	f7 e9                	imul   %ecx
  801941:	c1 fa 02             	sar    $0x2,%edx
  801944:	89 c8                	mov    %ecx,%eax
  801946:	c1 f8 1f             	sar    $0x1f,%eax
  801949:	29 c2                	sub    %eax,%edx
  80194b:	89 d0                	mov    %edx,%eax
  80194d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801950:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801954:	75 bb                	jne    801911 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801956:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80195d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801960:	48                   	dec    %eax
  801961:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801964:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801968:	74 3d                	je     8019a7 <ltostr+0xc3>
		start = 1 ;
  80196a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801971:	eb 34                	jmp    8019a7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801973:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801976:	8b 45 0c             	mov    0xc(%ebp),%eax
  801979:	01 d0                	add    %edx,%eax
  80197b:	8a 00                	mov    (%eax),%al
  80197d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801980:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801983:	8b 45 0c             	mov    0xc(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80198b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198e:	01 c8                	add    %ecx,%eax
  801990:	8a 00                	mov    (%eax),%al
  801992:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801994:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801997:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199a:	01 c2                	add    %eax,%edx
  80199c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80199f:	88 02                	mov    %al,(%edx)
		start++ ;
  8019a1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019a4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019aa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019ad:	7c c4                	jl     801973 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019af:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b5:	01 d0                	add    %edx,%eax
  8019b7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019ba:	90                   	nop
  8019bb:	c9                   	leave  
  8019bc:	c3                   	ret    

008019bd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019bd:	55                   	push   %ebp
  8019be:	89 e5                	mov    %esp,%ebp
  8019c0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019c3:	ff 75 08             	pushl  0x8(%ebp)
  8019c6:	e8 c4 f9 ff ff       	call   80138f <strlen>
  8019cb:	83 c4 04             	add    $0x4,%esp
  8019ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019d1:	ff 75 0c             	pushl  0xc(%ebp)
  8019d4:	e8 b6 f9 ff ff       	call   80138f <strlen>
  8019d9:	83 c4 04             	add    $0x4,%esp
  8019dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019ed:	eb 17                	jmp    801a06 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f5:	01 c2                	add    %eax,%edx
  8019f7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fd:	01 c8                	add    %ecx,%eax
  8019ff:	8a 00                	mov    (%eax),%al
  801a01:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a03:	ff 45 fc             	incl   -0x4(%ebp)
  801a06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a09:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a0c:	7c e1                	jl     8019ef <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a0e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a15:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a1c:	eb 1f                	jmp    801a3d <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a21:	8d 50 01             	lea    0x1(%eax),%edx
  801a24:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a27:	89 c2                	mov    %eax,%edx
  801a29:	8b 45 10             	mov    0x10(%ebp),%eax
  801a2c:	01 c2                	add    %eax,%edx
  801a2e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a34:	01 c8                	add    %ecx,%eax
  801a36:	8a 00                	mov    (%eax),%al
  801a38:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a3a:	ff 45 f8             	incl   -0x8(%ebp)
  801a3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a40:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a43:	7c d9                	jl     801a1e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a48:	8b 45 10             	mov    0x10(%ebp),%eax
  801a4b:	01 d0                	add    %edx,%eax
  801a4d:	c6 00 00             	movb   $0x0,(%eax)
}
  801a50:	90                   	nop
  801a51:	c9                   	leave  
  801a52:	c3                   	ret    

00801a53 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a53:	55                   	push   %ebp
  801a54:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a56:	8b 45 14             	mov    0x14(%ebp),%eax
  801a59:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a5f:	8b 45 14             	mov    0x14(%ebp),%eax
  801a62:	8b 00                	mov    (%eax),%eax
  801a64:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a6b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6e:	01 d0                	add    %edx,%eax
  801a70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a76:	eb 0c                	jmp    801a84 <strsplit+0x31>
			*string++ = 0;
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	8d 50 01             	lea    0x1(%eax),%edx
  801a7e:	89 55 08             	mov    %edx,0x8(%ebp)
  801a81:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a84:	8b 45 08             	mov    0x8(%ebp),%eax
  801a87:	8a 00                	mov    (%eax),%al
  801a89:	84 c0                	test   %al,%al
  801a8b:	74 18                	je     801aa5 <strsplit+0x52>
  801a8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a90:	8a 00                	mov    (%eax),%al
  801a92:	0f be c0             	movsbl %al,%eax
  801a95:	50                   	push   %eax
  801a96:	ff 75 0c             	pushl  0xc(%ebp)
  801a99:	e8 83 fa ff ff       	call   801521 <strchr>
  801a9e:	83 c4 08             	add    $0x8,%esp
  801aa1:	85 c0                	test   %eax,%eax
  801aa3:	75 d3                	jne    801a78 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa8:	8a 00                	mov    (%eax),%al
  801aaa:	84 c0                	test   %al,%al
  801aac:	74 5a                	je     801b08 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801aae:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab1:	8b 00                	mov    (%eax),%eax
  801ab3:	83 f8 0f             	cmp    $0xf,%eax
  801ab6:	75 07                	jne    801abf <strsplit+0x6c>
		{
			return 0;
  801ab8:	b8 00 00 00 00       	mov    $0x0,%eax
  801abd:	eb 66                	jmp    801b25 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801abf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac2:	8b 00                	mov    (%eax),%eax
  801ac4:	8d 48 01             	lea    0x1(%eax),%ecx
  801ac7:	8b 55 14             	mov    0x14(%ebp),%edx
  801aca:	89 0a                	mov    %ecx,(%edx)
  801acc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ad3:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad6:	01 c2                	add    %eax,%edx
  801ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  801adb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801add:	eb 03                	jmp    801ae2 <strsplit+0x8f>
			string++;
  801adf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae5:	8a 00                	mov    (%eax),%al
  801ae7:	84 c0                	test   %al,%al
  801ae9:	74 8b                	je     801a76 <strsplit+0x23>
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	8a 00                	mov    (%eax),%al
  801af0:	0f be c0             	movsbl %al,%eax
  801af3:	50                   	push   %eax
  801af4:	ff 75 0c             	pushl  0xc(%ebp)
  801af7:	e8 25 fa ff ff       	call   801521 <strchr>
  801afc:	83 c4 08             	add    $0x8,%esp
  801aff:	85 c0                	test   %eax,%eax
  801b01:	74 dc                	je     801adf <strsplit+0x8c>
			string++;
	}
  801b03:	e9 6e ff ff ff       	jmp    801a76 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b08:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b09:	8b 45 14             	mov    0x14(%ebp),%eax
  801b0c:	8b 00                	mov    (%eax),%eax
  801b0e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b15:	8b 45 10             	mov    0x10(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b20:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b25:	c9                   	leave  
  801b26:	c3                   	ret    

00801b27 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b27:	55                   	push   %ebp
  801b28:	89 e5                	mov    %esp,%ebp
  801b2a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b30:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b3a:	eb 4a                	jmp    801b86 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b3c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b42:	01 c2                	add    %eax,%edx
  801b44:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b47:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4a:	01 c8                	add    %ecx,%eax
  801b4c:	8a 00                	mov    (%eax),%al
  801b4e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b56:	01 d0                	add    %edx,%eax
  801b58:	8a 00                	mov    (%eax),%al
  801b5a:	3c 40                	cmp    $0x40,%al
  801b5c:	7e 25                	jle    801b83 <str2lower+0x5c>
  801b5e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b64:	01 d0                	add    %edx,%eax
  801b66:	8a 00                	mov    (%eax),%al
  801b68:	3c 5a                	cmp    $0x5a,%al
  801b6a:	7f 17                	jg     801b83 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b6c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b72:	01 d0                	add    %edx,%eax
  801b74:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b77:	8b 55 08             	mov    0x8(%ebp),%edx
  801b7a:	01 ca                	add    %ecx,%edx
  801b7c:	8a 12                	mov    (%edx),%dl
  801b7e:	83 c2 20             	add    $0x20,%edx
  801b81:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b83:	ff 45 fc             	incl   -0x4(%ebp)
  801b86:	ff 75 0c             	pushl  0xc(%ebp)
  801b89:	e8 01 f8 ff ff       	call   80138f <strlen>
  801b8e:	83 c4 04             	add    $0x4,%esp
  801b91:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b94:	7f a6                	jg     801b3c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b96:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b99:	c9                   	leave  
  801b9a:	c3                   	ret    

00801b9b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b9b:	55                   	push   %ebp
  801b9c:	89 e5                	mov    %esp,%ebp
  801b9e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801ba1:	a1 10 50 80 00       	mov    0x805010,%eax
  801ba6:	85 c0                	test   %eax,%eax
  801ba8:	74 2d                	je     801bd7 <uheap_init+0x3c>
	{
		buddy_init();
  801baa:	e8 d8 0d 00 00       	call   802987 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801baf:	e8 82 0c 00 00       	call   802836 <sys_get_uheap_strategy>
  801bb4:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801bb9:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801bc0:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bc3:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801bca:	00 00 80 
		__firstTimeFlag = 0;
  801bcd:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801bd4:	00 00 00 
	}
}
  801bd7:	90                   	nop
  801bd8:	c9                   	leave  
  801bd9:	c3                   	ret    

00801bda <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bda:	55                   	push   %ebp
  801bdb:	89 e5                	mov    %esp,%ebp
  801bdd:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801be6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be9:	05 00 00 00 80       	add    $0x80000000,%eax
  801bee:	c1 e8 0c             	shr    $0xc,%eax
  801bf1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bf4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bf7:	c9                   	leave  
  801bf8:	c3                   	ret    

00801bf9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bf9:	55                   	push   %ebp
  801bfa:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bff:	05 00 00 08 00       	add    $0x80000,%eax
  801c04:	c1 e0 0c             	shl    $0xc,%eax
}
  801c07:	5d                   	pop    %ebp
  801c08:	c3                   	ret    

00801c09 <uremgap>:

void uremgap(uint32 curgap)
{
  801c09:	55                   	push   %ebp
  801c0a:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c16:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c1b:	74 1d                	je     801c3a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c27:	8b 55 08             	mov    0x8(%ebp),%edx
  801c2a:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801c31:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801c38:	eb 0f                	jmp    801c49 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c44:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c49:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c53:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c58:	74 1d                	je     801c77 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c64:	8b 55 08             	mov    0x8(%ebp),%edx
  801c67:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c6e:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c75:	eb 0f                	jmp    801c86 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c77:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c81:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c86:	8b 45 08             	mov    0x8(%ebp),%eax
  801c89:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801c90:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c94:	8b 45 08             	mov    0x8(%ebp),%eax
  801c97:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801c9e:	00 00 00 a0 
}
  801ca2:	90                   	nop
  801ca3:	5d                   	pop    %ebp
  801ca4:	c3                   	ret    

00801ca5 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801ca5:	55                   	push   %ebp
  801ca6:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cab:	8b 55 08             	mov    0x8(%ebp),%edx
  801cae:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801cb5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cbc:	75 1a                	jne    801cd8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cbe:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801cc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc7:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801cce:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd1:	a3 08 50 80 00       	mov    %eax,0x805008
  801cd6:	eb 21                	jmp    801cf9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cdb:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801ce2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce5:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801cec:	8b 45 08             	mov    0x8(%ebp),%eax
  801cef:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf2:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfc:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d03:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d08:	74 16                	je     801d20 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d14:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d17:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d1e:	eb 08                	jmp    801d28 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d23:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801d28:	90                   	nop
  801d29:	5d                   	pop    %ebp
  801d2a:	c3                   	ret    

00801d2b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
  801d2e:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d31:	83 ec 0c             	sub    $0xc,%esp
  801d34:	68 00 10 00 00       	push   $0x1000
  801d39:	e8 6a 00 00 00       	call   801da8 <malloc>
  801d3e:	83 c4 10             	add    $0x10,%esp
  801d41:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d44:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d48:	75 07                	jne    801d51 <create_buddy_space+0x26>
  801d4a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4f:	eb 22                	jmp    801d73 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d51:	83 ec 0c             	sub    $0xc,%esp
  801d54:	ff 75 f4             	pushl  -0xc(%ebp)
  801d57:	e8 7e fe ff ff       	call   801bda <ugetindex>
  801d5c:	83 c4 10             	add    $0x10,%esp
  801d5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d65:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801d6c:	01 00 00 00 
	return va;
  801d70:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d73:	c9                   	leave  
  801d74:	c3                   	ret    

00801d75 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d75:	55                   	push   %ebp
  801d76:	89 e5                	mov    %esp,%ebp
  801d78:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d7b:	ff 75 08             	pushl  0x8(%ebp)
  801d7e:	e8 57 fe ff ff       	call   801bda <ugetindex>
  801d83:	83 c4 04             	add    $0x4,%esp
  801d86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8c:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d93:	00 00 00 00 
	free(va);
  801d97:	83 ec 0c             	sub    $0xc,%esp
  801d9a:	ff 75 08             	pushl  0x8(%ebp)
  801d9d:	e8 50 02 00 00       	call   801ff2 <free>
  801da2:	83 c4 10             	add    $0x10,%esp
}
  801da5:	90                   	nop
  801da6:	c9                   	leave  
  801da7:	c3                   	ret    

00801da8 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801da8:	55                   	push   %ebp
  801da9:	89 e5                	mov    %esp,%ebp
  801dab:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801dae:	e8 e8 fd ff ff       	call   801b9b <uheap_init>
	if (size == 0) return NULL ;
  801db3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db7:	75 0a                	jne    801dc3 <malloc+0x1b>
  801db9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dbe:	e9 2d 02 00 00       	jmp    801ff0 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801dc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc6:	83 c0 0a             	add    $0xa,%eax
  801dc9:	3d 00 08 00 00       	cmp    $0x800,%eax
  801dce:	77 13                	ja     801de3 <malloc+0x3b>
  801dd0:	83 ec 0c             	sub    $0xc,%esp
  801dd3:	ff 75 08             	pushl  0x8(%ebp)
  801dd6:	e8 66 0c 00 00       	call   802a41 <alloc_block>
  801ddb:	83 c4 10             	add    $0x10,%esp
  801dde:	e9 0d 02 00 00       	jmp    801ff0 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801de3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dea:	8b 55 08             	mov    0x8(%ebp),%edx
  801ded:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801df0:	01 d0                	add    %edx,%eax
  801df2:	48                   	dec    %eax
  801df3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801df6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df9:	ba 00 00 00 00       	mov    $0x0,%edx
  801dfe:	f7 75 ec             	divl   -0x14(%ebp)
  801e01:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e04:	29 d0                	sub    %edx,%eax
  801e06:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e09:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e10:	76 0a                	jbe    801e1c <malloc+0x74>
  801e12:	b8 00 00 00 00       	mov    $0x0,%eax
  801e17:	e9 d4 01 00 00       	jmp    801ff0 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e1c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e23:	a1 08 50 80 00       	mov    0x805008,%eax
  801e28:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e2b:	eb 4b                	jmp    801e78 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e30:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e37:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e3a:	75 08                	jne    801e44 <malloc+0x9c>
			mx = cur;
  801e3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e42:	eb 3d                	jmp    801e81 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e44:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e4b:	74 18                	je     801e65 <malloc+0xbd>
  801e4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e50:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e61:	39 c2                	cmp    %eax,%edx
  801e63:	73 06                	jae    801e6b <malloc+0xc3>
  801e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e68:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e6e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e75:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e78:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e7f:	75 ac                	jne    801e2d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e81:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e88:	0f 84 a3 00 00 00    	je     801f31 <malloc+0x189>
  801e8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e91:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e98:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e9b:	0f 86 90 00 00 00    	jbe    801f31 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801ea1:	83 ec 0c             	sub    $0xc,%esp
  801ea4:	ff 75 f0             	pushl  -0x10(%ebp)
  801ea7:	e8 4d fd ff ff       	call   801bf9 <ugetaddr>
  801eac:	83 c4 10             	add    $0x10,%esp
  801eaf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801eb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ebc:	2b 45 08             	sub    0x8(%ebp),%eax
  801ebf:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec5:	c1 e8 0c             	shr    $0xc,%eax
  801ec8:	89 c2                	mov    %eax,%edx
  801eca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ecd:	01 d0                	add    %edx,%eax
  801ecf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ed2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed5:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801edc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801edf:	83 ec 0c             	sub    $0xc,%esp
  801ee2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ee5:	e8 1f fd ff ff       	call   801c09 <uremgap>
  801eea:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ef3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801efa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801efd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f00:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801f07:	83 ec 08             	sub    $0x8,%esp
  801f0a:	ff 75 dc             	pushl  -0x24(%ebp)
  801f0d:	ff 75 d8             	pushl  -0x28(%ebp)
  801f10:	e8 90 fd ff ff       	call   801ca5 <uaddgap>
  801f15:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f18:	83 ec 08             	sub    $0x8,%esp
  801f1b:	ff 75 08             	pushl  0x8(%ebp)
  801f1e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f21:	e8 45 0a 00 00       	call   80296b <sys_allocate_user_mem>
  801f26:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f29:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f2c:	e9 bf 00 00 00       	jmp    801ff0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f31:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f38:	74 51                	je     801f8b <malloc+0x1e3>
  801f3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f44:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f47:	75 42                	jne    801f8b <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f49:	83 ec 0c             	sub    $0xc,%esp
  801f4c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f4f:	e8 a5 fc ff ff       	call   801bf9 <ugetaddr>
  801f54:	83 c4 10             	add    $0x10,%esp
  801f57:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f5a:	83 ec 0c             	sub    $0xc,%esp
  801f5d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f60:	e8 a4 fc ff ff       	call   801c09 <uremgap>
  801f65:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f6b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f75:	83 ec 08             	sub    $0x8,%esp
  801f78:	ff 75 08             	pushl  0x8(%ebp)
  801f7b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f7e:	e8 e8 09 00 00       	call   80296b <sys_allocate_user_mem>
  801f83:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f86:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f89:	eb 65                	jmp    801ff0 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f8b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f90:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f95:	29 c2                	sub    %eax,%edx
  801f97:	89 d0                	mov    %edx,%eax
  801f99:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f9c:	73 07                	jae    801fa5 <malloc+0x1fd>
  801f9e:	b8 00 00 00 00       	mov    $0x0,%eax
  801fa3:	eb 4b                	jmp    801ff0 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801fa5:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801faa:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fb0:	83 ec 0c             	sub    $0xc,%esp
  801fb3:	50                   	push   %eax
  801fb4:	e8 21 fc ff ff       	call   801bda <ugetindex>
  801fb9:	83 c4 10             	add    $0x10,%esp
  801fbc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fbf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fc2:	8b 55 08             	mov    0x8(%ebp),%edx
  801fc5:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801fcc:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd5:	01 d0                	add    %edx,%eax
  801fd7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fdc:	83 ec 08             	sub    $0x8,%esp
  801fdf:	ff 75 08             	pushl  0x8(%ebp)
  801fe2:	ff 75 d0             	pushl  -0x30(%ebp)
  801fe5:	e8 81 09 00 00       	call   80296b <sys_allocate_user_mem>
  801fea:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fed:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801ff0:	c9                   	leave  
  801ff1:	c3                   	ret    

00801ff2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801ff2:	55                   	push   %ebp
  801ff3:	89 e5                	mov    %esp,%ebp
  801ff5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ffe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802001:	85 c0                	test   %eax,%eax
  802003:	0f 89 fd 01 00 00    	jns    802206 <free+0x214>
  802009:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80200e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802011:	0f 83 ef 01 00 00    	jae    802206 <free+0x214>
  802017:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80201b:	0f 84 e5 01 00 00    	je     802206 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802021:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802024:	50                   	push   %eax
  802025:	e8 b0 fb ff ff       	call   801bda <ugetindex>
  80202a:	83 c4 04             	add    $0x4,%esp
  80202d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802030:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802033:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80203a:	85 c0                	test   %eax,%eax
  80203c:	74 13                	je     802051 <free+0x5f>
		free_block(virtual_address);
  80203e:	83 ec 0c             	sub    $0xc,%esp
  802041:	ff 75 08             	pushl  0x8(%ebp)
  802044:	e8 ae 0e 00 00       	call   802ef7 <free_block>
  802049:	83 c4 10             	add    $0x10,%esp
		return;
  80204c:	e9 b9 01 00 00       	jmp    80220a <free+0x218>
	}
	uint32 size = usz[index];
  802051:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802054:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80205b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80205e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802061:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802064:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80206b:	a1 08 50 80 00       	mov    0x805008,%eax
  802070:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802073:	eb 1b                	jmp    802090 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802075:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802078:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80207b:	73 1e                	jae    80209b <free+0xa9>
  80207d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802080:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802083:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802086:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80208d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802090:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802097:	75 dc                	jne    802075 <free+0x83>
  802099:	eb 01                	jmp    80209c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80209b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80209c:	83 ec 08             	sub    $0x8,%esp
  80209f:	ff 75 e0             	pushl  -0x20(%ebp)
  8020a2:	ff 75 f0             	pushl  -0x10(%ebp)
  8020a5:	e8 fb fb ff ff       	call   801ca5 <uaddgap>
  8020aa:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020bd:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020c4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020c7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020ce:	74 55                	je     802125 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020da:	c1 e8 0c             	shr    $0xc,%eax
  8020dd:	89 c2                	mov    %eax,%edx
  8020df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e2:	01 d0                	add    %edx,%eax
  8020e4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020e7:	75 3c                	jne    802125 <free+0x133>
			usz[cur] += usz[nxt];
  8020e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ec:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020f3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020fd:	01 c2                	add    %eax,%edx
  8020ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802102:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  802109:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210c:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802113:	00 00 00 00 
			uremgap(nxt);
  802117:	83 ec 0c             	sub    $0xc,%esp
  80211a:	ff 75 dc             	pushl  -0x24(%ebp)
  80211d:	e8 e7 fa ff ff       	call   801c09 <uremgap>
  802122:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802125:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80212c:	74 5b                	je     802189 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80212e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802131:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802138:	c1 e8 0c             	shr    $0xc,%eax
  80213b:	89 c2                	mov    %eax,%edx
  80213d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802140:	01 d0                	add    %edx,%eax
  802142:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802145:	75 42                	jne    802189 <free+0x197>
			usz[prv] += usz[cur];
  802147:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80214a:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802151:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802154:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80215b:	01 c2                	add    %eax,%edx
  80215d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802160:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802167:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216a:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802171:	00 00 00 00 
			uremgap(cur);
  802175:	83 ec 0c             	sub    $0xc,%esp
  802178:	ff 75 e0             	pushl  -0x20(%ebp)
  80217b:	e8 89 fa ff ff       	call   801c09 <uremgap>
  802180:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802183:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802186:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802189:	83 ec 08             	sub    $0x8,%esp
  80218c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80218f:	ff 75 ec             	pushl  -0x14(%ebp)
  802192:	e8 b8 07 00 00       	call   80294f <sys_free_user_mem>
  802197:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80219a:	eb 5c                	jmp    8021f8 <free+0x206>
		uint32 tmp = ULastGap;
  80219c:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021a1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021a4:	83 ec 0c             	sub    $0xc,%esp
  8021a7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021aa:	e8 4a fa ff ff       	call   801bf9 <ugetaddr>
  8021af:	83 c4 10             	add    $0x10,%esp
  8021b2:	89 c2                	mov    %eax,%edx
  8021b4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021b7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021be:	01 c2                	add    %eax,%edx
  8021c0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021c5:	39 c2                	cmp    %eax,%edx
  8021c7:	75 40                	jne    802209 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021c9:	83 ec 0c             	sub    $0xc,%esp
  8021cc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021cf:	e8 25 fa ff ff       	call   801bf9 <ugetaddr>
  8021d4:	83 c4 10             	add    $0x10,%esp
  8021d7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021dc:	83 ec 0c             	sub    $0xc,%esp
  8021df:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021e2:	e8 22 fa ff ff       	call   801c09 <uremgap>
  8021e7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021ed:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021f4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021f8:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021fd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802202:	75 98                	jne    80219c <free+0x1aa>
  802204:	eb 04                	jmp    80220a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802206:	90                   	nop
  802207:	eb 01                	jmp    80220a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802209:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80220a:	c9                   	leave  
  80220b:	c3                   	ret    

0080220c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80220c:	55                   	push   %ebp
  80220d:	89 e5                	mov    %esp,%ebp
  80220f:	83 ec 38             	sub    $0x38,%esp
  802212:	8b 45 10             	mov    0x10(%ebp),%eax
  802215:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802218:	e8 7e f9 ff ff       	call   801b9b <uheap_init>
	if (size == 0) return NULL ;
  80221d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802221:	75 0a                	jne    80222d <smalloc+0x21>
  802223:	b8 00 00 00 00       	mov    $0x0,%eax
  802228:	e9 93 00 00 00       	jmp    8022c0 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80222d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802234:	8b 55 0c             	mov    0xc(%ebp),%edx
  802237:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223a:	01 d0                	add    %edx,%eax
  80223c:	48                   	dec    %eax
  80223d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802240:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802243:	ba 00 00 00 00       	mov    $0x0,%edx
  802248:	f7 75 f4             	divl   -0xc(%ebp)
  80224b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224e:	29 d0                	sub    %edx,%eax
  802250:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802253:	83 ec 0c             	sub    $0xc,%esp
  802256:	ff 75 ec             	pushl  -0x14(%ebp)
  802259:	e8 4a fb ff ff       	call   801da8 <malloc>
  80225e:	83 c4 10             	add    $0x10,%esp
  802261:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802264:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802268:	75 07                	jne    802271 <smalloc+0x65>
  80226a:	b8 00 00 00 00       	mov    $0x0,%eax
  80226f:	eb 4f                	jmp    8022c0 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802271:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802275:	ff 75 e8             	pushl  -0x18(%ebp)
  802278:	50                   	push   %eax
  802279:	ff 75 0c             	pushl  0xc(%ebp)
  80227c:	ff 75 08             	pushl  0x8(%ebp)
  80227f:	e8 87 03 00 00       	call   80260b <sys_create_shared_object>
  802284:	83 c4 10             	add    $0x10,%esp
  802287:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80228a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80228e:	7f 15                	jg     8022a5 <smalloc+0x99>
		free(va);
  802290:	83 ec 0c             	sub    $0xc,%esp
  802293:	ff 75 e8             	pushl  -0x18(%ebp)
  802296:	e8 57 fd ff ff       	call   801ff2 <free>
  80229b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80229e:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a3:	eb 1b                	jmp    8022c0 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8022a5:	83 ec 0c             	sub    $0xc,%esp
  8022a8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022ab:	e8 2a f9 ff ff       	call   801bda <ugetindex>
  8022b0:	83 c4 10             	add    $0x10,%esp
  8022b3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022b6:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8022bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022c0:	c9                   	leave  
  8022c1:	c3                   	ret    

008022c2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022c2:	55                   	push   %ebp
  8022c3:	89 e5                	mov    %esp,%ebp
  8022c5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022c8:	e8 ce f8 ff ff       	call   801b9b <uheap_init>
	//==============================================================
	int size = 0;
  8022cd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d7:	83 ec 04             	sub    $0x4,%esp
  8022da:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022dd:	52                   	push   %edx
  8022de:	ff 75 0c             	pushl  0xc(%ebp)
  8022e1:	50                   	push   %eax
  8022e2:	e8 4e 03 00 00       	call   802635 <sys_get_share_info>
  8022e7:	83 c4 10             	add    $0x10,%esp
  8022ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022ed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022f1:	7f 0a                	jg     8022fd <sget+0x3b>
  8022f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f8:	e9 91 00 00 00       	jmp    80238e <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022fd:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802304:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802307:	89 c2                	mov    %eax,%edx
  802309:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230c:	01 d0                	add    %edx,%eax
  80230e:	48                   	dec    %eax
  80230f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802312:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802315:	ba 00 00 00 00       	mov    $0x0,%edx
  80231a:	f7 75 f0             	divl   -0x10(%ebp)
  80231d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802320:	29 d0                	sub    %edx,%eax
  802322:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802325:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802328:	83 ec 0c             	sub    $0xc,%esp
  80232b:	50                   	push   %eax
  80232c:	e8 77 fa ff ff       	call   801da8 <malloc>
  802331:	83 c4 10             	add    $0x10,%esp
  802334:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802337:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80233b:	75 07                	jne    802344 <sget+0x82>
  80233d:	b8 00 00 00 00       	mov    $0x0,%eax
  802342:	eb 4a                	jmp    80238e <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802344:	83 ec 08             	sub    $0x8,%esp
  802347:	ff 75 e8             	pushl  -0x18(%ebp)
  80234a:	ff 75 f4             	pushl  -0xc(%ebp)
  80234d:	e8 01 03 00 00       	call   802653 <sys_get_shared_object>
  802352:	83 c4 10             	add    $0x10,%esp
  802355:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802358:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80235c:	74 15                	je     802373 <sget+0xb1>
		free(va);
  80235e:	83 ec 0c             	sub    $0xc,%esp
  802361:	ff 75 e8             	pushl  -0x18(%ebp)
  802364:	e8 89 fc ff ff       	call   801ff2 <free>
  802369:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80236c:	b8 00 00 00 00       	mov    $0x0,%eax
  802371:	eb 1b                	jmp    80238e <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802373:	83 ec 0c             	sub    $0xc,%esp
  802376:	ff 75 e8             	pushl  -0x18(%ebp)
  802379:	e8 5c f8 ff ff       	call   801bda <ugetindex>
  80237e:	83 c4 10             	add    $0x10,%esp
  802381:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802384:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80238b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80238e:	c9                   	leave  
  80238f:	c3                   	ret    

00802390 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802390:	55                   	push   %ebp
  802391:	89 e5                	mov    %esp,%ebp
  802393:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802396:	8b 45 08             	mov    0x8(%ebp),%eax
  802399:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80239c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239f:	85 c0                	test   %eax,%eax
  8023a1:	79 6b                	jns    80240e <sfree+0x7e>
  8023a3:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8023a8:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8023ab:	73 61                	jae    80240e <sfree+0x7e>
  8023ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b0:	25 ff 0f 00 00       	and    $0xfff,%eax
  8023b5:	85 c0                	test   %eax,%eax
  8023b7:	75 55                	jne    80240e <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8023b9:	ff 75 08             	pushl  0x8(%ebp)
  8023bc:	e8 19 f8 ff ff       	call   801bda <ugetindex>
  8023c1:	83 c4 04             	add    $0x4,%esp
  8023c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8023c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ca:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023d1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023d4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023d8:	74 37                	je     802411 <sfree+0x81>
  8023da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023dd:	83 ec 08             	sub    $0x8,%esp
  8023e0:	ff 75 08             	pushl  0x8(%ebp)
  8023e3:	50                   	push   %eax
  8023e4:	e8 87 02 00 00       	call   802670 <sys_delete_shared_object>
  8023e9:	83 c4 10             	add    $0x10,%esp
  8023ec:	85 c0                	test   %eax,%eax
  8023ee:	75 21                	jne    802411 <sfree+0x81>
	Shared_ID[i]=0;
  8023f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f3:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023fa:	00 00 00 00 
	free(virtual_address);
  8023fe:	83 ec 0c             	sub    $0xc,%esp
  802401:	ff 75 08             	pushl  0x8(%ebp)
  802404:	e8 e9 fb ff ff       	call   801ff2 <free>
  802409:	83 c4 10             	add    $0x10,%esp
  80240c:	eb 04                	jmp    802412 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80240e:	90                   	nop
  80240f:	eb 01                	jmp    802412 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802411:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802412:	c9                   	leave  
  802413:	c3                   	ret    

00802414 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802414:	55                   	push   %ebp
  802415:	89 e5                	mov    %esp,%ebp
  802417:	57                   	push   %edi
  802418:	56                   	push   %esi
  802419:	53                   	push   %ebx
  80241a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80241d:	8b 45 08             	mov    0x8(%ebp),%eax
  802420:	8b 55 0c             	mov    0xc(%ebp),%edx
  802423:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802426:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802429:	8b 7d 18             	mov    0x18(%ebp),%edi
  80242c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80242f:	cd 30                	int    $0x30
  802431:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802434:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802437:	83 c4 10             	add    $0x10,%esp
  80243a:	5b                   	pop    %ebx
  80243b:	5e                   	pop    %esi
  80243c:	5f                   	pop    %edi
  80243d:	5d                   	pop    %ebp
  80243e:	c3                   	ret    

0080243f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80243f:	55                   	push   %ebp
  802440:	89 e5                	mov    %esp,%ebp
  802442:	83 ec 04             	sub    $0x4,%esp
  802445:	8b 45 10             	mov    0x10(%ebp),%eax
  802448:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80244b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80244e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802452:	8b 45 08             	mov    0x8(%ebp),%eax
  802455:	6a 00                	push   $0x0
  802457:	51                   	push   %ecx
  802458:	52                   	push   %edx
  802459:	ff 75 0c             	pushl  0xc(%ebp)
  80245c:	50                   	push   %eax
  80245d:	6a 00                	push   $0x0
  80245f:	e8 b0 ff ff ff       	call   802414 <syscall>
  802464:	83 c4 18             	add    $0x18,%esp
}
  802467:	90                   	nop
  802468:	c9                   	leave  
  802469:	c3                   	ret    

0080246a <sys_cgetc>:

int
sys_cgetc(void)
{
  80246a:	55                   	push   %ebp
  80246b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	6a 00                	push   $0x0
  802477:	6a 02                	push   $0x2
  802479:	e8 96 ff ff ff       	call   802414 <syscall>
  80247e:	83 c4 18             	add    $0x18,%esp
}
  802481:	c9                   	leave  
  802482:	c3                   	ret    

00802483 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802483:	55                   	push   %ebp
  802484:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802486:	6a 00                	push   $0x0
  802488:	6a 00                	push   $0x0
  80248a:	6a 00                	push   $0x0
  80248c:	6a 00                	push   $0x0
  80248e:	6a 00                	push   $0x0
  802490:	6a 03                	push   $0x3
  802492:	e8 7d ff ff ff       	call   802414 <syscall>
  802497:	83 c4 18             	add    $0x18,%esp
}
  80249a:	90                   	nop
  80249b:	c9                   	leave  
  80249c:	c3                   	ret    

0080249d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80249d:	55                   	push   %ebp
  80249e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024a0:	6a 00                	push   $0x0
  8024a2:	6a 00                	push   $0x0
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	6a 00                	push   $0x0
  8024aa:	6a 04                	push   $0x4
  8024ac:	e8 63 ff ff ff       	call   802414 <syscall>
  8024b1:	83 c4 18             	add    $0x18,%esp
}
  8024b4:	90                   	nop
  8024b5:	c9                   	leave  
  8024b6:	c3                   	ret    

008024b7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024b7:	55                   	push   %ebp
  8024b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c0:	6a 00                	push   $0x0
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	52                   	push   %edx
  8024c7:	50                   	push   %eax
  8024c8:	6a 08                	push   $0x8
  8024ca:	e8 45 ff ff ff       	call   802414 <syscall>
  8024cf:	83 c4 18             	add    $0x18,%esp
}
  8024d2:	c9                   	leave  
  8024d3:	c3                   	ret    

008024d4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024d4:	55                   	push   %ebp
  8024d5:	89 e5                	mov    %esp,%ebp
  8024d7:	56                   	push   %esi
  8024d8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024d9:	8b 75 18             	mov    0x18(%ebp),%esi
  8024dc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024df:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e8:	56                   	push   %esi
  8024e9:	53                   	push   %ebx
  8024ea:	51                   	push   %ecx
  8024eb:	52                   	push   %edx
  8024ec:	50                   	push   %eax
  8024ed:	6a 09                	push   $0x9
  8024ef:	e8 20 ff ff ff       	call   802414 <syscall>
  8024f4:	83 c4 18             	add    $0x18,%esp
}
  8024f7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024fa:	5b                   	pop    %ebx
  8024fb:	5e                   	pop    %esi
  8024fc:	5d                   	pop    %ebp
  8024fd:	c3                   	ret    

008024fe <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024fe:	55                   	push   %ebp
  8024ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802501:	6a 00                	push   $0x0
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	ff 75 08             	pushl  0x8(%ebp)
  80250c:	6a 0a                	push   $0xa
  80250e:	e8 01 ff ff ff       	call   802414 <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	c9                   	leave  
  802517:	c3                   	ret    

00802518 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802518:	55                   	push   %ebp
  802519:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	ff 75 0c             	pushl  0xc(%ebp)
  802524:	ff 75 08             	pushl  0x8(%ebp)
  802527:	6a 0b                	push   $0xb
  802529:	e8 e6 fe ff ff       	call   802414 <syscall>
  80252e:	83 c4 18             	add    $0x18,%esp
}
  802531:	c9                   	leave  
  802532:	c3                   	ret    

00802533 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802533:	55                   	push   %ebp
  802534:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	6a 0c                	push   $0xc
  802542:	e8 cd fe ff ff       	call   802414 <syscall>
  802547:	83 c4 18             	add    $0x18,%esp
}
  80254a:	c9                   	leave  
  80254b:	c3                   	ret    

0080254c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80254c:	55                   	push   %ebp
  80254d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 0d                	push   $0xd
  80255b:	e8 b4 fe ff ff       	call   802414 <syscall>
  802560:	83 c4 18             	add    $0x18,%esp
}
  802563:	c9                   	leave  
  802564:	c3                   	ret    

00802565 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802565:	55                   	push   %ebp
  802566:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 00                	push   $0x0
  802572:	6a 0e                	push   $0xe
  802574:	e8 9b fe ff ff       	call   802414 <syscall>
  802579:	83 c4 18             	add    $0x18,%esp
}
  80257c:	c9                   	leave  
  80257d:	c3                   	ret    

0080257e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80257e:	55                   	push   %ebp
  80257f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 00                	push   $0x0
  802589:	6a 00                	push   $0x0
  80258b:	6a 0f                	push   $0xf
  80258d:	e8 82 fe ff ff       	call   802414 <syscall>
  802592:	83 c4 18             	add    $0x18,%esp
}
  802595:	c9                   	leave  
  802596:	c3                   	ret    

00802597 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802597:	55                   	push   %ebp
  802598:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 00                	push   $0x0
  8025a2:	ff 75 08             	pushl  0x8(%ebp)
  8025a5:	6a 10                	push   $0x10
  8025a7:	e8 68 fe ff ff       	call   802414 <syscall>
  8025ac:	83 c4 18             	add    $0x18,%esp
}
  8025af:	c9                   	leave  
  8025b0:	c3                   	ret    

008025b1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025b1:	55                   	push   %ebp
  8025b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	6a 00                	push   $0x0
  8025ba:	6a 00                	push   $0x0
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 11                	push   $0x11
  8025c0:	e8 4f fe ff ff       	call   802414 <syscall>
  8025c5:	83 c4 18             	add    $0x18,%esp
}
  8025c8:	90                   	nop
  8025c9:	c9                   	leave  
  8025ca:	c3                   	ret    

008025cb <sys_cputc>:

void
sys_cputc(const char c)
{
  8025cb:	55                   	push   %ebp
  8025cc:	89 e5                	mov    %esp,%ebp
  8025ce:	83 ec 04             	sub    $0x4,%esp
  8025d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025d7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	50                   	push   %eax
  8025e4:	6a 01                	push   $0x1
  8025e6:	e8 29 fe ff ff       	call   802414 <syscall>
  8025eb:	83 c4 18             	add    $0x18,%esp
}
  8025ee:	90                   	nop
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 14                	push   $0x14
  802600:	e8 0f fe ff ff       	call   802414 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	90                   	nop
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
  80260e:	83 ec 04             	sub    $0x4,%esp
  802611:	8b 45 10             	mov    0x10(%ebp),%eax
  802614:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802617:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80261a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80261e:	8b 45 08             	mov    0x8(%ebp),%eax
  802621:	6a 00                	push   $0x0
  802623:	51                   	push   %ecx
  802624:	52                   	push   %edx
  802625:	ff 75 0c             	pushl  0xc(%ebp)
  802628:	50                   	push   %eax
  802629:	6a 15                	push   $0x15
  80262b:	e8 e4 fd ff ff       	call   802414 <syscall>
  802630:	83 c4 18             	add    $0x18,%esp
}
  802633:	c9                   	leave  
  802634:	c3                   	ret    

00802635 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802635:	55                   	push   %ebp
  802636:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802638:	8b 55 10             	mov    0x10(%ebp),%edx
  80263b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263e:	6a 00                	push   $0x0
  802640:	6a 00                	push   $0x0
  802642:	52                   	push   %edx
  802643:	50                   	push   %eax
  802644:	ff 75 08             	pushl  0x8(%ebp)
  802647:	6a 16                	push   $0x16
  802649:	e8 c6 fd ff ff       	call   802414 <syscall>
  80264e:	83 c4 18             	add    $0x18,%esp
}
  802651:	c9                   	leave  
  802652:	c3                   	ret    

00802653 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802656:	8b 55 0c             	mov    0xc(%ebp),%edx
  802659:	8b 45 08             	mov    0x8(%ebp),%eax
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	52                   	push   %edx
  802663:	50                   	push   %eax
  802664:	6a 17                	push   $0x17
  802666:	e8 a9 fd ff ff       	call   802414 <syscall>
  80266b:	83 c4 18             	add    $0x18,%esp
}
  80266e:	c9                   	leave  
  80266f:	c3                   	ret    

00802670 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802670:	55                   	push   %ebp
  802671:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802673:	8b 55 0c             	mov    0xc(%ebp),%edx
  802676:	8b 45 08             	mov    0x8(%ebp),%eax
  802679:	6a 00                	push   $0x0
  80267b:	6a 00                	push   $0x0
  80267d:	6a 00                	push   $0x0
  80267f:	52                   	push   %edx
  802680:	50                   	push   %eax
  802681:	6a 18                	push   $0x18
  802683:	e8 8c fd ff ff       	call   802414 <syscall>
  802688:	83 c4 18             	add    $0x18,%esp
}
  80268b:	c9                   	leave  
  80268c:	c3                   	ret    

0080268d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80268d:	55                   	push   %ebp
  80268e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802690:	8b 45 08             	mov    0x8(%ebp),%eax
  802693:	6a 00                	push   $0x0
  802695:	ff 75 14             	pushl  0x14(%ebp)
  802698:	ff 75 10             	pushl  0x10(%ebp)
  80269b:	ff 75 0c             	pushl  0xc(%ebp)
  80269e:	50                   	push   %eax
  80269f:	6a 19                	push   $0x19
  8026a1:	e8 6e fd ff ff       	call   802414 <syscall>
  8026a6:	83 c4 18             	add    $0x18,%esp
}
  8026a9:	c9                   	leave  
  8026aa:	c3                   	ret    

008026ab <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ab:	55                   	push   %ebp
  8026ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	50                   	push   %eax
  8026ba:	6a 1a                	push   $0x1a
  8026bc:	e8 53 fd ff ff       	call   802414 <syscall>
  8026c1:	83 c4 18             	add    $0x18,%esp
}
  8026c4:	90                   	nop
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 00                	push   $0x0
  8026d5:	50                   	push   %eax
  8026d6:	6a 1b                	push   $0x1b
  8026d8:	e8 37 fd ff ff       	call   802414 <syscall>
  8026dd:	83 c4 18             	add    $0x18,%esp
}
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 05                	push   $0x5
  8026f1:	e8 1e fd ff ff       	call   802414 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 06                	push   $0x6
  80270a:	e8 05 fd ff ff       	call   802414 <syscall>
  80270f:	83 c4 18             	add    $0x18,%esp
}
  802712:	c9                   	leave  
  802713:	c3                   	ret    

00802714 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802714:	55                   	push   %ebp
  802715:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 00                	push   $0x0
  802721:	6a 07                	push   $0x7
  802723:	e8 ec fc ff ff       	call   802414 <syscall>
  802728:	83 c4 18             	add    $0x18,%esp
}
  80272b:	c9                   	leave  
  80272c:	c3                   	ret    

0080272d <sys_exit_env>:


void sys_exit_env(void)
{
  80272d:	55                   	push   %ebp
  80272e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 1c                	push   $0x1c
  80273c:	e8 d3 fc ff ff       	call   802414 <syscall>
  802741:	83 c4 18             	add    $0x18,%esp
}
  802744:	90                   	nop
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	ff 75 10             	pushl  0x10(%ebp)
  802751:	ff 75 0c             	pushl  0xc(%ebp)
  802754:	ff 75 08             	pushl  0x8(%ebp)
  802757:	6a 13                	push   $0x13
  802759:	e8 b6 fc ff ff       	call   802414 <syscall>
  80275e:	83 c4 18             	add    $0x18,%esp
	return ;
  802761:	90                   	nop
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <sys_rcr2>:
uint32 sys_rcr2()
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 1e                	push   $0x1e
  802773:	e8 9c fc ff ff       	call   802414 <syscall>
  802778:	83 c4 18             	add    $0x18,%esp
}
  80277b:	c9                   	leave  
  80277c:	c3                   	ret    

0080277d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80277d:	55                   	push   %ebp
  80277e:	89 e5                	mov    %esp,%ebp
  802780:	83 ec 04             	sub    $0x4,%esp
  802783:	8b 45 08             	mov    0x8(%ebp),%eax
  802786:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802789:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	50                   	push   %eax
  802796:	6a 1f                	push   $0x1f
  802798:	e8 77 fc ff ff       	call   802414 <syscall>
  80279d:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a0:	90                   	nop
}
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <rsttst>:
void rsttst()
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027a6:	6a 00                	push   $0x0
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 21                	push   $0x21
  8027b2:	e8 5d fc ff ff       	call   802414 <syscall>
  8027b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ba:	90                   	nop
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
  8027c0:	83 ec 04             	sub    $0x4,%esp
  8027c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8027c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027c9:	8b 55 18             	mov    0x18(%ebp),%edx
  8027cc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027d0:	52                   	push   %edx
  8027d1:	50                   	push   %eax
  8027d2:	ff 75 10             	pushl  0x10(%ebp)
  8027d5:	ff 75 0c             	pushl  0xc(%ebp)
  8027d8:	ff 75 08             	pushl  0x8(%ebp)
  8027db:	6a 20                	push   $0x20
  8027dd:	e8 32 fc ff ff       	call   802414 <syscall>
  8027e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e5:	90                   	nop
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <chktst>:
void chktst(uint32 n)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	ff 75 08             	pushl  0x8(%ebp)
  8027f6:	6a 22                	push   $0x22
  8027f8:	e8 17 fc ff ff       	call   802414 <syscall>
  8027fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802800:	90                   	nop
}
  802801:	c9                   	leave  
  802802:	c3                   	ret    

00802803 <inctst>:

void inctst()
{
  802803:	55                   	push   %ebp
  802804:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	6a 00                	push   $0x0
  802810:	6a 23                	push   $0x23
  802812:	e8 fd fb ff ff       	call   802414 <syscall>
  802817:	83 c4 18             	add    $0x18,%esp
	return ;
  80281a:	90                   	nop
}
  80281b:	c9                   	leave  
  80281c:	c3                   	ret    

0080281d <gettst>:
uint32 gettst()
{
  80281d:	55                   	push   %ebp
  80281e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 00                	push   $0x0
  802826:	6a 00                	push   $0x0
  802828:	6a 00                	push   $0x0
  80282a:	6a 24                	push   $0x24
  80282c:	e8 e3 fb ff ff       	call   802414 <syscall>
  802831:	83 c4 18             	add    $0x18,%esp
}
  802834:	c9                   	leave  
  802835:	c3                   	ret    

00802836 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802836:	55                   	push   %ebp
  802837:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802839:	6a 00                	push   $0x0
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	6a 25                	push   $0x25
  802845:	e8 ca fb ff ff       	call   802414 <syscall>
  80284a:	83 c4 18             	add    $0x18,%esp
  80284d:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802852:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802857:	c9                   	leave  
  802858:	c3                   	ret    

00802859 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802859:	55                   	push   %ebp
  80285a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80285c:	8b 45 08             	mov    0x8(%ebp),%eax
  80285f:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	ff 75 08             	pushl  0x8(%ebp)
  80286f:	6a 26                	push   $0x26
  802871:	e8 9e fb ff ff       	call   802414 <syscall>
  802876:	83 c4 18             	add    $0x18,%esp
	return ;
  802879:	90                   	nop
}
  80287a:	c9                   	leave  
  80287b:	c3                   	ret    

0080287c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80287c:	55                   	push   %ebp
  80287d:	89 e5                	mov    %esp,%ebp
  80287f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802880:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802883:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802886:	8b 55 0c             	mov    0xc(%ebp),%edx
  802889:	8b 45 08             	mov    0x8(%ebp),%eax
  80288c:	6a 00                	push   $0x0
  80288e:	53                   	push   %ebx
  80288f:	51                   	push   %ecx
  802890:	52                   	push   %edx
  802891:	50                   	push   %eax
  802892:	6a 27                	push   $0x27
  802894:	e8 7b fb ff ff       	call   802414 <syscall>
  802899:	83 c4 18             	add    $0x18,%esp
}
  80289c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80289f:	c9                   	leave  
  8028a0:	c3                   	ret    

008028a1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028a1:	55                   	push   %ebp
  8028a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028aa:	6a 00                	push   $0x0
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	52                   	push   %edx
  8028b1:	50                   	push   %eax
  8028b2:	6a 28                	push   $0x28
  8028b4:	e8 5b fb ff ff       	call   802414 <syscall>
  8028b9:	83 c4 18             	add    $0x18,%esp
}
  8028bc:	c9                   	leave  
  8028bd:	c3                   	ret    

008028be <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028be:	55                   	push   %ebp
  8028bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028c1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ca:	6a 00                	push   $0x0
  8028cc:	51                   	push   %ecx
  8028cd:	ff 75 10             	pushl  0x10(%ebp)
  8028d0:	52                   	push   %edx
  8028d1:	50                   	push   %eax
  8028d2:	6a 29                	push   $0x29
  8028d4:	e8 3b fb ff ff       	call   802414 <syscall>
  8028d9:	83 c4 18             	add    $0x18,%esp
}
  8028dc:	c9                   	leave  
  8028dd:	c3                   	ret    

008028de <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028de:	55                   	push   %ebp
  8028df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	ff 75 10             	pushl  0x10(%ebp)
  8028e8:	ff 75 0c             	pushl  0xc(%ebp)
  8028eb:	ff 75 08             	pushl  0x8(%ebp)
  8028ee:	6a 12                	push   $0x12
  8028f0:	e8 1f fb ff ff       	call   802414 <syscall>
  8028f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f8:	90                   	nop
}
  8028f9:	c9                   	leave  
  8028fa:	c3                   	ret    

008028fb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028fb:	55                   	push   %ebp
  8028fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802901:	8b 45 08             	mov    0x8(%ebp),%eax
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	52                   	push   %edx
  80290b:	50                   	push   %eax
  80290c:	6a 2a                	push   $0x2a
  80290e:	e8 01 fb ff ff       	call   802414 <syscall>
  802913:	83 c4 18             	add    $0x18,%esp
	return;
  802916:	90                   	nop
}
  802917:	c9                   	leave  
  802918:	c3                   	ret    

00802919 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802919:	55                   	push   %ebp
  80291a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80291c:	6a 00                	push   $0x0
  80291e:	6a 00                	push   $0x0
  802920:	6a 00                	push   $0x0
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	6a 2b                	push   $0x2b
  802928:	e8 e7 fa ff ff       	call   802414 <syscall>
  80292d:	83 c4 18             	add    $0x18,%esp
}
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
  802935:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802938:	83 ec 04             	sub    $0x4,%esp
  80293b:	68 68 40 80 00       	push   $0x804068
  802940:	68 0a 01 00 00       	push   $0x10a
  802945:	68 78 40 80 00       	push   $0x804078
  80294a:	e8 99 e0 ff ff       	call   8009e8 <_panic>

0080294f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80294f:	55                   	push   %ebp
  802950:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802952:	6a 00                	push   $0x0
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	ff 75 0c             	pushl  0xc(%ebp)
  80295b:	ff 75 08             	pushl  0x8(%ebp)
  80295e:	6a 33                	push   $0x33
  802960:	e8 af fa ff ff       	call   802414 <syscall>
  802965:	83 c4 18             	add    $0x18,%esp
	return;
  802968:	90                   	nop
}
  802969:	c9                   	leave  
  80296a:	c3                   	ret    

0080296b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80296b:	55                   	push   %ebp
  80296c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80296e:	6a 00                	push   $0x0
  802970:	6a 00                	push   $0x0
  802972:	6a 00                	push   $0x0
  802974:	ff 75 0c             	pushl  0xc(%ebp)
  802977:	ff 75 08             	pushl  0x8(%ebp)
  80297a:	6a 34                	push   $0x34
  80297c:	e8 93 fa ff ff       	call   802414 <syscall>
  802981:	83 c4 18             	add    $0x18,%esp
	return ;
  802984:	90                   	nop
}
  802985:	c9                   	leave  
  802986:	c3                   	ret    

00802987 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802987:	55                   	push   %ebp
  802988:	89 e5                	mov    %esp,%ebp
  80298a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80298d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802994:	eb 36                	jmp    8029cc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802996:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802999:	c1 e0 04             	shl    $0x4,%eax
  80299c:	05 60 50 80 00       	add    $0x805060,%eax
  8029a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029aa:	c1 e0 04             	shl    $0x4,%eax
  8029ad:	05 64 50 80 00       	add    $0x805064,%eax
  8029b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bb:	c1 e0 04             	shl    $0x4,%eax
  8029be:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029c3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029c9:	ff 45 fc             	incl   -0x4(%ebp)
  8029cc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029d0:	7e c4                	jle    802996 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029d2:	90                   	nop
  8029d3:	c9                   	leave  
  8029d4:	c3                   	ret    

008029d5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029d5:	55                   	push   %ebp
  8029d6:	89 e5                	mov    %esp,%ebp
  8029d8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029db:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029e2:	eb 24                	jmp    802a08 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029e7:	c1 e0 04             	shl    $0x4,%eax
  8029ea:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029ef:	8b 00                	mov    (%eax),%eax
  8029f1:	83 ec 04             	sub    $0x4,%esp
  8029f4:	50                   	push   %eax
  8029f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8029f8:	68 88 40 80 00       	push   $0x804088
  8029fd:	e8 b4 e2 ff ff       	call   800cb6 <cprintf>
  802a02:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a05:	ff 45 f4             	incl   -0xc(%ebp)
  802a08:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a0c:	7e d6                	jle    8029e4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a0e:	90                   	nop
  802a0f:	c9                   	leave  
  802a10:	c3                   	ret    

00802a11 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a11:	55                   	push   %ebp
  802a12:	89 e5                	mov    %esp,%ebp
  802a14:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a17:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1a:	83 e8 0a             	sub    $0xa,%eax
  802a1d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a23:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a26:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a29:	8a 00                	mov    (%eax),%al
  802a2b:	0f b6 c0             	movzbl %al,%eax
  802a2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a31:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a34:	ba 01 00 00 00       	mov    $0x1,%edx
  802a39:	88 c1                	mov    %al,%cl
  802a3b:	d3 e2                	shl    %cl,%edx
  802a3d:	89 d0                	mov    %edx,%eax

}
  802a3f:	c9                   	leave  
  802a40:	c3                   	ret    

00802a41 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a41:	55                   	push   %ebp
  802a42:	89 e5                	mov    %esp,%ebp
  802a44:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a47:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a4b:	75 0a                	jne    802a57 <alloc_block+0x16>
  802a4d:	b8 00 00 00 00       	mov    $0x0,%eax
  802a52:	e9 9e 04 00 00       	jmp    802ef5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a57:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5a:	83 c0 0a             	add    $0xa,%eax
  802a5d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a60:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a67:	eb 1e                	jmp    802a87 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6c:	ba 01 00 00 00       	mov    $0x1,%edx
  802a71:	88 c1                	mov    %al,%cl
  802a73:	d3 e2                	shl    %cl,%edx
  802a75:	89 d0                	mov    %edx,%eax
  802a77:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a7a:	72 08                	jb     802a84 <alloc_block+0x43>
			level=i;
  802a7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a82:	eb 09                	jmp    802a8d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a84:	ff 45 f0             	incl   -0x10(%ebp)
  802a87:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a8b:	7e dc                	jle    802a69 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a8d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a97:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a9a:	eb 23                	jmp    802abf <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a9f:	c1 e0 04             	shl    $0x4,%eax
  802aa2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802aa7:	8b 00                	mov    (%eax),%eax
  802aa9:	85 c0                	test   %eax,%eax
  802aab:	74 0f                	je     802abc <alloc_block+0x7b>
			found = 1;
  802aad:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ab4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802aba:	eb 09                	jmp    802ac5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802abc:	ff 45 e4             	incl   -0x1c(%ebp)
  802abf:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ac3:	7e d7                	jle    802a9c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ac5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ac9:	0f 85 4e 03 00 00    	jne    802e1d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802acf:	e8 57 f2 ff ff       	call   801d2b <create_buddy_space>
  802ad4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ad7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802adb:	75 0a                	jne    802ae7 <alloc_block+0xa6>
  802add:	b8 00 00 00 00       	mov    $0x0,%eax
  802ae2:	e9 0e 04 00 00       	jmp    802ef5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ae7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aea:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802aed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802af3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af6:	05 00 08 00 00       	add    $0x800,%eax
  802afb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802afe:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b01:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b04:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b07:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b0e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b11:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b14:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b18:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b1b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b1e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b22:	75 14                	jne    802b38 <alloc_block+0xf7>
  802b24:	83 ec 04             	sub    $0x4,%esp
  802b27:	68 98 40 80 00       	push   $0x804098
  802b2c:	6a 5a                	push   $0x5a
  802b2e:	68 bb 40 80 00       	push   $0x8040bb
  802b33:	e8 b0 de ff ff       	call   8009e8 <_panic>
  802b38:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b41:	89 50 02             	mov    %edx,0x2(%eax)
  802b44:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b47:	8b 40 02             	mov    0x2(%eax),%eax
  802b4a:	85 c0                	test   %eax,%eax
  802b4c:	74 0d                	je     802b5b <alloc_block+0x11a>
  802b4e:	a1 10 51 80 00       	mov    0x805110,%eax
  802b53:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b56:	89 50 06             	mov    %edx,0x6(%eax)
  802b59:	eb 08                	jmp    802b63 <alloc_block+0x122>
  802b5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b5e:	a3 14 51 80 00       	mov    %eax,0x805114
  802b63:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b66:	a3 10 51 80 00       	mov    %eax,0x805110
  802b6b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b75:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b7a:	40                   	inc    %eax
  802b7b:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b80:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b84:	75 14                	jne    802b9a <alloc_block+0x159>
  802b86:	83 ec 04             	sub    $0x4,%esp
  802b89:	68 98 40 80 00       	push   $0x804098
  802b8e:	6a 5b                	push   $0x5b
  802b90:	68 bb 40 80 00       	push   $0x8040bb
  802b95:	e8 4e de ff ff       	call   8009e8 <_panic>
  802b9a:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ba0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba3:	89 50 02             	mov    %edx,0x2(%eax)
  802ba6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba9:	8b 40 02             	mov    0x2(%eax),%eax
  802bac:	85 c0                	test   %eax,%eax
  802bae:	74 0d                	je     802bbd <alloc_block+0x17c>
  802bb0:	a1 10 51 80 00       	mov    0x805110,%eax
  802bb5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bb8:	89 50 06             	mov    %edx,0x6(%eax)
  802bbb:	eb 08                	jmp    802bc5 <alloc_block+0x184>
  802bbd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc0:	a3 14 51 80 00       	mov    %eax,0x805114
  802bc5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc8:	a3 10 51 80 00       	mov    %eax,0x805110
  802bcd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bd7:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bdc:	40                   	inc    %eax
  802bdd:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802be2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802be9:	e9 2f 02 00 00       	jmp    802e1d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	05 60 50 80 00       	add    $0x805060,%eax
  802bf9:	8b 00                	mov    (%eax),%eax
  802bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bfe:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c02:	75 14                	jne    802c18 <alloc_block+0x1d7>
  802c04:	83 ec 04             	sub    $0x4,%esp
  802c07:	68 d3 40 80 00       	push   $0x8040d3
  802c0c:	6a 62                	push   $0x62
  802c0e:	68 bb 40 80 00       	push   $0x8040bb
  802c13:	e8 d0 dd ff ff       	call   8009e8 <_panic>
  802c18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1b:	8b 40 02             	mov    0x2(%eax),%eax
  802c1e:	85 c0                	test   %eax,%eax
  802c20:	74 11                	je     802c33 <alloc_block+0x1f2>
  802c22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c25:	8b 40 02             	mov    0x2(%eax),%eax
  802c28:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c2b:	8b 52 06             	mov    0x6(%edx),%edx
  802c2e:	89 50 06             	mov    %edx,0x6(%eax)
  802c31:	eb 14                	jmp    802c47 <alloc_block+0x206>
  802c33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c36:	8b 40 06             	mov    0x6(%eax),%eax
  802c39:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c3c:	c1 e2 04             	shl    $0x4,%edx
  802c3f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c45:	89 02                	mov    %eax,(%edx)
  802c47:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c4a:	8b 40 06             	mov    0x6(%eax),%eax
  802c4d:	85 c0                	test   %eax,%eax
  802c4f:	74 11                	je     802c62 <alloc_block+0x221>
  802c51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c54:	8b 40 06             	mov    0x6(%eax),%eax
  802c57:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c5a:	8b 52 02             	mov    0x2(%edx),%edx
  802c5d:	89 50 02             	mov    %edx,0x2(%eax)
  802c60:	eb 14                	jmp    802c76 <alloc_block+0x235>
  802c62:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c65:	8b 40 02             	mov    0x2(%eax),%eax
  802c68:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c6b:	c1 e2 04             	shl    $0x4,%edx
  802c6e:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c74:	89 02                	mov    %eax,(%edx)
  802c76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c79:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c83:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8d:	c1 e0 04             	shl    $0x4,%eax
  802c90:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c95:	8b 00                	mov    (%eax),%eax
  802c97:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9d:	c1 e0 04             	shl    $0x4,%eax
  802ca0:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ca5:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ca7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caa:	48                   	dec    %eax
  802cab:	ba 01 00 00 00       	mov    $0x1,%edx
  802cb0:	88 c1                	mov    %al,%cl
  802cb2:	d3 e2                	shl    %cl,%edx
  802cb4:	89 d0                	mov    %edx,%eax
  802cb6:	89 c2                	mov    %eax,%edx
  802cb8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbb:	31 d0                	xor    %edx,%eax
  802cbd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cc0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ccf:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cd1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cd8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cdb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cea:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cee:	75 14                	jne    802d04 <alloc_block+0x2c3>
  802cf0:	83 ec 04             	sub    $0x4,%esp
  802cf3:	68 98 40 80 00       	push   $0x804098
  802cf8:	6a 69                	push   $0x69
  802cfa:	68 bb 40 80 00       	push   $0x8040bb
  802cff:	e8 e4 dc ff ff       	call   8009e8 <_panic>
  802d04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d07:	48                   	dec    %eax
  802d08:	c1 e0 04             	shl    $0x4,%eax
  802d0b:	05 60 50 80 00       	add    $0x805060,%eax
  802d10:	8b 10                	mov    (%eax),%edx
  802d12:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d15:	89 50 02             	mov    %edx,0x2(%eax)
  802d18:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d1b:	8b 40 02             	mov    0x2(%eax),%eax
  802d1e:	85 c0                	test   %eax,%eax
  802d20:	74 16                	je     802d38 <alloc_block+0x2f7>
  802d22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d25:	48                   	dec    %eax
  802d26:	c1 e0 04             	shl    $0x4,%eax
  802d29:	05 60 50 80 00       	add    $0x805060,%eax
  802d2e:	8b 00                	mov    (%eax),%eax
  802d30:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d33:	89 50 06             	mov    %edx,0x6(%eax)
  802d36:	eb 12                	jmp    802d4a <alloc_block+0x309>
  802d38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3b:	48                   	dec    %eax
  802d3c:	c1 e0 04             	shl    $0x4,%eax
  802d3f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d45:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d48:	89 02                	mov    %eax,(%edx)
  802d4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4d:	48                   	dec    %eax
  802d4e:	c1 e0 04             	shl    $0x4,%eax
  802d51:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d57:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d5a:	89 02                	mov    %eax,(%edx)
  802d5c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d5f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d69:	48                   	dec    %eax
  802d6a:	89 c2                	mov    %eax,%edx
  802d6c:	c1 e2 04             	shl    $0x4,%edx
  802d6f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d75:	8b 12                	mov    (%edx),%edx
  802d77:	42                   	inc    %edx
  802d78:	c1 e0 04             	shl    $0x4,%eax
  802d7b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d80:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d82:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d86:	75 14                	jne    802d9c <alloc_block+0x35b>
  802d88:	83 ec 04             	sub    $0x4,%esp
  802d8b:	68 98 40 80 00       	push   $0x804098
  802d90:	6a 6a                	push   $0x6a
  802d92:	68 bb 40 80 00       	push   $0x8040bb
  802d97:	e8 4c dc ff ff       	call   8009e8 <_panic>
  802d9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d9f:	48                   	dec    %eax
  802da0:	c1 e0 04             	shl    $0x4,%eax
  802da3:	05 60 50 80 00       	add    $0x805060,%eax
  802da8:	8b 10                	mov    (%eax),%edx
  802daa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dad:	89 50 02             	mov    %edx,0x2(%eax)
  802db0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db3:	8b 40 02             	mov    0x2(%eax),%eax
  802db6:	85 c0                	test   %eax,%eax
  802db8:	74 16                	je     802dd0 <alloc_block+0x38f>
  802dba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbd:	48                   	dec    %eax
  802dbe:	c1 e0 04             	shl    $0x4,%eax
  802dc1:	05 60 50 80 00       	add    $0x805060,%eax
  802dc6:	8b 00                	mov    (%eax),%eax
  802dc8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dcb:	89 50 06             	mov    %edx,0x6(%eax)
  802dce:	eb 12                	jmp    802de2 <alloc_block+0x3a1>
  802dd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd3:	48                   	dec    %eax
  802dd4:	c1 e0 04             	shl    $0x4,%eax
  802dd7:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802ddd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de0:	89 02                	mov    %eax,(%edx)
  802de2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de5:	48                   	dec    %eax
  802de6:	c1 e0 04             	shl    $0x4,%eax
  802de9:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802def:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df2:	89 02                	mov    %eax,(%edx)
  802df4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e01:	48                   	dec    %eax
  802e02:	89 c2                	mov    %eax,%edx
  802e04:	c1 e2 04             	shl    $0x4,%edx
  802e07:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e0d:	8b 12                	mov    (%edx),%edx
  802e0f:	42                   	inc    %edx
  802e10:	c1 e0 04             	shl    $0x4,%eax
  802e13:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e18:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e1a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e20:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e23:	0f 87 c5 fd ff ff    	ja     802bee <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2c:	c1 e0 04             	shl    $0x4,%eax
  802e2f:	05 60 50 80 00       	add    $0x805060,%eax
  802e34:	8b 00                	mov    (%eax),%eax
  802e36:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e39:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e3d:	75 14                	jne    802e53 <alloc_block+0x412>
  802e3f:	83 ec 04             	sub    $0x4,%esp
  802e42:	68 d3 40 80 00       	push   $0x8040d3
  802e47:	6a 6e                	push   $0x6e
  802e49:	68 bb 40 80 00       	push   $0x8040bb
  802e4e:	e8 95 db ff ff       	call   8009e8 <_panic>
  802e53:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e56:	8b 40 02             	mov    0x2(%eax),%eax
  802e59:	85 c0                	test   %eax,%eax
  802e5b:	74 11                	je     802e6e <alloc_block+0x42d>
  802e5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e60:	8b 40 02             	mov    0x2(%eax),%eax
  802e63:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e66:	8b 52 06             	mov    0x6(%edx),%edx
  802e69:	89 50 06             	mov    %edx,0x6(%eax)
  802e6c:	eb 14                	jmp    802e82 <alloc_block+0x441>
  802e6e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e71:	8b 40 06             	mov    0x6(%eax),%eax
  802e74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e77:	c1 e2 04             	shl    $0x4,%edx
  802e7a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e80:	89 02                	mov    %eax,(%edx)
  802e82:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e85:	8b 40 06             	mov    0x6(%eax),%eax
  802e88:	85 c0                	test   %eax,%eax
  802e8a:	74 11                	je     802e9d <alloc_block+0x45c>
  802e8c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8f:	8b 40 06             	mov    0x6(%eax),%eax
  802e92:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e95:	8b 52 02             	mov    0x2(%edx),%edx
  802e98:	89 50 02             	mov    %edx,0x2(%eax)
  802e9b:	eb 14                	jmp    802eb1 <alloc_block+0x470>
  802e9d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea0:	8b 40 02             	mov    0x2(%eax),%eax
  802ea3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea6:	c1 e2 04             	shl    $0x4,%edx
  802ea9:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802eaf:	89 02                	mov    %eax,(%edx)
  802eb1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ebb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec8:	c1 e0 04             	shl    $0x4,%eax
  802ecb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ed0:	8b 00                	mov    (%eax),%eax
  802ed2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed8:	c1 e0 04             	shl    $0x4,%eax
  802edb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ee0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ee2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ee9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eec:	83 c0 0a             	add    $0xa,%eax
  802eef:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ef2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ef5:	c9                   	leave  
  802ef6:	c3                   	ret    

00802ef7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ef7:	55                   	push   %ebp
  802ef8:	89 e5                	mov    %esp,%ebp
  802efa:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802efd:	8b 45 08             	mov    0x8(%ebp),%eax
  802f00:	83 e8 0a             	sub    $0xa,%eax
  802f03:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f09:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f0f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f13:	e9 1a 01 00 00       	jmp    803032 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1b:	83 c0 0a             	add    $0xa,%eax
  802f1e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f21:	ff 75 ec             	pushl  -0x14(%ebp)
  802f24:	e8 e8 fa ff ff       	call   802a11 <get_block_size>
  802f29:	83 c4 04             	add    $0x4,%esp
  802f2c:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f2f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f35:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f38:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3b:	8a 40 01             	mov    0x1(%eax),%al
  802f3e:	3c 01                	cmp    $0x1,%al
  802f40:	0f 85 f9 00 00 00    	jne    80303f <free_block+0x148>
  802f46:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f49:	8a 10                	mov    (%eax),%dl
  802f4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4e:	8a 00                	mov    (%eax),%al
  802f50:	38 c2                	cmp    %al,%dl
  802f52:	0f 85 e7 00 00 00    	jne    80303f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f5e:	73 06                	jae    802f66 <free_block+0x6f>
  802f60:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f63:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f66:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f6a:	75 17                	jne    802f83 <free_block+0x8c>
  802f6c:	83 ec 04             	sub    $0x4,%esp
  802f6f:	68 d3 40 80 00       	push   $0x8040d3
  802f74:	68 83 00 00 00       	push   $0x83
  802f79:	68 bb 40 80 00       	push   $0x8040bb
  802f7e:	e8 65 da ff ff       	call   8009e8 <_panic>
  802f83:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f86:	8b 40 02             	mov    0x2(%eax),%eax
  802f89:	85 c0                	test   %eax,%eax
  802f8b:	74 11                	je     802f9e <free_block+0xa7>
  802f8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f90:	8b 40 02             	mov    0x2(%eax),%eax
  802f93:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f96:	8b 52 06             	mov    0x6(%edx),%edx
  802f99:	89 50 06             	mov    %edx,0x6(%eax)
  802f9c:	eb 19                	jmp    802fb7 <free_block+0xc0>
  802f9e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa1:	8a 00                	mov    (%eax),%al
  802fa3:	0f b6 d0             	movzbl %al,%edx
  802fa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa9:	8b 40 06             	mov    0x6(%eax),%eax
  802fac:	c1 e2 04             	shl    $0x4,%edx
  802faf:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fb5:	89 02                	mov    %eax,(%edx)
  802fb7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fba:	8b 40 06             	mov    0x6(%eax),%eax
  802fbd:	85 c0                	test   %eax,%eax
  802fbf:	74 11                	je     802fd2 <free_block+0xdb>
  802fc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc4:	8b 40 06             	mov    0x6(%eax),%eax
  802fc7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fca:	8b 52 02             	mov    0x2(%edx),%edx
  802fcd:	89 50 02             	mov    %edx,0x2(%eax)
  802fd0:	eb 19                	jmp    802feb <free_block+0xf4>
  802fd2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd5:	8a 00                	mov    (%eax),%al
  802fd7:	0f b6 d0             	movzbl %al,%edx
  802fda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdd:	8b 40 02             	mov    0x2(%eax),%eax
  802fe0:	c1 e2 04             	shl    $0x4,%edx
  802fe3:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fe9:	89 02                	mov    %eax,(%edx)
  802feb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fee:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803002:	8a 00                	mov    (%eax),%al
  803004:	0f b6 c0             	movzbl %al,%eax
  803007:	89 c2                	mov    %eax,%edx
  803009:	c1 e2 04             	shl    $0x4,%edx
  80300c:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803012:	8b 12                	mov    (%edx),%edx
  803014:	4a                   	dec    %edx
  803015:	c1 e0 04             	shl    $0x4,%eax
  803018:	05 6c 50 80 00       	add    $0x80506c,%eax
  80301d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80301f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803022:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803025:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803028:	8a 00                	mov    (%eax),%al
  80302a:	8d 50 01             	lea    0x1(%eax),%edx
  80302d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803030:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803035:	8a 00                	mov    (%eax),%al
  803037:	3c 0b                	cmp    $0xb,%al
  803039:	0f 86 d9 fe ff ff    	jbe    802f18 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80303f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803042:	8a 00                	mov    (%eax),%al
  803044:	3c 0b                	cmp    $0xb,%al
  803046:	76 1c                	jbe    803064 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803048:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80304b:	83 c0 0a             	add    $0xa,%eax
  80304e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803051:	83 ec 0c             	sub    $0xc,%esp
  803054:	ff 75 e0             	pushl  -0x20(%ebp)
  803057:	e8 19 ed ff ff       	call   801d75 <delete_buddy_space>
  80305c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80305f:	e9 af 00 00 00       	jmp    803113 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803064:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803068:	75 17                	jne    803081 <free_block+0x18a>
  80306a:	83 ec 04             	sub    $0x4,%esp
  80306d:	68 98 40 80 00       	push   $0x804098
  803072:	68 8d 00 00 00       	push   $0x8d
  803077:	68 bb 40 80 00       	push   $0x8040bb
  80307c:	e8 67 d9 ff ff       	call   8009e8 <_panic>
  803081:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803084:	8a 00                	mov    (%eax),%al
  803086:	0f b6 c0             	movzbl %al,%eax
  803089:	c1 e0 04             	shl    $0x4,%eax
  80308c:	05 60 50 80 00       	add    $0x805060,%eax
  803091:	8b 10                	mov    (%eax),%edx
  803093:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803096:	89 50 02             	mov    %edx,0x2(%eax)
  803099:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309c:	8b 40 02             	mov    0x2(%eax),%eax
  80309f:	85 c0                	test   %eax,%eax
  8030a1:	74 1a                	je     8030bd <free_block+0x1c6>
  8030a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	0f b6 c0             	movzbl %al,%eax
  8030ab:	c1 e0 04             	shl    $0x4,%eax
  8030ae:	05 60 50 80 00       	add    $0x805060,%eax
  8030b3:	8b 00                	mov    (%eax),%eax
  8030b5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030b8:	89 50 06             	mov    %edx,0x6(%eax)
  8030bb:	eb 16                	jmp    8030d3 <free_block+0x1dc>
  8030bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c0:	8a 00                	mov    (%eax),%al
  8030c2:	0f b6 c0             	movzbl %al,%eax
  8030c5:	c1 e0 04             	shl    $0x4,%eax
  8030c8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d1:	89 02                	mov    %eax,(%edx)
  8030d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d6:	8a 00                	mov    (%eax),%al
  8030d8:	0f b6 c0             	movzbl %al,%eax
  8030db:	c1 e0 04             	shl    $0x4,%eax
  8030de:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e7:	89 02                	mov    %eax,(%edx)
  8030e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f6:	8a 00                	mov    (%eax),%al
  8030f8:	0f b6 c0             	movzbl %al,%eax
  8030fb:	89 c2                	mov    %eax,%edx
  8030fd:	c1 e2 04             	shl    $0x4,%edx
  803100:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803106:	8b 12                	mov    (%edx),%edx
  803108:	42                   	inc    %edx
  803109:	c1 e0 04             	shl    $0x4,%eax
  80310c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803111:	89 10                	mov    %edx,(%eax)
}
  803113:	90                   	nop
  803114:	c9                   	leave  
  803115:	c3                   	ret    

00803116 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803116:	55                   	push   %ebp
  803117:	89 e5                	mov    %esp,%ebp
  803119:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80311c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803120:	75 13                	jne    803135 <realloc_block+0x1f>
  803122:	83 ec 0c             	sub    $0xc,%esp
  803125:	ff 75 0c             	pushl  0xc(%ebp)
  803128:	e8 14 f9 ff ff       	call   802a41 <alloc_block>
  80312d:	83 c4 10             	add    $0x10,%esp
  803130:	e9 a7 03 00 00       	jmp    8034dc <realloc_block+0x3c6>
	if(newSize==0){
  803135:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803139:	75 18                	jne    803153 <realloc_block+0x3d>
		free_block(va);
  80313b:	83 ec 0c             	sub    $0xc,%esp
  80313e:	ff 75 08             	pushl  0x8(%ebp)
  803141:	e8 b1 fd ff ff       	call   802ef7 <free_block>
  803146:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803149:	b8 00 00 00 00       	mov    $0x0,%eax
  80314e:	e9 89 03 00 00       	jmp    8034dc <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803153:	8b 45 08             	mov    0x8(%ebp),%eax
  803156:	83 e8 0a             	sub    $0xa,%eax
  803159:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80315c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80315f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803162:	8b 45 0c             	mov    0xc(%ebp),%eax
  803165:	83 c0 0a             	add    $0xa,%eax
  803168:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80316b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803172:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803179:	eb 1e                	jmp    803199 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80317b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317e:	ba 01 00 00 00       	mov    $0x1,%edx
  803183:	88 c1                	mov    %al,%cl
  803185:	d3 e2                	shl    %cl,%edx
  803187:	89 d0                	mov    %edx,%eax
  803189:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80318c:	72 08                	jb     803196 <realloc_block+0x80>
			needed_level=i;
  80318e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803191:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803194:	eb 09                	jmp    80319f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803196:	ff 45 f0             	incl   -0x10(%ebp)
  803199:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80319d:	7e dc                	jle    80317b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80319f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8031a3:	75 0a                	jne    8031af <realloc_block+0x99>
  8031a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8031aa:	e9 2d 03 00 00       	jmp    8034dc <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8031af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b2:	8a 00                	mov    (%eax),%al
  8031b4:	0f b6 c0             	movzbl %al,%eax
  8031b7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031ba:	0f 8c 0b 01 00 00    	jl     8032cb <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8031c0:	e9 ed 00 00 00       	jmp    8032b2 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8031c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c8:	8a 00                	mov    (%eax),%al
  8031ca:	0f b6 c0             	movzbl %al,%eax
  8031cd:	48                   	dec    %eax
  8031ce:	ba 01 00 00 00       	mov    $0x1,%edx
  8031d3:	88 c1                	mov    %al,%cl
  8031d5:	d3 e2                	shl    %cl,%edx
  8031d7:	89 d0                	mov    %edx,%eax
  8031d9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031dc:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031df:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031e2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e8:	8a 00                	mov    (%eax),%al
  8031ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f5:	8a 10                	mov    (%eax),%dl
  8031f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031fa:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803203:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803207:	75 17                	jne    803220 <realloc_block+0x10a>
  803209:	83 ec 04             	sub    $0x4,%esp
  80320c:	68 98 40 80 00       	push   $0x804098
  803211:	68 b4 00 00 00       	push   $0xb4
  803216:	68 bb 40 80 00       	push   $0x8040bb
  80321b:	e8 c8 d7 ff ff       	call   8009e8 <_panic>
  803220:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803223:	8a 00                	mov    (%eax),%al
  803225:	0f b6 c0             	movzbl %al,%eax
  803228:	c1 e0 04             	shl    $0x4,%eax
  80322b:	05 60 50 80 00       	add    $0x805060,%eax
  803230:	8b 10                	mov    (%eax),%edx
  803232:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803235:	89 50 02             	mov    %edx,0x2(%eax)
  803238:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80323b:	8b 40 02             	mov    0x2(%eax),%eax
  80323e:	85 c0                	test   %eax,%eax
  803240:	74 1a                	je     80325c <realloc_block+0x146>
  803242:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803245:	8a 00                	mov    (%eax),%al
  803247:	0f b6 c0             	movzbl %al,%eax
  80324a:	c1 e0 04             	shl    $0x4,%eax
  80324d:	05 60 50 80 00       	add    $0x805060,%eax
  803252:	8b 00                	mov    (%eax),%eax
  803254:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803257:	89 50 06             	mov    %edx,0x6(%eax)
  80325a:	eb 16                	jmp    803272 <realloc_block+0x15c>
  80325c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80325f:	8a 00                	mov    (%eax),%al
  803261:	0f b6 c0             	movzbl %al,%eax
  803264:	c1 e0 04             	shl    $0x4,%eax
  803267:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80326d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803270:	89 02                	mov    %eax,(%edx)
  803272:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803275:	8a 00                	mov    (%eax),%al
  803277:	0f b6 c0             	movzbl %al,%eax
  80327a:	c1 e0 04             	shl    $0x4,%eax
  80327d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803283:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803286:	89 02                	mov    %eax,(%edx)
  803288:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80328b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803292:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803295:	8a 00                	mov    (%eax),%al
  803297:	0f b6 c0             	movzbl %al,%eax
  80329a:	89 c2                	mov    %eax,%edx
  80329c:	c1 e2 04             	shl    $0x4,%edx
  80329f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032a5:	8b 12                	mov    (%edx),%edx
  8032a7:	42                   	inc    %edx
  8032a8:	c1 e0 04             	shl    $0x4,%eax
  8032ab:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032b0:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8032b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b5:	8a 00                	mov    (%eax),%al
  8032b7:	0f b6 c0             	movzbl %al,%eax
  8032ba:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032bd:	0f 8f 02 ff ff ff    	jg     8031c5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8032c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c6:	e9 11 02 00 00       	jmp    8034dc <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8032cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032ce:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032d4:	8a 00                	mov    (%eax),%al
  8032d6:	0f b6 c0             	movzbl %al,%eax
  8032d9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032dc:	eb 42                	jmp    803320 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032e1:	ba 01 00 00 00       	mov    $0x1,%edx
  8032e6:	88 c1                	mov    %al,%cl
  8032e8:	d3 e2                	shl    %cl,%edx
  8032ea:	89 d0                	mov    %edx,%eax
  8032ec:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032ef:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032f2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032f8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032fb:	8a 40 01             	mov    0x1(%eax),%al
  8032fe:	3c 01                	cmp    $0x1,%al
  803300:	75 26                	jne    803328 <realloc_block+0x212>
  803302:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803305:	8a 00                	mov    (%eax),%al
  803307:	0f b6 c0             	movzbl %al,%eax
  80330a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80330d:	75 19                	jne    803328 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80330f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803312:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803315:	73 06                	jae    80331d <realloc_block+0x207>
  803317:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80331a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80331d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803320:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803323:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803326:	7c b6                	jl     8032de <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803328:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80332e:	0f 85 56 01 00 00    	jne    80348a <realloc_block+0x374>
		check_address=address;
  803334:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803337:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80333a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80333d:	8a 00                	mov    (%eax),%al
  80333f:	0f b6 c0             	movzbl %al,%eax
  803342:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803345:	e9 e4 00 00 00       	jmp    80342e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80334a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334d:	ba 01 00 00 00       	mov    $0x1,%edx
  803352:	88 c1                	mov    %al,%cl
  803354:	d3 e2                	shl    %cl,%edx
  803356:	89 d0                	mov    %edx,%eax
  803358:	33 45 ec             	xor    -0x14(%ebp),%eax
  80335b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80335e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803361:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803364:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803368:	75 17                	jne    803381 <realloc_block+0x26b>
  80336a:	83 ec 04             	sub    $0x4,%esp
  80336d:	68 d3 40 80 00       	push   $0x8040d3
  803372:	68 ca 00 00 00       	push   $0xca
  803377:	68 bb 40 80 00       	push   $0x8040bb
  80337c:	e8 67 d6 ff ff       	call   8009e8 <_panic>
  803381:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803384:	8b 40 02             	mov    0x2(%eax),%eax
  803387:	85 c0                	test   %eax,%eax
  803389:	74 11                	je     80339c <realloc_block+0x286>
  80338b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80338e:	8b 40 02             	mov    0x2(%eax),%eax
  803391:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803394:	8b 52 06             	mov    0x6(%edx),%edx
  803397:	89 50 06             	mov    %edx,0x6(%eax)
  80339a:	eb 19                	jmp    8033b5 <realloc_block+0x29f>
  80339c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80339f:	8a 00                	mov    (%eax),%al
  8033a1:	0f b6 d0             	movzbl %al,%edx
  8033a4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a7:	8b 40 06             	mov    0x6(%eax),%eax
  8033aa:	c1 e2 04             	shl    $0x4,%edx
  8033ad:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8033b3:	89 02                	mov    %eax,(%edx)
  8033b5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b8:	8b 40 06             	mov    0x6(%eax),%eax
  8033bb:	85 c0                	test   %eax,%eax
  8033bd:	74 11                	je     8033d0 <realloc_block+0x2ba>
  8033bf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c2:	8b 40 06             	mov    0x6(%eax),%eax
  8033c5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033c8:	8b 52 02             	mov    0x2(%edx),%edx
  8033cb:	89 50 02             	mov    %edx,0x2(%eax)
  8033ce:	eb 19                	jmp    8033e9 <realloc_block+0x2d3>
  8033d0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d3:	8a 00                	mov    (%eax),%al
  8033d5:	0f b6 d0             	movzbl %al,%edx
  8033d8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033db:	8b 40 02             	mov    0x2(%eax),%eax
  8033de:	c1 e2 04             	shl    $0x4,%edx
  8033e1:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033e7:	89 02                	mov    %eax,(%edx)
  8033e9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ec:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033f3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033f6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033fd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803400:	8a 00                	mov    (%eax),%al
  803402:	0f b6 c0             	movzbl %al,%eax
  803405:	89 c2                	mov    %eax,%edx
  803407:	c1 e2 04             	shl    $0x4,%edx
  80340a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803410:	8b 12                	mov    (%edx),%edx
  803412:	4a                   	dec    %edx
  803413:	c1 e0 04             	shl    $0x4,%eax
  803416:	05 6c 50 80 00       	add    $0x80506c,%eax
  80341b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80341d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803420:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803423:	73 06                	jae    80342b <realloc_block+0x315>
  803425:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803428:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80342b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80342e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803431:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803434:	0f 8c 10 ff ff ff    	jl     80334a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80343a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80343d:	83 c0 0a             	add    $0xa,%eax
  803440:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803443:	8b 45 08             	mov    0x8(%ebp),%eax
  803446:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803449:	74 23                	je     80346e <realloc_block+0x358>
  80344b:	83 ec 0c             	sub    $0xc,%esp
  80344e:	ff 75 08             	pushl  0x8(%ebp)
  803451:	e8 bb f5 ff ff       	call   802a11 <get_block_size>
  803456:	83 c4 10             	add    $0x10,%esp
  803459:	83 e8 0a             	sub    $0xa,%eax
  80345c:	83 ec 04             	sub    $0x4,%esp
  80345f:	50                   	push   %eax
  803460:	ff 75 08             	pushl  0x8(%ebp)
  803463:	ff 75 c0             	pushl  -0x40(%ebp)
  803466:	e8 2d e2 ff ff       	call   801698 <memmove>
  80346b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80346e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803471:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803474:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803477:	88 c2                	mov    %al,%dl
  803479:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80347c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80347e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803481:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803485:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803488:	eb 52                	jmp    8034dc <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80348a:	83 ec 0c             	sub    $0xc,%esp
  80348d:	ff 75 0c             	pushl  0xc(%ebp)
  803490:	e8 ac f5 ff ff       	call   802a41 <alloc_block>
  803495:	83 c4 10             	add    $0x10,%esp
  803498:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80349b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80349f:	74 36                	je     8034d7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034a1:	83 ec 0c             	sub    $0xc,%esp
  8034a4:	ff 75 08             	pushl  0x8(%ebp)
  8034a7:	e8 65 f5 ff ff       	call   802a11 <get_block_size>
  8034ac:	83 c4 10             	add    $0x10,%esp
  8034af:	83 e8 0a             	sub    $0xa,%eax
  8034b2:	83 ec 04             	sub    $0x4,%esp
  8034b5:	50                   	push   %eax
  8034b6:	ff 75 08             	pushl  0x8(%ebp)
  8034b9:	ff 75 b8             	pushl  -0x48(%ebp)
  8034bc:	e8 5f e1 ff ff       	call   801620 <memcpy>
  8034c1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8034c4:	83 ec 0c             	sub    $0xc,%esp
  8034c7:	ff 75 08             	pushl  0x8(%ebp)
  8034ca:	e8 28 fa ff ff       	call   802ef7 <free_block>
  8034cf:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034d2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034d5:	eb 05                	jmp    8034dc <realloc_block+0x3c6>
	}
	return NULL;
  8034d7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034dc:	c9                   	leave  
  8034dd:	c3                   	ret    
  8034de:	66 90                	xchg   %ax,%ax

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
