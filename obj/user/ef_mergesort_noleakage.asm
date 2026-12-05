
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
  800041:	e8 9d 23 00 00       	call   8023e3 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 36 80 00       	push   $0x803660
  80004e:	e8 63 0c 00 00       	call   800cb6 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 36 80 00       	push   $0x803662
  80005e:	e8 53 0c 00 00       	call   800cb6 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 78 36 80 00       	push   $0x803678
  80006e:	e8 43 0c 00 00       	call   800cb6 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 36 80 00       	push   $0x803662
  80007e:	e8 33 0c 00 00       	call   800cb6 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 36 80 00       	push   $0x803660
  80008e:	e8 23 0c 00 00       	call   800cb6 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		cprintf("Enter the number of elements: ");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 90 36 80 00       	push   $0x803690
  80009e:	e8 13 0c 00 00       	call   800cb6 <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 2000 ;
  8000a6:	c7 45 f0 d0 07 00 00 	movl   $0x7d0,-0x10(%ebp)
		cprintf("%d\n", NumOfElements) ;
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b3:	68 af 36 80 00       	push   $0x8036af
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
  8000d8:	68 b4 36 80 00       	push   $0x8036b4
  8000dd:	e8 d4 0b 00 00       	call   800cb6 <cprintf>
  8000e2:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 d6 36 80 00       	push   $0x8036d6
  8000ed:	e8 c4 0b 00 00       	call   800cb6 <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000f5:	83 ec 0c             	sub    $0xc,%esp
  8000f8:	68 e4 36 80 00       	push   $0x8036e4
  8000fd:	e8 b4 0b 00 00       	call   800cb6 <cprintf>
  800102:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 f3 36 80 00       	push   $0x8036f3
  80010d:	e8 a4 0b 00 00       	call   800cb6 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	68 03 37 80 00       	push   $0x803703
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
  800158:	e8 a0 22 00 00       	call   8023fd <sys_unlock_cons>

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
  8001cd:	e8 11 22 00 00       	call   8023e3 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	68 0c 37 80 00       	push   $0x80370c
  8001da:	e8 d7 0a 00 00       	call   800cb6 <cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001e2:	e8 16 22 00 00       	call   8023fd <sys_unlock_cons>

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
  800204:	68 40 37 80 00       	push   $0x803740
  800209:	6a 4e                	push   $0x4e
  80020b:	68 62 37 80 00       	push   $0x803762
  800210:	e8 d3 07 00 00       	call   8009e8 <_panic>
		else
		{
			sys_lock_cons();
  800215:	e8 c9 21 00 00       	call   8023e3 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 80 37 80 00       	push   $0x803780
  800222:	e8 8f 0a 00 00       	call   800cb6 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 b4 37 80 00       	push   $0x8037b4
  800232:	e8 7f 0a 00 00       	call   800cb6 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	68 e8 37 80 00       	push   $0x8037e8
  800242:	e8 6f 0a 00 00       	call   800cb6 <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80024a:	e8 ae 21 00 00       	call   8023fd <sys_unlock_cons>
		}

		free(Elements) ;
  80024f:	83 ec 0c             	sub    $0xc,%esp
  800252:	ff 75 ec             	pushl  -0x14(%ebp)
  800255:	e8 94 1d 00 00       	call   801fee <free>
  80025a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80025d:	e8 81 21 00 00       	call   8023e3 <sys_lock_cons>
			Chose = 0 ;
  800262:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800266:	eb 3e                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	68 1a 38 80 00       	push   $0x80381a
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
  8002b2:	e8 46 21 00 00       	call   8023fd <sys_unlock_cons>

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002c1:	e8 9d 24 00 00       	call   802763 <inctst>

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
  800458:	68 60 36 80 00       	push   $0x803660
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
  80047a:	68 38 38 80 00       	push   $0x803838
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
  8004a8:	68 af 36 80 00       	push   $0x8036af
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
  800710:	e8 d9 18 00 00       	call   801fee <free>
  800715:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800718:	83 ec 0c             	sub    $0xc,%esp
  80071b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80071e:	e8 cb 18 00 00       	call   801fee <free>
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
  80073d:	e8 e9 1d 00 00       	call   80252b <sys_cputc>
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
  80074e:	e8 77 1c 00 00       	call   8023ca <sys_cgetc>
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
  800777:	e8 df 1e 00 00       	call   80265b <sys_getenvindex>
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
  8007e8:	bb bb 39 80 00       	mov    $0x8039bb,%ebx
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
  800820:	e8 36 20 00 00       	call   80285b <sys_utilities>
  800825:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800828:	e8 b6 1b 00 00       	call   8023e3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80082d:	83 ec 0c             	sub    $0xc,%esp
  800830:	68 58 38 80 00       	push   $0x803858
  800835:	e8 7c 04 00 00       	call   800cb6 <cprintf>
  80083a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80083d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 58                	je     80089c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800844:	e8 30 20 00 00       	call   802879 <sys_get_optimal_num_faults>
  800849:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80084c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800852:	bb 1f 3a 80 00       	mov    $0x803a1f,%ebx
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
  80087f:	e8 d7 1f 00 00       	call   80285b <sys_utilities>
  800884:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800887:	83 ec 08             	sub    $0x8,%esp
  80088a:	ff 75 dc             	pushl  -0x24(%ebp)
  80088d:	68 80 38 80 00       	push   $0x803880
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
  8008b7:	68 a4 38 80 00       	push   $0x8038a4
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
  8008e8:	68 d0 38 80 00       	push   $0x8038d0
  8008ed:	e8 c4 03 00 00       	call   800cb6 <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008f5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	50                   	push   %eax
  800904:	68 2d 39 80 00       	push   $0x80392d
  800909:	e8 a8 03 00 00       	call   800cb6 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800911:	83 ec 0c             	sub    $0xc,%esp
  800914:	68 46 39 80 00       	push   $0x803946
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
  800943:	68 62 39 80 00       	push   $0x803962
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
  80095c:	68 71 39 80 00       	push   $0x803971
  800961:	e8 50 03 00 00       	call   800cb6 <cprintf>
  800966:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800969:	a1 24 50 80 00       	mov    0x805024,%eax
  80096e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800974:	83 ec 08             	sub    $0x8,%esp
  800977:	50                   	push   %eax
  800978:	68 78 39 80 00       	push   $0x803978
  80097d:	e8 34 03 00 00       	call   800cb6 <cprintf>
  800982:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800985:	a1 24 50 80 00       	mov    0x805024,%eax
  80098a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800990:	83 ec 08             	sub    $0x8,%esp
  800993:	50                   	push   %eax
  800994:	68 98 39 80 00       	push   $0x803998
  800999:	e8 18 03 00 00       	call   800cb6 <cprintf>
  80099e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009a1:	83 ec 0c             	sub    $0xc,%esp
  8009a4:	68 58 38 80 00       	push   $0x803858
  8009a9:	e8 08 03 00 00       	call   800cb6 <cprintf>
  8009ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009b1:	e8 47 1a 00 00       	call   8023fd <sys_unlock_cons>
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
  8009cf:	e8 53 1c 00 00       	call   802627 <sys_destroy_env>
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
  8009e0:	e8 a8 1c 00 00       	call   80268d <sys_exit_env>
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
  800a09:	68 84 3a 80 00       	push   $0x803a84
  800a0e:	e8 a3 02 00 00       	call   800cb6 <cprintf>
  800a13:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a16:	a1 04 50 80 00       	mov    0x805004,%eax
  800a1b:	83 ec 0c             	sub    $0xc,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	ff 75 08             	pushl  0x8(%ebp)
  800a24:	50                   	push   %eax
  800a25:	68 8c 3a 80 00       	push   $0x803a8c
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
  800a4b:	68 b4 3a 80 00       	push   $0x803ab4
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
  800a7a:	68 b8 3a 80 00       	push   $0x803ab8
  800a7f:	6a 26                	push   $0x26
  800a81:	68 04 3b 80 00       	push   $0x803b04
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
  800b4f:	68 10 3b 80 00       	push   $0x803b10
  800b54:	6a 3a                	push   $0x3a
  800b56:	68 04 3b 80 00       	push   $0x803b04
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
  800bc2:	68 64 3b 80 00       	push   $0x803b64
  800bc7:	6a 44                	push   $0x44
  800bc9:	68 04 3b 80 00       	push   $0x803b04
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
  800c21:	e8 79 17 00 00       	call   80239f <sys_cputs>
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
  800c9f:	e8 fb 16 00 00       	call   80239f <sys_cputs>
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
  800d2e:	e8 b0 16 00 00       	call   8023e3 <sys_lock_cons>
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
  800d4e:	e8 aa 16 00 00       	call   8023fd <sys_unlock_cons>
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
  800d98:	e8 53 26 00 00       	call   8033f0 <__udivdi3>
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
  800de8:	e8 13 27 00 00       	call   803500 <__umoddi3>
  800ded:	83 c4 10             	add    $0x10,%esp
  800df0:	05 d4 3d 80 00       	add    $0x803dd4,%eax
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
  800f43:	8b 04 85 f8 3d 80 00 	mov    0x803df8(,%eax,4),%eax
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
  801024:	8b 34 9d 40 3c 80 00 	mov    0x803c40(,%ebx,4),%esi
  80102b:	85 f6                	test   %esi,%esi
  80102d:	75 19                	jne    801048 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102f:	53                   	push   %ebx
  801030:	68 e5 3d 80 00       	push   $0x803de5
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
  801049:	68 ee 3d 80 00       	push   $0x803dee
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
  801076:	be f1 3d 80 00       	mov    $0x803df1,%esi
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
  801baa:	e8 38 0d 00 00       	call   8028e7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801baf:	e8 e2 0b 00 00       	call   802796 <sys_get_uheap_strategy>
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
  801c0f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c16:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c1b:	74 1d                	je     801c3a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c27:	8b 55 08             	mov    0x8(%ebp),%edx
  801c2a:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c31:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c38:	eb 0f                	jmp    801c49 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c44:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c49:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c53:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c58:	74 1d                	je     801c77 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c64:	8b 55 08             	mov    0x8(%ebp),%edx
  801c67:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801c6e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801c75:	eb 0f                	jmp    801c86 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c77:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c81:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c86:	8b 45 08             	mov    0x8(%ebp),%eax
  801c89:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801c90:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c94:	8b 45 08             	mov    0x8(%ebp),%eax
  801c97:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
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
  801cae:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801cb5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cbc:	75 1a                	jne    801cd8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cbe:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801cc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc7:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801cce:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd1:	a3 08 50 80 00       	mov    %eax,0x805008
  801cd6:	eb 21                	jmp    801cf9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cdb:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801ce2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce5:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801cec:	8b 45 08             	mov    0x8(%ebp),%eax
  801cef:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfc:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d03:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d08:	74 16                	je     801d20 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d14:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d17:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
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
  801d65:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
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
  801d8c:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801d93:	00 00 00 00 
	free(va);
  801d97:	83 ec 0c             	sub    $0xc,%esp
  801d9a:	ff 75 08             	pushl  0x8(%ebp)
  801d9d:	e8 4c 02 00 00       	call   801fee <free>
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
  801dbe:	e9 29 02 00 00       	jmp    801fec <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801dc3:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801dca:	77 13                	ja     801ddf <malloc+0x37>
  801dcc:	83 ec 0c             	sub    $0xc,%esp
  801dcf:	ff 75 08             	pushl  0x8(%ebp)
  801dd2:	e8 ca 0b 00 00       	call   8029a1 <alloc_block>
  801dd7:	83 c4 10             	add    $0x10,%esp
  801dda:	e9 0d 02 00 00       	jmp    801fec <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ddf:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801de6:	76 0a                	jbe    801df2 <malloc+0x4a>
  801de8:	b8 00 00 00 00       	mov    $0x0,%eax
  801ded:	e9 fa 01 00 00       	jmp    801fec <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801df2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801df9:	8b 55 08             	mov    0x8(%ebp),%edx
  801dfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dff:	01 d0                	add    %edx,%eax
  801e01:	48                   	dec    %eax
  801e02:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e08:	ba 00 00 00 00       	mov    $0x0,%edx
  801e0d:	f7 75 ec             	divl   -0x14(%ebp)
  801e10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e13:	29 d0                	sub    %edx,%eax
  801e15:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801e18:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e1f:	a1 08 50 80 00       	mov    0x805008,%eax
  801e24:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e27:	eb 4b                	jmp    801e74 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801e29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e33:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e36:	75 08                	jne    801e40 <malloc+0x98>
			mx = cur;
  801e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e3e:	eb 3d                	jmp    801e7d <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e40:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e47:	74 18                	je     801e61 <malloc+0xb9>
  801e49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e4c:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801e53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e56:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e5d:	39 c2                	cmp    %eax,%edx
  801e5f:	73 06                	jae    801e67 <malloc+0xbf>
  801e61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e64:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e6a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e71:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e74:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e7b:	75 ac                	jne    801e29 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e7d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e84:	0f 84 a3 00 00 00    	je     801f2d <malloc+0x185>
  801e8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e8d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e94:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e97:	0f 86 90 00 00 00    	jbe    801f2d <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e9d:	83 ec 0c             	sub    $0xc,%esp
  801ea0:	ff 75 f0             	pushl  -0x10(%ebp)
  801ea3:	e8 51 fd ff ff       	call   801bf9 <ugetaddr>
  801ea8:	83 c4 10             	add    $0x10,%esp
  801eab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801eae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801eb8:	2b 45 08             	sub    0x8(%ebp),%eax
  801ebb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ebe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec1:	c1 e8 0c             	shr    $0xc,%eax
  801ec4:	89 c2                	mov    %eax,%edx
  801ec6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec9:	01 d0                	add    %edx,%eax
  801ecb:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ece:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed1:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ed8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801edb:	83 ec 0c             	sub    $0xc,%esp
  801ede:	ff 75 f0             	pushl  -0x10(%ebp)
  801ee1:	e8 23 fd ff ff       	call   801c09 <uremgap>
  801ee6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ee9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eec:	8b 55 08             	mov    0x8(%ebp),%edx
  801eef:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801ef6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ef9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801efc:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801f03:	83 ec 08             	sub    $0x8,%esp
  801f06:	ff 75 dc             	pushl  -0x24(%ebp)
  801f09:	ff 75 d8             	pushl  -0x28(%ebp)
  801f0c:	e8 94 fd ff ff       	call   801ca5 <uaddgap>
  801f11:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f14:	83 ec 08             	sub    $0x8,%esp
  801f17:	ff 75 08             	pushl  0x8(%ebp)
  801f1a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f1d:	e8 a9 09 00 00       	call   8028cb <sys_allocate_user_mem>
  801f22:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f28:	e9 bf 00 00 00       	jmp    801fec <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f2d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f34:	74 51                	je     801f87 <malloc+0x1df>
  801f36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f39:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f40:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f43:	75 42                	jne    801f87 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f45:	83 ec 0c             	sub    $0xc,%esp
  801f48:	ff 75 f0             	pushl  -0x10(%ebp)
  801f4b:	e8 a9 fc ff ff       	call   801bf9 <ugetaddr>
  801f50:	83 c4 10             	add    $0x10,%esp
  801f53:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f56:	83 ec 0c             	sub    $0xc,%esp
  801f59:	ff 75 f0             	pushl  -0x10(%ebp)
  801f5c:	e8 a8 fc ff ff       	call   801c09 <uremgap>
  801f61:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f67:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6a:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f71:	83 ec 08             	sub    $0x8,%esp
  801f74:	ff 75 08             	pushl  0x8(%ebp)
  801f77:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f7a:	e8 4c 09 00 00       	call   8028cb <sys_allocate_user_mem>
  801f7f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f85:	eb 65                	jmp    801fec <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f87:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f8c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f91:	29 c2                	sub    %eax,%edx
  801f93:	89 d0                	mov    %edx,%eax
  801f95:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f98:	73 07                	jae    801fa1 <malloc+0x1f9>
  801f9a:	b8 00 00 00 00       	mov    $0x0,%eax
  801f9f:	eb 4b                	jmp    801fec <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801fa1:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fa6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fa9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fac:	83 ec 0c             	sub    $0xc,%esp
  801faf:	50                   	push   %eax
  801fb0:	e8 25 fc ff ff       	call   801bda <ugetindex>
  801fb5:	83 c4 10             	add    $0x10,%esp
  801fb8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fbb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fbe:	8b 55 08             	mov    0x8(%ebp),%edx
  801fc1:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  801fc8:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fce:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd1:	01 d0                	add    %edx,%eax
  801fd3:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fd8:	83 ec 08             	sub    $0x8,%esp
  801fdb:	ff 75 08             	pushl  0x8(%ebp)
  801fde:	ff 75 d0             	pushl  -0x30(%ebp)
  801fe1:	e8 e5 08 00 00       	call   8028cb <sys_allocate_user_mem>
  801fe6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fe9:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fec:	c9                   	leave  
  801fed:	c3                   	ret    

00801fee <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fee:	55                   	push   %ebp
  801fef:	89 e5                	mov    %esp,%ebp
  801ff1:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ffa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ffd:	85 c0                	test   %eax,%eax
  801fff:	0f 89 fd 01 00 00    	jns    802202 <free+0x214>
  802005:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80200a:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80200d:	0f 83 ef 01 00 00    	jae    802202 <free+0x214>
  802013:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802017:	0f 84 e5 01 00 00    	je     802202 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80201d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802020:	50                   	push   %eax
  802021:	e8 b4 fb ff ff       	call   801bda <ugetindex>
  802026:	83 c4 04             	add    $0x4,%esp
  802029:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80202c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202f:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802036:	85 c0                	test   %eax,%eax
  802038:	74 13                	je     80204d <free+0x5f>
		free_block(virtual_address);
  80203a:	83 ec 0c             	sub    $0xc,%esp
  80203d:	ff 75 08             	pushl  0x8(%ebp)
  802040:	e8 12 0e 00 00       	call   802e57 <free_block>
  802045:	83 c4 10             	add    $0x10,%esp
		return;
  802048:	e9 b9 01 00 00       	jmp    802206 <free+0x218>
	}
	uint32 size = usz[index];
  80204d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802050:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802057:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80205a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80205d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802060:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802067:	a1 08 50 80 00       	mov    0x805008,%eax
  80206c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80206f:	eb 1b                	jmp    80208c <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802071:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802074:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802077:	73 1e                	jae    802097 <free+0xa9>
  802079:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80207f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802082:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802089:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80208c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802093:	75 dc                	jne    802071 <free+0x83>
  802095:	eb 01                	jmp    802098 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802097:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802098:	83 ec 08             	sub    $0x8,%esp
  80209b:	ff 75 e0             	pushl  -0x20(%ebp)
  80209e:	ff 75 f0             	pushl  -0x10(%ebp)
  8020a1:	e8 ff fb ff ff       	call   801ca5 <uaddgap>
  8020a6:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ac:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b9:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020c0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020c3:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020ca:	74 55                	je     802121 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cf:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020d6:	c1 e8 0c             	shr    $0xc,%eax
  8020d9:	89 c2                	mov    %eax,%edx
  8020db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020de:	01 d0                	add    %edx,%eax
  8020e0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020e3:	75 3c                	jne    802121 <free+0x133>
			usz[cur] += usz[nxt];
  8020e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e8:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8020ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020f9:	01 c2                	add    %eax,%edx
  8020fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fe:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  802105:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802108:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80210f:	00 00 00 00 
			uremgap(nxt);
  802113:	83 ec 0c             	sub    $0xc,%esp
  802116:	ff 75 dc             	pushl  -0x24(%ebp)
  802119:	e8 eb fa ff ff       	call   801c09 <uremgap>
  80211e:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802121:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802128:	74 5b                	je     802185 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80212a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802134:	c1 e8 0c             	shr    $0xc,%eax
  802137:	89 c2                	mov    %eax,%edx
  802139:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80213c:	01 d0                	add    %edx,%eax
  80213e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802141:	75 42                	jne    802185 <free+0x197>
			usz[prv] += usz[cur];
  802143:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802146:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80214d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802150:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802157:	01 c2                	add    %eax,%edx
  802159:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80215c:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802163:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802166:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80216d:	00 00 00 00 
			uremgap(cur);
  802171:	83 ec 0c             	sub    $0xc,%esp
  802174:	ff 75 e0             	pushl  -0x20(%ebp)
  802177:	e8 8d fa ff ff       	call   801c09 <uremgap>
  80217c:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80217f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802182:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802185:	83 ec 08             	sub    $0x8,%esp
  802188:	ff 75 e4             	pushl  -0x1c(%ebp)
  80218b:	ff 75 ec             	pushl  -0x14(%ebp)
  80218e:	e8 1c 07 00 00       	call   8028af <sys_free_user_mem>
  802193:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802196:	eb 5c                	jmp    8021f4 <free+0x206>
		uint32 tmp = ULastGap;
  802198:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80219d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021a0:	83 ec 0c             	sub    $0xc,%esp
  8021a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021a6:	e8 4e fa ff ff       	call   801bf9 <ugetaddr>
  8021ab:	83 c4 10             	add    $0x10,%esp
  8021ae:	89 c2                	mov    %eax,%edx
  8021b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021b3:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021ba:	01 c2                	add    %eax,%edx
  8021bc:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021c1:	39 c2                	cmp    %eax,%edx
  8021c3:	75 40                	jne    802205 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021c5:	83 ec 0c             	sub    $0xc,%esp
  8021c8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021cb:	e8 29 fa ff ff       	call   801bf9 <ugetaddr>
  8021d0:	83 c4 10             	add    $0x10,%esp
  8021d3:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021d8:	83 ec 0c             	sub    $0xc,%esp
  8021db:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021de:	e8 26 fa ff ff       	call   801c09 <uremgap>
  8021e3:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e9:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8021f0:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021f4:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021f9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021fe:	75 98                	jne    802198 <free+0x1aa>
  802200:	eb 04                	jmp    802206 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802202:	90                   	nop
  802203:	eb 01                	jmp    802206 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802205:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
  80220b:	83 ec 38             	sub    $0x38,%esp
  80220e:	8b 45 10             	mov    0x10(%ebp),%eax
  802211:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802214:	e8 82 f9 ff ff       	call   801b9b <uheap_init>
	if (size == 0) return NULL ;
  802219:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80221d:	75 0a                	jne    802229 <smalloc+0x21>
  80221f:	b8 00 00 00 00       	mov    $0x0,%eax
  802224:	e9 87 00 00 00       	jmp    8022b0 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802229:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802230:	8b 55 0c             	mov    0xc(%ebp),%edx
  802233:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802236:	01 d0                	add    %edx,%eax
  802238:	48                   	dec    %eax
  802239:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80223c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223f:	ba 00 00 00 00       	mov    $0x0,%edx
  802244:	f7 75 f4             	divl   -0xc(%ebp)
  802247:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224a:	29 d0                	sub    %edx,%eax
  80224c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80224f:	83 ec 0c             	sub    $0xc,%esp
  802252:	ff 75 ec             	pushl  -0x14(%ebp)
  802255:	e8 4e fb ff ff       	call   801da8 <malloc>
  80225a:	83 c4 10             	add    $0x10,%esp
  80225d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802260:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802264:	75 07                	jne    80226d <smalloc+0x65>
  802266:	b8 00 00 00 00       	mov    $0x0,%eax
  80226b:	eb 43                	jmp    8022b0 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80226d:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802271:	ff 75 e8             	pushl  -0x18(%ebp)
  802274:	50                   	push   %eax
  802275:	ff 75 0c             	pushl  0xc(%ebp)
  802278:	ff 75 08             	pushl  0x8(%ebp)
  80227b:	e8 eb 02 00 00       	call   80256b <sys_create_shared_object>
  802280:	83 c4 10             	add    $0x10,%esp
  802283:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802286:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80228a:	74 0c                	je     802298 <smalloc+0x90>
  80228c:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802290:	74 06                	je     802298 <smalloc+0x90>
  802292:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802296:	75 15                	jne    8022ad <smalloc+0xa5>
		free(va);
  802298:	83 ec 0c             	sub    $0xc,%esp
  80229b:	ff 75 e8             	pushl  -0x18(%ebp)
  80229e:	e8 4b fd ff ff       	call   801fee <free>
  8022a3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022a6:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ab:	eb 03                	jmp    8022b0 <smalloc+0xa8>
	}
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
  8022b8:	e8 de f8 ff ff       	call   801b9b <uheap_init>
	//==============================================================
	int size = 0;
  8022bd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c7:	83 ec 04             	sub    $0x4,%esp
  8022ca:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022cd:	52                   	push   %edx
  8022ce:	ff 75 0c             	pushl  0xc(%ebp)
  8022d1:	50                   	push   %eax
  8022d2:	e8 be 02 00 00       	call   802595 <sys_get_share_info>
  8022d7:	83 c4 10             	add    $0x10,%esp
  8022da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022dd:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022e1:	75 07                	jne    8022ea <sget+0x38>
  8022e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e8:	eb 6b                	jmp    802355 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8022ea:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f4:	89 c2                	mov    %eax,%edx
  8022f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f9:	01 d0                	add    %edx,%eax
  8022fb:	48                   	dec    %eax
  8022fc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802302:	ba 00 00 00 00       	mov    $0x0,%edx
  802307:	f7 75 f0             	divl   -0x10(%ebp)
  80230a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80230d:	29 d0                	sub    %edx,%eax
  80230f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802312:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802315:	83 ec 0c             	sub    $0xc,%esp
  802318:	50                   	push   %eax
  802319:	e8 8a fa ff ff       	call   801da8 <malloc>
  80231e:	83 c4 10             	add    $0x10,%esp
  802321:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802324:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802328:	75 07                	jne    802331 <sget+0x7f>
  80232a:	b8 00 00 00 00       	mov    $0x0,%eax
  80232f:	eb 24                	jmp    802355 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802331:	83 ec 08             	sub    $0x8,%esp
  802334:	ff 75 e8             	pushl  -0x18(%ebp)
  802337:	ff 75 f4             	pushl  -0xc(%ebp)
  80233a:	e8 74 02 00 00       	call   8025b3 <sys_get_shared_object>
  80233f:	83 c4 10             	add    $0x10,%esp
  802342:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802345:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802349:	75 05                	jne    802350 <sget+0x9e>
  80234b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80234e:	eb 05                	jmp    802355 <sget+0xa3>
	else return NULL;
  802350:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
  80235a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80235d:	83 ec 04             	sub    $0x4,%esp
  802360:	68 68 3f 80 00       	push   $0x803f68
  802365:	68 0f 01 00 00       	push   $0x10f
  80236a:	68 8c 3f 80 00       	push   $0x803f8c
  80236f:	e8 74 e6 ff ff       	call   8009e8 <_panic>

00802374 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
  802377:	57                   	push   %edi
  802378:	56                   	push   %esi
  802379:	53                   	push   %ebx
  80237a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80237d:	8b 45 08             	mov    0x8(%ebp),%eax
  802380:	8b 55 0c             	mov    0xc(%ebp),%edx
  802383:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802386:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802389:	8b 7d 18             	mov    0x18(%ebp),%edi
  80238c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80238f:	cd 30                	int    $0x30
  802391:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802394:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802397:	83 c4 10             	add    $0x10,%esp
  80239a:	5b                   	pop    %ebx
  80239b:	5e                   	pop    %esi
  80239c:	5f                   	pop    %edi
  80239d:	5d                   	pop    %ebp
  80239e:	c3                   	ret    

0080239f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80239f:	55                   	push   %ebp
  8023a0:	89 e5                	mov    %esp,%ebp
  8023a2:	83 ec 04             	sub    $0x4,%esp
  8023a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8023a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8023ab:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023ae:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b5:	6a 00                	push   $0x0
  8023b7:	51                   	push   %ecx
  8023b8:	52                   	push   %edx
  8023b9:	ff 75 0c             	pushl  0xc(%ebp)
  8023bc:	50                   	push   %eax
  8023bd:	6a 00                	push   $0x0
  8023bf:	e8 b0 ff ff ff       	call   802374 <syscall>
  8023c4:	83 c4 18             	add    $0x18,%esp
}
  8023c7:	90                   	nop
  8023c8:	c9                   	leave  
  8023c9:	c3                   	ret    

008023ca <sys_cgetc>:

int
sys_cgetc(void)
{
  8023ca:	55                   	push   %ebp
  8023cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023cd:	6a 00                	push   $0x0
  8023cf:	6a 00                	push   $0x0
  8023d1:	6a 00                	push   $0x0
  8023d3:	6a 00                	push   $0x0
  8023d5:	6a 00                	push   $0x0
  8023d7:	6a 02                	push   $0x2
  8023d9:	e8 96 ff ff ff       	call   802374 <syscall>
  8023de:	83 c4 18             	add    $0x18,%esp
}
  8023e1:	c9                   	leave  
  8023e2:	c3                   	ret    

008023e3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023e3:	55                   	push   %ebp
  8023e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 00                	push   $0x0
  8023ee:	6a 00                	push   $0x0
  8023f0:	6a 03                	push   $0x3
  8023f2:	e8 7d ff ff ff       	call   802374 <syscall>
  8023f7:	83 c4 18             	add    $0x18,%esp
}
  8023fa:	90                   	nop
  8023fb:	c9                   	leave  
  8023fc:	c3                   	ret    

008023fd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802400:	6a 00                	push   $0x0
  802402:	6a 00                	push   $0x0
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	6a 04                	push   $0x4
  80240c:	e8 63 ff ff ff       	call   802374 <syscall>
  802411:	83 c4 18             	add    $0x18,%esp
}
  802414:	90                   	nop
  802415:	c9                   	leave  
  802416:	c3                   	ret    

00802417 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802417:	55                   	push   %ebp
  802418:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80241a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241d:	8b 45 08             	mov    0x8(%ebp),%eax
  802420:	6a 00                	push   $0x0
  802422:	6a 00                	push   $0x0
  802424:	6a 00                	push   $0x0
  802426:	52                   	push   %edx
  802427:	50                   	push   %eax
  802428:	6a 08                	push   $0x8
  80242a:	e8 45 ff ff ff       	call   802374 <syscall>
  80242f:	83 c4 18             	add    $0x18,%esp
}
  802432:	c9                   	leave  
  802433:	c3                   	ret    

00802434 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802434:	55                   	push   %ebp
  802435:	89 e5                	mov    %esp,%ebp
  802437:	56                   	push   %esi
  802438:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802439:	8b 75 18             	mov    0x18(%ebp),%esi
  80243c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80243f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802442:	8b 55 0c             	mov    0xc(%ebp),%edx
  802445:	8b 45 08             	mov    0x8(%ebp),%eax
  802448:	56                   	push   %esi
  802449:	53                   	push   %ebx
  80244a:	51                   	push   %ecx
  80244b:	52                   	push   %edx
  80244c:	50                   	push   %eax
  80244d:	6a 09                	push   $0x9
  80244f:	e8 20 ff ff ff       	call   802374 <syscall>
  802454:	83 c4 18             	add    $0x18,%esp
}
  802457:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80245a:	5b                   	pop    %ebx
  80245b:	5e                   	pop    %esi
  80245c:	5d                   	pop    %ebp
  80245d:	c3                   	ret    

0080245e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80245e:	55                   	push   %ebp
  80245f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 00                	push   $0x0
  802469:	ff 75 08             	pushl  0x8(%ebp)
  80246c:	6a 0a                	push   $0xa
  80246e:	e8 01 ff ff ff       	call   802374 <syscall>
  802473:	83 c4 18             	add    $0x18,%esp
}
  802476:	c9                   	leave  
  802477:	c3                   	ret    

00802478 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802478:	55                   	push   %ebp
  802479:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	ff 75 0c             	pushl  0xc(%ebp)
  802484:	ff 75 08             	pushl  0x8(%ebp)
  802487:	6a 0b                	push   $0xb
  802489:	e8 e6 fe ff ff       	call   802374 <syscall>
  80248e:	83 c4 18             	add    $0x18,%esp
}
  802491:	c9                   	leave  
  802492:	c3                   	ret    

00802493 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802493:	55                   	push   %ebp
  802494:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 0c                	push   $0xc
  8024a2:	e8 cd fe ff ff       	call   802374 <syscall>
  8024a7:	83 c4 18             	add    $0x18,%esp
}
  8024aa:	c9                   	leave  
  8024ab:	c3                   	ret    

008024ac <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8024ac:	55                   	push   %ebp
  8024ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 0d                	push   $0xd
  8024bb:	e8 b4 fe ff ff       	call   802374 <syscall>
  8024c0:	83 c4 18             	add    $0x18,%esp
}
  8024c3:	c9                   	leave  
  8024c4:	c3                   	ret    

008024c5 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8024c5:	55                   	push   %ebp
  8024c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8024c8:	6a 00                	push   $0x0
  8024ca:	6a 00                	push   $0x0
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 0e                	push   $0xe
  8024d4:	e8 9b fe ff ff       	call   802374 <syscall>
  8024d9:	83 c4 18             	add    $0x18,%esp
}
  8024dc:	c9                   	leave  
  8024dd:	c3                   	ret    

008024de <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024de:	55                   	push   %ebp
  8024df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024e1:	6a 00                	push   $0x0
  8024e3:	6a 00                	push   $0x0
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 0f                	push   $0xf
  8024ed:	e8 82 fe ff ff       	call   802374 <syscall>
  8024f2:	83 c4 18             	add    $0x18,%esp
}
  8024f5:	c9                   	leave  
  8024f6:	c3                   	ret    

008024f7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024f7:	55                   	push   %ebp
  8024f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	ff 75 08             	pushl  0x8(%ebp)
  802505:	6a 10                	push   $0x10
  802507:	e8 68 fe ff ff       	call   802374 <syscall>
  80250c:	83 c4 18             	add    $0x18,%esp
}
  80250f:	c9                   	leave  
  802510:	c3                   	ret    

00802511 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802511:	55                   	push   %ebp
  802512:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 11                	push   $0x11
  802520:	e8 4f fe ff ff       	call   802374 <syscall>
  802525:	83 c4 18             	add    $0x18,%esp
}
  802528:	90                   	nop
  802529:	c9                   	leave  
  80252a:	c3                   	ret    

0080252b <sys_cputc>:

void
sys_cputc(const char c)
{
  80252b:	55                   	push   %ebp
  80252c:	89 e5                	mov    %esp,%ebp
  80252e:	83 ec 04             	sub    $0x4,%esp
  802531:	8b 45 08             	mov    0x8(%ebp),%eax
  802534:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802537:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	50                   	push   %eax
  802544:	6a 01                	push   $0x1
  802546:	e8 29 fe ff ff       	call   802374 <syscall>
  80254b:	83 c4 18             	add    $0x18,%esp
}
  80254e:	90                   	nop
  80254f:	c9                   	leave  
  802550:	c3                   	ret    

00802551 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802551:	55                   	push   %ebp
  802552:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 14                	push   $0x14
  802560:	e8 0f fe ff ff       	call   802374 <syscall>
  802565:	83 c4 18             	add    $0x18,%esp
}
  802568:	90                   	nop
  802569:	c9                   	leave  
  80256a:	c3                   	ret    

0080256b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80256b:	55                   	push   %ebp
  80256c:	89 e5                	mov    %esp,%ebp
  80256e:	83 ec 04             	sub    $0x4,%esp
  802571:	8b 45 10             	mov    0x10(%ebp),%eax
  802574:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802577:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80257a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80257e:	8b 45 08             	mov    0x8(%ebp),%eax
  802581:	6a 00                	push   $0x0
  802583:	51                   	push   %ecx
  802584:	52                   	push   %edx
  802585:	ff 75 0c             	pushl  0xc(%ebp)
  802588:	50                   	push   %eax
  802589:	6a 15                	push   $0x15
  80258b:	e8 e4 fd ff ff       	call   802374 <syscall>
  802590:	83 c4 18             	add    $0x18,%esp
}
  802593:	c9                   	leave  
  802594:	c3                   	ret    

00802595 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802595:	55                   	push   %ebp
  802596:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802598:	8b 55 10             	mov    0x10(%ebp),%edx
  80259b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 00                	push   $0x0
  8025a2:	52                   	push   %edx
  8025a3:	50                   	push   %eax
  8025a4:	ff 75 08             	pushl  0x8(%ebp)
  8025a7:	6a 16                	push   $0x16
  8025a9:	e8 c6 fd ff ff       	call   802374 <syscall>
  8025ae:	83 c4 18             	add    $0x18,%esp
}
  8025b1:	c9                   	leave  
  8025b2:	c3                   	ret    

008025b3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8025b3:	55                   	push   %ebp
  8025b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	52                   	push   %edx
  8025c3:	50                   	push   %eax
  8025c4:	6a 17                	push   $0x17
  8025c6:	e8 a9 fd ff ff       	call   802374 <syscall>
  8025cb:	83 c4 18             	add    $0x18,%esp
}
  8025ce:	c9                   	leave  
  8025cf:	c3                   	ret    

008025d0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025d0:	55                   	push   %ebp
  8025d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	52                   	push   %edx
  8025e0:	50                   	push   %eax
  8025e1:	6a 18                	push   $0x18
  8025e3:	e8 8c fd ff ff       	call   802374 <syscall>
  8025e8:	83 c4 18             	add    $0x18,%esp
}
  8025eb:	c9                   	leave  
  8025ec:	c3                   	ret    

008025ed <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025ed:	55                   	push   %ebp
  8025ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f3:	6a 00                	push   $0x0
  8025f5:	ff 75 14             	pushl  0x14(%ebp)
  8025f8:	ff 75 10             	pushl  0x10(%ebp)
  8025fb:	ff 75 0c             	pushl  0xc(%ebp)
  8025fe:	50                   	push   %eax
  8025ff:	6a 19                	push   $0x19
  802601:	e8 6e fd ff ff       	call   802374 <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
}
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	50                   	push   %eax
  80261a:	6a 1a                	push   $0x1a
  80261c:	e8 53 fd ff ff       	call   802374 <syscall>
  802621:	83 c4 18             	add    $0x18,%esp
}
  802624:	90                   	nop
  802625:	c9                   	leave  
  802626:	c3                   	ret    

00802627 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802627:	55                   	push   %ebp
  802628:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	50                   	push   %eax
  802636:	6a 1b                	push   $0x1b
  802638:	e8 37 fd ff ff       	call   802374 <syscall>
  80263d:	83 c4 18             	add    $0x18,%esp
}
  802640:	c9                   	leave  
  802641:	c3                   	ret    

00802642 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802642:	55                   	push   %ebp
  802643:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 05                	push   $0x5
  802651:	e8 1e fd ff ff       	call   802374 <syscall>
  802656:	83 c4 18             	add    $0x18,%esp
}
  802659:	c9                   	leave  
  80265a:	c3                   	ret    

0080265b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80265b:	55                   	push   %ebp
  80265c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 00                	push   $0x0
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 06                	push   $0x6
  80266a:	e8 05 fd ff ff       	call   802374 <syscall>
  80266f:	83 c4 18             	add    $0x18,%esp
}
  802672:	c9                   	leave  
  802673:	c3                   	ret    

00802674 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802674:	55                   	push   %ebp
  802675:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802677:	6a 00                	push   $0x0
  802679:	6a 00                	push   $0x0
  80267b:	6a 00                	push   $0x0
  80267d:	6a 00                	push   $0x0
  80267f:	6a 00                	push   $0x0
  802681:	6a 07                	push   $0x7
  802683:	e8 ec fc ff ff       	call   802374 <syscall>
  802688:	83 c4 18             	add    $0x18,%esp
}
  80268b:	c9                   	leave  
  80268c:	c3                   	ret    

0080268d <sys_exit_env>:


void sys_exit_env(void)
{
  80268d:	55                   	push   %ebp
  80268e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802690:	6a 00                	push   $0x0
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 1c                	push   $0x1c
  80269c:	e8 d3 fc ff ff       	call   802374 <syscall>
  8026a1:	83 c4 18             	add    $0x18,%esp
}
  8026a4:	90                   	nop
  8026a5:	c9                   	leave  
  8026a6:	c3                   	ret    

008026a7 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8026a7:	55                   	push   %ebp
  8026a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8026aa:	6a 00                	push   $0x0
  8026ac:	6a 00                	push   $0x0
  8026ae:	ff 75 10             	pushl  0x10(%ebp)
  8026b1:	ff 75 0c             	pushl  0xc(%ebp)
  8026b4:	ff 75 08             	pushl  0x8(%ebp)
  8026b7:	6a 13                	push   $0x13
  8026b9:	e8 b6 fc ff ff       	call   802374 <syscall>
  8026be:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c1:	90                   	nop
}
  8026c2:	c9                   	leave  
  8026c3:	c3                   	ret    

008026c4 <sys_rcr2>:
uint32 sys_rcr2()
{
  8026c4:	55                   	push   %ebp
  8026c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 1e                	push   $0x1e
  8026d3:	e8 9c fc ff ff       	call   802374 <syscall>
  8026d8:	83 c4 18             	add    $0x18,%esp
}
  8026db:	c9                   	leave  
  8026dc:	c3                   	ret    

008026dd <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026dd:	55                   	push   %ebp
  8026de:	89 e5                	mov    %esp,%ebp
  8026e0:	83 ec 04             	sub    $0x4,%esp
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026e9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 00                	push   $0x0
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	50                   	push   %eax
  8026f6:	6a 1f                	push   $0x1f
  8026f8:	e8 77 fc ff ff       	call   802374 <syscall>
  8026fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802700:	90                   	nop
}
  802701:	c9                   	leave  
  802702:	c3                   	ret    

00802703 <rsttst>:
void rsttst()
{
  802703:	55                   	push   %ebp
  802704:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802706:	6a 00                	push   $0x0
  802708:	6a 00                	push   $0x0
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 21                	push   $0x21
  802712:	e8 5d fc ff ff       	call   802374 <syscall>
  802717:	83 c4 18             	add    $0x18,%esp
	return ;
  80271a:	90                   	nop
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
  802720:	83 ec 04             	sub    $0x4,%esp
  802723:	8b 45 14             	mov    0x14(%ebp),%eax
  802726:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802729:	8b 55 18             	mov    0x18(%ebp),%edx
  80272c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802730:	52                   	push   %edx
  802731:	50                   	push   %eax
  802732:	ff 75 10             	pushl  0x10(%ebp)
  802735:	ff 75 0c             	pushl  0xc(%ebp)
  802738:	ff 75 08             	pushl  0x8(%ebp)
  80273b:	6a 20                	push   $0x20
  80273d:	e8 32 fc ff ff       	call   802374 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
	return ;
  802745:	90                   	nop
}
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <chktst>:
void chktst(uint32 n)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	6a 00                	push   $0x0
  802753:	ff 75 08             	pushl  0x8(%ebp)
  802756:	6a 22                	push   $0x22
  802758:	e8 17 fc ff ff       	call   802374 <syscall>
  80275d:	83 c4 18             	add    $0x18,%esp
	return ;
  802760:	90                   	nop
}
  802761:	c9                   	leave  
  802762:	c3                   	ret    

00802763 <inctst>:

void inctst()
{
  802763:	55                   	push   %ebp
  802764:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802766:	6a 00                	push   $0x0
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 23                	push   $0x23
  802772:	e8 fd fb ff ff       	call   802374 <syscall>
  802777:	83 c4 18             	add    $0x18,%esp
	return ;
  80277a:	90                   	nop
}
  80277b:	c9                   	leave  
  80277c:	c3                   	ret    

0080277d <gettst>:
uint32 gettst()
{
  80277d:	55                   	push   %ebp
  80277e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802780:	6a 00                	push   $0x0
  802782:	6a 00                	push   $0x0
  802784:	6a 00                	push   $0x0
  802786:	6a 00                	push   $0x0
  802788:	6a 00                	push   $0x0
  80278a:	6a 24                	push   $0x24
  80278c:	e8 e3 fb ff ff       	call   802374 <syscall>
  802791:	83 c4 18             	add    $0x18,%esp
}
  802794:	c9                   	leave  
  802795:	c3                   	ret    

00802796 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802796:	55                   	push   %ebp
  802797:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 25                	push   $0x25
  8027a5:	e8 ca fb ff ff       	call   802374 <syscall>
  8027aa:	83 c4 18             	add    $0x18,%esp
  8027ad:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8027b2:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8027b7:	c9                   	leave  
  8027b8:	c3                   	ret    

008027b9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8027b9:	55                   	push   %ebp
  8027ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8027bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bf:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 00                	push   $0x0
  8027cc:	ff 75 08             	pushl  0x8(%ebp)
  8027cf:	6a 26                	push   $0x26
  8027d1:	e8 9e fb ff ff       	call   802374 <syscall>
  8027d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d9:	90                   	nop
}
  8027da:	c9                   	leave  
  8027db:	c3                   	ret    

008027dc <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027dc:	55                   	push   %ebp
  8027dd:	89 e5                	mov    %esp,%ebp
  8027df:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027e0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027e3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ec:	6a 00                	push   $0x0
  8027ee:	53                   	push   %ebx
  8027ef:	51                   	push   %ecx
  8027f0:	52                   	push   %edx
  8027f1:	50                   	push   %eax
  8027f2:	6a 27                	push   $0x27
  8027f4:	e8 7b fb ff ff       	call   802374 <syscall>
  8027f9:	83 c4 18             	add    $0x18,%esp
}
  8027fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027ff:	c9                   	leave  
  802800:	c3                   	ret    

00802801 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802801:	55                   	push   %ebp
  802802:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802804:	8b 55 0c             	mov    0xc(%ebp),%edx
  802807:	8b 45 08             	mov    0x8(%ebp),%eax
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	6a 00                	push   $0x0
  802810:	52                   	push   %edx
  802811:	50                   	push   %eax
  802812:	6a 28                	push   $0x28
  802814:	e8 5b fb ff ff       	call   802374 <syscall>
  802819:	83 c4 18             	add    $0x18,%esp
}
  80281c:	c9                   	leave  
  80281d:	c3                   	ret    

0080281e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80281e:	55                   	push   %ebp
  80281f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802821:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802824:	8b 55 0c             	mov    0xc(%ebp),%edx
  802827:	8b 45 08             	mov    0x8(%ebp),%eax
  80282a:	6a 00                	push   $0x0
  80282c:	51                   	push   %ecx
  80282d:	ff 75 10             	pushl  0x10(%ebp)
  802830:	52                   	push   %edx
  802831:	50                   	push   %eax
  802832:	6a 29                	push   $0x29
  802834:	e8 3b fb ff ff       	call   802374 <syscall>
  802839:	83 c4 18             	add    $0x18,%esp
}
  80283c:	c9                   	leave  
  80283d:	c3                   	ret    

0080283e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80283e:	55                   	push   %ebp
  80283f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802841:	6a 00                	push   $0x0
  802843:	6a 00                	push   $0x0
  802845:	ff 75 10             	pushl  0x10(%ebp)
  802848:	ff 75 0c             	pushl  0xc(%ebp)
  80284b:	ff 75 08             	pushl  0x8(%ebp)
  80284e:	6a 12                	push   $0x12
  802850:	e8 1f fb ff ff       	call   802374 <syscall>
  802855:	83 c4 18             	add    $0x18,%esp
	return ;
  802858:	90                   	nop
}
  802859:	c9                   	leave  
  80285a:	c3                   	ret    

0080285b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80285b:	55                   	push   %ebp
  80285c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80285e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802861:	8b 45 08             	mov    0x8(%ebp),%eax
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	52                   	push   %edx
  80286b:	50                   	push   %eax
  80286c:	6a 2a                	push   $0x2a
  80286e:	e8 01 fb ff ff       	call   802374 <syscall>
  802873:	83 c4 18             	add    $0x18,%esp
	return;
  802876:	90                   	nop
}
  802877:	c9                   	leave  
  802878:	c3                   	ret    

00802879 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802879:	55                   	push   %ebp
  80287a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80287c:	6a 00                	push   $0x0
  80287e:	6a 00                	push   $0x0
  802880:	6a 00                	push   $0x0
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 2b                	push   $0x2b
  802888:	e8 e7 fa ff ff       	call   802374 <syscall>
  80288d:	83 c4 18             	add    $0x18,%esp
}
  802890:	c9                   	leave  
  802891:	c3                   	ret    

00802892 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802892:	55                   	push   %ebp
  802893:	89 e5                	mov    %esp,%ebp
  802895:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802898:	83 ec 04             	sub    $0x4,%esp
  80289b:	68 98 3f 80 00       	push   $0x803f98
  8028a0:	68 0a 01 00 00       	push   $0x10a
  8028a5:	68 a8 3f 80 00       	push   $0x803fa8
  8028aa:	e8 39 e1 ff ff       	call   8009e8 <_panic>

008028af <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8028af:	55                   	push   %ebp
  8028b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8028b2:	6a 00                	push   $0x0
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	ff 75 0c             	pushl  0xc(%ebp)
  8028bb:	ff 75 08             	pushl  0x8(%ebp)
  8028be:	6a 33                	push   $0x33
  8028c0:	e8 af fa ff ff       	call   802374 <syscall>
  8028c5:	83 c4 18             	add    $0x18,%esp
	return;
  8028c8:	90                   	nop
}
  8028c9:	c9                   	leave  
  8028ca:	c3                   	ret    

008028cb <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8028cb:	55                   	push   %ebp
  8028cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028ce:	6a 00                	push   $0x0
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	ff 75 0c             	pushl  0xc(%ebp)
  8028d7:	ff 75 08             	pushl  0x8(%ebp)
  8028da:	6a 34                	push   $0x34
  8028dc:	e8 93 fa ff ff       	call   802374 <syscall>
  8028e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e4:	90                   	nop
}
  8028e5:	c9                   	leave  
  8028e6:	c3                   	ret    

008028e7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028e7:	55                   	push   %ebp
  8028e8:	89 e5                	mov    %esp,%ebp
  8028ea:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028ed:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028f4:	eb 36                	jmp    80292c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f9:	c1 e0 04             	shl    $0x4,%eax
  8028fc:	05 60 50 80 00       	add    $0x805060,%eax
  802901:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802907:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80290a:	c1 e0 04             	shl    $0x4,%eax
  80290d:	05 64 50 80 00       	add    $0x805064,%eax
  802912:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802918:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80291b:	c1 e0 04             	shl    $0x4,%eax
  80291e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802923:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802929:	ff 45 fc             	incl   -0x4(%ebp)
  80292c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802930:	7e c4                	jle    8028f6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802932:	90                   	nop
  802933:	c9                   	leave  
  802934:	c3                   	ret    

00802935 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802935:	55                   	push   %ebp
  802936:	89 e5                	mov    %esp,%ebp
  802938:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80293b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802942:	eb 24                	jmp    802968 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802944:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802947:	c1 e0 04             	shl    $0x4,%eax
  80294a:	05 6c 50 80 00       	add    $0x80506c,%eax
  80294f:	8b 00                	mov    (%eax),%eax
  802951:	83 ec 04             	sub    $0x4,%esp
  802954:	50                   	push   %eax
  802955:	ff 75 f4             	pushl  -0xc(%ebp)
  802958:	68 b8 3f 80 00       	push   $0x803fb8
  80295d:	e8 54 e3 ff ff       	call   800cb6 <cprintf>
  802962:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802965:	ff 45 f4             	incl   -0xc(%ebp)
  802968:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80296c:	7e d6                	jle    802944 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80296e:	90                   	nop
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
  802974:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	83 e8 0a             	sub    $0xa,%eax
  80297d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802980:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802983:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802986:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802989:	8a 00                	mov    (%eax),%al
  80298b:	0f b6 c0             	movzbl %al,%eax
  80298e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802991:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802994:	ba 01 00 00 00       	mov    $0x1,%edx
  802999:	88 c1                	mov    %al,%cl
  80299b:	d3 e2                	shl    %cl,%edx
  80299d:	89 d0                	mov    %edx,%eax

}
  80299f:	c9                   	leave  
  8029a0:	c3                   	ret    

008029a1 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8029a1:	55                   	push   %ebp
  8029a2:	89 e5                	mov    %esp,%ebp
  8029a4:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8029a7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029ab:	75 0a                	jne    8029b7 <alloc_block+0x16>
  8029ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8029b2:	e9 9e 04 00 00       	jmp    802e55 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8029b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ba:	83 c0 0a             	add    $0xa,%eax
  8029bd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029c0:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029c7:	eb 1e                	jmp    8029e7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8029c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8029d1:	88 c1                	mov    %al,%cl
  8029d3:	d3 e2                	shl    %cl,%edx
  8029d5:	89 d0                	mov    %edx,%eax
  8029d7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029da:	72 08                	jb     8029e4 <alloc_block+0x43>
			level=i;
  8029dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029df:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029e2:	eb 09                	jmp    8029ed <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029e4:	ff 45 f0             	incl   -0x10(%ebp)
  8029e7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029eb:	7e dc                	jle    8029c9 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029ed:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029fa:	eb 23                	jmp    802a1f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ff:	c1 e0 04             	shl    $0x4,%eax
  802a02:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a07:	8b 00                	mov    (%eax),%eax
  802a09:	85 c0                	test   %eax,%eax
  802a0b:	74 0f                	je     802a1c <alloc_block+0x7b>
			found = 1;
  802a0d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a17:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a1a:	eb 09                	jmp    802a25 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a1c:	ff 45 e4             	incl   -0x1c(%ebp)
  802a1f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a23:	7e d7                	jle    8029fc <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a25:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a29:	0f 85 4e 03 00 00    	jne    802d7d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a2f:	e8 f7 f2 ff ff       	call   801d2b <create_buddy_space>
  802a34:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a37:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a3b:	75 0a                	jne    802a47 <alloc_block+0xa6>
  802a3d:	b8 00 00 00 00       	mov    $0x0,%eax
  802a42:	e9 0e 04 00 00       	jmp    802e55 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a47:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a4a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a4d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a50:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a53:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a56:	05 00 08 00 00       	add    $0x800,%eax
  802a5b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a5e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a61:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a64:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a67:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a6b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a6e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a71:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a74:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a7b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a7e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a82:	75 14                	jne    802a98 <alloc_block+0xf7>
  802a84:	83 ec 04             	sub    $0x4,%esp
  802a87:	68 c8 3f 80 00       	push   $0x803fc8
  802a8c:	6a 5a                	push   $0x5a
  802a8e:	68 eb 3f 80 00       	push   $0x803feb
  802a93:	e8 50 df ff ff       	call   8009e8 <_panic>
  802a98:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802a9e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aa1:	89 50 02             	mov    %edx,0x2(%eax)
  802aa4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aa7:	8b 40 02             	mov    0x2(%eax),%eax
  802aaa:	85 c0                	test   %eax,%eax
  802aac:	74 0d                	je     802abb <alloc_block+0x11a>
  802aae:	a1 10 51 80 00       	mov    0x805110,%eax
  802ab3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802ab6:	89 50 06             	mov    %edx,0x6(%eax)
  802ab9:	eb 08                	jmp    802ac3 <alloc_block+0x122>
  802abb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802abe:	a3 14 51 80 00       	mov    %eax,0x805114
  802ac3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ac6:	a3 10 51 80 00       	mov    %eax,0x805110
  802acb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ace:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ad5:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ada:	40                   	inc    %eax
  802adb:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ae0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ae4:	75 14                	jne    802afa <alloc_block+0x159>
  802ae6:	83 ec 04             	sub    $0x4,%esp
  802ae9:	68 c8 3f 80 00       	push   $0x803fc8
  802aee:	6a 5b                	push   $0x5b
  802af0:	68 eb 3f 80 00       	push   $0x803feb
  802af5:	e8 ee de ff ff       	call   8009e8 <_panic>
  802afa:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b03:	89 50 02             	mov    %edx,0x2(%eax)
  802b06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b09:	8b 40 02             	mov    0x2(%eax),%eax
  802b0c:	85 c0                	test   %eax,%eax
  802b0e:	74 0d                	je     802b1d <alloc_block+0x17c>
  802b10:	a1 10 51 80 00       	mov    0x805110,%eax
  802b15:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b18:	89 50 06             	mov    %edx,0x6(%eax)
  802b1b:	eb 08                	jmp    802b25 <alloc_block+0x184>
  802b1d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b20:	a3 14 51 80 00       	mov    %eax,0x805114
  802b25:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b28:	a3 10 51 80 00       	mov    %eax,0x805110
  802b2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b30:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b37:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b3c:	40                   	inc    %eax
  802b3d:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b42:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b49:	e9 2f 02 00 00       	jmp    802d7d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b51:	c1 e0 04             	shl    $0x4,%eax
  802b54:	05 60 50 80 00       	add    $0x805060,%eax
  802b59:	8b 00                	mov    (%eax),%eax
  802b5b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b5e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b62:	75 14                	jne    802b78 <alloc_block+0x1d7>
  802b64:	83 ec 04             	sub    $0x4,%esp
  802b67:	68 03 40 80 00       	push   $0x804003
  802b6c:	6a 62                	push   $0x62
  802b6e:	68 eb 3f 80 00       	push   $0x803feb
  802b73:	e8 70 de ff ff       	call   8009e8 <_panic>
  802b78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7b:	8b 40 02             	mov    0x2(%eax),%eax
  802b7e:	85 c0                	test   %eax,%eax
  802b80:	74 11                	je     802b93 <alloc_block+0x1f2>
  802b82:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b85:	8b 40 02             	mov    0x2(%eax),%eax
  802b88:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b8b:	8b 52 06             	mov    0x6(%edx),%edx
  802b8e:	89 50 06             	mov    %edx,0x6(%eax)
  802b91:	eb 14                	jmp    802ba7 <alloc_block+0x206>
  802b93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b96:	8b 40 06             	mov    0x6(%eax),%eax
  802b99:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b9c:	c1 e2 04             	shl    $0x4,%edx
  802b9f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ba5:	89 02                	mov    %eax,(%edx)
  802ba7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802baa:	8b 40 06             	mov    0x6(%eax),%eax
  802bad:	85 c0                	test   %eax,%eax
  802baf:	74 11                	je     802bc2 <alloc_block+0x221>
  802bb1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb4:	8b 40 06             	mov    0x6(%eax),%eax
  802bb7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bba:	8b 52 02             	mov    0x2(%edx),%edx
  802bbd:	89 50 02             	mov    %edx,0x2(%eax)
  802bc0:	eb 14                	jmp    802bd6 <alloc_block+0x235>
  802bc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc5:	8b 40 02             	mov    0x2(%eax),%eax
  802bc8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bcb:	c1 e2 04             	shl    $0x4,%edx
  802bce:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802bd4:	89 02                	mov    %eax,(%edx)
  802bd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802be0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bed:	c1 e0 04             	shl    $0x4,%eax
  802bf0:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bf5:	8b 00                	mov    (%eax),%eax
  802bf7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bfd:	c1 e0 04             	shl    $0x4,%eax
  802c00:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c05:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c0a:	48                   	dec    %eax
  802c0b:	ba 01 00 00 00       	mov    $0x1,%edx
  802c10:	88 c1                	mov    %al,%cl
  802c12:	d3 e2                	shl    %cl,%edx
  802c14:	89 d0                	mov    %edx,%eax
  802c16:	89 c2                	mov    %eax,%edx
  802c18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1b:	31 d0                	xor    %edx,%eax
  802c1d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c20:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c23:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c29:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c2f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c31:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c34:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c3b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c42:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c45:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c48:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c4a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c4e:	75 14                	jne    802c64 <alloc_block+0x2c3>
  802c50:	83 ec 04             	sub    $0x4,%esp
  802c53:	68 c8 3f 80 00       	push   $0x803fc8
  802c58:	6a 69                	push   $0x69
  802c5a:	68 eb 3f 80 00       	push   $0x803feb
  802c5f:	e8 84 dd ff ff       	call   8009e8 <_panic>
  802c64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c67:	48                   	dec    %eax
  802c68:	c1 e0 04             	shl    $0x4,%eax
  802c6b:	05 60 50 80 00       	add    $0x805060,%eax
  802c70:	8b 10                	mov    (%eax),%edx
  802c72:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c75:	89 50 02             	mov    %edx,0x2(%eax)
  802c78:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c7b:	8b 40 02             	mov    0x2(%eax),%eax
  802c7e:	85 c0                	test   %eax,%eax
  802c80:	74 16                	je     802c98 <alloc_block+0x2f7>
  802c82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c85:	48                   	dec    %eax
  802c86:	c1 e0 04             	shl    $0x4,%eax
  802c89:	05 60 50 80 00       	add    $0x805060,%eax
  802c8e:	8b 00                	mov    (%eax),%eax
  802c90:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c93:	89 50 06             	mov    %edx,0x6(%eax)
  802c96:	eb 12                	jmp    802caa <alloc_block+0x309>
  802c98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9b:	48                   	dec    %eax
  802c9c:	c1 e0 04             	shl    $0x4,%eax
  802c9f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802ca5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ca8:	89 02                	mov    %eax,(%edx)
  802caa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cad:	48                   	dec    %eax
  802cae:	c1 e0 04             	shl    $0x4,%eax
  802cb1:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802cb7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cba:	89 02                	mov    %eax,(%edx)
  802cbc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cbf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc9:	48                   	dec    %eax
  802cca:	89 c2                	mov    %eax,%edx
  802ccc:	c1 e2 04             	shl    $0x4,%edx
  802ccf:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802cd5:	8b 12                	mov    (%edx),%edx
  802cd7:	42                   	inc    %edx
  802cd8:	c1 e0 04             	shl    $0x4,%eax
  802cdb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ce0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802ce2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ce6:	75 14                	jne    802cfc <alloc_block+0x35b>
  802ce8:	83 ec 04             	sub    $0x4,%esp
  802ceb:	68 c8 3f 80 00       	push   $0x803fc8
  802cf0:	6a 6a                	push   $0x6a
  802cf2:	68 eb 3f 80 00       	push   $0x803feb
  802cf7:	e8 ec dc ff ff       	call   8009e8 <_panic>
  802cfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cff:	48                   	dec    %eax
  802d00:	c1 e0 04             	shl    $0x4,%eax
  802d03:	05 60 50 80 00       	add    $0x805060,%eax
  802d08:	8b 10                	mov    (%eax),%edx
  802d0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0d:	89 50 02             	mov    %edx,0x2(%eax)
  802d10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d13:	8b 40 02             	mov    0x2(%eax),%eax
  802d16:	85 c0                	test   %eax,%eax
  802d18:	74 16                	je     802d30 <alloc_block+0x38f>
  802d1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1d:	48                   	dec    %eax
  802d1e:	c1 e0 04             	shl    $0x4,%eax
  802d21:	05 60 50 80 00       	add    $0x805060,%eax
  802d26:	8b 00                	mov    (%eax),%eax
  802d28:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d2b:	89 50 06             	mov    %edx,0x6(%eax)
  802d2e:	eb 12                	jmp    802d42 <alloc_block+0x3a1>
  802d30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d33:	48                   	dec    %eax
  802d34:	c1 e0 04             	shl    $0x4,%eax
  802d37:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d3d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d40:	89 02                	mov    %eax,(%edx)
  802d42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d45:	48                   	dec    %eax
  802d46:	c1 e0 04             	shl    $0x4,%eax
  802d49:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d4f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d52:	89 02                	mov    %eax,(%edx)
  802d54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d57:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d61:	48                   	dec    %eax
  802d62:	89 c2                	mov    %eax,%edx
  802d64:	c1 e2 04             	shl    $0x4,%edx
  802d67:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d6d:	8b 12                	mov    (%edx),%edx
  802d6f:	42                   	inc    %edx
  802d70:	c1 e0 04             	shl    $0x4,%eax
  802d73:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d78:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d7a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d80:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d83:	0f 87 c5 fd ff ff    	ja     802b4e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d8c:	c1 e0 04             	shl    $0x4,%eax
  802d8f:	05 60 50 80 00       	add    $0x805060,%eax
  802d94:	8b 00                	mov    (%eax),%eax
  802d96:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d99:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d9d:	75 14                	jne    802db3 <alloc_block+0x412>
  802d9f:	83 ec 04             	sub    $0x4,%esp
  802da2:	68 03 40 80 00       	push   $0x804003
  802da7:	6a 6e                	push   $0x6e
  802da9:	68 eb 3f 80 00       	push   $0x803feb
  802dae:	e8 35 dc ff ff       	call   8009e8 <_panic>
  802db3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db6:	8b 40 02             	mov    0x2(%eax),%eax
  802db9:	85 c0                	test   %eax,%eax
  802dbb:	74 11                	je     802dce <alloc_block+0x42d>
  802dbd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc0:	8b 40 02             	mov    0x2(%eax),%eax
  802dc3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dc6:	8b 52 06             	mov    0x6(%edx),%edx
  802dc9:	89 50 06             	mov    %edx,0x6(%eax)
  802dcc:	eb 14                	jmp    802de2 <alloc_block+0x441>
  802dce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd1:	8b 40 06             	mov    0x6(%eax),%eax
  802dd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dd7:	c1 e2 04             	shl    $0x4,%edx
  802dda:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802de0:	89 02                	mov    %eax,(%edx)
  802de2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de5:	8b 40 06             	mov    0x6(%eax),%eax
  802de8:	85 c0                	test   %eax,%eax
  802dea:	74 11                	je     802dfd <alloc_block+0x45c>
  802dec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802def:	8b 40 06             	mov    0x6(%eax),%eax
  802df2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802df5:	8b 52 02             	mov    0x2(%edx),%edx
  802df8:	89 50 02             	mov    %edx,0x2(%eax)
  802dfb:	eb 14                	jmp    802e11 <alloc_block+0x470>
  802dfd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e00:	8b 40 02             	mov    0x2(%eax),%eax
  802e03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e06:	c1 e2 04             	shl    $0x4,%edx
  802e09:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e0f:	89 02                	mov    %eax,(%edx)
  802e11:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e14:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e1b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e28:	c1 e0 04             	shl    $0x4,%eax
  802e2b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e30:	8b 00                	mov    (%eax),%eax
  802e32:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e38:	c1 e0 04             	shl    $0x4,%eax
  802e3b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e40:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e42:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e45:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e49:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e4c:	83 c0 0a             	add    $0xa,%eax
  802e4f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e52:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e55:	c9                   	leave  
  802e56:	c3                   	ret    

00802e57 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e57:	55                   	push   %ebp
  802e58:	89 e5                	mov    %esp,%ebp
  802e5a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e60:	83 e8 0a             	sub    $0xa,%eax
  802e63:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e69:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e73:	e9 1a 01 00 00       	jmp    802f92 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e7b:	83 c0 0a             	add    $0xa,%eax
  802e7e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e81:	ff 75 ec             	pushl  -0x14(%ebp)
  802e84:	e8 e8 fa ff ff       	call   802971 <get_block_size>
  802e89:	83 c4 04             	add    $0x4,%esp
  802e8c:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e8f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e95:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e9b:	8a 40 01             	mov    0x1(%eax),%al
  802e9e:	3c 01                	cmp    $0x1,%al
  802ea0:	0f 85 f9 00 00 00    	jne    802f9f <free_block+0x148>
  802ea6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea9:	8a 10                	mov    (%eax),%dl
  802eab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eae:	8a 00                	mov    (%eax),%al
  802eb0:	38 c2                	cmp    %al,%dl
  802eb2:	0f 85 e7 00 00 00    	jne    802f9f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802eb8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ebb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ebe:	73 06                	jae    802ec6 <free_block+0x6f>
  802ec0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ec3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802ec6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802eca:	75 17                	jne    802ee3 <free_block+0x8c>
  802ecc:	83 ec 04             	sub    $0x4,%esp
  802ecf:	68 03 40 80 00       	push   $0x804003
  802ed4:	68 83 00 00 00       	push   $0x83
  802ed9:	68 eb 3f 80 00       	push   $0x803feb
  802ede:	e8 05 db ff ff       	call   8009e8 <_panic>
  802ee3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee6:	8b 40 02             	mov    0x2(%eax),%eax
  802ee9:	85 c0                	test   %eax,%eax
  802eeb:	74 11                	je     802efe <free_block+0xa7>
  802eed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef0:	8b 40 02             	mov    0x2(%eax),%eax
  802ef3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ef6:	8b 52 06             	mov    0x6(%edx),%edx
  802ef9:	89 50 06             	mov    %edx,0x6(%eax)
  802efc:	eb 19                	jmp    802f17 <free_block+0xc0>
  802efe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f01:	8a 00                	mov    (%eax),%al
  802f03:	0f b6 d0             	movzbl %al,%edx
  802f06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f09:	8b 40 06             	mov    0x6(%eax),%eax
  802f0c:	c1 e2 04             	shl    $0x4,%edx
  802f0f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f15:	89 02                	mov    %eax,(%edx)
  802f17:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1a:	8b 40 06             	mov    0x6(%eax),%eax
  802f1d:	85 c0                	test   %eax,%eax
  802f1f:	74 11                	je     802f32 <free_block+0xdb>
  802f21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f24:	8b 40 06             	mov    0x6(%eax),%eax
  802f27:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f2a:	8b 52 02             	mov    0x2(%edx),%edx
  802f2d:	89 50 02             	mov    %edx,0x2(%eax)
  802f30:	eb 19                	jmp    802f4b <free_block+0xf4>
  802f32:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f35:	8a 00                	mov    (%eax),%al
  802f37:	0f b6 d0             	movzbl %al,%edx
  802f3a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3d:	8b 40 02             	mov    0x2(%eax),%eax
  802f40:	c1 e2 04             	shl    $0x4,%edx
  802f43:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f49:	89 02                	mov    %eax,(%edx)
  802f4b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f58:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f5f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f62:	8a 00                	mov    (%eax),%al
  802f64:	0f b6 c0             	movzbl %al,%eax
  802f67:	89 c2                	mov    %eax,%edx
  802f69:	c1 e2 04             	shl    $0x4,%edx
  802f6c:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f72:	8b 12                	mov    (%edx),%edx
  802f74:	4a                   	dec    %edx
  802f75:	c1 e0 04             	shl    $0x4,%eax
  802f78:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f7d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f82:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f88:	8a 00                	mov    (%eax),%al
  802f8a:	8d 50 01             	lea    0x1(%eax),%edx
  802f8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f90:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f95:	8a 00                	mov    (%eax),%al
  802f97:	3c 0b                	cmp    $0xb,%al
  802f99:	0f 86 d9 fe ff ff    	jbe    802e78 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa2:	8a 00                	mov    (%eax),%al
  802fa4:	3c 0b                	cmp    $0xb,%al
  802fa6:	76 1c                	jbe    802fc4 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fa8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fab:	83 c0 0a             	add    $0xa,%eax
  802fae:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802fb1:	83 ec 0c             	sub    $0xc,%esp
  802fb4:	ff 75 e0             	pushl  -0x20(%ebp)
  802fb7:	e8 b9 ed ff ff       	call   801d75 <delete_buddy_space>
  802fbc:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802fbf:	e9 af 00 00 00       	jmp    803073 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802fc4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fc8:	75 17                	jne    802fe1 <free_block+0x18a>
  802fca:	83 ec 04             	sub    $0x4,%esp
  802fcd:	68 c8 3f 80 00       	push   $0x803fc8
  802fd2:	68 8d 00 00 00       	push   $0x8d
  802fd7:	68 eb 3f 80 00       	push   $0x803feb
  802fdc:	e8 07 da ff ff       	call   8009e8 <_panic>
  802fe1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe4:	8a 00                	mov    (%eax),%al
  802fe6:	0f b6 c0             	movzbl %al,%eax
  802fe9:	c1 e0 04             	shl    $0x4,%eax
  802fec:	05 60 50 80 00       	add    $0x805060,%eax
  802ff1:	8b 10                	mov    (%eax),%edx
  802ff3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff6:	89 50 02             	mov    %edx,0x2(%eax)
  802ff9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffc:	8b 40 02             	mov    0x2(%eax),%eax
  802fff:	85 c0                	test   %eax,%eax
  803001:	74 1a                	je     80301d <free_block+0x1c6>
  803003:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803006:	8a 00                	mov    (%eax),%al
  803008:	0f b6 c0             	movzbl %al,%eax
  80300b:	c1 e0 04             	shl    $0x4,%eax
  80300e:	05 60 50 80 00       	add    $0x805060,%eax
  803013:	8b 00                	mov    (%eax),%eax
  803015:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803018:	89 50 06             	mov    %edx,0x6(%eax)
  80301b:	eb 16                	jmp    803033 <free_block+0x1dc>
  80301d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803020:	8a 00                	mov    (%eax),%al
  803022:	0f b6 c0             	movzbl %al,%eax
  803025:	c1 e0 04             	shl    $0x4,%eax
  803028:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80302e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803031:	89 02                	mov    %eax,(%edx)
  803033:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803036:	8a 00                	mov    (%eax),%al
  803038:	0f b6 c0             	movzbl %al,%eax
  80303b:	c1 e0 04             	shl    $0x4,%eax
  80303e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803044:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803047:	89 02                	mov    %eax,(%edx)
  803049:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803053:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803056:	8a 00                	mov    (%eax),%al
  803058:	0f b6 c0             	movzbl %al,%eax
  80305b:	89 c2                	mov    %eax,%edx
  80305d:	c1 e2 04             	shl    $0x4,%edx
  803060:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803066:	8b 12                	mov    (%edx),%edx
  803068:	42                   	inc    %edx
  803069:	c1 e0 04             	shl    $0x4,%eax
  80306c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803071:	89 10                	mov    %edx,(%eax)
}
  803073:	90                   	nop
  803074:	c9                   	leave  
  803075:	c3                   	ret    

00803076 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803076:	55                   	push   %ebp
  803077:	89 e5                	mov    %esp,%ebp
  803079:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  80307c:	8b 45 08             	mov    0x8(%ebp),%eax
  80307f:	83 e8 0a             	sub    $0xa,%eax
  803082:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803085:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803088:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80308b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80308e:	83 c0 0a             	add    $0xa,%eax
  803091:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803094:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80309b:	eb 1e                	jmp    8030bb <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  80309d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a0:	ba 01 00 00 00       	mov    $0x1,%edx
  8030a5:	88 c1                	mov    %al,%cl
  8030a7:	d3 e2                	shl    %cl,%edx
  8030a9:	89 d0                	mov    %edx,%eax
  8030ab:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8030ae:	72 08                	jb     8030b8 <realloc_block+0x42>
			needed_level=i;
  8030b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8030b6:	eb 09                	jmp    8030c1 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8030b8:	ff 45 f0             	incl   -0x10(%ebp)
  8030bb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8030bf:	7e dc                	jle    80309d <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  8030c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030c4:	8a 00                	mov    (%eax),%al
  8030c6:	0f b6 c0             	movzbl %al,%eax
  8030c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030cc:	0f 8c 0b 01 00 00    	jl     8031dd <realloc_block+0x167>
		while(cur->level>needed_level){
  8030d2:	e9 ed 00 00 00       	jmp    8031c4 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  8030d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030da:	8a 00                	mov    (%eax),%al
  8030dc:	0f b6 c0             	movzbl %al,%eax
  8030df:	48                   	dec    %eax
  8030e0:	ba 01 00 00 00       	mov    $0x1,%edx
  8030e5:	88 c1                	mov    %al,%cl
  8030e7:	d3 e2                	shl    %cl,%edx
  8030e9:	89 d0                	mov    %edx,%eax
  8030eb:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8030ee:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8030f1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030f4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8030f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030fa:	8a 00                	mov    (%eax),%al
  8030fc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803102:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803104:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803107:	8a 10                	mov    (%eax),%dl
  803109:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80310c:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80310e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803111:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803115:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803119:	75 17                	jne    803132 <realloc_block+0xbc>
  80311b:	83 ec 04             	sub    $0x4,%esp
  80311e:	68 c8 3f 80 00       	push   $0x803fc8
  803123:	68 ae 00 00 00       	push   $0xae
  803128:	68 eb 3f 80 00       	push   $0x803feb
  80312d:	e8 b6 d8 ff ff       	call   8009e8 <_panic>
  803132:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803135:	8a 00                	mov    (%eax),%al
  803137:	0f b6 c0             	movzbl %al,%eax
  80313a:	c1 e0 04             	shl    $0x4,%eax
  80313d:	05 60 50 80 00       	add    $0x805060,%eax
  803142:	8b 10                	mov    (%eax),%edx
  803144:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803147:	89 50 02             	mov    %edx,0x2(%eax)
  80314a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80314d:	8b 40 02             	mov    0x2(%eax),%eax
  803150:	85 c0                	test   %eax,%eax
  803152:	74 1a                	je     80316e <realloc_block+0xf8>
  803154:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803157:	8a 00                	mov    (%eax),%al
  803159:	0f b6 c0             	movzbl %al,%eax
  80315c:	c1 e0 04             	shl    $0x4,%eax
  80315f:	05 60 50 80 00       	add    $0x805060,%eax
  803164:	8b 00                	mov    (%eax),%eax
  803166:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803169:	89 50 06             	mov    %edx,0x6(%eax)
  80316c:	eb 16                	jmp    803184 <realloc_block+0x10e>
  80316e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803171:	8a 00                	mov    (%eax),%al
  803173:	0f b6 c0             	movzbl %al,%eax
  803176:	c1 e0 04             	shl    $0x4,%eax
  803179:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80317f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803182:	89 02                	mov    %eax,(%edx)
  803184:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803187:	8a 00                	mov    (%eax),%al
  803189:	0f b6 c0             	movzbl %al,%eax
  80318c:	c1 e0 04             	shl    $0x4,%eax
  80318f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803195:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803198:	89 02                	mov    %eax,(%edx)
  80319a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80319d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a7:	8a 00                	mov    (%eax),%al
  8031a9:	0f b6 c0             	movzbl %al,%eax
  8031ac:	89 c2                	mov    %eax,%edx
  8031ae:	c1 e2 04             	shl    $0x4,%edx
  8031b1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031b7:	8b 12                	mov    (%edx),%edx
  8031b9:	42                   	inc    %edx
  8031ba:	c1 e0 04             	shl    $0x4,%eax
  8031bd:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031c2:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8031c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c7:	8a 00                	mov    (%eax),%al
  8031c9:	0f b6 c0             	movzbl %al,%eax
  8031cc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031cf:	0f 8f 02 ff ff ff    	jg     8030d7 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8031d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8031d8:	e9 11 02 00 00       	jmp    8033ee <realloc_block+0x378>
	}
	uint32 check_address=address;
  8031dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8031e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e6:	8a 00                	mov    (%eax),%al
  8031e8:	0f b6 c0             	movzbl %al,%eax
  8031eb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8031ee:	eb 42                	jmp    803232 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8031f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031f3:	ba 01 00 00 00       	mov    $0x1,%edx
  8031f8:	88 c1                	mov    %al,%cl
  8031fa:	d3 e2                	shl    %cl,%edx
  8031fc:	89 d0                	mov    %edx,%eax
  8031fe:	33 45 ec             	xor    -0x14(%ebp),%eax
  803201:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803204:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803207:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80320a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80320d:	8a 40 01             	mov    0x1(%eax),%al
  803210:	3c 01                	cmp    $0x1,%al
  803212:	75 26                	jne    80323a <realloc_block+0x1c4>
  803214:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803217:	8a 00                	mov    (%eax),%al
  803219:	0f b6 c0             	movzbl %al,%eax
  80321c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80321f:	75 19                	jne    80323a <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  803221:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803224:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803227:	73 06                	jae    80322f <realloc_block+0x1b9>
  803229:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80322c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80322f:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803232:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803235:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803238:	7c b6                	jl     8031f0 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80323a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80323d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803240:	0f 85 56 01 00 00    	jne    80339c <realloc_block+0x326>
		check_address=address;
  803246:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803249:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80324c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80324f:	8a 00                	mov    (%eax),%al
  803251:	0f b6 c0             	movzbl %al,%eax
  803254:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803257:	e9 e4 00 00 00       	jmp    803340 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80325c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80325f:	ba 01 00 00 00       	mov    $0x1,%edx
  803264:	88 c1                	mov    %al,%cl
  803266:	d3 e2                	shl    %cl,%edx
  803268:	89 d0                	mov    %edx,%eax
  80326a:	33 45 ec             	xor    -0x14(%ebp),%eax
  80326d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803270:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803273:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803276:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80327a:	75 17                	jne    803293 <realloc_block+0x21d>
  80327c:	83 ec 04             	sub    $0x4,%esp
  80327f:	68 03 40 80 00       	push   $0x804003
  803284:	68 c4 00 00 00       	push   $0xc4
  803289:	68 eb 3f 80 00       	push   $0x803feb
  80328e:	e8 55 d7 ff ff       	call   8009e8 <_panic>
  803293:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803296:	8b 40 02             	mov    0x2(%eax),%eax
  803299:	85 c0                	test   %eax,%eax
  80329b:	74 11                	je     8032ae <realloc_block+0x238>
  80329d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032a0:	8b 40 02             	mov    0x2(%eax),%eax
  8032a3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8032a6:	8b 52 06             	mov    0x6(%edx),%edx
  8032a9:	89 50 06             	mov    %edx,0x6(%eax)
  8032ac:	eb 19                	jmp    8032c7 <realloc_block+0x251>
  8032ae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032b1:	8a 00                	mov    (%eax),%al
  8032b3:	0f b6 d0             	movzbl %al,%edx
  8032b6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032b9:	8b 40 06             	mov    0x6(%eax),%eax
  8032bc:	c1 e2 04             	shl    $0x4,%edx
  8032bf:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8032c5:	89 02                	mov    %eax,(%edx)
  8032c7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032ca:	8b 40 06             	mov    0x6(%eax),%eax
  8032cd:	85 c0                	test   %eax,%eax
  8032cf:	74 11                	je     8032e2 <realloc_block+0x26c>
  8032d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032d4:	8b 40 06             	mov    0x6(%eax),%eax
  8032d7:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8032da:	8b 52 02             	mov    0x2(%edx),%edx
  8032dd:	89 50 02             	mov    %edx,0x2(%eax)
  8032e0:	eb 19                	jmp    8032fb <realloc_block+0x285>
  8032e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032e5:	8a 00                	mov    (%eax),%al
  8032e7:	0f b6 d0             	movzbl %al,%edx
  8032ea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032ed:	8b 40 02             	mov    0x2(%eax),%eax
  8032f0:	c1 e2 04             	shl    $0x4,%edx
  8032f3:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8032f9:	89 02                	mov    %eax,(%edx)
  8032fb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032fe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803305:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803308:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80330f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803312:	8a 00                	mov    (%eax),%al
  803314:	0f b6 c0             	movzbl %al,%eax
  803317:	89 c2                	mov    %eax,%edx
  803319:	c1 e2 04             	shl    $0x4,%edx
  80331c:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803322:	8b 12                	mov    (%edx),%edx
  803324:	4a                   	dec    %edx
  803325:	c1 e0 04             	shl    $0x4,%eax
  803328:	05 6c 50 80 00       	add    $0x80506c,%eax
  80332d:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80332f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803332:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803335:	73 06                	jae    80333d <realloc_block+0x2c7>
  803337:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80333a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80333d:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803340:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803343:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803346:	0f 8c 10 ff ff ff    	jl     80325c <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80334c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80334f:	83 c0 0a             	add    $0xa,%eax
  803352:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803355:	8b 45 08             	mov    0x8(%ebp),%eax
  803358:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80335b:	74 23                	je     803380 <realloc_block+0x30a>
  80335d:	83 ec 0c             	sub    $0xc,%esp
  803360:	ff 75 08             	pushl  0x8(%ebp)
  803363:	e8 09 f6 ff ff       	call   802971 <get_block_size>
  803368:	83 c4 10             	add    $0x10,%esp
  80336b:	83 e8 0a             	sub    $0xa,%eax
  80336e:	83 ec 04             	sub    $0x4,%esp
  803371:	50                   	push   %eax
  803372:	ff 75 08             	pushl  0x8(%ebp)
  803375:	ff 75 c0             	pushl  -0x40(%ebp)
  803378:	e8 1b e3 ff ff       	call   801698 <memmove>
  80337d:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803380:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803383:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803386:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803389:	88 c2                	mov    %al,%dl
  80338b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80338e:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803390:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803393:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803397:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80339a:	eb 52                	jmp    8033ee <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  80339c:	83 ec 0c             	sub    $0xc,%esp
  80339f:	ff 75 0c             	pushl  0xc(%ebp)
  8033a2:	e8 fa f5 ff ff       	call   8029a1 <alloc_block>
  8033a7:	83 c4 10             	add    $0x10,%esp
  8033aa:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8033ad:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8033b1:	74 36                	je     8033e9 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8033b3:	83 ec 0c             	sub    $0xc,%esp
  8033b6:	ff 75 08             	pushl  0x8(%ebp)
  8033b9:	e8 b3 f5 ff ff       	call   802971 <get_block_size>
  8033be:	83 c4 10             	add    $0x10,%esp
  8033c1:	83 e8 0a             	sub    $0xa,%eax
  8033c4:	83 ec 04             	sub    $0x4,%esp
  8033c7:	50                   	push   %eax
  8033c8:	ff 75 08             	pushl  0x8(%ebp)
  8033cb:	ff 75 b8             	pushl  -0x48(%ebp)
  8033ce:	e8 4d e2 ff ff       	call   801620 <memcpy>
  8033d3:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8033d6:	83 ec 0c             	sub    $0xc,%esp
  8033d9:	ff 75 08             	pushl  0x8(%ebp)
  8033dc:	e8 76 fa ff ff       	call   802e57 <free_block>
  8033e1:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8033e4:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8033e7:	eb 05                	jmp    8033ee <realloc_block+0x378>
	}
	return NULL;
  8033e9:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8033ee:	c9                   	leave  
  8033ef:	c3                   	ret    

008033f0 <__udivdi3>:
  8033f0:	55                   	push   %ebp
  8033f1:	57                   	push   %edi
  8033f2:	56                   	push   %esi
  8033f3:	53                   	push   %ebx
  8033f4:	83 ec 1c             	sub    $0x1c,%esp
  8033f7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8033fb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8033ff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803403:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803407:	89 ca                	mov    %ecx,%edx
  803409:	89 f8                	mov    %edi,%eax
  80340b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80340f:	85 f6                	test   %esi,%esi
  803411:	75 2d                	jne    803440 <__udivdi3+0x50>
  803413:	39 cf                	cmp    %ecx,%edi
  803415:	77 65                	ja     80347c <__udivdi3+0x8c>
  803417:	89 fd                	mov    %edi,%ebp
  803419:	85 ff                	test   %edi,%edi
  80341b:	75 0b                	jne    803428 <__udivdi3+0x38>
  80341d:	b8 01 00 00 00       	mov    $0x1,%eax
  803422:	31 d2                	xor    %edx,%edx
  803424:	f7 f7                	div    %edi
  803426:	89 c5                	mov    %eax,%ebp
  803428:	31 d2                	xor    %edx,%edx
  80342a:	89 c8                	mov    %ecx,%eax
  80342c:	f7 f5                	div    %ebp
  80342e:	89 c1                	mov    %eax,%ecx
  803430:	89 d8                	mov    %ebx,%eax
  803432:	f7 f5                	div    %ebp
  803434:	89 cf                	mov    %ecx,%edi
  803436:	89 fa                	mov    %edi,%edx
  803438:	83 c4 1c             	add    $0x1c,%esp
  80343b:	5b                   	pop    %ebx
  80343c:	5e                   	pop    %esi
  80343d:	5f                   	pop    %edi
  80343e:	5d                   	pop    %ebp
  80343f:	c3                   	ret    
  803440:	39 ce                	cmp    %ecx,%esi
  803442:	77 28                	ja     80346c <__udivdi3+0x7c>
  803444:	0f bd fe             	bsr    %esi,%edi
  803447:	83 f7 1f             	xor    $0x1f,%edi
  80344a:	75 40                	jne    80348c <__udivdi3+0x9c>
  80344c:	39 ce                	cmp    %ecx,%esi
  80344e:	72 0a                	jb     80345a <__udivdi3+0x6a>
  803450:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803454:	0f 87 9e 00 00 00    	ja     8034f8 <__udivdi3+0x108>
  80345a:	b8 01 00 00 00       	mov    $0x1,%eax
  80345f:	89 fa                	mov    %edi,%edx
  803461:	83 c4 1c             	add    $0x1c,%esp
  803464:	5b                   	pop    %ebx
  803465:	5e                   	pop    %esi
  803466:	5f                   	pop    %edi
  803467:	5d                   	pop    %ebp
  803468:	c3                   	ret    
  803469:	8d 76 00             	lea    0x0(%esi),%esi
  80346c:	31 ff                	xor    %edi,%edi
  80346e:	31 c0                	xor    %eax,%eax
  803470:	89 fa                	mov    %edi,%edx
  803472:	83 c4 1c             	add    $0x1c,%esp
  803475:	5b                   	pop    %ebx
  803476:	5e                   	pop    %esi
  803477:	5f                   	pop    %edi
  803478:	5d                   	pop    %ebp
  803479:	c3                   	ret    
  80347a:	66 90                	xchg   %ax,%ax
  80347c:	89 d8                	mov    %ebx,%eax
  80347e:	f7 f7                	div    %edi
  803480:	31 ff                	xor    %edi,%edi
  803482:	89 fa                	mov    %edi,%edx
  803484:	83 c4 1c             	add    $0x1c,%esp
  803487:	5b                   	pop    %ebx
  803488:	5e                   	pop    %esi
  803489:	5f                   	pop    %edi
  80348a:	5d                   	pop    %ebp
  80348b:	c3                   	ret    
  80348c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803491:	89 eb                	mov    %ebp,%ebx
  803493:	29 fb                	sub    %edi,%ebx
  803495:	89 f9                	mov    %edi,%ecx
  803497:	d3 e6                	shl    %cl,%esi
  803499:	89 c5                	mov    %eax,%ebp
  80349b:	88 d9                	mov    %bl,%cl
  80349d:	d3 ed                	shr    %cl,%ebp
  80349f:	89 e9                	mov    %ebp,%ecx
  8034a1:	09 f1                	or     %esi,%ecx
  8034a3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8034a7:	89 f9                	mov    %edi,%ecx
  8034a9:	d3 e0                	shl    %cl,%eax
  8034ab:	89 c5                	mov    %eax,%ebp
  8034ad:	89 d6                	mov    %edx,%esi
  8034af:	88 d9                	mov    %bl,%cl
  8034b1:	d3 ee                	shr    %cl,%esi
  8034b3:	89 f9                	mov    %edi,%ecx
  8034b5:	d3 e2                	shl    %cl,%edx
  8034b7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034bb:	88 d9                	mov    %bl,%cl
  8034bd:	d3 e8                	shr    %cl,%eax
  8034bf:	09 c2                	or     %eax,%edx
  8034c1:	89 d0                	mov    %edx,%eax
  8034c3:	89 f2                	mov    %esi,%edx
  8034c5:	f7 74 24 0c          	divl   0xc(%esp)
  8034c9:	89 d6                	mov    %edx,%esi
  8034cb:	89 c3                	mov    %eax,%ebx
  8034cd:	f7 e5                	mul    %ebp
  8034cf:	39 d6                	cmp    %edx,%esi
  8034d1:	72 19                	jb     8034ec <__udivdi3+0xfc>
  8034d3:	74 0b                	je     8034e0 <__udivdi3+0xf0>
  8034d5:	89 d8                	mov    %ebx,%eax
  8034d7:	31 ff                	xor    %edi,%edi
  8034d9:	e9 58 ff ff ff       	jmp    803436 <__udivdi3+0x46>
  8034de:	66 90                	xchg   %ax,%ax
  8034e0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8034e4:	89 f9                	mov    %edi,%ecx
  8034e6:	d3 e2                	shl    %cl,%edx
  8034e8:	39 c2                	cmp    %eax,%edx
  8034ea:	73 e9                	jae    8034d5 <__udivdi3+0xe5>
  8034ec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8034ef:	31 ff                	xor    %edi,%edi
  8034f1:	e9 40 ff ff ff       	jmp    803436 <__udivdi3+0x46>
  8034f6:	66 90                	xchg   %ax,%ax
  8034f8:	31 c0                	xor    %eax,%eax
  8034fa:	e9 37 ff ff ff       	jmp    803436 <__udivdi3+0x46>
  8034ff:	90                   	nop

00803500 <__umoddi3>:
  803500:	55                   	push   %ebp
  803501:	57                   	push   %edi
  803502:	56                   	push   %esi
  803503:	53                   	push   %ebx
  803504:	83 ec 1c             	sub    $0x1c,%esp
  803507:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80350b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80350f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803513:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803517:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80351b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80351f:	89 f3                	mov    %esi,%ebx
  803521:	89 fa                	mov    %edi,%edx
  803523:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803527:	89 34 24             	mov    %esi,(%esp)
  80352a:	85 c0                	test   %eax,%eax
  80352c:	75 1a                	jne    803548 <__umoddi3+0x48>
  80352e:	39 f7                	cmp    %esi,%edi
  803530:	0f 86 a2 00 00 00    	jbe    8035d8 <__umoddi3+0xd8>
  803536:	89 c8                	mov    %ecx,%eax
  803538:	89 f2                	mov    %esi,%edx
  80353a:	f7 f7                	div    %edi
  80353c:	89 d0                	mov    %edx,%eax
  80353e:	31 d2                	xor    %edx,%edx
  803540:	83 c4 1c             	add    $0x1c,%esp
  803543:	5b                   	pop    %ebx
  803544:	5e                   	pop    %esi
  803545:	5f                   	pop    %edi
  803546:	5d                   	pop    %ebp
  803547:	c3                   	ret    
  803548:	39 f0                	cmp    %esi,%eax
  80354a:	0f 87 ac 00 00 00    	ja     8035fc <__umoddi3+0xfc>
  803550:	0f bd e8             	bsr    %eax,%ebp
  803553:	83 f5 1f             	xor    $0x1f,%ebp
  803556:	0f 84 ac 00 00 00    	je     803608 <__umoddi3+0x108>
  80355c:	bf 20 00 00 00       	mov    $0x20,%edi
  803561:	29 ef                	sub    %ebp,%edi
  803563:	89 fe                	mov    %edi,%esi
  803565:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803569:	89 e9                	mov    %ebp,%ecx
  80356b:	d3 e0                	shl    %cl,%eax
  80356d:	89 d7                	mov    %edx,%edi
  80356f:	89 f1                	mov    %esi,%ecx
  803571:	d3 ef                	shr    %cl,%edi
  803573:	09 c7                	or     %eax,%edi
  803575:	89 e9                	mov    %ebp,%ecx
  803577:	d3 e2                	shl    %cl,%edx
  803579:	89 14 24             	mov    %edx,(%esp)
  80357c:	89 d8                	mov    %ebx,%eax
  80357e:	d3 e0                	shl    %cl,%eax
  803580:	89 c2                	mov    %eax,%edx
  803582:	8b 44 24 08          	mov    0x8(%esp),%eax
  803586:	d3 e0                	shl    %cl,%eax
  803588:	89 44 24 04          	mov    %eax,0x4(%esp)
  80358c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803590:	89 f1                	mov    %esi,%ecx
  803592:	d3 e8                	shr    %cl,%eax
  803594:	09 d0                	or     %edx,%eax
  803596:	d3 eb                	shr    %cl,%ebx
  803598:	89 da                	mov    %ebx,%edx
  80359a:	f7 f7                	div    %edi
  80359c:	89 d3                	mov    %edx,%ebx
  80359e:	f7 24 24             	mull   (%esp)
  8035a1:	89 c6                	mov    %eax,%esi
  8035a3:	89 d1                	mov    %edx,%ecx
  8035a5:	39 d3                	cmp    %edx,%ebx
  8035a7:	0f 82 87 00 00 00    	jb     803634 <__umoddi3+0x134>
  8035ad:	0f 84 91 00 00 00    	je     803644 <__umoddi3+0x144>
  8035b3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8035b7:	29 f2                	sub    %esi,%edx
  8035b9:	19 cb                	sbb    %ecx,%ebx
  8035bb:	89 d8                	mov    %ebx,%eax
  8035bd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8035c1:	d3 e0                	shl    %cl,%eax
  8035c3:	89 e9                	mov    %ebp,%ecx
  8035c5:	d3 ea                	shr    %cl,%edx
  8035c7:	09 d0                	or     %edx,%eax
  8035c9:	89 e9                	mov    %ebp,%ecx
  8035cb:	d3 eb                	shr    %cl,%ebx
  8035cd:	89 da                	mov    %ebx,%edx
  8035cf:	83 c4 1c             	add    $0x1c,%esp
  8035d2:	5b                   	pop    %ebx
  8035d3:	5e                   	pop    %esi
  8035d4:	5f                   	pop    %edi
  8035d5:	5d                   	pop    %ebp
  8035d6:	c3                   	ret    
  8035d7:	90                   	nop
  8035d8:	89 fd                	mov    %edi,%ebp
  8035da:	85 ff                	test   %edi,%edi
  8035dc:	75 0b                	jne    8035e9 <__umoddi3+0xe9>
  8035de:	b8 01 00 00 00       	mov    $0x1,%eax
  8035e3:	31 d2                	xor    %edx,%edx
  8035e5:	f7 f7                	div    %edi
  8035e7:	89 c5                	mov    %eax,%ebp
  8035e9:	89 f0                	mov    %esi,%eax
  8035eb:	31 d2                	xor    %edx,%edx
  8035ed:	f7 f5                	div    %ebp
  8035ef:	89 c8                	mov    %ecx,%eax
  8035f1:	f7 f5                	div    %ebp
  8035f3:	89 d0                	mov    %edx,%eax
  8035f5:	e9 44 ff ff ff       	jmp    80353e <__umoddi3+0x3e>
  8035fa:	66 90                	xchg   %ax,%ax
  8035fc:	89 c8                	mov    %ecx,%eax
  8035fe:	89 f2                	mov    %esi,%edx
  803600:	83 c4 1c             	add    $0x1c,%esp
  803603:	5b                   	pop    %ebx
  803604:	5e                   	pop    %esi
  803605:	5f                   	pop    %edi
  803606:	5d                   	pop    %ebp
  803607:	c3                   	ret    
  803608:	3b 04 24             	cmp    (%esp),%eax
  80360b:	72 06                	jb     803613 <__umoddi3+0x113>
  80360d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803611:	77 0f                	ja     803622 <__umoddi3+0x122>
  803613:	89 f2                	mov    %esi,%edx
  803615:	29 f9                	sub    %edi,%ecx
  803617:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80361b:	89 14 24             	mov    %edx,(%esp)
  80361e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803622:	8b 44 24 04          	mov    0x4(%esp),%eax
  803626:	8b 14 24             	mov    (%esp),%edx
  803629:	83 c4 1c             	add    $0x1c,%esp
  80362c:	5b                   	pop    %ebx
  80362d:	5e                   	pop    %esi
  80362e:	5f                   	pop    %edi
  80362f:	5d                   	pop    %ebp
  803630:	c3                   	ret    
  803631:	8d 76 00             	lea    0x0(%esi),%esi
  803634:	2b 04 24             	sub    (%esp),%eax
  803637:	19 fa                	sbb    %edi,%edx
  803639:	89 d1                	mov    %edx,%ecx
  80363b:	89 c6                	mov    %eax,%esi
  80363d:	e9 71 ff ff ff       	jmp    8035b3 <__umoddi3+0xb3>
  803642:	66 90                	xchg   %ax,%ax
  803644:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803648:	72 ea                	jb     803634 <__umoddi3+0x134>
  80364a:	89 d9                	mov    %ebx,%ecx
  80364c:	e9 62 ff ff ff       	jmp    8035b3 <__umoddi3+0xb3>
