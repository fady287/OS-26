
obj/user/mergesort_leakage:     file format elf32-i386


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
  800031:	e8 07 07 00 00       	call   80073d <libmain>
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
	{
		//2012: lock the interrupt
//		sys_lock_cons();
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 5b 25 00 00       	call   8025a1 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 c0 34 80 00       	push   $0x8034c0
  80004e:	e8 19 0c 00 00       	call   800c6c <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 c2 34 80 00       	push   $0x8034c2
  80005e:	e8 09 0c 00 00       	call   800c6c <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 d8 34 80 00       	push   $0x8034d8
  80006e:	e8 f9 0b 00 00       	call   800c6c <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 c2 34 80 00       	push   $0x8034c2
  80007e:	e8 e9 0b 00 00       	call   800c6c <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 c0 34 80 00       	push   $0x8034c0
  80008e:	e8 d9 0b 00 00       	call   800c6c <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 f0 34 80 00       	push   $0x8034f0
  8000a5:	e8 9b 12 00 00       	call   801345 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 9c 18 00 00       	call   80195c <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c9:	c1 e0 02             	shl    $0x2,%eax
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	50                   	push   %eax
  8000d0:	e8 91 1e 00 00       	call   801f66 <malloc>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 10 35 80 00       	push   $0x803510
  8000e3:	e8 84 0b 00 00       	call   800c6c <cprintf>
  8000e8:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000eb:	83 ec 0c             	sub    $0xc,%esp
  8000ee:	68 32 35 80 00       	push   $0x803532
  8000f3:	e8 74 0b 00 00       	call   800c6c <cprintf>
  8000f8:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000fb:	83 ec 0c             	sub    $0xc,%esp
  8000fe:	68 40 35 80 00       	push   $0x803540
  800103:	e8 64 0b 00 00       	call   800c6c <cprintf>
  800108:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  80010b:	83 ec 0c             	sub    $0xc,%esp
  80010e:	68 4f 35 80 00       	push   $0x80354f
  800113:	e8 54 0b 00 00       	call   800c6c <cprintf>
  800118:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 5f 35 80 00       	push   $0x80355f
  800123:	e8 44 0b 00 00       	call   800c6c <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  80012b:	e8 ea 05 00 00       	call   80071a <getchar>
  800130:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800133:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800137:	83 ec 0c             	sub    $0xc,%esp
  80013a:	50                   	push   %eax
  80013b:	e8 bb 05 00 00       	call   8006fb <cputchar>
  800140:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800143:	83 ec 0c             	sub    $0xc,%esp
  800146:	6a 0a                	push   $0xa
  800148:	e8 ae 05 00 00       	call   8006fb <cputchar>
  80014d:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800150:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800154:	74 0c                	je     800162 <_main+0x12a>
  800156:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80015a:	74 06                	je     800162 <_main+0x12a>
  80015c:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800160:	75 b9                	jne    80011b <_main+0xe3>
		}
		sys_unlock_cons();
  800162:	e8 54 24 00 00       	call   8025bb <sys_unlock_cons>
//		sys_unlock_cons();

		int  i ;
		switch (Chose)
  800167:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80016b:	83 f8 62             	cmp    $0x62,%eax
  80016e:	74 1d                	je     80018d <_main+0x155>
  800170:	83 f8 63             	cmp    $0x63,%eax
  800173:	74 2b                	je     8001a0 <_main+0x168>
  800175:	83 f8 61             	cmp    $0x61,%eax
  800178:	75 39                	jne    8001b3 <_main+0x17b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 f0             	pushl  -0x10(%ebp)
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	e8 e6 01 00 00       	call   80036e <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 04 02 00 00       	call   80039f <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 26 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 13 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001c4:	83 ec 04             	sub    $0x4,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	6a 01                	push   $0x1
  8001cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cf:	e8 d2 02 00 00       	call   8004a6 <MSort>
  8001d4:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
  8001d7:	e8 c5 23 00 00       	call   8025a1 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	68 68 35 80 00       	push   $0x803568
  8001e4:	e8 83 0a 00 00       	call   800c6c <cprintf>
  8001e9:	83 c4 10             	add    $0x10,%esp
			//PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ec:	e8 ca 23 00 00       	call   8025bb <sys_unlock_cons>
//		sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001f1:	83 ec 08             	sub    $0x8,%esp
  8001f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001fa:	e8 c5 00 00 00       	call   8002c4 <CheckSorted>
  8001ff:	83 c4 10             	add    $0x10,%esp
  800202:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800205:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800209:	75 14                	jne    80021f <_main+0x1e7>
  80020b:	83 ec 04             	sub    $0x4,%esp
  80020e:	68 9c 35 80 00       	push   $0x80359c
  800213:	6a 51                	push   $0x51
  800215:	68 be 35 80 00       	push   $0x8035be
  80021a:	e8 7f 07 00 00       	call   80099e <_panic>
		else
		{
//			sys_lock_cons();
			sys_lock_cons();
  80021f:	e8 7d 23 00 00       	call   8025a1 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 d8 35 80 00       	push   $0x8035d8
  80022c:	e8 3b 0a 00 00       	call   800c6c <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 0c 36 80 00       	push   $0x80360c
  80023c:	e8 2b 0a 00 00       	call   800c6c <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 40 36 80 00       	push   $0x803640
  80024c:	e8 1b 0a 00 00       	call   800c6c <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800254:	e8 62 23 00 00       	call   8025bb <sys_unlock_cons>
		}

		//free(Elements) ;

//		sys_lock_cons();
		sys_lock_cons();
  800259:	e8 43 23 00 00       	call   8025a1 <sys_lock_cons>
		{
			Chose = 0 ;
  80025e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800262:	eb 42                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800264:	83 ec 0c             	sub    $0xc,%esp
  800267:	68 72 36 80 00       	push   $0x803672
  80026c:	e8 fb 09 00 00       	call   800c6c <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800274:	e8 a1 04 00 00       	call   80071a <getchar>
  800279:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 72 04 00 00       	call   8006fb <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 65 04 00 00       	call   8006fb <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 58 04 00 00       	call   8006fb <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b2                	jne    800264 <_main+0x22c>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b2:	e8 04 23 00 00       	call   8025bb <sys_unlock_cons>
//		sys_unlock_cons();

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

}
  8002c1:	90                   	nop
  8002c2:	c9                   	leave  
  8002c3:	c3                   	ret    

008002c4 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002d8:	eb 33                	jmp    80030d <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	8b 10                	mov    (%eax),%edx
  8002eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ee:	40                   	inc    %eax
  8002ef:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f9:	01 c8                	add    %ecx,%eax
  8002fb:	8b 00                	mov    (%eax),%eax
  8002fd:	39 c2                	cmp    %eax,%edx
  8002ff:	7e 09                	jle    80030a <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800301:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800308:	eb 0c                	jmp    800316 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030a:	ff 45 f8             	incl   -0x8(%ebp)
  80030d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800310:	48                   	dec    %eax
  800311:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800314:	7f c4                	jg     8002da <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800316:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800319:	c9                   	leave  
  80031a:	c3                   	ret    

0080031b <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80031b:	55                   	push   %ebp
  80031c:	89 e5                	mov    %esp,%ebp
  80031e:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800321:	8b 45 0c             	mov    0xc(%ebp),%eax
  800324:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032b:	8b 45 08             	mov    0x8(%ebp),%eax
  80032e:	01 d0                	add    %edx,%eax
  800330:	8b 00                	mov    (%eax),%eax
  800332:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800335:	8b 45 0c             	mov    0xc(%ebp),%eax
  800338:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c2                	add    %eax,%edx
  800344:	8b 45 10             	mov    0x10(%ebp),%eax
  800347:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80034e:	8b 45 08             	mov    0x8(%ebp),%eax
  800351:	01 c8                	add    %ecx,%eax
  800353:	8b 00                	mov    (%eax),%eax
  800355:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800357:	8b 45 10             	mov    0x10(%ebp),%eax
  80035a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800361:	8b 45 08             	mov    0x8(%ebp),%eax
  800364:	01 c2                	add    %eax,%edx
  800366:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800369:	89 02                	mov    %eax,(%edx)
}
  80036b:	90                   	nop
  80036c:	c9                   	leave  
  80036d:	c3                   	ret    

0080036e <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80036e:	55                   	push   %ebp
  80036f:	89 e5                	mov    %esp,%ebp
  800371:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80037b:	eb 17                	jmp    800394 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800387:	8b 45 08             	mov    0x8(%ebp),%eax
  80038a:	01 c2                	add    %eax,%edx
  80038c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038f:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800391:	ff 45 fc             	incl   -0x4(%ebp)
  800394:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800397:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039a:	7c e1                	jl     80037d <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80039c:	90                   	nop
  80039d:	c9                   	leave  
  80039e:	c3                   	ret    

0080039f <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  80039f:	55                   	push   %ebp
  8003a0:	89 e5                	mov    %esp,%ebp
  8003a2:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003ac:	eb 1b                	jmp    8003c9 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003bb:	01 c2                	add    %eax,%edx
  8003bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c0:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c3:	48                   	dec    %eax
  8003c4:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003c6:	ff 45 fc             	incl   -0x4(%ebp)
  8003c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003cc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003cf:	7c dd                	jl     8003ae <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d1:	90                   	nop
  8003d2:	c9                   	leave  
  8003d3:	c3                   	ret    

008003d4 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d4:	55                   	push   %ebp
  8003d5:	89 e5                	mov    %esp,%ebp
  8003d7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003da:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003dd:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e2:	f7 e9                	imul   %ecx
  8003e4:	c1 f9 1f             	sar    $0x1f,%ecx
  8003e7:	89 d0                	mov    %edx,%eax
  8003e9:	29 c8                	sub    %ecx,%eax
  8003eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f5:	eb 1e                	jmp    800415 <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800407:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040a:	99                   	cltd   
  80040b:	f7 7d f8             	idivl  -0x8(%ebp)
  80040e:	89 d0                	mov    %edx,%eax
  800410:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  800412:	ff 45 fc             	incl   -0x4(%ebp)
  800415:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800418:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041b:	7c da                	jl     8003f7 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041d:	90                   	nop
  80041e:	c9                   	leave  
  80041f:	c3                   	ret    

00800420 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800420:	55                   	push   %ebp
  800421:	89 e5                	mov    %esp,%ebp
  800423:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800426:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800434:	eb 42                	jmp    800478 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800436:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800439:	99                   	cltd   
  80043a:	f7 7d f0             	idivl  -0x10(%ebp)
  80043d:	89 d0                	mov    %edx,%eax
  80043f:	85 c0                	test   %eax,%eax
  800441:	75 10                	jne    800453 <PrintElements+0x33>
			cprintf("\n");
  800443:	83 ec 0c             	sub    $0xc,%esp
  800446:	68 c0 34 80 00       	push   $0x8034c0
  80044b:	e8 1c 08 00 00       	call   800c6c <cprintf>
  800450:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800453:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 d0                	add    %edx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	83 ec 08             	sub    $0x8,%esp
  800467:	50                   	push   %eax
  800468:	68 90 36 80 00       	push   $0x803690
  80046d:	e8 fa 07 00 00       	call   800c6c <cprintf>
  800472:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800475:	ff 45 f4             	incl   -0xc(%ebp)
  800478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047b:	48                   	dec    %eax
  80047c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047f:	7f b5                	jg     800436 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800481:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800484:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	01 d0                	add    %edx,%eax
  800490:	8b 00                	mov    (%eax),%eax
  800492:	83 ec 08             	sub    $0x8,%esp
  800495:	50                   	push   %eax
  800496:	68 95 36 80 00       	push   $0x803695
  80049b:	e8 cc 07 00 00       	call   800c6c <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp

}
  8004a3:	90                   	nop
  8004a4:	c9                   	leave  
  8004a5:	c3                   	ret    

008004a6 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a6:	55                   	push   %ebp
  8004a7:	89 e5                	mov    %esp,%ebp
  8004a9:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004af:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b2:	7d 54                	jge    800508 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ba:	01 d0                	add    %edx,%eax
  8004bc:	89 c2                	mov    %eax,%edx
  8004be:	c1 ea 1f             	shr    $0x1f,%edx
  8004c1:	01 d0                	add    %edx,%eax
  8004c3:	d1 f8                	sar    %eax
  8004c5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c8:	83 ec 04             	sub    $0x4,%esp
  8004cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ce:	ff 75 0c             	pushl  0xc(%ebp)
  8004d1:	ff 75 08             	pushl  0x8(%ebp)
  8004d4:	e8 cd ff ff ff       	call   8004a6 <MSort>
  8004d9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004df:	40                   	inc    %eax
  8004e0:	83 ec 04             	sub    $0x4,%esp
  8004e3:	ff 75 10             	pushl  0x10(%ebp)
  8004e6:	50                   	push   %eax
  8004e7:	ff 75 08             	pushl  0x8(%ebp)
  8004ea:	e8 b7 ff ff ff       	call   8004a6 <MSort>
  8004ef:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f2:	ff 75 10             	pushl  0x10(%ebp)
  8004f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f8:	ff 75 0c             	pushl  0xc(%ebp)
  8004fb:	ff 75 08             	pushl  0x8(%ebp)
  8004fe:	e8 08 00 00 00       	call   80050b <Merge>
  800503:	83 c4 10             	add    $0x10,%esp
  800506:	eb 01                	jmp    800509 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800508:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800509:	c9                   	leave  
  80050a:	c3                   	ret    

0080050b <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
  80050e:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800511:	8b 45 10             	mov    0x10(%ebp),%eax
  800514:	2b 45 0c             	sub    0xc(%ebp),%eax
  800517:	40                   	inc    %eax
  800518:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051b:	8b 45 14             	mov    0x14(%ebp),%eax
  80051e:	2b 45 10             	sub    0x10(%ebp),%eax
  800521:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800524:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800535:	c1 e0 02             	shl    $0x2,%eax
  800538:	83 ec 0c             	sub    $0xc,%esp
  80053b:	50                   	push   %eax
  80053c:	e8 25 1a 00 00       	call   801f66 <malloc>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800547:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054a:	c1 e0 02             	shl    $0x2,%eax
  80054d:	83 ec 0c             	sub    $0xc,%esp
  800550:	50                   	push   %eax
  800551:	e8 10 1a 00 00       	call   801f66 <malloc>
  800556:	83 c4 10             	add    $0x10,%esp
  800559:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800563:	eb 2f                	jmp    800594 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800565:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800568:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800572:	01 c2                	add    %eax,%edx
  800574:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	01 c8                	add    %ecx,%eax
  80057c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800581:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	01 c8                	add    %ecx,%eax
  80058d:	8b 00                	mov    (%eax),%eax
  80058f:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800591:	ff 45 ec             	incl   -0x14(%ebp)
  800594:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800597:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059a:	7c c9                	jl     800565 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a3:	eb 2a                	jmp    8005cf <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b2:	01 c2                	add    %eax,%edx
  8005b4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	01 c8                	add    %ecx,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005cc:	ff 45 e8             	incl   -0x18(%ebp)
  8005cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d5:	7c ce                	jl     8005a5 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005dd:	e9 0a 01 00 00       	jmp    8006ec <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e8:	0f 8d 95 00 00 00    	jge    800683 <Merge+0x178>
  8005ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f4:	0f 8d 89 00 00 00    	jge    800683 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800604:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800607:	01 d0                	add    %edx,%eax
  800609:	8b 10                	mov    (%eax),%edx
  80060b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8b 00                	mov    (%eax),%eax
  80061c:	39 c2                	cmp    %eax,%edx
  80061e:	7d 33                	jge    800653 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800620:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800623:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800628:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800635:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800638:	8d 50 01             	lea    0x1(%eax),%edx
  80063b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800645:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800648:	01 d0                	add    %edx,%eax
  80064a:	8b 00                	mov    (%eax),%eax
  80064c:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064e:	e9 96 00 00 00       	jmp    8006e9 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800653:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800656:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800668:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066b:	8d 50 01             	lea    0x1(%eax),%edx
  80066e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800671:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800678:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067b:	01 d0                	add    %edx,%eax
  80067d:	8b 00                	mov    (%eax),%eax
  80067f:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800681:	eb 66                	jmp    8006e9 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800683:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800686:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800689:	7d 30                	jge    8006bb <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800693:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069a:	8b 45 08             	mov    0x8(%ebp),%eax
  80069d:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a3:	8d 50 01             	lea    0x1(%eax),%edx
  8006a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b3:	01 d0                	add    %edx,%eax
  8006b5:	8b 00                	mov    (%eax),%eax
  8006b7:	89 01                	mov    %eax,(%ecx)
  8006b9:	eb 2e                	jmp    8006e9 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006be:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cd:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d3:	8d 50 01             	lea    0x1(%eax),%edx
  8006d6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	8b 00                	mov    (%eax),%eax
  8006e7:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e9:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ef:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f2:	0f 8e ea fe ff ff    	jle    8005e2 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f8:	90                   	nop
  8006f9:	c9                   	leave  
  8006fa:	c3                   	ret    

008006fb <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006fb:	55                   	push   %ebp
  8006fc:	89 e5                	mov    %esp,%ebp
  8006fe:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800701:	8b 45 08             	mov    0x8(%ebp),%eax
  800704:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800707:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80070b:	83 ec 0c             	sub    $0xc,%esp
  80070e:	50                   	push   %eax
  80070f:	e8 d5 1f 00 00       	call   8026e9 <sys_cputc>
  800714:	83 c4 10             	add    $0x10,%esp
}
  800717:	90                   	nop
  800718:	c9                   	leave  
  800719:	c3                   	ret    

0080071a <getchar>:


int
getchar(void)
{
  80071a:	55                   	push   %ebp
  80071b:	89 e5                	mov    %esp,%ebp
  80071d:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800720:	e8 63 1e 00 00       	call   802588 <sys_cgetc>
  800725:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800728:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072c:	74 f2                	je     800720 <getchar+0x6>
	return c;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <iscons>:

int iscons(int fdnum)
{
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800736:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80073b:	5d                   	pop    %ebp
  80073c:	c3                   	ret    

0080073d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073d:	55                   	push   %ebp
  80073e:	89 e5                	mov    %esp,%ebp
  800740:	57                   	push   %edi
  800741:	56                   	push   %esi
  800742:	53                   	push   %ebx
  800743:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800749:	e8 cb 20 00 00       	call   802819 <sys_getenvindex>
  80074e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800751:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800754:	89 d0                	mov    %edx,%eax
  800756:	c1 e0 03             	shl    $0x3,%eax
  800759:	01 d0                	add    %edx,%eax
  80075b:	c1 e0 07             	shl    $0x7,%eax
  80075e:	01 d0                	add    %edx,%eax
  800760:	c1 e0 02             	shl    $0x2,%eax
  800763:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800768:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076d:	a1 24 40 80 00       	mov    0x804024,%eax
  800772:	8a 40 18             	mov    0x18(%eax),%al
  800775:	84 c0                	test   %al,%al
  800777:	74 0d                	je     800786 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800779:	a1 24 40 80 00       	mov    0x804024,%eax
  80077e:	83 c0 18             	add    $0x18,%eax
  800781:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800786:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80078a:	7e 0a                	jle    800796 <libmain+0x59>
		binaryname = argv[0];
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800796:	83 ec 08             	sub    $0x8,%esp
  800799:	ff 75 0c             	pushl  0xc(%ebp)
  80079c:	ff 75 08             	pushl  0x8(%ebp)
  80079f:	e8 94 f8 ff ff       	call   800038 <_main>
  8007a4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a7:	a1 00 40 80 00       	mov    0x804000,%eax
  8007ac:	85 c0                	test   %eax,%eax
  8007ae:	0f 84 b8 01 00 00    	je     80096c <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ba:	bb d8 37 80 00       	mov    $0x8037d8,%ebx
  8007bf:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c4:	89 c7                	mov    %eax,%edi
  8007c6:	89 de                	mov    %ebx,%esi
  8007c8:	89 d1                	mov    %edx,%ecx
  8007ca:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007cc:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d2:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d7:	b0 00                	mov    $0x0,%al
  8007d9:	89 d7                	mov    %edx,%edi
  8007db:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007dd:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e4:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e7:	83 ec 08             	sub    $0x8,%esp
  8007ea:	50                   	push   %eax
  8007eb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007f1:	50                   	push   %eax
  8007f2:	e8 22 22 00 00       	call   802a19 <sys_utilities>
  8007f7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007fa:	e8 a2 1d 00 00       	call   8025a1 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 b4 36 80 00       	push   $0x8036b4
  800807:	e8 60 04 00 00       	call   800c6c <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800812:	85 c0                	test   %eax,%eax
  800814:	74 58                	je     80086e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800816:	e8 1c 22 00 00       	call   802a37 <sys_get_optimal_num_faults>
  80081b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	bb 3c 38 80 00       	mov    $0x80383c,%ebx
  800829:	ba 11 00 00 00       	mov    $0x11,%edx
  80082e:	89 c7                	mov    %eax,%edi
  800830:	89 de                	mov    %ebx,%esi
  800832:	89 d1                	mov    %edx,%ecx
  800834:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800836:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800839:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083e:	b0 00                	mov    $0x0,%al
  800840:	89 d7                	mov    %edx,%edi
  800842:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800844:	83 ec 08             	sub    $0x8,%esp
  800847:	ff 75 dc             	pushl  -0x24(%ebp)
  80084a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800850:	50                   	push   %eax
  800851:	e8 c3 21 00 00       	call   802a19 <sys_utilities>
  800856:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 dc             	pushl  -0x24(%ebp)
  80085f:	68 dc 36 80 00       	push   $0x8036dc
  800864:	e8 03 04 00 00       	call   800c6c <cprintf>
  800869:	83 c4 10             	add    $0x10,%esp
  80086c:	eb 59                	jmp    8008c7 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086e:	a1 24 40 80 00       	mov    0x804024,%eax
  800873:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800879:	a1 24 40 80 00       	mov    0x804024,%eax
  80087e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800884:	83 ec 04             	sub    $0x4,%esp
  800887:	52                   	push   %edx
  800888:	50                   	push   %eax
  800889:	68 00 37 80 00       	push   $0x803700
  80088e:	e8 d9 03 00 00       	call   800c6c <cprintf>
  800893:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800896:	a1 24 40 80 00       	mov    0x804024,%eax
  80089b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008a1:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a6:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008ac:	a1 24 40 80 00       	mov    0x804024,%eax
  8008b1:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b7:	51                   	push   %ecx
  8008b8:	52                   	push   %edx
  8008b9:	50                   	push   %eax
  8008ba:	68 28 37 80 00       	push   $0x803728
  8008bf:	e8 a8 03 00 00       	call   800c6c <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008c7:	a1 24 40 80 00       	mov    0x804024,%eax
  8008cc:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	50                   	push   %eax
  8008d6:	68 80 37 80 00       	push   $0x803780
  8008db:	e8 8c 03 00 00       	call   800c6c <cprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008e3:	83 ec 0c             	sub    $0xc,%esp
  8008e6:	68 94 37 80 00       	push   $0x803794
  8008eb:	e8 7c 03 00 00       	call   800c6c <cprintf>
  8008f0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008fa:	eb 29                	jmp    800925 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fc:	a1 24 40 80 00       	mov    0x804024,%eax
  800901:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800904:	81 c2 74 04 00 00    	add    $0x474,%edx
  80090a:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80090e:	83 ec 04             	sub    $0x4,%esp
  800911:	50                   	push   %eax
  800912:	ff 75 e4             	pushl  -0x1c(%ebp)
  800915:	68 ab 37 80 00       	push   $0x8037ab
  80091a:	e8 4d 03 00 00       	call   800c6c <cprintf>
  80091f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800922:	ff 45 e4             	incl   -0x1c(%ebp)
  800925:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800929:	7e d1                	jle    8008fc <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80092b:	83 ec 0c             	sub    $0xc,%esp
  80092e:	68 ba 37 80 00       	push   $0x8037ba
  800933:	e8 34 03 00 00       	call   800c6c <cprintf>
  800938:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80093b:	a1 24 40 80 00       	mov    0x804024,%eax
  800940:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800946:	83 ec 08             	sub    $0x8,%esp
  800949:	50                   	push   %eax
  80094a:	68 be 37 80 00       	push   $0x8037be
  80094f:	e8 18 03 00 00       	call   800c6c <cprintf>
  800954:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800957:	83 ec 0c             	sub    $0xc,%esp
  80095a:	68 b4 36 80 00       	push   $0x8036b4
  80095f:	e8 08 03 00 00       	call   800c6c <cprintf>
  800964:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800967:	e8 4f 1c 00 00       	call   8025bb <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80096c:	e8 1f 00 00 00       	call   800990 <exit>
}
  800971:	90                   	nop
  800972:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800975:	5b                   	pop    %ebx
  800976:	5e                   	pop    %esi
  800977:	5f                   	pop    %edi
  800978:	5d                   	pop    %ebp
  800979:	c3                   	ret    

0080097a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80097a:	55                   	push   %ebp
  80097b:	89 e5                	mov    %esp,%ebp
  80097d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800980:	83 ec 0c             	sub    $0xc,%esp
  800983:	6a 00                	push   $0x0
  800985:	e8 5b 1e 00 00       	call   8027e5 <sys_destroy_env>
  80098a:	83 c4 10             	add    $0x10,%esp
}
  80098d:	90                   	nop
  80098e:	c9                   	leave  
  80098f:	c3                   	ret    

00800990 <exit>:

void
exit(void)
{
  800990:	55                   	push   %ebp
  800991:	89 e5                	mov    %esp,%ebp
  800993:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800996:	e8 b0 1e 00 00       	call   80284b <sys_exit_env>
}
  80099b:	90                   	nop
  80099c:	c9                   	leave  
  80099d:	c3                   	ret    

0080099e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80099e:	55                   	push   %ebp
  80099f:	89 e5                	mov    %esp,%ebp
  8009a1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009a4:	8d 45 10             	lea    0x10(%ebp),%eax
  8009a7:	83 c0 04             	add    $0x4,%eax
  8009aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009ad:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009b2:	85 c0                	test   %eax,%eax
  8009b4:	74 16                	je     8009cc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009b6:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009bb:	83 ec 08             	sub    $0x8,%esp
  8009be:	50                   	push   %eax
  8009bf:	68 a0 38 80 00       	push   $0x8038a0
  8009c4:	e8 a3 02 00 00       	call   800c6c <cprintf>
  8009c9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009cc:	a1 04 40 80 00       	mov    0x804004,%eax
  8009d1:	83 ec 0c             	sub    $0xc,%esp
  8009d4:	ff 75 0c             	pushl  0xc(%ebp)
  8009d7:	ff 75 08             	pushl  0x8(%ebp)
  8009da:	50                   	push   %eax
  8009db:	68 a8 38 80 00       	push   $0x8038a8
  8009e0:	6a 74                	push   $0x74
  8009e2:	e8 b2 02 00 00       	call   800c99 <cprintf_colored>
  8009e7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ed:	83 ec 08             	sub    $0x8,%esp
  8009f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f3:	50                   	push   %eax
  8009f4:	e8 04 02 00 00       	call   800bfd <vcprintf>
  8009f9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009fc:	83 ec 08             	sub    $0x8,%esp
  8009ff:	6a 00                	push   $0x0
  800a01:	68 d0 38 80 00       	push   $0x8038d0
  800a06:	e8 f2 01 00 00       	call   800bfd <vcprintf>
  800a0b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a0e:	e8 7d ff ff ff       	call   800990 <exit>

	// should not return here
	while (1) ;
  800a13:	eb fe                	jmp    800a13 <_panic+0x75>

00800a15 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a15:	55                   	push   %ebp
  800a16:	89 e5                	mov    %esp,%ebp
  800a18:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a1b:	a1 24 40 80 00       	mov    0x804024,%eax
  800a20:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a29:	39 c2                	cmp    %eax,%edx
  800a2b:	74 14                	je     800a41 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a2d:	83 ec 04             	sub    $0x4,%esp
  800a30:	68 d4 38 80 00       	push   $0x8038d4
  800a35:	6a 26                	push   $0x26
  800a37:	68 20 39 80 00       	push   $0x803920
  800a3c:	e8 5d ff ff ff       	call   80099e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a48:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a4f:	e9 c5 00 00 00       	jmp    800b19 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a57:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a61:	01 d0                	add    %edx,%eax
  800a63:	8b 00                	mov    (%eax),%eax
  800a65:	85 c0                	test   %eax,%eax
  800a67:	75 08                	jne    800a71 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a69:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a6c:	e9 a5 00 00 00       	jmp    800b16 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a71:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a78:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a7f:	eb 69                	jmp    800aea <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a81:	a1 24 40 80 00       	mov    0x804024,%eax
  800a86:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a8c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a8f:	89 d0                	mov    %edx,%eax
  800a91:	01 c0                	add    %eax,%eax
  800a93:	01 d0                	add    %edx,%eax
  800a95:	c1 e0 03             	shl    $0x3,%eax
  800a98:	01 c8                	add    %ecx,%eax
  800a9a:	8a 40 04             	mov    0x4(%eax),%al
  800a9d:	84 c0                	test   %al,%al
  800a9f:	75 46                	jne    800ae7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aa1:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aac:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aaf:	89 d0                	mov    %edx,%eax
  800ab1:	01 c0                	add    %eax,%eax
  800ab3:	01 d0                	add    %edx,%eax
  800ab5:	c1 e0 03             	shl    $0x3,%eax
  800ab8:	01 c8                	add    %ecx,%eax
  800aba:	8b 00                	mov    (%eax),%eax
  800abc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800abf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ac2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ac7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ac9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad6:	01 c8                	add    %ecx,%eax
  800ad8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ada:	39 c2                	cmp    %eax,%edx
  800adc:	75 09                	jne    800ae7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ade:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ae5:	eb 15                	jmp    800afc <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ae7:	ff 45 e8             	incl   -0x18(%ebp)
  800aea:	a1 24 40 80 00       	mov    0x804024,%eax
  800aef:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800af5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800af8:	39 c2                	cmp    %eax,%edx
  800afa:	77 85                	ja     800a81 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800afc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b00:	75 14                	jne    800b16 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b02:	83 ec 04             	sub    $0x4,%esp
  800b05:	68 2c 39 80 00       	push   $0x80392c
  800b0a:	6a 3a                	push   $0x3a
  800b0c:	68 20 39 80 00       	push   $0x803920
  800b11:	e8 88 fe ff ff       	call   80099e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b16:	ff 45 f0             	incl   -0x10(%ebp)
  800b19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b1f:	0f 8c 2f ff ff ff    	jl     800a54 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b25:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b2c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b33:	eb 26                	jmp    800b5b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b35:	a1 24 40 80 00       	mov    0x804024,%eax
  800b3a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b40:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b43:	89 d0                	mov    %edx,%eax
  800b45:	01 c0                	add    %eax,%eax
  800b47:	01 d0                	add    %edx,%eax
  800b49:	c1 e0 03             	shl    $0x3,%eax
  800b4c:	01 c8                	add    %ecx,%eax
  800b4e:	8a 40 04             	mov    0x4(%eax),%al
  800b51:	3c 01                	cmp    $0x1,%al
  800b53:	75 03                	jne    800b58 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b55:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b58:	ff 45 e0             	incl   -0x20(%ebp)
  800b5b:	a1 24 40 80 00       	mov    0x804024,%eax
  800b60:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b66:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b69:	39 c2                	cmp    %eax,%edx
  800b6b:	77 c8                	ja     800b35 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b70:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b73:	74 14                	je     800b89 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b75:	83 ec 04             	sub    $0x4,%esp
  800b78:	68 80 39 80 00       	push   $0x803980
  800b7d:	6a 44                	push   $0x44
  800b7f:	68 20 39 80 00       	push   $0x803920
  800b84:	e8 15 fe ff ff       	call   80099e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b89:	90                   	nop
  800b8a:	c9                   	leave  
  800b8b:	c3                   	ret    

00800b8c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b8c:	55                   	push   %ebp
  800b8d:	89 e5                	mov    %esp,%ebp
  800b8f:	53                   	push   %ebx
  800b90:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b96:	8b 00                	mov    (%eax),%eax
  800b98:	8d 48 01             	lea    0x1(%eax),%ecx
  800b9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9e:	89 0a                	mov    %ecx,(%edx)
  800ba0:	8b 55 08             	mov    0x8(%ebp),%edx
  800ba3:	88 d1                	mov    %dl,%cl
  800ba5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800baf:	8b 00                	mov    (%eax),%eax
  800bb1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bb6:	75 30                	jne    800be8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bb8:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bbe:	a0 40 40 80 00       	mov    0x804040,%al
  800bc3:	0f b6 c0             	movzbl %al,%eax
  800bc6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc9:	8b 09                	mov    (%ecx),%ecx
  800bcb:	89 cb                	mov    %ecx,%ebx
  800bcd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bd0:	83 c1 08             	add    $0x8,%ecx
  800bd3:	52                   	push   %edx
  800bd4:	50                   	push   %eax
  800bd5:	53                   	push   %ebx
  800bd6:	51                   	push   %ecx
  800bd7:	e8 81 19 00 00       	call   80255d <sys_cputs>
  800bdc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800be8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800beb:	8b 40 04             	mov    0x4(%eax),%eax
  800bee:	8d 50 01             	lea    0x1(%eax),%edx
  800bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf4:	89 50 04             	mov    %edx,0x4(%eax)
}
  800bf7:	90                   	nop
  800bf8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bfb:	c9                   	leave  
  800bfc:	c3                   	ret    

00800bfd <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bfd:	55                   	push   %ebp
  800bfe:	89 e5                	mov    %esp,%ebp
  800c00:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c06:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c0d:	00 00 00 
	b.cnt = 0;
  800c10:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c17:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c1a:	ff 75 0c             	pushl  0xc(%ebp)
  800c1d:	ff 75 08             	pushl  0x8(%ebp)
  800c20:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c26:	50                   	push   %eax
  800c27:	68 8c 0b 80 00       	push   $0x800b8c
  800c2c:	e8 5a 02 00 00       	call   800e8b <vprintfmt>
  800c31:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c34:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c3a:	a0 40 40 80 00       	mov    0x804040,%al
  800c3f:	0f b6 c0             	movzbl %al,%eax
  800c42:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c48:	52                   	push   %edx
  800c49:	50                   	push   %eax
  800c4a:	51                   	push   %ecx
  800c4b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c51:	83 c0 08             	add    $0x8,%eax
  800c54:	50                   	push   %eax
  800c55:	e8 03 19 00 00       	call   80255d <sys_cputs>
  800c5a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c5d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c64:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c6a:	c9                   	leave  
  800c6b:	c3                   	ret    

00800c6c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c6c:	55                   	push   %ebp
  800c6d:	89 e5                	mov    %esp,%ebp
  800c6f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c72:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c79:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 f4             	pushl  -0xc(%ebp)
  800c88:	50                   	push   %eax
  800c89:	e8 6f ff ff ff       	call   800bfd <vcprintf>
  800c8e:	83 c4 10             	add    $0x10,%esp
  800c91:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c97:	c9                   	leave  
  800c98:	c3                   	ret    

00800c99 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c99:	55                   	push   %ebp
  800c9a:	89 e5                	mov    %esp,%ebp
  800c9c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c9f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	c1 e0 08             	shl    $0x8,%eax
  800cac:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cb1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb4:	83 c0 04             	add    $0x4,%eax
  800cb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbd:	83 ec 08             	sub    $0x8,%esp
  800cc0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc3:	50                   	push   %eax
  800cc4:	e8 34 ff ff ff       	call   800bfd <vcprintf>
  800cc9:	83 c4 10             	add    $0x10,%esp
  800ccc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ccf:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cd6:	07 00 00 

	return cnt;
  800cd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cdc:	c9                   	leave  
  800cdd:	c3                   	ret    

00800cde <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cde:	55                   	push   %ebp
  800cdf:	89 e5                	mov    %esp,%ebp
  800ce1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ce4:	e8 b8 18 00 00       	call   8025a1 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ce9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cef:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf2:	83 ec 08             	sub    $0x8,%esp
  800cf5:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf8:	50                   	push   %eax
  800cf9:	e8 ff fe ff ff       	call   800bfd <vcprintf>
  800cfe:	83 c4 10             	add    $0x10,%esp
  800d01:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d04:	e8 b2 18 00 00       	call   8025bb <sys_unlock_cons>
	return cnt;
  800d09:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d0c:	c9                   	leave  
  800d0d:	c3                   	ret    

00800d0e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d0e:	55                   	push   %ebp
  800d0f:	89 e5                	mov    %esp,%ebp
  800d11:	53                   	push   %ebx
  800d12:	83 ec 14             	sub    $0x14,%esp
  800d15:	8b 45 10             	mov    0x10(%ebp),%eax
  800d18:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d21:	8b 45 18             	mov    0x18(%ebp),%eax
  800d24:	ba 00 00 00 00       	mov    $0x0,%edx
  800d29:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d2c:	77 55                	ja     800d83 <printnum+0x75>
  800d2e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d31:	72 05                	jb     800d38 <printnum+0x2a>
  800d33:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d36:	77 4b                	ja     800d83 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d38:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d3b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d3e:	8b 45 18             	mov    0x18(%ebp),%eax
  800d41:	ba 00 00 00 00       	mov    $0x0,%edx
  800d46:	52                   	push   %edx
  800d47:	50                   	push   %eax
  800d48:	ff 75 f4             	pushl  -0xc(%ebp)
  800d4b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d4e:	e8 01 25 00 00       	call   803254 <__udivdi3>
  800d53:	83 c4 10             	add    $0x10,%esp
  800d56:	83 ec 04             	sub    $0x4,%esp
  800d59:	ff 75 20             	pushl  0x20(%ebp)
  800d5c:	53                   	push   %ebx
  800d5d:	ff 75 18             	pushl  0x18(%ebp)
  800d60:	52                   	push   %edx
  800d61:	50                   	push   %eax
  800d62:	ff 75 0c             	pushl  0xc(%ebp)
  800d65:	ff 75 08             	pushl  0x8(%ebp)
  800d68:	e8 a1 ff ff ff       	call   800d0e <printnum>
  800d6d:	83 c4 20             	add    $0x20,%esp
  800d70:	eb 1a                	jmp    800d8c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d72:	83 ec 08             	sub    $0x8,%esp
  800d75:	ff 75 0c             	pushl  0xc(%ebp)
  800d78:	ff 75 20             	pushl  0x20(%ebp)
  800d7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7e:	ff d0                	call   *%eax
  800d80:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d83:	ff 4d 1c             	decl   0x1c(%ebp)
  800d86:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d8a:	7f e6                	jg     800d72 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d8c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d8f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d9a:	53                   	push   %ebx
  800d9b:	51                   	push   %ecx
  800d9c:	52                   	push   %edx
  800d9d:	50                   	push   %eax
  800d9e:	e8 c1 25 00 00       	call   803364 <__umoddi3>
  800da3:	83 c4 10             	add    $0x10,%esp
  800da6:	05 f4 3b 80 00       	add    $0x803bf4,%eax
  800dab:	8a 00                	mov    (%eax),%al
  800dad:	0f be c0             	movsbl %al,%eax
  800db0:	83 ec 08             	sub    $0x8,%esp
  800db3:	ff 75 0c             	pushl  0xc(%ebp)
  800db6:	50                   	push   %eax
  800db7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dba:	ff d0                	call   *%eax
  800dbc:	83 c4 10             	add    $0x10,%esp
}
  800dbf:	90                   	nop
  800dc0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dc3:	c9                   	leave  
  800dc4:	c3                   	ret    

00800dc5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dc5:	55                   	push   %ebp
  800dc6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dc8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dcc:	7e 1c                	jle    800dea <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dce:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd1:	8b 00                	mov    (%eax),%eax
  800dd3:	8d 50 08             	lea    0x8(%eax),%edx
  800dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd9:	89 10                	mov    %edx,(%eax)
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8b 00                	mov    (%eax),%eax
  800de0:	83 e8 08             	sub    $0x8,%eax
  800de3:	8b 50 04             	mov    0x4(%eax),%edx
  800de6:	8b 00                	mov    (%eax),%eax
  800de8:	eb 40                	jmp    800e2a <getuint+0x65>
	else if (lflag)
  800dea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dee:	74 1e                	je     800e0e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	8b 00                	mov    (%eax),%eax
  800df5:	8d 50 04             	lea    0x4(%eax),%edx
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	89 10                	mov    %edx,(%eax)
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	8b 00                	mov    (%eax),%eax
  800e02:	83 e8 04             	sub    $0x4,%eax
  800e05:	8b 00                	mov    (%eax),%eax
  800e07:	ba 00 00 00 00       	mov    $0x0,%edx
  800e0c:	eb 1c                	jmp    800e2a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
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
}
  800e2a:	5d                   	pop    %ebp
  800e2b:	c3                   	ret    

00800e2c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e2c:	55                   	push   %ebp
  800e2d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e33:	7e 1c                	jle    800e51 <getint+0x25>
		return va_arg(*ap, long long);
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	8b 00                	mov    (%eax),%eax
  800e3a:	8d 50 08             	lea    0x8(%eax),%edx
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	89 10                	mov    %edx,(%eax)
  800e42:	8b 45 08             	mov    0x8(%ebp),%eax
  800e45:	8b 00                	mov    (%eax),%eax
  800e47:	83 e8 08             	sub    $0x8,%eax
  800e4a:	8b 50 04             	mov    0x4(%eax),%edx
  800e4d:	8b 00                	mov    (%eax),%eax
  800e4f:	eb 38                	jmp    800e89 <getint+0x5d>
	else if (lflag)
  800e51:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e55:	74 1a                	je     800e71 <getint+0x45>
		return va_arg(*ap, long);
  800e57:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5a:	8b 00                	mov    (%eax),%eax
  800e5c:	8d 50 04             	lea    0x4(%eax),%edx
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	89 10                	mov    %edx,(%eax)
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	83 e8 04             	sub    $0x4,%eax
  800e6c:	8b 00                	mov    (%eax),%eax
  800e6e:	99                   	cltd   
  800e6f:	eb 18                	jmp    800e89 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8b 00                	mov    (%eax),%eax
  800e76:	8d 50 04             	lea    0x4(%eax),%edx
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	89 10                	mov    %edx,(%eax)
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	8b 00                	mov    (%eax),%eax
  800e83:	83 e8 04             	sub    $0x4,%eax
  800e86:	8b 00                	mov    (%eax),%eax
  800e88:	99                   	cltd   
}
  800e89:	5d                   	pop    %ebp
  800e8a:	c3                   	ret    

00800e8b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e8b:	55                   	push   %ebp
  800e8c:	89 e5                	mov    %esp,%ebp
  800e8e:	56                   	push   %esi
  800e8f:	53                   	push   %ebx
  800e90:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e93:	eb 17                	jmp    800eac <vprintfmt+0x21>
			if (ch == '\0')
  800e95:	85 db                	test   %ebx,%ebx
  800e97:	0f 84 c1 03 00 00    	je     80125e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e9d:	83 ec 08             	sub    $0x8,%esp
  800ea0:	ff 75 0c             	pushl  0xc(%ebp)
  800ea3:	53                   	push   %ebx
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	ff d0                	call   *%eax
  800ea9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eac:	8b 45 10             	mov    0x10(%ebp),%eax
  800eaf:	8d 50 01             	lea    0x1(%eax),%edx
  800eb2:	89 55 10             	mov    %edx,0x10(%ebp)
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f b6 d8             	movzbl %al,%ebx
  800eba:	83 fb 25             	cmp    $0x25,%ebx
  800ebd:	75 d6                	jne    800e95 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ebf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ec3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800eca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ed1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ed8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800edf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee2:	8d 50 01             	lea    0x1(%eax),%edx
  800ee5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	0f b6 d8             	movzbl %al,%ebx
  800eed:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ef0:	83 f8 5b             	cmp    $0x5b,%eax
  800ef3:	0f 87 3d 03 00 00    	ja     801236 <vprintfmt+0x3ab>
  800ef9:	8b 04 85 18 3c 80 00 	mov    0x803c18(,%eax,4),%eax
  800f00:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f02:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f06:	eb d7                	jmp    800edf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f08:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f0c:	eb d1                	jmp    800edf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f0e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f15:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f18:	89 d0                	mov    %edx,%eax
  800f1a:	c1 e0 02             	shl    $0x2,%eax
  800f1d:	01 d0                	add    %edx,%eax
  800f1f:	01 c0                	add    %eax,%eax
  800f21:	01 d8                	add    %ebx,%eax
  800f23:	83 e8 30             	sub    $0x30,%eax
  800f26:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f29:	8b 45 10             	mov    0x10(%ebp),%eax
  800f2c:	8a 00                	mov    (%eax),%al
  800f2e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f31:	83 fb 2f             	cmp    $0x2f,%ebx
  800f34:	7e 3e                	jle    800f74 <vprintfmt+0xe9>
  800f36:	83 fb 39             	cmp    $0x39,%ebx
  800f39:	7f 39                	jg     800f74 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f3b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f3e:	eb d5                	jmp    800f15 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f40:	8b 45 14             	mov    0x14(%ebp),%eax
  800f43:	83 c0 04             	add    $0x4,%eax
  800f46:	89 45 14             	mov    %eax,0x14(%ebp)
  800f49:	8b 45 14             	mov    0x14(%ebp),%eax
  800f4c:	83 e8 04             	sub    $0x4,%eax
  800f4f:	8b 00                	mov    (%eax),%eax
  800f51:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f54:	eb 1f                	jmp    800f75 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f56:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f5a:	79 83                	jns    800edf <vprintfmt+0x54>
				width = 0;
  800f5c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f63:	e9 77 ff ff ff       	jmp    800edf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f68:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f6f:	e9 6b ff ff ff       	jmp    800edf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f74:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f75:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f79:	0f 89 60 ff ff ff    	jns    800edf <vprintfmt+0x54>
				width = precision, precision = -1;
  800f7f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f82:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f85:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f8c:	e9 4e ff ff ff       	jmp    800edf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f91:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f94:	e9 46 ff ff ff       	jmp    800edf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f99:	8b 45 14             	mov    0x14(%ebp),%eax
  800f9c:	83 c0 04             	add    $0x4,%eax
  800f9f:	89 45 14             	mov    %eax,0x14(%ebp)
  800fa2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa5:	83 e8 04             	sub    $0x4,%eax
  800fa8:	8b 00                	mov    (%eax),%eax
  800faa:	83 ec 08             	sub    $0x8,%esp
  800fad:	ff 75 0c             	pushl  0xc(%ebp)
  800fb0:	50                   	push   %eax
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	ff d0                	call   *%eax
  800fb6:	83 c4 10             	add    $0x10,%esp
			break;
  800fb9:	e9 9b 02 00 00       	jmp    801259 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fbe:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc1:	83 c0 04             	add    $0x4,%eax
  800fc4:	89 45 14             	mov    %eax,0x14(%ebp)
  800fc7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fca:	83 e8 04             	sub    $0x4,%eax
  800fcd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fcf:	85 db                	test   %ebx,%ebx
  800fd1:	79 02                	jns    800fd5 <vprintfmt+0x14a>
				err = -err;
  800fd3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fd5:	83 fb 64             	cmp    $0x64,%ebx
  800fd8:	7f 0b                	jg     800fe5 <vprintfmt+0x15a>
  800fda:	8b 34 9d 60 3a 80 00 	mov    0x803a60(,%ebx,4),%esi
  800fe1:	85 f6                	test   %esi,%esi
  800fe3:	75 19                	jne    800ffe <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fe5:	53                   	push   %ebx
  800fe6:	68 05 3c 80 00       	push   $0x803c05
  800feb:	ff 75 0c             	pushl  0xc(%ebp)
  800fee:	ff 75 08             	pushl  0x8(%ebp)
  800ff1:	e8 70 02 00 00       	call   801266 <printfmt>
  800ff6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ff9:	e9 5b 02 00 00       	jmp    801259 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ffe:	56                   	push   %esi
  800fff:	68 0e 3c 80 00       	push   $0x803c0e
  801004:	ff 75 0c             	pushl  0xc(%ebp)
  801007:	ff 75 08             	pushl  0x8(%ebp)
  80100a:	e8 57 02 00 00       	call   801266 <printfmt>
  80100f:	83 c4 10             	add    $0x10,%esp
			break;
  801012:	e9 42 02 00 00       	jmp    801259 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801017:	8b 45 14             	mov    0x14(%ebp),%eax
  80101a:	83 c0 04             	add    $0x4,%eax
  80101d:	89 45 14             	mov    %eax,0x14(%ebp)
  801020:	8b 45 14             	mov    0x14(%ebp),%eax
  801023:	83 e8 04             	sub    $0x4,%eax
  801026:	8b 30                	mov    (%eax),%esi
  801028:	85 f6                	test   %esi,%esi
  80102a:	75 05                	jne    801031 <vprintfmt+0x1a6>
				p = "(null)";
  80102c:	be 11 3c 80 00       	mov    $0x803c11,%esi
			if (width > 0 && padc != '-')
  801031:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801035:	7e 6d                	jle    8010a4 <vprintfmt+0x219>
  801037:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80103b:	74 67                	je     8010a4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80103d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801040:	83 ec 08             	sub    $0x8,%esp
  801043:	50                   	push   %eax
  801044:	56                   	push   %esi
  801045:	e8 26 05 00 00       	call   801570 <strnlen>
  80104a:	83 c4 10             	add    $0x10,%esp
  80104d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801050:	eb 16                	jmp    801068 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801052:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801056:	83 ec 08             	sub    $0x8,%esp
  801059:	ff 75 0c             	pushl  0xc(%ebp)
  80105c:	50                   	push   %eax
  80105d:	8b 45 08             	mov    0x8(%ebp),%eax
  801060:	ff d0                	call   *%eax
  801062:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801065:	ff 4d e4             	decl   -0x1c(%ebp)
  801068:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106c:	7f e4                	jg     801052 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80106e:	eb 34                	jmp    8010a4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801070:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801074:	74 1c                	je     801092 <vprintfmt+0x207>
  801076:	83 fb 1f             	cmp    $0x1f,%ebx
  801079:	7e 05                	jle    801080 <vprintfmt+0x1f5>
  80107b:	83 fb 7e             	cmp    $0x7e,%ebx
  80107e:	7e 12                	jle    801092 <vprintfmt+0x207>
					putch('?', putdat);
  801080:	83 ec 08             	sub    $0x8,%esp
  801083:	ff 75 0c             	pushl  0xc(%ebp)
  801086:	6a 3f                	push   $0x3f
  801088:	8b 45 08             	mov    0x8(%ebp),%eax
  80108b:	ff d0                	call   *%eax
  80108d:	83 c4 10             	add    $0x10,%esp
  801090:	eb 0f                	jmp    8010a1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801092:	83 ec 08             	sub    $0x8,%esp
  801095:	ff 75 0c             	pushl  0xc(%ebp)
  801098:	53                   	push   %ebx
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
  80109c:	ff d0                	call   *%eax
  80109e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010a1:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a4:	89 f0                	mov    %esi,%eax
  8010a6:	8d 70 01             	lea    0x1(%eax),%esi
  8010a9:	8a 00                	mov    (%eax),%al
  8010ab:	0f be d8             	movsbl %al,%ebx
  8010ae:	85 db                	test   %ebx,%ebx
  8010b0:	74 24                	je     8010d6 <vprintfmt+0x24b>
  8010b2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010b6:	78 b8                	js     801070 <vprintfmt+0x1e5>
  8010b8:	ff 4d e0             	decl   -0x20(%ebp)
  8010bb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010bf:	79 af                	jns    801070 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010c1:	eb 13                	jmp    8010d6 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010c3:	83 ec 08             	sub    $0x8,%esp
  8010c6:	ff 75 0c             	pushl  0xc(%ebp)
  8010c9:	6a 20                	push   $0x20
  8010cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ce:	ff d0                	call   *%eax
  8010d0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d3:	ff 4d e4             	decl   -0x1c(%ebp)
  8010d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010da:	7f e7                	jg     8010c3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010dc:	e9 78 01 00 00       	jmp    801259 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010e1:	83 ec 08             	sub    $0x8,%esp
  8010e4:	ff 75 e8             	pushl  -0x18(%ebp)
  8010e7:	8d 45 14             	lea    0x14(%ebp),%eax
  8010ea:	50                   	push   %eax
  8010eb:	e8 3c fd ff ff       	call   800e2c <getint>
  8010f0:	83 c4 10             	add    $0x10,%esp
  8010f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ff:	85 d2                	test   %edx,%edx
  801101:	79 23                	jns    801126 <vprintfmt+0x29b>
				putch('-', putdat);
  801103:	83 ec 08             	sub    $0x8,%esp
  801106:	ff 75 0c             	pushl  0xc(%ebp)
  801109:	6a 2d                	push   $0x2d
  80110b:	8b 45 08             	mov    0x8(%ebp),%eax
  80110e:	ff d0                	call   *%eax
  801110:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801113:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801116:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801119:	f7 d8                	neg    %eax
  80111b:	83 d2 00             	adc    $0x0,%edx
  80111e:	f7 da                	neg    %edx
  801120:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801123:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801126:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80112d:	e9 bc 00 00 00       	jmp    8011ee <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801132:	83 ec 08             	sub    $0x8,%esp
  801135:	ff 75 e8             	pushl  -0x18(%ebp)
  801138:	8d 45 14             	lea    0x14(%ebp),%eax
  80113b:	50                   	push   %eax
  80113c:	e8 84 fc ff ff       	call   800dc5 <getuint>
  801141:	83 c4 10             	add    $0x10,%esp
  801144:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801147:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80114a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801151:	e9 98 00 00 00       	jmp    8011ee <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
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
			putch('X', putdat);
  801176:	83 ec 08             	sub    $0x8,%esp
  801179:	ff 75 0c             	pushl  0xc(%ebp)
  80117c:	6a 58                	push   $0x58
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	ff d0                	call   *%eax
  801183:	83 c4 10             	add    $0x10,%esp
			break;
  801186:	e9 ce 00 00 00       	jmp    801259 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80118b:	83 ec 08             	sub    $0x8,%esp
  80118e:	ff 75 0c             	pushl  0xc(%ebp)
  801191:	6a 30                	push   $0x30
  801193:	8b 45 08             	mov    0x8(%ebp),%eax
  801196:	ff d0                	call   *%eax
  801198:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80119b:	83 ec 08             	sub    $0x8,%esp
  80119e:	ff 75 0c             	pushl  0xc(%ebp)
  8011a1:	6a 78                	push   $0x78
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a6:	ff d0                	call   *%eax
  8011a8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ae:	83 c0 04             	add    $0x4,%eax
  8011b1:	89 45 14             	mov    %eax,0x14(%ebp)
  8011b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b7:	83 e8 04             	sub    $0x4,%eax
  8011ba:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011bf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011c6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011cd:	eb 1f                	jmp    8011ee <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011cf:	83 ec 08             	sub    $0x8,%esp
  8011d2:	ff 75 e8             	pushl  -0x18(%ebp)
  8011d5:	8d 45 14             	lea    0x14(%ebp),%eax
  8011d8:	50                   	push   %eax
  8011d9:	e8 e7 fb ff ff       	call   800dc5 <getuint>
  8011de:	83 c4 10             	add    $0x10,%esp
  8011e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011e7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011ee:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f5:	83 ec 04             	sub    $0x4,%esp
  8011f8:	52                   	push   %edx
  8011f9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011fc:	50                   	push   %eax
  8011fd:	ff 75 f4             	pushl  -0xc(%ebp)
  801200:	ff 75 f0             	pushl  -0x10(%ebp)
  801203:	ff 75 0c             	pushl  0xc(%ebp)
  801206:	ff 75 08             	pushl  0x8(%ebp)
  801209:	e8 00 fb ff ff       	call   800d0e <printnum>
  80120e:	83 c4 20             	add    $0x20,%esp
			break;
  801211:	eb 46                	jmp    801259 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801213:	83 ec 08             	sub    $0x8,%esp
  801216:	ff 75 0c             	pushl  0xc(%ebp)
  801219:	53                   	push   %ebx
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	ff d0                	call   *%eax
  80121f:	83 c4 10             	add    $0x10,%esp
			break;
  801222:	eb 35                	jmp    801259 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801224:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80122b:	eb 2c                	jmp    801259 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80122d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801234:	eb 23                	jmp    801259 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801236:	83 ec 08             	sub    $0x8,%esp
  801239:	ff 75 0c             	pushl  0xc(%ebp)
  80123c:	6a 25                	push   $0x25
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	ff d0                	call   *%eax
  801243:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801246:	ff 4d 10             	decl   0x10(%ebp)
  801249:	eb 03                	jmp    80124e <vprintfmt+0x3c3>
  80124b:	ff 4d 10             	decl   0x10(%ebp)
  80124e:	8b 45 10             	mov    0x10(%ebp),%eax
  801251:	48                   	dec    %eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	3c 25                	cmp    $0x25,%al
  801256:	75 f3                	jne    80124b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801258:	90                   	nop
		}
	}
  801259:	e9 35 fc ff ff       	jmp    800e93 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80125e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80125f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801262:	5b                   	pop    %ebx
  801263:	5e                   	pop    %esi
  801264:	5d                   	pop    %ebp
  801265:	c3                   	ret    

00801266 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801266:	55                   	push   %ebp
  801267:	89 e5                	mov    %esp,%ebp
  801269:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80126c:	8d 45 10             	lea    0x10(%ebp),%eax
  80126f:	83 c0 04             	add    $0x4,%eax
  801272:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801275:	8b 45 10             	mov    0x10(%ebp),%eax
  801278:	ff 75 f4             	pushl  -0xc(%ebp)
  80127b:	50                   	push   %eax
  80127c:	ff 75 0c             	pushl  0xc(%ebp)
  80127f:	ff 75 08             	pushl  0x8(%ebp)
  801282:	e8 04 fc ff ff       	call   800e8b <vprintfmt>
  801287:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80128a:	90                   	nop
  80128b:	c9                   	leave  
  80128c:	c3                   	ret    

0080128d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80128d:	55                   	push   %ebp
  80128e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801290:	8b 45 0c             	mov    0xc(%ebp),%eax
  801293:	8b 40 08             	mov    0x8(%eax),%eax
  801296:	8d 50 01             	lea    0x1(%eax),%edx
  801299:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80129f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a2:	8b 10                	mov    (%eax),%edx
  8012a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a7:	8b 40 04             	mov    0x4(%eax),%eax
  8012aa:	39 c2                	cmp    %eax,%edx
  8012ac:	73 12                	jae    8012c0 <sprintputch+0x33>
		*b->buf++ = ch;
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	8b 00                	mov    (%eax),%eax
  8012b3:	8d 48 01             	lea    0x1(%eax),%ecx
  8012b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012b9:	89 0a                	mov    %ecx,(%edx)
  8012bb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012be:	88 10                	mov    %dl,(%eax)
}
  8012c0:	90                   	nop
  8012c1:	5d                   	pop    %ebp
  8012c2:	c3                   	ret    

008012c3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012c3:	55                   	push   %ebp
  8012c4:	89 e5                	mov    %esp,%ebp
  8012c6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	01 d0                	add    %edx,%eax
  8012da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012dd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e8:	74 06                	je     8012f0 <vsnprintf+0x2d>
  8012ea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ee:	7f 07                	jg     8012f7 <vsnprintf+0x34>
		return -E_INVAL;
  8012f0:	b8 03 00 00 00       	mov    $0x3,%eax
  8012f5:	eb 20                	jmp    801317 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012f7:	ff 75 14             	pushl  0x14(%ebp)
  8012fa:	ff 75 10             	pushl  0x10(%ebp)
  8012fd:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801300:	50                   	push   %eax
  801301:	68 8d 12 80 00       	push   $0x80128d
  801306:	e8 80 fb ff ff       	call   800e8b <vprintfmt>
  80130b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80130e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801311:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801314:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801317:	c9                   	leave  
  801318:	c3                   	ret    

00801319 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801319:	55                   	push   %ebp
  80131a:	89 e5                	mov    %esp,%ebp
  80131c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80131f:	8d 45 10             	lea    0x10(%ebp),%eax
  801322:	83 c0 04             	add    $0x4,%eax
  801325:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801328:	8b 45 10             	mov    0x10(%ebp),%eax
  80132b:	ff 75 f4             	pushl  -0xc(%ebp)
  80132e:	50                   	push   %eax
  80132f:	ff 75 0c             	pushl  0xc(%ebp)
  801332:	ff 75 08             	pushl  0x8(%ebp)
  801335:	e8 89 ff ff ff       	call   8012c3 <vsnprintf>
  80133a:	83 c4 10             	add    $0x10,%esp
  80133d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801340:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801343:	c9                   	leave  
  801344:	c3                   	ret    

00801345 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801345:	55                   	push   %ebp
  801346:	89 e5                	mov    %esp,%ebp
  801348:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80134b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80134f:	74 13                	je     801364 <readline+0x1f>
		cprintf("%s", prompt);
  801351:	83 ec 08             	sub    $0x8,%esp
  801354:	ff 75 08             	pushl  0x8(%ebp)
  801357:	68 88 3d 80 00       	push   $0x803d88
  80135c:	e8 0b f9 ff ff       	call   800c6c <cprintf>
  801361:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801364:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80136b:	83 ec 0c             	sub    $0xc,%esp
  80136e:	6a 00                	push   $0x0
  801370:	e8 be f3 ff ff       	call   800733 <iscons>
  801375:	83 c4 10             	add    $0x10,%esp
  801378:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80137b:	e8 9a f3 ff ff       	call   80071a <getchar>
  801380:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801383:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801387:	79 22                	jns    8013ab <readline+0x66>
			if (c != -E_EOF)
  801389:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80138d:	0f 84 ad 00 00 00    	je     801440 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801393:	83 ec 08             	sub    $0x8,%esp
  801396:	ff 75 ec             	pushl  -0x14(%ebp)
  801399:	68 8b 3d 80 00       	push   $0x803d8b
  80139e:	e8 c9 f8 ff ff       	call   800c6c <cprintf>
  8013a3:	83 c4 10             	add    $0x10,%esp
			break;
  8013a6:	e9 95 00 00 00       	jmp    801440 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8013ab:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013af:	7e 34                	jle    8013e5 <readline+0xa0>
  8013b1:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013b8:	7f 2b                	jg     8013e5 <readline+0xa0>
			if (echoing)
  8013ba:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013be:	74 0e                	je     8013ce <readline+0x89>
				cputchar(c);
  8013c0:	83 ec 0c             	sub    $0xc,%esp
  8013c3:	ff 75 ec             	pushl  -0x14(%ebp)
  8013c6:	e8 30 f3 ff ff       	call   8006fb <cputchar>
  8013cb:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8013ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013d1:	8d 50 01             	lea    0x1(%eax),%edx
  8013d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013d7:	89 c2                	mov    %eax,%edx
  8013d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dc:	01 d0                	add    %edx,%eax
  8013de:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013e1:	88 10                	mov    %dl,(%eax)
  8013e3:	eb 56                	jmp    80143b <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8013e5:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013e9:	75 1f                	jne    80140a <readline+0xc5>
  8013eb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013ef:	7e 19                	jle    80140a <readline+0xc5>
			if (echoing)
  8013f1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013f5:	74 0e                	je     801405 <readline+0xc0>
				cputchar(c);
  8013f7:	83 ec 0c             	sub    $0xc,%esp
  8013fa:	ff 75 ec             	pushl  -0x14(%ebp)
  8013fd:	e8 f9 f2 ff ff       	call   8006fb <cputchar>
  801402:	83 c4 10             	add    $0x10,%esp

			i--;
  801405:	ff 4d f4             	decl   -0xc(%ebp)
  801408:	eb 31                	jmp    80143b <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  80140a:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80140e:	74 0a                	je     80141a <readline+0xd5>
  801410:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801414:	0f 85 61 ff ff ff    	jne    80137b <readline+0x36>
			if (echoing)
  80141a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80141e:	74 0e                	je     80142e <readline+0xe9>
				cputchar(c);
  801420:	83 ec 0c             	sub    $0xc,%esp
  801423:	ff 75 ec             	pushl  -0x14(%ebp)
  801426:	e8 d0 f2 ff ff       	call   8006fb <cputchar>
  80142b:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80142e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801431:	8b 45 0c             	mov    0xc(%ebp),%eax
  801434:	01 d0                	add    %edx,%eax
  801436:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801439:	eb 06                	jmp    801441 <readline+0xfc>
		}
	}
  80143b:	e9 3b ff ff ff       	jmp    80137b <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801440:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801441:	90                   	nop
  801442:	c9                   	leave  
  801443:	c3                   	ret    

00801444 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801444:	55                   	push   %ebp
  801445:	89 e5                	mov    %esp,%ebp
  801447:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80144a:	e8 52 11 00 00       	call   8025a1 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80144f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801453:	74 13                	je     801468 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801455:	83 ec 08             	sub    $0x8,%esp
  801458:	ff 75 08             	pushl  0x8(%ebp)
  80145b:	68 88 3d 80 00       	push   $0x803d88
  801460:	e8 07 f8 ff ff       	call   800c6c <cprintf>
  801465:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801468:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80146f:	83 ec 0c             	sub    $0xc,%esp
  801472:	6a 00                	push   $0x0
  801474:	e8 ba f2 ff ff       	call   800733 <iscons>
  801479:	83 c4 10             	add    $0x10,%esp
  80147c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80147f:	e8 96 f2 ff ff       	call   80071a <getchar>
  801484:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801487:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80148b:	79 22                	jns    8014af <atomic_readline+0x6b>
				if (c != -E_EOF)
  80148d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801491:	0f 84 ad 00 00 00    	je     801544 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801497:	83 ec 08             	sub    $0x8,%esp
  80149a:	ff 75 ec             	pushl  -0x14(%ebp)
  80149d:	68 8b 3d 80 00       	push   $0x803d8b
  8014a2:	e8 c5 f7 ff ff       	call   800c6c <cprintf>
  8014a7:	83 c4 10             	add    $0x10,%esp
				break;
  8014aa:	e9 95 00 00 00       	jmp    801544 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8014af:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014b3:	7e 34                	jle    8014e9 <atomic_readline+0xa5>
  8014b5:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014bc:	7f 2b                	jg     8014e9 <atomic_readline+0xa5>
				if (echoing)
  8014be:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c2:	74 0e                	je     8014d2 <atomic_readline+0x8e>
					cputchar(c);
  8014c4:	83 ec 0c             	sub    $0xc,%esp
  8014c7:	ff 75 ec             	pushl  -0x14(%ebp)
  8014ca:	e8 2c f2 ff ff       	call   8006fb <cputchar>
  8014cf:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8014d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014d5:	8d 50 01             	lea    0x1(%eax),%edx
  8014d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014db:	89 c2                	mov    %eax,%edx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	01 d0                	add    %edx,%eax
  8014e2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014e5:	88 10                	mov    %dl,(%eax)
  8014e7:	eb 56                	jmp    80153f <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8014e9:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014ed:	75 1f                	jne    80150e <atomic_readline+0xca>
  8014ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014f3:	7e 19                	jle    80150e <atomic_readline+0xca>
				if (echoing)
  8014f5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014f9:	74 0e                	je     801509 <atomic_readline+0xc5>
					cputchar(c);
  8014fb:	83 ec 0c             	sub    $0xc,%esp
  8014fe:	ff 75 ec             	pushl  -0x14(%ebp)
  801501:	e8 f5 f1 ff ff       	call   8006fb <cputchar>
  801506:	83 c4 10             	add    $0x10,%esp
				i--;
  801509:	ff 4d f4             	decl   -0xc(%ebp)
  80150c:	eb 31                	jmp    80153f <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  80150e:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801512:	74 0a                	je     80151e <atomic_readline+0xda>
  801514:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801518:	0f 85 61 ff ff ff    	jne    80147f <atomic_readline+0x3b>
				if (echoing)
  80151e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801522:	74 0e                	je     801532 <atomic_readline+0xee>
					cputchar(c);
  801524:	83 ec 0c             	sub    $0xc,%esp
  801527:	ff 75 ec             	pushl  -0x14(%ebp)
  80152a:	e8 cc f1 ff ff       	call   8006fb <cputchar>
  80152f:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801532:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801535:	8b 45 0c             	mov    0xc(%ebp),%eax
  801538:	01 d0                	add    %edx,%eax
  80153a:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80153d:	eb 06                	jmp    801545 <atomic_readline+0x101>
			}
		}
  80153f:	e9 3b ff ff ff       	jmp    80147f <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801544:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801545:	e8 71 10 00 00       	call   8025bb <sys_unlock_cons>
}
  80154a:	90                   	nop
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801553:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155a:	eb 06                	jmp    801562 <strlen+0x15>
		n++;
  80155c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80155f:	ff 45 08             	incl   0x8(%ebp)
  801562:	8b 45 08             	mov    0x8(%ebp),%eax
  801565:	8a 00                	mov    (%eax),%al
  801567:	84 c0                	test   %al,%al
  801569:	75 f1                	jne    80155c <strlen+0xf>
		n++;
	return n;
  80156b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80156e:	c9                   	leave  
  80156f:	c3                   	ret    

00801570 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801570:	55                   	push   %ebp
  801571:	89 e5                	mov    %esp,%ebp
  801573:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801576:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80157d:	eb 09                	jmp    801588 <strnlen+0x18>
		n++;
  80157f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801582:	ff 45 08             	incl   0x8(%ebp)
  801585:	ff 4d 0c             	decl   0xc(%ebp)
  801588:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80158c:	74 09                	je     801597 <strnlen+0x27>
  80158e:	8b 45 08             	mov    0x8(%ebp),%eax
  801591:	8a 00                	mov    (%eax),%al
  801593:	84 c0                	test   %al,%al
  801595:	75 e8                	jne    80157f <strnlen+0xf>
		n++;
	return n;
  801597:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80159a:	c9                   	leave  
  80159b:	c3                   	ret    

0080159c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80159c:	55                   	push   %ebp
  80159d:	89 e5                	mov    %esp,%ebp
  80159f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8015a8:	90                   	nop
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ac:	8d 50 01             	lea    0x1(%eax),%edx
  8015af:	89 55 08             	mov    %edx,0x8(%ebp)
  8015b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015b8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8015bb:	8a 12                	mov    (%edx),%dl
  8015bd:	88 10                	mov    %dl,(%eax)
  8015bf:	8a 00                	mov    (%eax),%al
  8015c1:	84 c0                	test   %al,%al
  8015c3:	75 e4                	jne    8015a9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8015c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
  8015cd:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8015d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015dd:	eb 1f                	jmp    8015fe <strncpy+0x34>
		*dst++ = *src;
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	8d 50 01             	lea    0x1(%eax),%edx
  8015e5:	89 55 08             	mov    %edx,0x8(%ebp)
  8015e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015eb:	8a 12                	mov    (%edx),%dl
  8015ed:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8015ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f2:	8a 00                	mov    (%eax),%al
  8015f4:	84 c0                	test   %al,%al
  8015f6:	74 03                	je     8015fb <strncpy+0x31>
			src++;
  8015f8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8015fb:	ff 45 fc             	incl   -0x4(%ebp)
  8015fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801601:	3b 45 10             	cmp    0x10(%ebp),%eax
  801604:	72 d9                	jb     8015df <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801606:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
  80160e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801611:	8b 45 08             	mov    0x8(%ebp),%eax
  801614:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801617:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80161b:	74 30                	je     80164d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80161d:	eb 16                	jmp    801635 <strlcpy+0x2a>
			*dst++ = *src++;
  80161f:	8b 45 08             	mov    0x8(%ebp),%eax
  801622:	8d 50 01             	lea    0x1(%eax),%edx
  801625:	89 55 08             	mov    %edx,0x8(%ebp)
  801628:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80162e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801631:	8a 12                	mov    (%edx),%dl
  801633:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801635:	ff 4d 10             	decl   0x10(%ebp)
  801638:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80163c:	74 09                	je     801647 <strlcpy+0x3c>
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	8a 00                	mov    (%eax),%al
  801643:	84 c0                	test   %al,%al
  801645:	75 d8                	jne    80161f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801647:	8b 45 08             	mov    0x8(%ebp),%eax
  80164a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80164d:	8b 55 08             	mov    0x8(%ebp),%edx
  801650:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801653:	29 c2                	sub    %eax,%edx
  801655:	89 d0                	mov    %edx,%eax
}
  801657:	c9                   	leave  
  801658:	c3                   	ret    

00801659 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801659:	55                   	push   %ebp
  80165a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80165c:	eb 06                	jmp    801664 <strcmp+0xb>
		p++, q++;
  80165e:	ff 45 08             	incl   0x8(%ebp)
  801661:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	8a 00                	mov    (%eax),%al
  801669:	84 c0                	test   %al,%al
  80166b:	74 0e                	je     80167b <strcmp+0x22>
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	8a 10                	mov    (%eax),%dl
  801672:	8b 45 0c             	mov    0xc(%ebp),%eax
  801675:	8a 00                	mov    (%eax),%al
  801677:	38 c2                	cmp    %al,%dl
  801679:	74 e3                	je     80165e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	8a 00                	mov    (%eax),%al
  801680:	0f b6 d0             	movzbl %al,%edx
  801683:	8b 45 0c             	mov    0xc(%ebp),%eax
  801686:	8a 00                	mov    (%eax),%al
  801688:	0f b6 c0             	movzbl %al,%eax
  80168b:	29 c2                	sub    %eax,%edx
  80168d:	89 d0                	mov    %edx,%eax
}
  80168f:	5d                   	pop    %ebp
  801690:	c3                   	ret    

00801691 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801691:	55                   	push   %ebp
  801692:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801694:	eb 09                	jmp    80169f <strncmp+0xe>
		n--, p++, q++;
  801696:	ff 4d 10             	decl   0x10(%ebp)
  801699:	ff 45 08             	incl   0x8(%ebp)
  80169c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80169f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a3:	74 17                	je     8016bc <strncmp+0x2b>
  8016a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a8:	8a 00                	mov    (%eax),%al
  8016aa:	84 c0                	test   %al,%al
  8016ac:	74 0e                	je     8016bc <strncmp+0x2b>
  8016ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b1:	8a 10                	mov    (%eax),%dl
  8016b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b6:	8a 00                	mov    (%eax),%al
  8016b8:	38 c2                	cmp    %al,%dl
  8016ba:	74 da                	je     801696 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8016bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c0:	75 07                	jne    8016c9 <strncmp+0x38>
		return 0;
  8016c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8016c7:	eb 14                	jmp    8016dd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	8a 00                	mov    (%eax),%al
  8016ce:	0f b6 d0             	movzbl %al,%edx
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	8a 00                	mov    (%eax),%al
  8016d6:	0f b6 c0             	movzbl %al,%eax
  8016d9:	29 c2                	sub    %eax,%edx
  8016db:	89 d0                	mov    %edx,%eax
}
  8016dd:	5d                   	pop    %ebp
  8016de:	c3                   	ret    

008016df <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
  8016e2:	83 ec 04             	sub    $0x4,%esp
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8016eb:	eb 12                	jmp    8016ff <strchr+0x20>
		if (*s == c)
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	8a 00                	mov    (%eax),%al
  8016f2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8016f5:	75 05                	jne    8016fc <strchr+0x1d>
			return (char *) s;
  8016f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fa:	eb 11                	jmp    80170d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8016fc:	ff 45 08             	incl   0x8(%ebp)
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801702:	8a 00                	mov    (%eax),%al
  801704:	84 c0                	test   %al,%al
  801706:	75 e5                	jne    8016ed <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801708:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	8b 45 0c             	mov    0xc(%ebp),%eax
  801718:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80171b:	eb 0d                	jmp    80172a <strfind+0x1b>
		if (*s == c)
  80171d:	8b 45 08             	mov    0x8(%ebp),%eax
  801720:	8a 00                	mov    (%eax),%al
  801722:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801725:	74 0e                	je     801735 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801727:	ff 45 08             	incl   0x8(%ebp)
  80172a:	8b 45 08             	mov    0x8(%ebp),%eax
  80172d:	8a 00                	mov    (%eax),%al
  80172f:	84 c0                	test   %al,%al
  801731:	75 ea                	jne    80171d <strfind+0xe>
  801733:	eb 01                	jmp    801736 <strfind+0x27>
		if (*s == c)
			break;
  801735:	90                   	nop
	return (char *) s;
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
  80173e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801747:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80174b:	76 63                	jbe    8017b0 <memset+0x75>
		uint64 data_block = c;
  80174d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801750:	99                   	cltd   
  801751:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801754:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801757:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80175a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80175d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801761:	c1 e0 08             	shl    $0x8,%eax
  801764:	09 45 f0             	or     %eax,-0x10(%ebp)
  801767:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80176a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801770:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801774:	c1 e0 10             	shl    $0x10,%eax
  801777:	09 45 f0             	or     %eax,-0x10(%ebp)
  80177a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80177d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801780:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801783:	89 c2                	mov    %eax,%edx
  801785:	b8 00 00 00 00       	mov    $0x0,%eax
  80178a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80178d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801790:	eb 18                	jmp    8017aa <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801792:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801795:	8d 41 08             	lea    0x8(%ecx),%eax
  801798:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80179b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017a1:	89 01                	mov    %eax,(%ecx)
  8017a3:	89 51 04             	mov    %edx,0x4(%ecx)
  8017a6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8017aa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017ae:	77 e2                	ja     801792 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8017b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b4:	74 23                	je     8017d9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8017b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8017bc:	eb 0e                	jmp    8017cc <memset+0x91>
			*p8++ = (uint8)c;
  8017be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c1:	8d 50 01             	lea    0x1(%eax),%edx
  8017c4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ca:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8017cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8017cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8017d5:	85 c0                	test   %eax,%eax
  8017d7:	75 e5                	jne    8017be <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8017d9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017dc:	c9                   	leave  
  8017dd:	c3                   	ret    

008017de <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8017de:	55                   	push   %ebp
  8017df:	89 e5                	mov    %esp,%ebp
  8017e1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8017e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8017f0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017f4:	76 24                	jbe    80181a <memcpy+0x3c>
		while(n >= 8){
  8017f6:	eb 1c                	jmp    801814 <memcpy+0x36>
			*d64 = *s64;
  8017f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017fb:	8b 50 04             	mov    0x4(%eax),%edx
  8017fe:	8b 00                	mov    (%eax),%eax
  801800:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801803:	89 01                	mov    %eax,(%ecx)
  801805:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801808:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80180c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801810:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801814:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801818:	77 de                	ja     8017f8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80181a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80181e:	74 31                	je     801851 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801820:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801823:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801826:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801829:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80182c:	eb 16                	jmp    801844 <memcpy+0x66>
			*d8++ = *s8++;
  80182e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801831:	8d 50 01             	lea    0x1(%eax),%edx
  801834:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801837:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80183a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80183d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801840:	8a 12                	mov    (%edx),%dl
  801842:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801844:	8b 45 10             	mov    0x10(%ebp),%eax
  801847:	8d 50 ff             	lea    -0x1(%eax),%edx
  80184a:	89 55 10             	mov    %edx,0x10(%ebp)
  80184d:	85 c0                	test   %eax,%eax
  80184f:	75 dd                	jne    80182e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801851:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801854:	c9                   	leave  
  801855:	c3                   	ret    

00801856 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801856:	55                   	push   %ebp
  801857:	89 e5                	mov    %esp,%ebp
  801859:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80185c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801862:	8b 45 08             	mov    0x8(%ebp),%eax
  801865:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801868:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80186b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80186e:	73 50                	jae    8018c0 <memmove+0x6a>
  801870:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801873:	8b 45 10             	mov    0x10(%ebp),%eax
  801876:	01 d0                	add    %edx,%eax
  801878:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80187b:	76 43                	jbe    8018c0 <memmove+0x6a>
		s += n;
  80187d:	8b 45 10             	mov    0x10(%ebp),%eax
  801880:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801883:	8b 45 10             	mov    0x10(%ebp),%eax
  801886:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801889:	eb 10                	jmp    80189b <memmove+0x45>
			*--d = *--s;
  80188b:	ff 4d f8             	decl   -0x8(%ebp)
  80188e:	ff 4d fc             	decl   -0x4(%ebp)
  801891:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801894:	8a 10                	mov    (%eax),%dl
  801896:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801899:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80189b:	8b 45 10             	mov    0x10(%ebp),%eax
  80189e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018a1:	89 55 10             	mov    %edx,0x10(%ebp)
  8018a4:	85 c0                	test   %eax,%eax
  8018a6:	75 e3                	jne    80188b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8018a8:	eb 23                	jmp    8018cd <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8018aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ad:	8d 50 01             	lea    0x1(%eax),%edx
  8018b0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018b6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018b9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8018bc:	8a 12                	mov    (%edx),%dl
  8018be:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8018c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018c6:	89 55 10             	mov    %edx,0x10(%ebp)
  8018c9:	85 c0                	test   %eax,%eax
  8018cb:	75 dd                	jne    8018aa <memmove+0x54>
			*d++ = *s++;

	return dst;
  8018cd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018d0:	c9                   	leave  
  8018d1:	c3                   	ret    

008018d2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8018d2:	55                   	push   %ebp
  8018d3:	89 e5                	mov    %esp,%ebp
  8018d5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8018d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018db:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8018de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8018e4:	eb 2a                	jmp    801910 <memcmp+0x3e>
		if (*s1 != *s2)
  8018e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018e9:	8a 10                	mov    (%eax),%dl
  8018eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ee:	8a 00                	mov    (%eax),%al
  8018f0:	38 c2                	cmp    %al,%dl
  8018f2:	74 16                	je     80190a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8018f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018f7:	8a 00                	mov    (%eax),%al
  8018f9:	0f b6 d0             	movzbl %al,%edx
  8018fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ff:	8a 00                	mov    (%eax),%al
  801901:	0f b6 c0             	movzbl %al,%eax
  801904:	29 c2                	sub    %eax,%edx
  801906:	89 d0                	mov    %edx,%eax
  801908:	eb 18                	jmp    801922 <memcmp+0x50>
		s1++, s2++;
  80190a:	ff 45 fc             	incl   -0x4(%ebp)
  80190d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801910:	8b 45 10             	mov    0x10(%ebp),%eax
  801913:	8d 50 ff             	lea    -0x1(%eax),%edx
  801916:	89 55 10             	mov    %edx,0x10(%ebp)
  801919:	85 c0                	test   %eax,%eax
  80191b:	75 c9                	jne    8018e6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80191d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801924:	55                   	push   %ebp
  801925:	89 e5                	mov    %esp,%ebp
  801927:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80192a:	8b 55 08             	mov    0x8(%ebp),%edx
  80192d:	8b 45 10             	mov    0x10(%ebp),%eax
  801930:	01 d0                	add    %edx,%eax
  801932:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801935:	eb 15                	jmp    80194c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	8a 00                	mov    (%eax),%al
  80193c:	0f b6 d0             	movzbl %al,%edx
  80193f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801942:	0f b6 c0             	movzbl %al,%eax
  801945:	39 c2                	cmp    %eax,%edx
  801947:	74 0d                	je     801956 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801949:	ff 45 08             	incl   0x8(%ebp)
  80194c:	8b 45 08             	mov    0x8(%ebp),%eax
  80194f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801952:	72 e3                	jb     801937 <memfind+0x13>
  801954:	eb 01                	jmp    801957 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801956:	90                   	nop
	return (void *) s;
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80195a:	c9                   	leave  
  80195b:	c3                   	ret    

0080195c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80195c:	55                   	push   %ebp
  80195d:	89 e5                	mov    %esp,%ebp
  80195f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801962:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801969:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801970:	eb 03                	jmp    801975 <strtol+0x19>
		s++;
  801972:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801975:	8b 45 08             	mov    0x8(%ebp),%eax
  801978:	8a 00                	mov    (%eax),%al
  80197a:	3c 20                	cmp    $0x20,%al
  80197c:	74 f4                	je     801972 <strtol+0x16>
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	8a 00                	mov    (%eax),%al
  801983:	3c 09                	cmp    $0x9,%al
  801985:	74 eb                	je     801972 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801987:	8b 45 08             	mov    0x8(%ebp),%eax
  80198a:	8a 00                	mov    (%eax),%al
  80198c:	3c 2b                	cmp    $0x2b,%al
  80198e:	75 05                	jne    801995 <strtol+0x39>
		s++;
  801990:	ff 45 08             	incl   0x8(%ebp)
  801993:	eb 13                	jmp    8019a8 <strtol+0x4c>
	else if (*s == '-')
  801995:	8b 45 08             	mov    0x8(%ebp),%eax
  801998:	8a 00                	mov    (%eax),%al
  80199a:	3c 2d                	cmp    $0x2d,%al
  80199c:	75 0a                	jne    8019a8 <strtol+0x4c>
		s++, neg = 1;
  80199e:	ff 45 08             	incl   0x8(%ebp)
  8019a1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8019a8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019ac:	74 06                	je     8019b4 <strtol+0x58>
  8019ae:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8019b2:	75 20                	jne    8019d4 <strtol+0x78>
  8019b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b7:	8a 00                	mov    (%eax),%al
  8019b9:	3c 30                	cmp    $0x30,%al
  8019bb:	75 17                	jne    8019d4 <strtol+0x78>
  8019bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c0:	40                   	inc    %eax
  8019c1:	8a 00                	mov    (%eax),%al
  8019c3:	3c 78                	cmp    $0x78,%al
  8019c5:	75 0d                	jne    8019d4 <strtol+0x78>
		s += 2, base = 16;
  8019c7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8019cb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8019d2:	eb 28                	jmp    8019fc <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8019d4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019d8:	75 15                	jne    8019ef <strtol+0x93>
  8019da:	8b 45 08             	mov    0x8(%ebp),%eax
  8019dd:	8a 00                	mov    (%eax),%al
  8019df:	3c 30                	cmp    $0x30,%al
  8019e1:	75 0c                	jne    8019ef <strtol+0x93>
		s++, base = 8;
  8019e3:	ff 45 08             	incl   0x8(%ebp)
  8019e6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8019ed:	eb 0d                	jmp    8019fc <strtol+0xa0>
	else if (base == 0)
  8019ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019f3:	75 07                	jne    8019fc <strtol+0xa0>
		base = 10;
  8019f5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8019fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ff:	8a 00                	mov    (%eax),%al
  801a01:	3c 2f                	cmp    $0x2f,%al
  801a03:	7e 19                	jle    801a1e <strtol+0xc2>
  801a05:	8b 45 08             	mov    0x8(%ebp),%eax
  801a08:	8a 00                	mov    (%eax),%al
  801a0a:	3c 39                	cmp    $0x39,%al
  801a0c:	7f 10                	jg     801a1e <strtol+0xc2>
			dig = *s - '0';
  801a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a11:	8a 00                	mov    (%eax),%al
  801a13:	0f be c0             	movsbl %al,%eax
  801a16:	83 e8 30             	sub    $0x30,%eax
  801a19:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a1c:	eb 42                	jmp    801a60 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a21:	8a 00                	mov    (%eax),%al
  801a23:	3c 60                	cmp    $0x60,%al
  801a25:	7e 19                	jle    801a40 <strtol+0xe4>
  801a27:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2a:	8a 00                	mov    (%eax),%al
  801a2c:	3c 7a                	cmp    $0x7a,%al
  801a2e:	7f 10                	jg     801a40 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801a30:	8b 45 08             	mov    0x8(%ebp),%eax
  801a33:	8a 00                	mov    (%eax),%al
  801a35:	0f be c0             	movsbl %al,%eax
  801a38:	83 e8 57             	sub    $0x57,%eax
  801a3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a3e:	eb 20                	jmp    801a60 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	8a 00                	mov    (%eax),%al
  801a45:	3c 40                	cmp    $0x40,%al
  801a47:	7e 39                	jle    801a82 <strtol+0x126>
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	8a 00                	mov    (%eax),%al
  801a4e:	3c 5a                	cmp    $0x5a,%al
  801a50:	7f 30                	jg     801a82 <strtol+0x126>
			dig = *s - 'A' + 10;
  801a52:	8b 45 08             	mov    0x8(%ebp),%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	0f be c0             	movsbl %al,%eax
  801a5a:	83 e8 37             	sub    $0x37,%eax
  801a5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801a60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a63:	3b 45 10             	cmp    0x10(%ebp),%eax
  801a66:	7d 19                	jge    801a81 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801a68:	ff 45 08             	incl   0x8(%ebp)
  801a6b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a6e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801a72:	89 c2                	mov    %eax,%edx
  801a74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a77:	01 d0                	add    %edx,%eax
  801a79:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801a7c:	e9 7b ff ff ff       	jmp    8019fc <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801a81:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801a82:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a86:	74 08                	je     801a90 <strtol+0x134>
		*endptr = (char *) s;
  801a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a8b:	8b 55 08             	mov    0x8(%ebp),%edx
  801a8e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801a90:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a94:	74 07                	je     801a9d <strtol+0x141>
  801a96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a99:	f7 d8                	neg    %eax
  801a9b:	eb 03                	jmp    801aa0 <strtol+0x144>
  801a9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801aa0:	c9                   	leave  
  801aa1:	c3                   	ret    

00801aa2 <ltostr>:

void
ltostr(long value, char *str)
{
  801aa2:	55                   	push   %ebp
  801aa3:	89 e5                	mov    %esp,%ebp
  801aa5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801aa8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801aaf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ab6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801aba:	79 13                	jns    801acf <ltostr+0x2d>
	{
		neg = 1;
  801abc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801ac3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ac6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801ac9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801acc:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801ad7:	99                   	cltd   
  801ad8:	f7 f9                	idiv   %ecx
  801ada:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801add:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ae0:	8d 50 01             	lea    0x1(%eax),%edx
  801ae3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801ae6:	89 c2                	mov    %eax,%edx
  801ae8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801af0:	83 c2 30             	add    $0x30,%edx
  801af3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801af5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801af8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801afd:	f7 e9                	imul   %ecx
  801aff:	c1 fa 02             	sar    $0x2,%edx
  801b02:	89 c8                	mov    %ecx,%eax
  801b04:	c1 f8 1f             	sar    $0x1f,%eax
  801b07:	29 c2                	sub    %eax,%edx
  801b09:	89 d0                	mov    %edx,%eax
  801b0b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801b0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b12:	75 bb                	jne    801acf <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801b14:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801b1b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b1e:	48                   	dec    %eax
  801b1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801b22:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b26:	74 3d                	je     801b65 <ltostr+0xc3>
		start = 1 ;
  801b28:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801b2f:	eb 34                	jmp    801b65 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801b31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b34:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b37:	01 d0                	add    %edx,%eax
  801b39:	8a 00                	mov    (%eax),%al
  801b3b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801b3e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b41:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b44:	01 c2                	add    %eax,%edx
  801b46:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801b49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4c:	01 c8                	add    %ecx,%eax
  801b4e:	8a 00                	mov    (%eax),%al
  801b50:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801b52:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801b55:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b58:	01 c2                	add    %eax,%edx
  801b5a:	8a 45 eb             	mov    -0x15(%ebp),%al
  801b5d:	88 02                	mov    %al,(%edx)
		start++ ;
  801b5f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801b62:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801b65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b68:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b6b:	7c c4                	jl     801b31 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801b6d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801b70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b73:	01 d0                	add    %edx,%eax
  801b75:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801b78:	90                   	nop
  801b79:	c9                   	leave  
  801b7a:	c3                   	ret    

00801b7b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801b7b:	55                   	push   %ebp
  801b7c:	89 e5                	mov    %esp,%ebp
  801b7e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801b81:	ff 75 08             	pushl  0x8(%ebp)
  801b84:	e8 c4 f9 ff ff       	call   80154d <strlen>
  801b89:	83 c4 04             	add    $0x4,%esp
  801b8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801b8f:	ff 75 0c             	pushl  0xc(%ebp)
  801b92:	e8 b6 f9 ff ff       	call   80154d <strlen>
  801b97:	83 c4 04             	add    $0x4,%esp
  801b9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801b9d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801ba4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bab:	eb 17                	jmp    801bc4 <strcconcat+0x49>
		final[s] = str1[s] ;
  801bad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bb0:	8b 45 10             	mov    0x10(%ebp),%eax
  801bb3:	01 c2                	add    %eax,%edx
  801bb5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbb:	01 c8                	add    %ecx,%eax
  801bbd:	8a 00                	mov    (%eax),%al
  801bbf:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801bc1:	ff 45 fc             	incl   -0x4(%ebp)
  801bc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bc7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801bca:	7c e1                	jl     801bad <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801bcc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801bd3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801bda:	eb 1f                	jmp    801bfb <strcconcat+0x80>
		final[s++] = str2[i] ;
  801bdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bdf:	8d 50 01             	lea    0x1(%eax),%edx
  801be2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801be5:	89 c2                	mov    %eax,%edx
  801be7:	8b 45 10             	mov    0x10(%ebp),%eax
  801bea:	01 c2                	add    %eax,%edx
  801bec:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf2:	01 c8                	add    %ecx,%eax
  801bf4:	8a 00                	mov    (%eax),%al
  801bf6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801bf8:	ff 45 f8             	incl   -0x8(%ebp)
  801bfb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bfe:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c01:	7c d9                	jl     801bdc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801c03:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c06:	8b 45 10             	mov    0x10(%ebp),%eax
  801c09:	01 d0                	add    %edx,%eax
  801c0b:	c6 00 00             	movb   $0x0,(%eax)
}
  801c0e:	90                   	nop
  801c0f:	c9                   	leave  
  801c10:	c3                   	ret    

00801c11 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801c11:	55                   	push   %ebp
  801c12:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801c14:	8b 45 14             	mov    0x14(%ebp),%eax
  801c17:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801c1d:	8b 45 14             	mov    0x14(%ebp),%eax
  801c20:	8b 00                	mov    (%eax),%eax
  801c22:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c29:	8b 45 10             	mov    0x10(%ebp),%eax
  801c2c:	01 d0                	add    %edx,%eax
  801c2e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c34:	eb 0c                	jmp    801c42 <strsplit+0x31>
			*string++ = 0;
  801c36:	8b 45 08             	mov    0x8(%ebp),%eax
  801c39:	8d 50 01             	lea    0x1(%eax),%edx
  801c3c:	89 55 08             	mov    %edx,0x8(%ebp)
  801c3f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c42:	8b 45 08             	mov    0x8(%ebp),%eax
  801c45:	8a 00                	mov    (%eax),%al
  801c47:	84 c0                	test   %al,%al
  801c49:	74 18                	je     801c63 <strsplit+0x52>
  801c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4e:	8a 00                	mov    (%eax),%al
  801c50:	0f be c0             	movsbl %al,%eax
  801c53:	50                   	push   %eax
  801c54:	ff 75 0c             	pushl  0xc(%ebp)
  801c57:	e8 83 fa ff ff       	call   8016df <strchr>
  801c5c:	83 c4 08             	add    $0x8,%esp
  801c5f:	85 c0                	test   %eax,%eax
  801c61:	75 d3                	jne    801c36 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801c63:	8b 45 08             	mov    0x8(%ebp),%eax
  801c66:	8a 00                	mov    (%eax),%al
  801c68:	84 c0                	test   %al,%al
  801c6a:	74 5a                	je     801cc6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801c6c:	8b 45 14             	mov    0x14(%ebp),%eax
  801c6f:	8b 00                	mov    (%eax),%eax
  801c71:	83 f8 0f             	cmp    $0xf,%eax
  801c74:	75 07                	jne    801c7d <strsplit+0x6c>
		{
			return 0;
  801c76:	b8 00 00 00 00       	mov    $0x0,%eax
  801c7b:	eb 66                	jmp    801ce3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801c7d:	8b 45 14             	mov    0x14(%ebp),%eax
  801c80:	8b 00                	mov    (%eax),%eax
  801c82:	8d 48 01             	lea    0x1(%eax),%ecx
  801c85:	8b 55 14             	mov    0x14(%ebp),%edx
  801c88:	89 0a                	mov    %ecx,(%edx)
  801c8a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c91:	8b 45 10             	mov    0x10(%ebp),%eax
  801c94:	01 c2                	add    %eax,%edx
  801c96:	8b 45 08             	mov    0x8(%ebp),%eax
  801c99:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801c9b:	eb 03                	jmp    801ca0 <strsplit+0x8f>
			string++;
  801c9d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca3:	8a 00                	mov    (%eax),%al
  801ca5:	84 c0                	test   %al,%al
  801ca7:	74 8b                	je     801c34 <strsplit+0x23>
  801ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cac:	8a 00                	mov    (%eax),%al
  801cae:	0f be c0             	movsbl %al,%eax
  801cb1:	50                   	push   %eax
  801cb2:	ff 75 0c             	pushl  0xc(%ebp)
  801cb5:	e8 25 fa ff ff       	call   8016df <strchr>
  801cba:	83 c4 08             	add    $0x8,%esp
  801cbd:	85 c0                	test   %eax,%eax
  801cbf:	74 dc                	je     801c9d <strsplit+0x8c>
			string++;
	}
  801cc1:	e9 6e ff ff ff       	jmp    801c34 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801cc6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801cc7:	8b 45 14             	mov    0x14(%ebp),%eax
  801cca:	8b 00                	mov    (%eax),%eax
  801ccc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cd3:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd6:	01 d0                	add    %edx,%eax
  801cd8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801cde:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ce3:	c9                   	leave  
  801ce4:	c3                   	ret    

00801ce5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ce5:	55                   	push   %ebp
  801ce6:	89 e5                	mov    %esp,%ebp
  801ce8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801cf1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cf8:	eb 4a                	jmp    801d44 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801cfa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  801d00:	01 c2                	add    %eax,%edx
  801d02:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d05:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d08:	01 c8                	add    %ecx,%eax
  801d0a:	8a 00                	mov    (%eax),%al
  801d0c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801d0e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d14:	01 d0                	add    %edx,%eax
  801d16:	8a 00                	mov    (%eax),%al
  801d18:	3c 40                	cmp    $0x40,%al
  801d1a:	7e 25                	jle    801d41 <str2lower+0x5c>
  801d1c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d22:	01 d0                	add    %edx,%eax
  801d24:	8a 00                	mov    (%eax),%al
  801d26:	3c 5a                	cmp    $0x5a,%al
  801d28:	7f 17                	jg     801d41 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801d2a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d30:	01 d0                	add    %edx,%eax
  801d32:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d35:	8b 55 08             	mov    0x8(%ebp),%edx
  801d38:	01 ca                	add    %ecx,%edx
  801d3a:	8a 12                	mov    (%edx),%dl
  801d3c:	83 c2 20             	add    $0x20,%edx
  801d3f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801d41:	ff 45 fc             	incl   -0x4(%ebp)
  801d44:	ff 75 0c             	pushl  0xc(%ebp)
  801d47:	e8 01 f8 ff ff       	call   80154d <strlen>
  801d4c:	83 c4 04             	add    $0x4,%esp
  801d4f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d52:	7f a6                	jg     801cfa <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801d54:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801d57:	c9                   	leave  
  801d58:	c3                   	ret    

00801d59 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801d59:	55                   	push   %ebp
  801d5a:	89 e5                	mov    %esp,%ebp
  801d5c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801d5f:	a1 10 40 80 00       	mov    0x804010,%eax
  801d64:	85 c0                	test   %eax,%eax
  801d66:	74 2d                	je     801d95 <uheap_init+0x3c>
	{
		buddy_init();
  801d68:	e8 38 0d 00 00       	call   802aa5 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801d6d:	e8 e2 0b 00 00       	call   802954 <sys_get_uheap_strategy>
  801d72:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801d77:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801d7e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801d81:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801d88:	00 00 80 
		__firstTimeFlag = 0;
  801d8b:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801d92:	00 00 00 
	}
}
  801d95:	90                   	nop
  801d96:	c9                   	leave  
  801d97:	c3                   	ret    

00801d98 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801d98:	55                   	push   %ebp
  801d99:	89 e5                	mov    %esp,%ebp
  801d9b:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801da1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801da4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801da7:	05 00 00 00 80       	add    $0x80000000,%eax
  801dac:	c1 e8 0c             	shr    $0xc,%eax
  801daf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801db2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801db5:	c9                   	leave  
  801db6:	c3                   	ret    

00801db7 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801db7:	55                   	push   %ebp
  801db8:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801dba:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbd:	05 00 00 08 00       	add    $0x80000,%eax
  801dc2:	c1 e0 0c             	shl    $0xc,%eax
}
  801dc5:	5d                   	pop    %ebp
  801dc6:	c3                   	ret    

00801dc7 <uremgap>:

void uremgap(uint32 curgap)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801dca:	8b 45 08             	mov    0x8(%ebp),%eax
  801dcd:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801dd4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801dd9:	74 1d                	je     801df8 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dde:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801de5:	8b 55 08             	mov    0x8(%ebp),%edx
  801de8:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801def:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801df6:	eb 0f                	jmp    801e07 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801df8:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfb:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e02:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e11:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e16:	74 1d                	je     801e35 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801e18:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e22:	8b 55 08             	mov    0x8(%ebp),%edx
  801e25:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801e2c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801e33:	eb 0f                	jmp    801e44 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801e35:	8b 45 08             	mov    0x8(%ebp),%eax
  801e38:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e3f:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801e44:	8b 45 08             	mov    0x8(%ebp),%eax
  801e47:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801e4e:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801e52:	8b 45 08             	mov    0x8(%ebp),%eax
  801e55:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801e5c:	00 00 00 a0 
}
  801e60:	90                   	nop
  801e61:	5d                   	pop    %ebp
  801e62:	c3                   	ret    

00801e63 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801e66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e69:	8b 55 08             	mov    0x8(%ebp),%edx
  801e6c:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801e73:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801e7a:	75 1a                	jne    801e96 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801e7c:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e85:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801e8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e8f:	a3 08 40 80 00       	mov    %eax,0x804008
  801e94:	eb 21                	jmp    801eb7 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801e96:	8b 45 08             	mov    0x8(%ebp),%eax
  801e99:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801ea0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea3:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  801ead:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb0:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801eb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eba:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ec1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ec6:	74 16                	je     801ede <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ecb:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ed2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801edc:	eb 08                	jmp    801ee6 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801ede:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee1:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801ee6:	90                   	nop
  801ee7:	5d                   	pop    %ebp
  801ee8:	c3                   	ret    

00801ee9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ee9:	55                   	push   %ebp
  801eea:	89 e5                	mov    %esp,%ebp
  801eec:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801eef:	83 ec 0c             	sub    $0xc,%esp
  801ef2:	68 00 10 00 00       	push   $0x1000
  801ef7:	e8 6a 00 00 00       	call   801f66 <malloc>
  801efc:	83 c4 10             	add    $0x10,%esp
  801eff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801f02:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f06:	75 07                	jne    801f0f <create_buddy_space+0x26>
  801f08:	b8 00 00 00 00       	mov    $0x0,%eax
  801f0d:	eb 22                	jmp    801f31 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801f0f:	83 ec 0c             	sub    $0xc,%esp
  801f12:	ff 75 f4             	pushl  -0xc(%ebp)
  801f15:	e8 7e fe ff ff       	call   801d98 <ugetindex>
  801f1a:	83 c4 10             	add    $0x10,%esp
  801f1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801f20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f23:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801f2a:	01 00 00 00 
	return va;
  801f2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f31:	c9                   	leave  
  801f32:	c3                   	ret    

00801f33 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801f33:	55                   	push   %ebp
  801f34:	89 e5                	mov    %esp,%ebp
  801f36:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801f39:	ff 75 08             	pushl  0x8(%ebp)
  801f3c:	e8 57 fe ff ff       	call   801d98 <ugetindex>
  801f41:	83 c4 04             	add    $0x4,%esp
  801f44:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801f47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f4a:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801f51:	00 00 00 00 
	free(va);
  801f55:	83 ec 0c             	sub    $0xc,%esp
  801f58:	ff 75 08             	pushl  0x8(%ebp)
  801f5b:	e8 4c 02 00 00       	call   8021ac <free>
  801f60:	83 c4 10             	add    $0x10,%esp
}
  801f63:	90                   	nop
  801f64:	c9                   	leave  
  801f65:	c3                   	ret    

00801f66 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801f66:	55                   	push   %ebp
  801f67:	89 e5                	mov    %esp,%ebp
  801f69:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f6c:	e8 e8 fd ff ff       	call   801d59 <uheap_init>
	if (size == 0) return NULL ;
  801f71:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f75:	75 0a                	jne    801f81 <malloc+0x1b>
  801f77:	b8 00 00 00 00       	mov    $0x0,%eax
  801f7c:	e9 29 02 00 00       	jmp    8021aa <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801f81:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801f88:	77 13                	ja     801f9d <malloc+0x37>
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	ff 75 08             	pushl  0x8(%ebp)
  801f90:	e8 ca 0b 00 00       	call   802b5f <alloc_block>
  801f95:	83 c4 10             	add    $0x10,%esp
  801f98:	e9 0d 02 00 00       	jmp    8021aa <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801f9d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801fa4:	76 0a                	jbe    801fb0 <malloc+0x4a>
  801fa6:	b8 00 00 00 00       	mov    $0x0,%eax
  801fab:	e9 fa 01 00 00       	jmp    8021aa <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801fb0:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801fb7:	8b 55 08             	mov    0x8(%ebp),%edx
  801fba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fbd:	01 d0                	add    %edx,%eax
  801fbf:	48                   	dec    %eax
  801fc0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801fc3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fc6:	ba 00 00 00 00       	mov    $0x0,%edx
  801fcb:	f7 75 ec             	divl   -0x14(%ebp)
  801fce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fd1:	29 d0                	sub    %edx,%eax
  801fd3:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801fd6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801fdd:	a1 08 40 80 00       	mov    0x804008,%eax
  801fe2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801fe5:	eb 4b                	jmp    802032 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801fe7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fea:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ff1:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ff4:	75 08                	jne    801ffe <malloc+0x98>
			mx = cur;
  801ff6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ffc:	eb 3d                	jmp    80203b <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ffe:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802005:	74 18                	je     80201f <malloc+0xb9>
  802007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80200a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802011:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802014:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80201b:	39 c2                	cmp    %eax,%edx
  80201d:	73 06                	jae    802025 <malloc+0xbf>
  80201f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802022:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802028:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80202f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802032:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802039:	75 ac                	jne    801fe7 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80203b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802042:	0f 84 a3 00 00 00    	je     8020eb <malloc+0x185>
  802048:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80204b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802052:	3b 45 08             	cmp    0x8(%ebp),%eax
  802055:	0f 86 90 00 00 00    	jbe    8020eb <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80205b:	83 ec 0c             	sub    $0xc,%esp
  80205e:	ff 75 f0             	pushl  -0x10(%ebp)
  802061:	e8 51 fd ff ff       	call   801db7 <ugetaddr>
  802066:	83 c4 10             	add    $0x10,%esp
  802069:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80206c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80206f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802076:	2b 45 08             	sub    0x8(%ebp),%eax
  802079:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80207c:	8b 45 08             	mov    0x8(%ebp),%eax
  80207f:	c1 e8 0c             	shr    $0xc,%eax
  802082:	89 c2                	mov    %eax,%edx
  802084:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802087:	01 d0                	add    %edx,%eax
  802089:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80208c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208f:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802096:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802099:	83 ec 0c             	sub    $0xc,%esp
  80209c:	ff 75 f0             	pushl  -0x10(%ebp)
  80209f:	e8 23 fd ff ff       	call   801dc7 <uremgap>
  8020a4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8020a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8020ad:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8020b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020ba:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8020c1:	83 ec 08             	sub    $0x8,%esp
  8020c4:	ff 75 dc             	pushl  -0x24(%ebp)
  8020c7:	ff 75 d8             	pushl  -0x28(%ebp)
  8020ca:	e8 94 fd ff ff       	call   801e63 <uaddgap>
  8020cf:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8020d2:	83 ec 08             	sub    $0x8,%esp
  8020d5:	ff 75 08             	pushl  0x8(%ebp)
  8020d8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020db:	e8 a9 09 00 00       	call   802a89 <sys_allocate_user_mem>
  8020e0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8020e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020e6:	e9 bf 00 00 00       	jmp    8021aa <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8020eb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020f2:	74 51                	je     802145 <malloc+0x1df>
  8020f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020fe:	3b 45 08             	cmp    0x8(%ebp),%eax
  802101:	75 42                	jne    802145 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  802103:	83 ec 0c             	sub    $0xc,%esp
  802106:	ff 75 f0             	pushl  -0x10(%ebp)
  802109:	e8 a9 fc ff ff       	call   801db7 <ugetaddr>
  80210e:	83 c4 10             	add    $0x10,%esp
  802111:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802114:	83 ec 0c             	sub    $0xc,%esp
  802117:	ff 75 f0             	pushl  -0x10(%ebp)
  80211a:	e8 a8 fc ff ff       	call   801dc7 <uremgap>
  80211f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802125:	8b 55 08             	mov    0x8(%ebp),%edx
  802128:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80212f:	83 ec 08             	sub    $0x8,%esp
  802132:	ff 75 08             	pushl  0x8(%ebp)
  802135:	ff 75 d4             	pushl  -0x2c(%ebp)
  802138:	e8 4c 09 00 00       	call   802a89 <sys_allocate_user_mem>
  80213d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802140:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802143:	eb 65                	jmp    8021aa <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802145:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80214a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80214f:	29 c2                	sub    %eax,%edx
  802151:	89 d0                	mov    %edx,%eax
  802153:	3b 45 08             	cmp    0x8(%ebp),%eax
  802156:	73 07                	jae    80215f <malloc+0x1f9>
  802158:	b8 00 00 00 00       	mov    $0x0,%eax
  80215d:	eb 4b                	jmp    8021aa <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80215f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802164:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802167:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80216a:	83 ec 0c             	sub    $0xc,%esp
  80216d:	50                   	push   %eax
  80216e:	e8 25 fc ff ff       	call   801d98 <ugetindex>
  802173:	83 c4 10             	add    $0x10,%esp
  802176:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802179:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80217c:	8b 55 08             	mov    0x8(%ebp),%edx
  80217f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  802186:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  80218c:	8b 45 08             	mov    0x8(%ebp),%eax
  80218f:	01 d0                	add    %edx,%eax
  802191:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  802196:	83 ec 08             	sub    $0x8,%esp
  802199:	ff 75 08             	pushl  0x8(%ebp)
  80219c:	ff 75 d0             	pushl  -0x30(%ebp)
  80219f:	e8 e5 08 00 00       	call   802a89 <sys_allocate_user_mem>
  8021a4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021a7:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8021aa:	c9                   	leave  
  8021ab:	c3                   	ret    

008021ac <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8021ac:	55                   	push   %ebp
  8021ad:	89 e5                	mov    %esp,%ebp
  8021af:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8021b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021bb:	85 c0                	test   %eax,%eax
  8021bd:	0f 89 fd 01 00 00    	jns    8023c0 <free+0x214>
  8021c3:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021c8:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8021cb:	0f 83 ef 01 00 00    	jae    8023c0 <free+0x214>
  8021d1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8021d5:	0f 84 e5 01 00 00    	je     8023c0 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8021db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021de:	50                   	push   %eax
  8021df:	e8 b4 fb ff ff       	call   801d98 <ugetindex>
  8021e4:	83 c4 04             	add    $0x4,%esp
  8021e7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8021ea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021ed:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8021f4:	85 c0                	test   %eax,%eax
  8021f6:	74 13                	je     80220b <free+0x5f>
		free_block(virtual_address);
  8021f8:	83 ec 0c             	sub    $0xc,%esp
  8021fb:	ff 75 08             	pushl  0x8(%ebp)
  8021fe:	e8 12 0e 00 00       	call   803015 <free_block>
  802203:	83 c4 10             	add    $0x10,%esp
		return;
  802206:	e9 b9 01 00 00       	jmp    8023c4 <free+0x218>
	}
	uint32 size = usz[index];
  80220b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80220e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802215:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802218:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80221b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80221e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802225:	a1 08 40 80 00       	mov    0x804008,%eax
  80222a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80222d:	eb 1b                	jmp    80224a <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80222f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802232:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802235:	73 1e                	jae    802255 <free+0xa9>
  802237:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80223d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802240:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802247:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80224a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802251:	75 dc                	jne    80222f <free+0x83>
  802253:	eb 01                	jmp    802256 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802255:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802256:	83 ec 08             	sub    $0x8,%esp
  802259:	ff 75 e0             	pushl  -0x20(%ebp)
  80225c:	ff 75 f0             	pushl  -0x10(%ebp)
  80225f:	e8 ff fb ff ff       	call   801e63 <uaddgap>
  802264:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802267:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80226a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802271:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802277:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80227e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802281:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802288:	74 55                	je     8022df <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80228a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80228d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802294:	c1 e8 0c             	shr    $0xc,%eax
  802297:	89 c2                	mov    %eax,%edx
  802299:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229c:	01 d0                	add    %edx,%eax
  80229e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8022a1:	75 3c                	jne    8022df <free+0x133>
			usz[cur] += usz[nxt];
  8022a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a6:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8022ad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022b0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8022b7:	01 c2                	add    %eax,%edx
  8022b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022bc:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8022c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022c6:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8022cd:	00 00 00 00 
			uremgap(nxt);
  8022d1:	83 ec 0c             	sub    $0xc,%esp
  8022d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8022d7:	e8 eb fa ff ff       	call   801dc7 <uremgap>
  8022dc:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8022df:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8022e6:	74 5b                	je     802343 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8022e8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022eb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8022f2:	c1 e8 0c             	shr    $0xc,%eax
  8022f5:	89 c2                	mov    %eax,%edx
  8022f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022fa:	01 d0                	add    %edx,%eax
  8022fc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8022ff:	75 42                	jne    802343 <free+0x197>
			usz[prv] += usz[cur];
  802301:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802304:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80230b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802315:	01 c2                	add    %eax,%edx
  802317:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80231a:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802321:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802324:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80232b:	00 00 00 00 
			uremgap(cur);
  80232f:	83 ec 0c             	sub    $0xc,%esp
  802332:	ff 75 e0             	pushl  -0x20(%ebp)
  802335:	e8 8d fa ff ff       	call   801dc7 <uremgap>
  80233a:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80233d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802340:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802343:	83 ec 08             	sub    $0x8,%esp
  802346:	ff 75 e4             	pushl  -0x1c(%ebp)
  802349:	ff 75 ec             	pushl  -0x14(%ebp)
  80234c:	e8 1c 07 00 00       	call   802a6d <sys_free_user_mem>
  802351:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802354:	eb 5c                	jmp    8023b2 <free+0x206>
		uint32 tmp = ULastGap;
  802356:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80235b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80235e:	83 ec 0c             	sub    $0xc,%esp
  802361:	ff 75 d4             	pushl  -0x2c(%ebp)
  802364:	e8 4e fa ff ff       	call   801db7 <ugetaddr>
  802369:	83 c4 10             	add    $0x10,%esp
  80236c:	89 c2                	mov    %eax,%edx
  80236e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802371:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802378:	01 c2                	add    %eax,%edx
  80237a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80237f:	39 c2                	cmp    %eax,%edx
  802381:	75 40                	jne    8023c3 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802383:	83 ec 0c             	sub    $0xc,%esp
  802386:	ff 75 d4             	pushl  -0x2c(%ebp)
  802389:	e8 29 fa ff ff       	call   801db7 <ugetaddr>
  80238e:	83 c4 10             	add    $0x10,%esp
  802391:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  802396:	83 ec 0c             	sub    $0xc,%esp
  802399:	ff 75 d4             	pushl  -0x2c(%ebp)
  80239c:	e8 26 fa ff ff       	call   801dc7 <uremgap>
  8023a1:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8023a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023a7:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8023ae:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8023b2:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8023b7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8023bc:	75 98                	jne    802356 <free+0x1aa>
  8023be:	eb 04                	jmp    8023c4 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8023c0:	90                   	nop
  8023c1:	eb 01                	jmp    8023c4 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8023c3:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8023c4:	c9                   	leave  
  8023c5:	c3                   	ret    

008023c6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8023c6:	55                   	push   %ebp
  8023c7:	89 e5                	mov    %esp,%ebp
  8023c9:	83 ec 38             	sub    $0x38,%esp
  8023cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8023cf:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023d2:	e8 82 f9 ff ff       	call   801d59 <uheap_init>
	if (size == 0) return NULL ;
  8023d7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023db:	75 0a                	jne    8023e7 <smalloc+0x21>
  8023dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8023e2:	e9 87 00 00 00       	jmp    80246e <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8023e7:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8023ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f4:	01 d0                	add    %edx,%eax
  8023f6:	48                   	dec    %eax
  8023f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023fd:	ba 00 00 00 00       	mov    $0x0,%edx
  802402:	f7 75 f4             	divl   -0xc(%ebp)
  802405:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802408:	29 d0                	sub    %edx,%eax
  80240a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80240d:	83 ec 0c             	sub    $0xc,%esp
  802410:	ff 75 ec             	pushl  -0x14(%ebp)
  802413:	e8 4e fb ff ff       	call   801f66 <malloc>
  802418:	83 c4 10             	add    $0x10,%esp
  80241b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80241e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802422:	75 07                	jne    80242b <smalloc+0x65>
  802424:	b8 00 00 00 00       	mov    $0x0,%eax
  802429:	eb 43                	jmp    80246e <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80242b:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80242f:	ff 75 e8             	pushl  -0x18(%ebp)
  802432:	50                   	push   %eax
  802433:	ff 75 0c             	pushl  0xc(%ebp)
  802436:	ff 75 08             	pushl  0x8(%ebp)
  802439:	e8 eb 02 00 00       	call   802729 <sys_create_shared_object>
  80243e:	83 c4 10             	add    $0x10,%esp
  802441:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802444:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802448:	74 0c                	je     802456 <smalloc+0x90>
  80244a:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80244e:	74 06                	je     802456 <smalloc+0x90>
  802450:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802454:	75 15                	jne    80246b <smalloc+0xa5>
		free(va);
  802456:	83 ec 0c             	sub    $0xc,%esp
  802459:	ff 75 e8             	pushl  -0x18(%ebp)
  80245c:	e8 4b fd ff ff       	call   8021ac <free>
  802461:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802464:	b8 00 00 00 00       	mov    $0x0,%eax
  802469:	eb 03                	jmp    80246e <smalloc+0xa8>
	}
	return va;
  80246b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80246e:	c9                   	leave  
  80246f:	c3                   	ret    

00802470 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802470:	55                   	push   %ebp
  802471:	89 e5                	mov    %esp,%ebp
  802473:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802476:	e8 de f8 ff ff       	call   801d59 <uheap_init>
	//==============================================================
	int size = 0;
  80247b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802482:	8b 45 08             	mov    0x8(%ebp),%eax
  802485:	83 ec 04             	sub    $0x4,%esp
  802488:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80248b:	52                   	push   %edx
  80248c:	ff 75 0c             	pushl  0xc(%ebp)
  80248f:	50                   	push   %eax
  802490:	e8 be 02 00 00       	call   802753 <sys_get_share_info>
  802495:	83 c4 10             	add    $0x10,%esp
  802498:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80249b:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80249f:	75 07                	jne    8024a8 <sget+0x38>
  8024a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8024a6:	eb 6b                	jmp    802513 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8024a8:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8024af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024b2:	89 c2                	mov    %eax,%edx
  8024b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b7:	01 d0                	add    %edx,%eax
  8024b9:	48                   	dec    %eax
  8024ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8024c5:	f7 75 f0             	divl   -0x10(%ebp)
  8024c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024cb:	29 d0                	sub    %edx,%eax
  8024cd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8024d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024d3:	83 ec 0c             	sub    $0xc,%esp
  8024d6:	50                   	push   %eax
  8024d7:	e8 8a fa ff ff       	call   801f66 <malloc>
  8024dc:	83 c4 10             	add    $0x10,%esp
  8024df:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8024e2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024e6:	75 07                	jne    8024ef <sget+0x7f>
  8024e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8024ed:	eb 24                	jmp    802513 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8024ef:	83 ec 08             	sub    $0x8,%esp
  8024f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8024f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8024f8:	e8 74 02 00 00       	call   802771 <sys_get_shared_object>
  8024fd:	83 c4 10             	add    $0x10,%esp
  802500:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802503:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802507:	75 05                	jne    80250e <sget+0x9e>
  802509:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80250c:	eb 05                	jmp    802513 <sget+0xa3>
	else return NULL;
  80250e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802513:	c9                   	leave  
  802514:	c3                   	ret    

00802515 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802515:	55                   	push   %ebp
  802516:	89 e5                	mov    %esp,%ebp
  802518:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80251b:	83 ec 04             	sub    $0x4,%esp
  80251e:	68 9c 3d 80 00       	push   $0x803d9c
  802523:	68 0b 01 00 00       	push   $0x10b
  802528:	68 c0 3d 80 00       	push   $0x803dc0
  80252d:	e8 6c e4 ff ff       	call   80099e <_panic>

00802532 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802532:	55                   	push   %ebp
  802533:	89 e5                	mov    %esp,%ebp
  802535:	57                   	push   %edi
  802536:	56                   	push   %esi
  802537:	53                   	push   %ebx
  802538:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80253b:	8b 45 08             	mov    0x8(%ebp),%eax
  80253e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802541:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802544:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802547:	8b 7d 18             	mov    0x18(%ebp),%edi
  80254a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80254d:	cd 30                	int    $0x30
  80254f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802552:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802555:	83 c4 10             	add    $0x10,%esp
  802558:	5b                   	pop    %ebx
  802559:	5e                   	pop    %esi
  80255a:	5f                   	pop    %edi
  80255b:	5d                   	pop    %ebp
  80255c:	c3                   	ret    

0080255d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80255d:	55                   	push   %ebp
  80255e:	89 e5                	mov    %esp,%ebp
  802560:	83 ec 04             	sub    $0x4,%esp
  802563:	8b 45 10             	mov    0x10(%ebp),%eax
  802566:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802569:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80256c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802570:	8b 45 08             	mov    0x8(%ebp),%eax
  802573:	6a 00                	push   $0x0
  802575:	51                   	push   %ecx
  802576:	52                   	push   %edx
  802577:	ff 75 0c             	pushl  0xc(%ebp)
  80257a:	50                   	push   %eax
  80257b:	6a 00                	push   $0x0
  80257d:	e8 b0 ff ff ff       	call   802532 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
}
  802585:	90                   	nop
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_cgetc>:

int
sys_cgetc(void)
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 02                	push   $0x2
  802597:	e8 96 ff ff ff       	call   802532 <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 03                	push   $0x3
  8025b0:	e8 7d ff ff ff       	call   802532 <syscall>
  8025b5:	83 c4 18             	add    $0x18,%esp
}
  8025b8:	90                   	nop
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 04                	push   $0x4
  8025ca:	e8 63 ff ff ff       	call   802532 <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
}
  8025d2:	90                   	nop
  8025d3:	c9                   	leave  
  8025d4:	c3                   	ret    

008025d5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8025d5:	55                   	push   %ebp
  8025d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8025d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025db:	8b 45 08             	mov    0x8(%ebp),%eax
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	52                   	push   %edx
  8025e5:	50                   	push   %eax
  8025e6:	6a 08                	push   $0x8
  8025e8:	e8 45 ff ff ff       	call   802532 <syscall>
  8025ed:	83 c4 18             	add    $0x18,%esp
}
  8025f0:	c9                   	leave  
  8025f1:	c3                   	ret    

008025f2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025f2:	55                   	push   %ebp
  8025f3:	89 e5                	mov    %esp,%ebp
  8025f5:	56                   	push   %esi
  8025f6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025f7:	8b 75 18             	mov    0x18(%ebp),%esi
  8025fa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025fd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802600:	8b 55 0c             	mov    0xc(%ebp),%edx
  802603:	8b 45 08             	mov    0x8(%ebp),%eax
  802606:	56                   	push   %esi
  802607:	53                   	push   %ebx
  802608:	51                   	push   %ecx
  802609:	52                   	push   %edx
  80260a:	50                   	push   %eax
  80260b:	6a 09                	push   $0x9
  80260d:	e8 20 ff ff ff       	call   802532 <syscall>
  802612:	83 c4 18             	add    $0x18,%esp
}
  802615:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802618:	5b                   	pop    %ebx
  802619:	5e                   	pop    %esi
  80261a:	5d                   	pop    %ebp
  80261b:	c3                   	ret    

0080261c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80261c:	55                   	push   %ebp
  80261d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	ff 75 08             	pushl  0x8(%ebp)
  80262a:	6a 0a                	push   $0xa
  80262c:	e8 01 ff ff ff       	call   802532 <syscall>
  802631:	83 c4 18             	add    $0x18,%esp
}
  802634:	c9                   	leave  
  802635:	c3                   	ret    

00802636 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802636:	55                   	push   %ebp
  802637:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 00                	push   $0x0
  80263f:	ff 75 0c             	pushl  0xc(%ebp)
  802642:	ff 75 08             	pushl  0x8(%ebp)
  802645:	6a 0b                	push   $0xb
  802647:	e8 e6 fe ff ff       	call   802532 <syscall>
  80264c:	83 c4 18             	add    $0x18,%esp
}
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802654:	6a 00                	push   $0x0
  802656:	6a 00                	push   $0x0
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 0c                	push   $0xc
  802660:	e8 cd fe ff ff       	call   802532 <syscall>
  802665:	83 c4 18             	add    $0x18,%esp
}
  802668:	c9                   	leave  
  802669:	c3                   	ret    

0080266a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80266a:	55                   	push   %ebp
  80266b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80266d:	6a 00                	push   $0x0
  80266f:	6a 00                	push   $0x0
  802671:	6a 00                	push   $0x0
  802673:	6a 00                	push   $0x0
  802675:	6a 00                	push   $0x0
  802677:	6a 0d                	push   $0xd
  802679:	e8 b4 fe ff ff       	call   802532 <syscall>
  80267e:	83 c4 18             	add    $0x18,%esp
}
  802681:	c9                   	leave  
  802682:	c3                   	ret    

00802683 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802683:	55                   	push   %ebp
  802684:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802686:	6a 00                	push   $0x0
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 0e                	push   $0xe
  802692:	e8 9b fe ff ff       	call   802532 <syscall>
  802697:	83 c4 18             	add    $0x18,%esp
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 0f                	push   $0xf
  8026ab:	e8 82 fe ff ff       	call   802532 <syscall>
  8026b0:	83 c4 18             	add    $0x18,%esp
}
  8026b3:	c9                   	leave  
  8026b4:	c3                   	ret    

008026b5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	ff 75 08             	pushl  0x8(%ebp)
  8026c3:	6a 10                	push   $0x10
  8026c5:	e8 68 fe ff ff       	call   802532 <syscall>
  8026ca:	83 c4 18             	add    $0x18,%esp
}
  8026cd:	c9                   	leave  
  8026ce:	c3                   	ret    

008026cf <sys_scarce_memory>:

void sys_scarce_memory()
{
  8026cf:	55                   	push   %ebp
  8026d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 00                	push   $0x0
  8026da:	6a 00                	push   $0x0
  8026dc:	6a 11                	push   $0x11
  8026de:	e8 4f fe ff ff       	call   802532 <syscall>
  8026e3:	83 c4 18             	add    $0x18,%esp
}
  8026e6:	90                   	nop
  8026e7:	c9                   	leave  
  8026e8:	c3                   	ret    

008026e9 <sys_cputc>:

void
sys_cputc(const char c)
{
  8026e9:	55                   	push   %ebp
  8026ea:	89 e5                	mov    %esp,%ebp
  8026ec:	83 ec 04             	sub    $0x4,%esp
  8026ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026f5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 00                	push   $0x0
  8026fd:	6a 00                	push   $0x0
  8026ff:	6a 00                	push   $0x0
  802701:	50                   	push   %eax
  802702:	6a 01                	push   $0x1
  802704:	e8 29 fe ff ff       	call   802532 <syscall>
  802709:	83 c4 18             	add    $0x18,%esp
}
  80270c:	90                   	nop
  80270d:	c9                   	leave  
  80270e:	c3                   	ret    

0080270f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80270f:	55                   	push   %ebp
  802710:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 14                	push   $0x14
  80271e:	e8 0f fe ff ff       	call   802532 <syscall>
  802723:	83 c4 18             	add    $0x18,%esp
}
  802726:	90                   	nop
  802727:	c9                   	leave  
  802728:	c3                   	ret    

00802729 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802729:	55                   	push   %ebp
  80272a:	89 e5                	mov    %esp,%ebp
  80272c:	83 ec 04             	sub    $0x4,%esp
  80272f:	8b 45 10             	mov    0x10(%ebp),%eax
  802732:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802735:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802738:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80273c:	8b 45 08             	mov    0x8(%ebp),%eax
  80273f:	6a 00                	push   $0x0
  802741:	51                   	push   %ecx
  802742:	52                   	push   %edx
  802743:	ff 75 0c             	pushl  0xc(%ebp)
  802746:	50                   	push   %eax
  802747:	6a 15                	push   $0x15
  802749:	e8 e4 fd ff ff       	call   802532 <syscall>
  80274e:	83 c4 18             	add    $0x18,%esp
}
  802751:	c9                   	leave  
  802752:	c3                   	ret    

00802753 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802753:	55                   	push   %ebp
  802754:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802756:	8b 55 10             	mov    0x10(%ebp),%edx
  802759:	8b 45 0c             	mov    0xc(%ebp),%eax
  80275c:	6a 00                	push   $0x0
  80275e:	6a 00                	push   $0x0
  802760:	52                   	push   %edx
  802761:	50                   	push   %eax
  802762:	ff 75 08             	pushl  0x8(%ebp)
  802765:	6a 16                	push   $0x16
  802767:	e8 c6 fd ff ff       	call   802532 <syscall>
  80276c:	83 c4 18             	add    $0x18,%esp
}
  80276f:	c9                   	leave  
  802770:	c3                   	ret    

00802771 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802771:	55                   	push   %ebp
  802772:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802774:	8b 55 0c             	mov    0xc(%ebp),%edx
  802777:	8b 45 08             	mov    0x8(%ebp),%eax
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	52                   	push   %edx
  802781:	50                   	push   %eax
  802782:	6a 17                	push   $0x17
  802784:	e8 a9 fd ff ff       	call   802532 <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
}
  80278c:	c9                   	leave  
  80278d:	c3                   	ret    

0080278e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80278e:	55                   	push   %ebp
  80278f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802791:	8b 55 0c             	mov    0xc(%ebp),%edx
  802794:	8b 45 08             	mov    0x8(%ebp),%eax
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	52                   	push   %edx
  80279e:	50                   	push   %eax
  80279f:	6a 18                	push   $0x18
  8027a1:	e8 8c fd ff ff       	call   802532 <syscall>
  8027a6:	83 c4 18             	add    $0x18,%esp
}
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8027ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b1:	6a 00                	push   $0x0
  8027b3:	ff 75 14             	pushl  0x14(%ebp)
  8027b6:	ff 75 10             	pushl  0x10(%ebp)
  8027b9:	ff 75 0c             	pushl  0xc(%ebp)
  8027bc:	50                   	push   %eax
  8027bd:	6a 19                	push   $0x19
  8027bf:	e8 6e fd ff ff       	call   802532 <syscall>
  8027c4:	83 c4 18             	add    $0x18,%esp
}
  8027c7:	c9                   	leave  
  8027c8:	c3                   	ret    

008027c9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8027c9:	55                   	push   %ebp
  8027ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8027cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 00                	push   $0x0
  8027d7:	50                   	push   %eax
  8027d8:	6a 1a                	push   $0x1a
  8027da:	e8 53 fd ff ff       	call   802532 <syscall>
  8027df:	83 c4 18             	add    $0x18,%esp
}
  8027e2:	90                   	nop
  8027e3:	c9                   	leave  
  8027e4:	c3                   	ret    

008027e5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8027e5:	55                   	push   %ebp
  8027e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8027e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	50                   	push   %eax
  8027f4:	6a 1b                	push   $0x1b
  8027f6:	e8 37 fd ff ff       	call   802532 <syscall>
  8027fb:	83 c4 18             	add    $0x18,%esp
}
  8027fe:	c9                   	leave  
  8027ff:	c3                   	ret    

00802800 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802800:	55                   	push   %ebp
  802801:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 05                	push   $0x5
  80280f:	e8 1e fd ff ff       	call   802532 <syscall>
  802814:	83 c4 18             	add    $0x18,%esp
}
  802817:	c9                   	leave  
  802818:	c3                   	ret    

00802819 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802819:	55                   	push   %ebp
  80281a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80281c:	6a 00                	push   $0x0
  80281e:	6a 00                	push   $0x0
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 00                	push   $0x0
  802826:	6a 06                	push   $0x6
  802828:	e8 05 fd ff ff       	call   802532 <syscall>
  80282d:	83 c4 18             	add    $0x18,%esp
}
  802830:	c9                   	leave  
  802831:	c3                   	ret    

00802832 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802832:	55                   	push   %ebp
  802833:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802835:	6a 00                	push   $0x0
  802837:	6a 00                	push   $0x0
  802839:	6a 00                	push   $0x0
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 07                	push   $0x7
  802841:	e8 ec fc ff ff       	call   802532 <syscall>
  802846:	83 c4 18             	add    $0x18,%esp
}
  802849:	c9                   	leave  
  80284a:	c3                   	ret    

0080284b <sys_exit_env>:


void sys_exit_env(void)
{
  80284b:	55                   	push   %ebp
  80284c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 00                	push   $0x0
  802858:	6a 1c                	push   $0x1c
  80285a:	e8 d3 fc ff ff       	call   802532 <syscall>
  80285f:	83 c4 18             	add    $0x18,%esp
}
  802862:	90                   	nop
  802863:	c9                   	leave  
  802864:	c3                   	ret    

00802865 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802865:	55                   	push   %ebp
  802866:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	ff 75 10             	pushl  0x10(%ebp)
  80286f:	ff 75 0c             	pushl  0xc(%ebp)
  802872:	ff 75 08             	pushl  0x8(%ebp)
  802875:	6a 13                	push   $0x13
  802877:	e8 b6 fc ff ff       	call   802532 <syscall>
  80287c:	83 c4 18             	add    $0x18,%esp
	return ;
  80287f:	90                   	nop
}
  802880:	c9                   	leave  
  802881:	c3                   	ret    

00802882 <sys_rcr2>:
uint32 sys_rcr2()
{
  802882:	55                   	push   %ebp
  802883:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802885:	6a 00                	push   $0x0
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	6a 00                	push   $0x0
  80288d:	6a 00                	push   $0x0
  80288f:	6a 1e                	push   $0x1e
  802891:	e8 9c fc ff ff       	call   802532 <syscall>
  802896:	83 c4 18             	add    $0x18,%esp
}
  802899:	c9                   	leave  
  80289a:	c3                   	ret    

0080289b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80289b:	55                   	push   %ebp
  80289c:	89 e5                	mov    %esp,%ebp
  80289e:	83 ec 04             	sub    $0x4,%esp
  8028a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8028a7:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	6a 00                	push   $0x0
  8028b3:	50                   	push   %eax
  8028b4:	6a 1f                	push   $0x1f
  8028b6:	e8 77 fc ff ff       	call   802532 <syscall>
  8028bb:	83 c4 18             	add    $0x18,%esp
	return ;
  8028be:	90                   	nop
}
  8028bf:	c9                   	leave  
  8028c0:	c3                   	ret    

008028c1 <rsttst>:
void rsttst()
{
  8028c1:	55                   	push   %ebp
  8028c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	6a 00                	push   $0x0
  8028cc:	6a 00                	push   $0x0
  8028ce:	6a 21                	push   $0x21
  8028d0:	e8 5d fc ff ff       	call   802532 <syscall>
  8028d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028d8:	90                   	nop
}
  8028d9:	c9                   	leave  
  8028da:	c3                   	ret    

008028db <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8028db:	55                   	push   %ebp
  8028dc:	89 e5                	mov    %esp,%ebp
  8028de:	83 ec 04             	sub    $0x4,%esp
  8028e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8028e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8028e7:	8b 55 18             	mov    0x18(%ebp),%edx
  8028ea:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028ee:	52                   	push   %edx
  8028ef:	50                   	push   %eax
  8028f0:	ff 75 10             	pushl  0x10(%ebp)
  8028f3:	ff 75 0c             	pushl  0xc(%ebp)
  8028f6:	ff 75 08             	pushl  0x8(%ebp)
  8028f9:	6a 20                	push   $0x20
  8028fb:	e8 32 fc ff ff       	call   802532 <syscall>
  802900:	83 c4 18             	add    $0x18,%esp
	return ;
  802903:	90                   	nop
}
  802904:	c9                   	leave  
  802905:	c3                   	ret    

00802906 <chktst>:
void chktst(uint32 n)
{
  802906:	55                   	push   %ebp
  802907:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802909:	6a 00                	push   $0x0
  80290b:	6a 00                	push   $0x0
  80290d:	6a 00                	push   $0x0
  80290f:	6a 00                	push   $0x0
  802911:	ff 75 08             	pushl  0x8(%ebp)
  802914:	6a 22                	push   $0x22
  802916:	e8 17 fc ff ff       	call   802532 <syscall>
  80291b:	83 c4 18             	add    $0x18,%esp
	return ;
  80291e:	90                   	nop
}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <inctst>:

void inctst()
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 23                	push   $0x23
  802930:	e8 fd fb ff ff       	call   802532 <syscall>
  802935:	83 c4 18             	add    $0x18,%esp
	return ;
  802938:	90                   	nop
}
  802939:	c9                   	leave  
  80293a:	c3                   	ret    

0080293b <gettst>:
uint32 gettst()
{
  80293b:	55                   	push   %ebp
  80293c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80293e:	6a 00                	push   $0x0
  802940:	6a 00                	push   $0x0
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 24                	push   $0x24
  80294a:	e8 e3 fb ff ff       	call   802532 <syscall>
  80294f:	83 c4 18             	add    $0x18,%esp
}
  802952:	c9                   	leave  
  802953:	c3                   	ret    

00802954 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802954:	55                   	push   %ebp
  802955:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802957:	6a 00                	push   $0x0
  802959:	6a 00                	push   $0x0
  80295b:	6a 00                	push   $0x0
  80295d:	6a 00                	push   $0x0
  80295f:	6a 00                	push   $0x0
  802961:	6a 25                	push   $0x25
  802963:	e8 ca fb ff ff       	call   802532 <syscall>
  802968:	83 c4 18             	add    $0x18,%esp
  80296b:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802970:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802975:	c9                   	leave  
  802976:	c3                   	ret    

00802977 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802977:	55                   	push   %ebp
  802978:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80297a:	8b 45 08             	mov    0x8(%ebp),%eax
  80297d:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802982:	6a 00                	push   $0x0
  802984:	6a 00                	push   $0x0
  802986:	6a 00                	push   $0x0
  802988:	6a 00                	push   $0x0
  80298a:	ff 75 08             	pushl  0x8(%ebp)
  80298d:	6a 26                	push   $0x26
  80298f:	e8 9e fb ff ff       	call   802532 <syscall>
  802994:	83 c4 18             	add    $0x18,%esp
	return ;
  802997:	90                   	nop
}
  802998:	c9                   	leave  
  802999:	c3                   	ret    

0080299a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80299a:	55                   	push   %ebp
  80299b:	89 e5                	mov    %esp,%ebp
  80299d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80299e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8029a1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8029a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029aa:	6a 00                	push   $0x0
  8029ac:	53                   	push   %ebx
  8029ad:	51                   	push   %ecx
  8029ae:	52                   	push   %edx
  8029af:	50                   	push   %eax
  8029b0:	6a 27                	push   $0x27
  8029b2:	e8 7b fb ff ff       	call   802532 <syscall>
  8029b7:	83 c4 18             	add    $0x18,%esp
}
  8029ba:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8029bd:	c9                   	leave  
  8029be:	c3                   	ret    

008029bf <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8029c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c8:	6a 00                	push   $0x0
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	52                   	push   %edx
  8029cf:	50                   	push   %eax
  8029d0:	6a 28                	push   $0x28
  8029d2:	e8 5b fb ff ff       	call   802532 <syscall>
  8029d7:	83 c4 18             	add    $0x18,%esp
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8029df:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e8:	6a 00                	push   $0x0
  8029ea:	51                   	push   %ecx
  8029eb:	ff 75 10             	pushl  0x10(%ebp)
  8029ee:	52                   	push   %edx
  8029ef:	50                   	push   %eax
  8029f0:	6a 29                	push   $0x29
  8029f2:	e8 3b fb ff ff       	call   802532 <syscall>
  8029f7:	83 c4 18             	add    $0x18,%esp
}
  8029fa:	c9                   	leave  
  8029fb:	c3                   	ret    

008029fc <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029fc:	55                   	push   %ebp
  8029fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	ff 75 10             	pushl  0x10(%ebp)
  802a06:	ff 75 0c             	pushl  0xc(%ebp)
  802a09:	ff 75 08             	pushl  0x8(%ebp)
  802a0c:	6a 12                	push   $0x12
  802a0e:	e8 1f fb ff ff       	call   802532 <syscall>
  802a13:	83 c4 18             	add    $0x18,%esp
	return ;
  802a16:	90                   	nop
}
  802a17:	c9                   	leave  
  802a18:	c3                   	ret    

00802a19 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802a19:	55                   	push   %ebp
  802a1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802a1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	6a 00                	push   $0x0
  802a28:	52                   	push   %edx
  802a29:	50                   	push   %eax
  802a2a:	6a 2a                	push   $0x2a
  802a2c:	e8 01 fb ff ff       	call   802532 <syscall>
  802a31:	83 c4 18             	add    $0x18,%esp
	return;
  802a34:	90                   	nop
}
  802a35:	c9                   	leave  
  802a36:	c3                   	ret    

00802a37 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802a37:	55                   	push   %ebp
  802a38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802a3a:	6a 00                	push   $0x0
  802a3c:	6a 00                	push   $0x0
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 00                	push   $0x0
  802a44:	6a 2b                	push   $0x2b
  802a46:	e8 e7 fa ff ff       	call   802532 <syscall>
  802a4b:	83 c4 18             	add    $0x18,%esp
}
  802a4e:	c9                   	leave  
  802a4f:	c3                   	ret    

00802a50 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a50:	55                   	push   %ebp
  802a51:	89 e5                	mov    %esp,%ebp
  802a53:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a56:	83 ec 04             	sub    $0x4,%esp
  802a59:	68 cc 3d 80 00       	push   $0x803dcc
  802a5e:	68 0a 01 00 00       	push   $0x10a
  802a63:	68 dc 3d 80 00       	push   $0x803ddc
  802a68:	e8 31 df ff ff       	call   80099e <_panic>

00802a6d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a6d:	55                   	push   %ebp
  802a6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a70:	6a 00                	push   $0x0
  802a72:	6a 00                	push   $0x0
  802a74:	6a 00                	push   $0x0
  802a76:	ff 75 0c             	pushl  0xc(%ebp)
  802a79:	ff 75 08             	pushl  0x8(%ebp)
  802a7c:	6a 33                	push   $0x33
  802a7e:	e8 af fa ff ff       	call   802532 <syscall>
  802a83:	83 c4 18             	add    $0x18,%esp
	return;
  802a86:	90                   	nop
}
  802a87:	c9                   	leave  
  802a88:	c3                   	ret    

00802a89 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a89:	55                   	push   %ebp
  802a8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a8c:	6a 00                	push   $0x0
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 00                	push   $0x0
  802a92:	ff 75 0c             	pushl  0xc(%ebp)
  802a95:	ff 75 08             	pushl  0x8(%ebp)
  802a98:	6a 34                	push   $0x34
  802a9a:	e8 93 fa ff ff       	call   802532 <syscall>
  802a9f:	83 c4 18             	add    $0x18,%esp
	return ;
  802aa2:	90                   	nop
}
  802aa3:	c9                   	leave  
  802aa4:	c3                   	ret    

00802aa5 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802aa5:	55                   	push   %ebp
  802aa6:	89 e5                	mov    %esp,%ebp
  802aa8:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802aab:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ab2:	eb 36                	jmp    802aea <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ab4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ab7:	c1 e0 04             	shl    $0x4,%eax
  802aba:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802abf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ac5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ac8:	c1 e0 04             	shl    $0x4,%eax
  802acb:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802ad0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ad6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad9:	c1 e0 04             	shl    $0x4,%eax
  802adc:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ae1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ae7:	ff 45 fc             	incl   -0x4(%ebp)
  802aea:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802aee:	7e c4                	jle    802ab4 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802af0:	90                   	nop
  802af1:	c9                   	leave  
  802af2:	c3                   	ret    

00802af3 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802af3:	55                   	push   %ebp
  802af4:	89 e5                	mov    %esp,%ebp
  802af6:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802af9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802b00:	eb 24                	jmp    802b26 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802b02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b05:	c1 e0 04             	shl    $0x4,%eax
  802b08:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b0d:	8b 00                	mov    (%eax),%eax
  802b0f:	83 ec 04             	sub    $0x4,%esp
  802b12:	50                   	push   %eax
  802b13:	ff 75 f4             	pushl  -0xc(%ebp)
  802b16:	68 ec 3d 80 00       	push   $0x803dec
  802b1b:	e8 4c e1 ff ff       	call   800c6c <cprintf>
  802b20:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b23:	ff 45 f4             	incl   -0xc(%ebp)
  802b26:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b2a:	7e d6                	jle    802b02 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802b2c:	90                   	nop
  802b2d:	c9                   	leave  
  802b2e:	c3                   	ret    

00802b2f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802b2f:	55                   	push   %ebp
  802b30:	89 e5                	mov    %esp,%ebp
  802b32:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802b35:	8b 45 08             	mov    0x8(%ebp),%eax
  802b38:	83 e8 0a             	sub    $0xa,%eax
  802b3b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802b3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b41:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802b44:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b47:	8a 00                	mov    (%eax),%al
  802b49:	0f b6 c0             	movzbl %al,%eax
  802b4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802b4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b52:	ba 01 00 00 00       	mov    $0x1,%edx
  802b57:	88 c1                	mov    %al,%cl
  802b59:	d3 e2                	shl    %cl,%edx
  802b5b:	89 d0                	mov    %edx,%eax

}
  802b5d:	c9                   	leave  
  802b5e:	c3                   	ret    

00802b5f <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b5f:	55                   	push   %ebp
  802b60:	89 e5                	mov    %esp,%ebp
  802b62:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b65:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b69:	75 0a                	jne    802b75 <alloc_block+0x16>
  802b6b:	b8 00 00 00 00       	mov    $0x0,%eax
  802b70:	e9 9e 04 00 00       	jmp    803013 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b75:	8b 45 08             	mov    0x8(%ebp),%eax
  802b78:	83 c0 0a             	add    $0xa,%eax
  802b7b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b7e:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b85:	eb 1e                	jmp    802ba5 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8a:	ba 01 00 00 00       	mov    $0x1,%edx
  802b8f:	88 c1                	mov    %al,%cl
  802b91:	d3 e2                	shl    %cl,%edx
  802b93:	89 d0                	mov    %edx,%eax
  802b95:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b98:	72 08                	jb     802ba2 <alloc_block+0x43>
			level=i;
  802b9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ba0:	eb 09                	jmp    802bab <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802ba2:	ff 45 f0             	incl   -0x10(%ebp)
  802ba5:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ba9:	7e dc                	jle    802b87 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802bab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bb5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802bb8:	eb 23                	jmp    802bdd <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802bba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bbd:	c1 e0 04             	shl    $0x4,%eax
  802bc0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bc5:	8b 00                	mov    (%eax),%eax
  802bc7:	85 c0                	test   %eax,%eax
  802bc9:	74 0f                	je     802bda <alloc_block+0x7b>
			found = 1;
  802bcb:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802bd2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bd5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802bd8:	eb 09                	jmp    802be3 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bda:	ff 45 e4             	incl   -0x1c(%ebp)
  802bdd:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802be1:	7e d7                	jle    802bba <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802be3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802be7:	0f 85 4e 03 00 00    	jne    802f3b <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802bed:	e8 f7 f2 ff ff       	call   801ee9 <create_buddy_space>
  802bf2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802bf5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802bf9:	75 0a                	jne    802c05 <alloc_block+0xa6>
  802bfb:	b8 00 00 00 00       	mov    $0x0,%eax
  802c00:	e9 0e 04 00 00       	jmp    803013 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802c05:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c08:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802c0b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c0e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802c11:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c14:	05 00 08 00 00       	add    $0x800,%eax
  802c19:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802c1c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c1f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802c22:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c25:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802c29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c2c:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802c2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c32:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802c36:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c39:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802c3c:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802c40:	75 14                	jne    802c56 <alloc_block+0xf7>
  802c42:	83 ec 04             	sub    $0x4,%esp
  802c45:	68 fc 3d 80 00       	push   $0x803dfc
  802c4a:	6a 5a                	push   $0x5a
  802c4c:	68 1f 3e 80 00       	push   $0x803e1f
  802c51:	e8 48 dd ff ff       	call   80099e <_panic>
  802c56:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802c5c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c5f:	89 50 02             	mov    %edx,0x2(%eax)
  802c62:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c65:	8b 40 02             	mov    0x2(%eax),%eax
  802c68:	85 c0                	test   %eax,%eax
  802c6a:	74 0d                	je     802c79 <alloc_block+0x11a>
  802c6c:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802c71:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c74:	89 50 06             	mov    %edx,0x6(%eax)
  802c77:	eb 08                	jmp    802c81 <alloc_block+0x122>
  802c79:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c7c:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802c81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c84:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802c89:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c93:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802c98:	40                   	inc    %eax
  802c99:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c9e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ca2:	75 14                	jne    802cb8 <alloc_block+0x159>
  802ca4:	83 ec 04             	sub    $0x4,%esp
  802ca7:	68 fc 3d 80 00       	push   $0x803dfc
  802cac:	6a 5b                	push   $0x5b
  802cae:	68 1f 3e 80 00       	push   $0x803e1f
  802cb3:	e8 e6 dc ff ff       	call   80099e <_panic>
  802cb8:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802cbe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc1:	89 50 02             	mov    %edx,0x2(%eax)
  802cc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc7:	8b 40 02             	mov    0x2(%eax),%eax
  802cca:	85 c0                	test   %eax,%eax
  802ccc:	74 0d                	je     802cdb <alloc_block+0x17c>
  802cce:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802cd3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cd6:	89 50 06             	mov    %edx,0x6(%eax)
  802cd9:	eb 08                	jmp    802ce3 <alloc_block+0x184>
  802cdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cde:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ce3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce6:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802ceb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cee:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cf5:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802cfa:	40                   	inc    %eax
  802cfb:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802d00:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802d07:	e9 2f 02 00 00       	jmp    802f3b <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802d0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0f:	c1 e0 04             	shl    $0x4,%eax
  802d12:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d17:	8b 00                	mov    (%eax),%eax
  802d19:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802d1c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d20:	75 14                	jne    802d36 <alloc_block+0x1d7>
  802d22:	83 ec 04             	sub    $0x4,%esp
  802d25:	68 37 3e 80 00       	push   $0x803e37
  802d2a:	6a 62                	push   $0x62
  802d2c:	68 1f 3e 80 00       	push   $0x803e1f
  802d31:	e8 68 dc ff ff       	call   80099e <_panic>
  802d36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d39:	8b 40 02             	mov    0x2(%eax),%eax
  802d3c:	85 c0                	test   %eax,%eax
  802d3e:	74 11                	je     802d51 <alloc_block+0x1f2>
  802d40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d43:	8b 40 02             	mov    0x2(%eax),%eax
  802d46:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d49:	8b 52 06             	mov    0x6(%edx),%edx
  802d4c:	89 50 06             	mov    %edx,0x6(%eax)
  802d4f:	eb 14                	jmp    802d65 <alloc_block+0x206>
  802d51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d54:	8b 40 06             	mov    0x6(%eax),%eax
  802d57:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d5a:	c1 e2 04             	shl    $0x4,%edx
  802d5d:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d63:	89 02                	mov    %eax,(%edx)
  802d65:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d68:	8b 40 06             	mov    0x6(%eax),%eax
  802d6b:	85 c0                	test   %eax,%eax
  802d6d:	74 11                	je     802d80 <alloc_block+0x221>
  802d6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d72:	8b 40 06             	mov    0x6(%eax),%eax
  802d75:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d78:	8b 52 02             	mov    0x2(%edx),%edx
  802d7b:	89 50 02             	mov    %edx,0x2(%eax)
  802d7e:	eb 14                	jmp    802d94 <alloc_block+0x235>
  802d80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d83:	8b 40 02             	mov    0x2(%eax),%eax
  802d86:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d89:	c1 e2 04             	shl    $0x4,%edx
  802d8c:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802d92:	89 02                	mov    %eax,(%edx)
  802d94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d97:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802da8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dab:	c1 e0 04             	shl    $0x4,%eax
  802dae:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802db3:	8b 00                	mov    (%eax),%eax
  802db5:	8d 50 ff             	lea    -0x1(%eax),%edx
  802db8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbb:	c1 e0 04             	shl    $0x4,%eax
  802dbe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dc3:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802dc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc8:	48                   	dec    %eax
  802dc9:	ba 01 00 00 00       	mov    $0x1,%edx
  802dce:	88 c1                	mov    %al,%cl
  802dd0:	d3 e2                	shl    %cl,%edx
  802dd2:	89 d0                	mov    %edx,%eax
  802dd4:	89 c2                	mov    %eax,%edx
  802dd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd9:	31 d0                	xor    %edx,%eax
  802ddb:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802dde:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de1:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802de4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dea:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ded:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802def:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802df2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802df6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802dfd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e00:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e06:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802e08:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802e0c:	75 14                	jne    802e22 <alloc_block+0x2c3>
  802e0e:	83 ec 04             	sub    $0x4,%esp
  802e11:	68 fc 3d 80 00       	push   $0x803dfc
  802e16:	6a 69                	push   $0x69
  802e18:	68 1f 3e 80 00       	push   $0x803e1f
  802e1d:	e8 7c db ff ff       	call   80099e <_panic>
  802e22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e25:	48                   	dec    %eax
  802e26:	c1 e0 04             	shl    $0x4,%eax
  802e29:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e2e:	8b 10                	mov    (%eax),%edx
  802e30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e33:	89 50 02             	mov    %edx,0x2(%eax)
  802e36:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e39:	8b 40 02             	mov    0x2(%eax),%eax
  802e3c:	85 c0                	test   %eax,%eax
  802e3e:	74 16                	je     802e56 <alloc_block+0x2f7>
  802e40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e43:	48                   	dec    %eax
  802e44:	c1 e0 04             	shl    $0x4,%eax
  802e47:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e4c:	8b 00                	mov    (%eax),%eax
  802e4e:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e51:	89 50 06             	mov    %edx,0x6(%eax)
  802e54:	eb 12                	jmp    802e68 <alloc_block+0x309>
  802e56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e59:	48                   	dec    %eax
  802e5a:	c1 e0 04             	shl    $0x4,%eax
  802e5d:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802e63:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e66:	89 02                	mov    %eax,(%edx)
  802e68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6b:	48                   	dec    %eax
  802e6c:	c1 e0 04             	shl    $0x4,%eax
  802e6f:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802e75:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e78:	89 02                	mov    %eax,(%edx)
  802e7a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e7d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e87:	48                   	dec    %eax
  802e88:	89 c2                	mov    %eax,%edx
  802e8a:	c1 e2 04             	shl    $0x4,%edx
  802e8d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e93:	8b 12                	mov    (%edx),%edx
  802e95:	42                   	inc    %edx
  802e96:	c1 e0 04             	shl    $0x4,%eax
  802e99:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e9e:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802ea0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ea4:	75 14                	jne    802eba <alloc_block+0x35b>
  802ea6:	83 ec 04             	sub    $0x4,%esp
  802ea9:	68 fc 3d 80 00       	push   $0x803dfc
  802eae:	6a 6a                	push   $0x6a
  802eb0:	68 1f 3e 80 00       	push   $0x803e1f
  802eb5:	e8 e4 da ff ff       	call   80099e <_panic>
  802eba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ebd:	48                   	dec    %eax
  802ebe:	c1 e0 04             	shl    $0x4,%eax
  802ec1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ec6:	8b 10                	mov    (%eax),%edx
  802ec8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ecb:	89 50 02             	mov    %edx,0x2(%eax)
  802ece:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ed1:	8b 40 02             	mov    0x2(%eax),%eax
  802ed4:	85 c0                	test   %eax,%eax
  802ed6:	74 16                	je     802eee <alloc_block+0x38f>
  802ed8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802edb:	48                   	dec    %eax
  802edc:	c1 e0 04             	shl    $0x4,%eax
  802edf:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ee4:	8b 00                	mov    (%eax),%eax
  802ee6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ee9:	89 50 06             	mov    %edx,0x6(%eax)
  802eec:	eb 12                	jmp    802f00 <alloc_block+0x3a1>
  802eee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef1:	48                   	dec    %eax
  802ef2:	c1 e0 04             	shl    $0x4,%eax
  802ef5:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802efb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802efe:	89 02                	mov    %eax,(%edx)
  802f00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f03:	48                   	dec    %eax
  802f04:	c1 e0 04             	shl    $0x4,%eax
  802f07:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f10:	89 02                	mov    %eax,(%edx)
  802f12:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1f:	48                   	dec    %eax
  802f20:	89 c2                	mov    %eax,%edx
  802f22:	c1 e2 04             	shl    $0x4,%edx
  802f25:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f2b:	8b 12                	mov    (%edx),%edx
  802f2d:	42                   	inc    %edx
  802f2e:	c1 e0 04             	shl    $0x4,%eax
  802f31:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f36:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802f38:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802f3b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f3e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f41:	0f 87 c5 fd ff ff    	ja     802d0c <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802f47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f4a:	c1 e0 04             	shl    $0x4,%eax
  802f4d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f52:	8b 00                	mov    (%eax),%eax
  802f54:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f57:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f5b:	75 14                	jne    802f71 <alloc_block+0x412>
  802f5d:	83 ec 04             	sub    $0x4,%esp
  802f60:	68 37 3e 80 00       	push   $0x803e37
  802f65:	6a 6e                	push   $0x6e
  802f67:	68 1f 3e 80 00       	push   $0x803e1f
  802f6c:	e8 2d da ff ff       	call   80099e <_panic>
  802f71:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f74:	8b 40 02             	mov    0x2(%eax),%eax
  802f77:	85 c0                	test   %eax,%eax
  802f79:	74 11                	je     802f8c <alloc_block+0x42d>
  802f7b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f7e:	8b 40 02             	mov    0x2(%eax),%eax
  802f81:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f84:	8b 52 06             	mov    0x6(%edx),%edx
  802f87:	89 50 06             	mov    %edx,0x6(%eax)
  802f8a:	eb 14                	jmp    802fa0 <alloc_block+0x441>
  802f8c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f8f:	8b 40 06             	mov    0x6(%eax),%eax
  802f92:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f95:	c1 e2 04             	shl    $0x4,%edx
  802f98:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f9e:	89 02                	mov    %eax,(%edx)
  802fa0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fa3:	8b 40 06             	mov    0x6(%eax),%eax
  802fa6:	85 c0                	test   %eax,%eax
  802fa8:	74 11                	je     802fbb <alloc_block+0x45c>
  802faa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fad:	8b 40 06             	mov    0x6(%eax),%eax
  802fb0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802fb3:	8b 52 02             	mov    0x2(%edx),%edx
  802fb6:	89 50 02             	mov    %edx,0x2(%eax)
  802fb9:	eb 14                	jmp    802fcf <alloc_block+0x470>
  802fbb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fbe:	8b 40 02             	mov    0x2(%eax),%eax
  802fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802fc4:	c1 e2 04             	shl    $0x4,%edx
  802fc7:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802fcd:	89 02                	mov    %eax,(%edx)
  802fcf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fd2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fdc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe6:	c1 e0 04             	shl    $0x4,%eax
  802fe9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802fee:	8b 00                	mov    (%eax),%eax
  802ff0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ff3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff6:	c1 e0 04             	shl    $0x4,%eax
  802ff9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ffe:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803000:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803003:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803007:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80300a:	83 c0 0a             	add    $0xa,%eax
  80300d:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803010:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803013:	c9                   	leave  
  803014:	c3                   	ret    

00803015 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803015:	55                   	push   %ebp
  803016:	89 e5                	mov    %esp,%ebp
  803018:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80301b:	8b 45 08             	mov    0x8(%ebp),%eax
  80301e:	83 e8 0a             	sub    $0xa,%eax
  803021:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803024:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803027:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80302a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803031:	e9 1a 01 00 00       	jmp    803150 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803039:	83 c0 0a             	add    $0xa,%eax
  80303c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80303f:	ff 75 ec             	pushl  -0x14(%ebp)
  803042:	e8 e8 fa ff ff       	call   802b2f <get_block_size>
  803047:	83 c4 04             	add    $0x4,%esp
  80304a:	33 45 f4             	xor    -0xc(%ebp),%eax
  80304d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803050:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803053:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803056:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803059:	8a 40 01             	mov    0x1(%eax),%al
  80305c:	3c 01                	cmp    $0x1,%al
  80305e:	0f 85 f9 00 00 00    	jne    80315d <free_block+0x148>
  803064:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803067:	8a 10                	mov    (%eax),%dl
  803069:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306c:	8a 00                	mov    (%eax),%al
  80306e:	38 c2                	cmp    %al,%dl
  803070:	0f 85 e7 00 00 00    	jne    80315d <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803076:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803079:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80307c:	73 06                	jae    803084 <free_block+0x6f>
  80307e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803081:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803084:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803088:	75 17                	jne    8030a1 <free_block+0x8c>
  80308a:	83 ec 04             	sub    $0x4,%esp
  80308d:	68 37 3e 80 00       	push   $0x803e37
  803092:	68 83 00 00 00       	push   $0x83
  803097:	68 1f 3e 80 00       	push   $0x803e1f
  80309c:	e8 fd d8 ff ff       	call   80099e <_panic>
  8030a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a4:	8b 40 02             	mov    0x2(%eax),%eax
  8030a7:	85 c0                	test   %eax,%eax
  8030a9:	74 11                	je     8030bc <free_block+0xa7>
  8030ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ae:	8b 40 02             	mov    0x2(%eax),%eax
  8030b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030b4:	8b 52 06             	mov    0x6(%edx),%edx
  8030b7:	89 50 06             	mov    %edx,0x6(%eax)
  8030ba:	eb 19                	jmp    8030d5 <free_block+0xc0>
  8030bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030bf:	8a 00                	mov    (%eax),%al
  8030c1:	0f b6 d0             	movzbl %al,%edx
  8030c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c7:	8b 40 06             	mov    0x6(%eax),%eax
  8030ca:	c1 e2 04             	shl    $0x4,%edx
  8030cd:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8030d3:	89 02                	mov    %eax,(%edx)
  8030d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030d8:	8b 40 06             	mov    0x6(%eax),%eax
  8030db:	85 c0                	test   %eax,%eax
  8030dd:	74 11                	je     8030f0 <free_block+0xdb>
  8030df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030e2:	8b 40 06             	mov    0x6(%eax),%eax
  8030e5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030e8:	8b 52 02             	mov    0x2(%edx),%edx
  8030eb:	89 50 02             	mov    %edx,0x2(%eax)
  8030ee:	eb 19                	jmp    803109 <free_block+0xf4>
  8030f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f3:	8a 00                	mov    (%eax),%al
  8030f5:	0f b6 d0             	movzbl %al,%edx
  8030f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030fb:	8b 40 02             	mov    0x2(%eax),%eax
  8030fe:	c1 e2 04             	shl    $0x4,%edx
  803101:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  803107:	89 02                	mov    %eax,(%edx)
  803109:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80310c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803113:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803116:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80311d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803120:	8a 00                	mov    (%eax),%al
  803122:	0f b6 c0             	movzbl %al,%eax
  803125:	89 c2                	mov    %eax,%edx
  803127:	c1 e2 04             	shl    $0x4,%edx
  80312a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803130:	8b 12                	mov    (%edx),%edx
  803132:	4a                   	dec    %edx
  803133:	c1 e0 04             	shl    $0x4,%eax
  803136:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80313b:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80313d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803140:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803143:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803146:	8a 00                	mov    (%eax),%al
  803148:	8d 50 01             	lea    0x1(%eax),%edx
  80314b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314e:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803150:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803153:	8a 00                	mov    (%eax),%al
  803155:	3c 0b                	cmp    $0xb,%al
  803157:	0f 86 d9 fe ff ff    	jbe    803036 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80315d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803160:	8a 00                	mov    (%eax),%al
  803162:	3c 0b                	cmp    $0xb,%al
  803164:	76 1c                	jbe    803182 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803166:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803169:	83 c0 0a             	add    $0xa,%eax
  80316c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80316f:	83 ec 0c             	sub    $0xc,%esp
  803172:	ff 75 e0             	pushl  -0x20(%ebp)
  803175:	e8 b9 ed ff ff       	call   801f33 <delete_buddy_space>
  80317a:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80317d:	e9 af 00 00 00       	jmp    803231 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803182:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803186:	75 17                	jne    80319f <free_block+0x18a>
  803188:	83 ec 04             	sub    $0x4,%esp
  80318b:	68 fc 3d 80 00       	push   $0x803dfc
  803190:	68 8d 00 00 00       	push   $0x8d
  803195:	68 1f 3e 80 00       	push   $0x803e1f
  80319a:	e8 ff d7 ff ff       	call   80099e <_panic>
  80319f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a2:	8a 00                	mov    (%eax),%al
  8031a4:	0f b6 c0             	movzbl %al,%eax
  8031a7:	c1 e0 04             	shl    $0x4,%eax
  8031aa:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8031af:	8b 10                	mov    (%eax),%edx
  8031b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b4:	89 50 02             	mov    %edx,0x2(%eax)
  8031b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ba:	8b 40 02             	mov    0x2(%eax),%eax
  8031bd:	85 c0                	test   %eax,%eax
  8031bf:	74 1a                	je     8031db <free_block+0x1c6>
  8031c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c4:	8a 00                	mov    (%eax),%al
  8031c6:	0f b6 c0             	movzbl %al,%eax
  8031c9:	c1 e0 04             	shl    $0x4,%eax
  8031cc:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8031d1:	8b 00                	mov    (%eax),%eax
  8031d3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8031d6:	89 50 06             	mov    %edx,0x6(%eax)
  8031d9:	eb 16                	jmp    8031f1 <free_block+0x1dc>
  8031db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031de:	8a 00                	mov    (%eax),%al
  8031e0:	0f b6 c0             	movzbl %al,%eax
  8031e3:	c1 e0 04             	shl    $0x4,%eax
  8031e6:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8031ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ef:	89 02                	mov    %eax,(%edx)
  8031f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f4:	8a 00                	mov    (%eax),%al
  8031f6:	0f b6 c0             	movzbl %al,%eax
  8031f9:	c1 e0 04             	shl    $0x4,%eax
  8031fc:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803202:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803205:	89 02                	mov    %eax,(%edx)
  803207:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803211:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803214:	8a 00                	mov    (%eax),%al
  803216:	0f b6 c0             	movzbl %al,%eax
  803219:	89 c2                	mov    %eax,%edx
  80321b:	c1 e2 04             	shl    $0x4,%edx
  80321e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803224:	8b 12                	mov    (%edx),%edx
  803226:	42                   	inc    %edx
  803227:	c1 e0 04             	shl    $0x4,%eax
  80322a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80322f:	89 10                	mov    %edx,(%eax)
}
  803231:	90                   	nop
  803232:	c9                   	leave  
  803233:	c3                   	ret    

00803234 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803234:	55                   	push   %ebp
  803235:	89 e5                	mov    %esp,%ebp
  803237:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80323a:	83 ec 04             	sub    $0x4,%esp
  80323d:	68 58 3e 80 00       	push   $0x803e58
  803242:	68 9c 00 00 00       	push   $0x9c
  803247:	68 1f 3e 80 00       	push   $0x803e1f
  80324c:	e8 4d d7 ff ff       	call   80099e <_panic>
  803251:	66 90                	xchg   %ax,%ax
  803253:	90                   	nop

00803254 <__udivdi3>:
  803254:	55                   	push   %ebp
  803255:	57                   	push   %edi
  803256:	56                   	push   %esi
  803257:	53                   	push   %ebx
  803258:	83 ec 1c             	sub    $0x1c,%esp
  80325b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80325f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803263:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803267:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80326b:	89 ca                	mov    %ecx,%edx
  80326d:	89 f8                	mov    %edi,%eax
  80326f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803273:	85 f6                	test   %esi,%esi
  803275:	75 2d                	jne    8032a4 <__udivdi3+0x50>
  803277:	39 cf                	cmp    %ecx,%edi
  803279:	77 65                	ja     8032e0 <__udivdi3+0x8c>
  80327b:	89 fd                	mov    %edi,%ebp
  80327d:	85 ff                	test   %edi,%edi
  80327f:	75 0b                	jne    80328c <__udivdi3+0x38>
  803281:	b8 01 00 00 00       	mov    $0x1,%eax
  803286:	31 d2                	xor    %edx,%edx
  803288:	f7 f7                	div    %edi
  80328a:	89 c5                	mov    %eax,%ebp
  80328c:	31 d2                	xor    %edx,%edx
  80328e:	89 c8                	mov    %ecx,%eax
  803290:	f7 f5                	div    %ebp
  803292:	89 c1                	mov    %eax,%ecx
  803294:	89 d8                	mov    %ebx,%eax
  803296:	f7 f5                	div    %ebp
  803298:	89 cf                	mov    %ecx,%edi
  80329a:	89 fa                	mov    %edi,%edx
  80329c:	83 c4 1c             	add    $0x1c,%esp
  80329f:	5b                   	pop    %ebx
  8032a0:	5e                   	pop    %esi
  8032a1:	5f                   	pop    %edi
  8032a2:	5d                   	pop    %ebp
  8032a3:	c3                   	ret    
  8032a4:	39 ce                	cmp    %ecx,%esi
  8032a6:	77 28                	ja     8032d0 <__udivdi3+0x7c>
  8032a8:	0f bd fe             	bsr    %esi,%edi
  8032ab:	83 f7 1f             	xor    $0x1f,%edi
  8032ae:	75 40                	jne    8032f0 <__udivdi3+0x9c>
  8032b0:	39 ce                	cmp    %ecx,%esi
  8032b2:	72 0a                	jb     8032be <__udivdi3+0x6a>
  8032b4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032b8:	0f 87 9e 00 00 00    	ja     80335c <__udivdi3+0x108>
  8032be:	b8 01 00 00 00       	mov    $0x1,%eax
  8032c3:	89 fa                	mov    %edi,%edx
  8032c5:	83 c4 1c             	add    $0x1c,%esp
  8032c8:	5b                   	pop    %ebx
  8032c9:	5e                   	pop    %esi
  8032ca:	5f                   	pop    %edi
  8032cb:	5d                   	pop    %ebp
  8032cc:	c3                   	ret    
  8032cd:	8d 76 00             	lea    0x0(%esi),%esi
  8032d0:	31 ff                	xor    %edi,%edi
  8032d2:	31 c0                	xor    %eax,%eax
  8032d4:	89 fa                	mov    %edi,%edx
  8032d6:	83 c4 1c             	add    $0x1c,%esp
  8032d9:	5b                   	pop    %ebx
  8032da:	5e                   	pop    %esi
  8032db:	5f                   	pop    %edi
  8032dc:	5d                   	pop    %ebp
  8032dd:	c3                   	ret    
  8032de:	66 90                	xchg   %ax,%ax
  8032e0:	89 d8                	mov    %ebx,%eax
  8032e2:	f7 f7                	div    %edi
  8032e4:	31 ff                	xor    %edi,%edi
  8032e6:	89 fa                	mov    %edi,%edx
  8032e8:	83 c4 1c             	add    $0x1c,%esp
  8032eb:	5b                   	pop    %ebx
  8032ec:	5e                   	pop    %esi
  8032ed:	5f                   	pop    %edi
  8032ee:	5d                   	pop    %ebp
  8032ef:	c3                   	ret    
  8032f0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032f5:	89 eb                	mov    %ebp,%ebx
  8032f7:	29 fb                	sub    %edi,%ebx
  8032f9:	89 f9                	mov    %edi,%ecx
  8032fb:	d3 e6                	shl    %cl,%esi
  8032fd:	89 c5                	mov    %eax,%ebp
  8032ff:	88 d9                	mov    %bl,%cl
  803301:	d3 ed                	shr    %cl,%ebp
  803303:	89 e9                	mov    %ebp,%ecx
  803305:	09 f1                	or     %esi,%ecx
  803307:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80330b:	89 f9                	mov    %edi,%ecx
  80330d:	d3 e0                	shl    %cl,%eax
  80330f:	89 c5                	mov    %eax,%ebp
  803311:	89 d6                	mov    %edx,%esi
  803313:	88 d9                	mov    %bl,%cl
  803315:	d3 ee                	shr    %cl,%esi
  803317:	89 f9                	mov    %edi,%ecx
  803319:	d3 e2                	shl    %cl,%edx
  80331b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80331f:	88 d9                	mov    %bl,%cl
  803321:	d3 e8                	shr    %cl,%eax
  803323:	09 c2                	or     %eax,%edx
  803325:	89 d0                	mov    %edx,%eax
  803327:	89 f2                	mov    %esi,%edx
  803329:	f7 74 24 0c          	divl   0xc(%esp)
  80332d:	89 d6                	mov    %edx,%esi
  80332f:	89 c3                	mov    %eax,%ebx
  803331:	f7 e5                	mul    %ebp
  803333:	39 d6                	cmp    %edx,%esi
  803335:	72 19                	jb     803350 <__udivdi3+0xfc>
  803337:	74 0b                	je     803344 <__udivdi3+0xf0>
  803339:	89 d8                	mov    %ebx,%eax
  80333b:	31 ff                	xor    %edi,%edi
  80333d:	e9 58 ff ff ff       	jmp    80329a <__udivdi3+0x46>
  803342:	66 90                	xchg   %ax,%ax
  803344:	8b 54 24 08          	mov    0x8(%esp),%edx
  803348:	89 f9                	mov    %edi,%ecx
  80334a:	d3 e2                	shl    %cl,%edx
  80334c:	39 c2                	cmp    %eax,%edx
  80334e:	73 e9                	jae    803339 <__udivdi3+0xe5>
  803350:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803353:	31 ff                	xor    %edi,%edi
  803355:	e9 40 ff ff ff       	jmp    80329a <__udivdi3+0x46>
  80335a:	66 90                	xchg   %ax,%ax
  80335c:	31 c0                	xor    %eax,%eax
  80335e:	e9 37 ff ff ff       	jmp    80329a <__udivdi3+0x46>
  803363:	90                   	nop

00803364 <__umoddi3>:
  803364:	55                   	push   %ebp
  803365:	57                   	push   %edi
  803366:	56                   	push   %esi
  803367:	53                   	push   %ebx
  803368:	83 ec 1c             	sub    $0x1c,%esp
  80336b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80336f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803373:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803377:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80337b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80337f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803383:	89 f3                	mov    %esi,%ebx
  803385:	89 fa                	mov    %edi,%edx
  803387:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80338b:	89 34 24             	mov    %esi,(%esp)
  80338e:	85 c0                	test   %eax,%eax
  803390:	75 1a                	jne    8033ac <__umoddi3+0x48>
  803392:	39 f7                	cmp    %esi,%edi
  803394:	0f 86 a2 00 00 00    	jbe    80343c <__umoddi3+0xd8>
  80339a:	89 c8                	mov    %ecx,%eax
  80339c:	89 f2                	mov    %esi,%edx
  80339e:	f7 f7                	div    %edi
  8033a0:	89 d0                	mov    %edx,%eax
  8033a2:	31 d2                	xor    %edx,%edx
  8033a4:	83 c4 1c             	add    $0x1c,%esp
  8033a7:	5b                   	pop    %ebx
  8033a8:	5e                   	pop    %esi
  8033a9:	5f                   	pop    %edi
  8033aa:	5d                   	pop    %ebp
  8033ab:	c3                   	ret    
  8033ac:	39 f0                	cmp    %esi,%eax
  8033ae:	0f 87 ac 00 00 00    	ja     803460 <__umoddi3+0xfc>
  8033b4:	0f bd e8             	bsr    %eax,%ebp
  8033b7:	83 f5 1f             	xor    $0x1f,%ebp
  8033ba:	0f 84 ac 00 00 00    	je     80346c <__umoddi3+0x108>
  8033c0:	bf 20 00 00 00       	mov    $0x20,%edi
  8033c5:	29 ef                	sub    %ebp,%edi
  8033c7:	89 fe                	mov    %edi,%esi
  8033c9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033cd:	89 e9                	mov    %ebp,%ecx
  8033cf:	d3 e0                	shl    %cl,%eax
  8033d1:	89 d7                	mov    %edx,%edi
  8033d3:	89 f1                	mov    %esi,%ecx
  8033d5:	d3 ef                	shr    %cl,%edi
  8033d7:	09 c7                	or     %eax,%edi
  8033d9:	89 e9                	mov    %ebp,%ecx
  8033db:	d3 e2                	shl    %cl,%edx
  8033dd:	89 14 24             	mov    %edx,(%esp)
  8033e0:	89 d8                	mov    %ebx,%eax
  8033e2:	d3 e0                	shl    %cl,%eax
  8033e4:	89 c2                	mov    %eax,%edx
  8033e6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033ea:	d3 e0                	shl    %cl,%eax
  8033ec:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033f0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033f4:	89 f1                	mov    %esi,%ecx
  8033f6:	d3 e8                	shr    %cl,%eax
  8033f8:	09 d0                	or     %edx,%eax
  8033fa:	d3 eb                	shr    %cl,%ebx
  8033fc:	89 da                	mov    %ebx,%edx
  8033fe:	f7 f7                	div    %edi
  803400:	89 d3                	mov    %edx,%ebx
  803402:	f7 24 24             	mull   (%esp)
  803405:	89 c6                	mov    %eax,%esi
  803407:	89 d1                	mov    %edx,%ecx
  803409:	39 d3                	cmp    %edx,%ebx
  80340b:	0f 82 87 00 00 00    	jb     803498 <__umoddi3+0x134>
  803411:	0f 84 91 00 00 00    	je     8034a8 <__umoddi3+0x144>
  803417:	8b 54 24 04          	mov    0x4(%esp),%edx
  80341b:	29 f2                	sub    %esi,%edx
  80341d:	19 cb                	sbb    %ecx,%ebx
  80341f:	89 d8                	mov    %ebx,%eax
  803421:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803425:	d3 e0                	shl    %cl,%eax
  803427:	89 e9                	mov    %ebp,%ecx
  803429:	d3 ea                	shr    %cl,%edx
  80342b:	09 d0                	or     %edx,%eax
  80342d:	89 e9                	mov    %ebp,%ecx
  80342f:	d3 eb                	shr    %cl,%ebx
  803431:	89 da                	mov    %ebx,%edx
  803433:	83 c4 1c             	add    $0x1c,%esp
  803436:	5b                   	pop    %ebx
  803437:	5e                   	pop    %esi
  803438:	5f                   	pop    %edi
  803439:	5d                   	pop    %ebp
  80343a:	c3                   	ret    
  80343b:	90                   	nop
  80343c:	89 fd                	mov    %edi,%ebp
  80343e:	85 ff                	test   %edi,%edi
  803440:	75 0b                	jne    80344d <__umoddi3+0xe9>
  803442:	b8 01 00 00 00       	mov    $0x1,%eax
  803447:	31 d2                	xor    %edx,%edx
  803449:	f7 f7                	div    %edi
  80344b:	89 c5                	mov    %eax,%ebp
  80344d:	89 f0                	mov    %esi,%eax
  80344f:	31 d2                	xor    %edx,%edx
  803451:	f7 f5                	div    %ebp
  803453:	89 c8                	mov    %ecx,%eax
  803455:	f7 f5                	div    %ebp
  803457:	89 d0                	mov    %edx,%eax
  803459:	e9 44 ff ff ff       	jmp    8033a2 <__umoddi3+0x3e>
  80345e:	66 90                	xchg   %ax,%ax
  803460:	89 c8                	mov    %ecx,%eax
  803462:	89 f2                	mov    %esi,%edx
  803464:	83 c4 1c             	add    $0x1c,%esp
  803467:	5b                   	pop    %ebx
  803468:	5e                   	pop    %esi
  803469:	5f                   	pop    %edi
  80346a:	5d                   	pop    %ebp
  80346b:	c3                   	ret    
  80346c:	3b 04 24             	cmp    (%esp),%eax
  80346f:	72 06                	jb     803477 <__umoddi3+0x113>
  803471:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803475:	77 0f                	ja     803486 <__umoddi3+0x122>
  803477:	89 f2                	mov    %esi,%edx
  803479:	29 f9                	sub    %edi,%ecx
  80347b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80347f:	89 14 24             	mov    %edx,(%esp)
  803482:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803486:	8b 44 24 04          	mov    0x4(%esp),%eax
  80348a:	8b 14 24             	mov    (%esp),%edx
  80348d:	83 c4 1c             	add    $0x1c,%esp
  803490:	5b                   	pop    %ebx
  803491:	5e                   	pop    %esi
  803492:	5f                   	pop    %edi
  803493:	5d                   	pop    %ebp
  803494:	c3                   	ret    
  803495:	8d 76 00             	lea    0x0(%esi),%esi
  803498:	2b 04 24             	sub    (%esp),%eax
  80349b:	19 fa                	sbb    %edi,%edx
  80349d:	89 d1                	mov    %edx,%ecx
  80349f:	89 c6                	mov    %eax,%esi
  8034a1:	e9 71 ff ff ff       	jmp    803417 <__umoddi3+0xb3>
  8034a6:	66 90                	xchg   %ax,%ax
  8034a8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034ac:	72 ea                	jb     803498 <__umoddi3+0x134>
  8034ae:	89 d9                	mov    %ebx,%ecx
  8034b0:	e9 62 ff ff ff       	jmp    803417 <__umoddi3+0xb3>
