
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
  800041:	e8 28 26 00 00       	call   80266e <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 39 80 00       	push   $0x803940
  80004e:	e8 35 0c 00 00       	call   800c88 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 39 80 00       	push   $0x803942
  80005e:	e8 25 0c 00 00       	call   800c88 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 58 39 80 00       	push   $0x803958
  80006e:	e8 15 0c 00 00       	call   800c88 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 39 80 00       	push   $0x803942
  80007e:	e8 05 0c 00 00       	call   800c88 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 39 80 00       	push   $0x803940
  80008e:	e8 f5 0b 00 00       	call   800c88 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 70 39 80 00       	push   $0x803970
  8000a5:	e8 b7 12 00 00       	call   801361 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 b8 18 00 00       	call   801978 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c9:	c1 e0 02             	shl    $0x2,%eax
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	50                   	push   %eax
  8000d0:	e8 be 1e 00 00       	call   801f93 <malloc>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 90 39 80 00       	push   $0x803990
  8000e3:	e8 a0 0b 00 00       	call   800c88 <cprintf>
  8000e8:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000eb:	83 ec 0c             	sub    $0xc,%esp
  8000ee:	68 b2 39 80 00       	push   $0x8039b2
  8000f3:	e8 90 0b 00 00       	call   800c88 <cprintf>
  8000f8:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000fb:	83 ec 0c             	sub    $0xc,%esp
  8000fe:	68 c0 39 80 00       	push   $0x8039c0
  800103:	e8 80 0b 00 00       	call   800c88 <cprintf>
  800108:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  80010b:	83 ec 0c             	sub    $0xc,%esp
  80010e:	68 cf 39 80 00       	push   $0x8039cf
  800113:	e8 70 0b 00 00       	call   800c88 <cprintf>
  800118:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 df 39 80 00       	push   $0x8039df
  800123:	e8 60 0b 00 00       	call   800c88 <cprintf>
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
  800162:	e8 21 25 00 00       	call   802688 <sys_unlock_cons>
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
  8001d7:	e8 92 24 00 00       	call   80266e <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	68 e8 39 80 00       	push   $0x8039e8
  8001e4:	e8 9f 0a 00 00       	call   800c88 <cprintf>
  8001e9:	83 c4 10             	add    $0x10,%esp
			//PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ec:	e8 97 24 00 00       	call   802688 <sys_unlock_cons>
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
  80020e:	68 1c 3a 80 00       	push   $0x803a1c
  800213:	6a 51                	push   $0x51
  800215:	68 3e 3a 80 00       	push   $0x803a3e
  80021a:	e8 9b 07 00 00       	call   8009ba <_panic>
		else
		{
//			sys_lock_cons();
			sys_lock_cons();
  80021f:	e8 4a 24 00 00       	call   80266e <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 58 3a 80 00       	push   $0x803a58
  80022c:	e8 57 0a 00 00       	call   800c88 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 8c 3a 80 00       	push   $0x803a8c
  80023c:	e8 47 0a 00 00       	call   800c88 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 c0 3a 80 00       	push   $0x803ac0
  80024c:	e8 37 0a 00 00       	call   800c88 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800254:	e8 2f 24 00 00       	call   802688 <sys_unlock_cons>
		}

		//free(Elements) ;

//		sys_lock_cons();
		sys_lock_cons();
  800259:	e8 10 24 00 00       	call   80266e <sys_lock_cons>
		{
			Chose = 0 ;
  80025e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800262:	eb 42                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800264:	83 ec 0c             	sub    $0xc,%esp
  800267:	68 f2 3a 80 00       	push   $0x803af2
  80026c:	e8 17 0a 00 00       	call   800c88 <cprintf>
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
  8002b2:	e8 d1 23 00 00       	call   802688 <sys_unlock_cons>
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
  800446:	68 40 39 80 00       	push   $0x803940
  80044b:	e8 38 08 00 00       	call   800c88 <cprintf>
  800450:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800453:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 d0                	add    %edx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	83 ec 08             	sub    $0x8,%esp
  800467:	50                   	push   %eax
  800468:	68 10 3b 80 00       	push   $0x803b10
  80046d:	e8 16 08 00 00       	call   800c88 <cprintf>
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
  800496:	68 15 3b 80 00       	push   $0x803b15
  80049b:	e8 e8 07 00 00       	call   800c88 <cprintf>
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
  80053c:	e8 52 1a 00 00       	call   801f93 <malloc>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800547:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054a:	c1 e0 02             	shl    $0x2,%eax
  80054d:	83 ec 0c             	sub    $0xc,%esp
  800550:	50                   	push   %eax
  800551:	e8 3d 1a 00 00       	call   801f93 <malloc>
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
  80070f:	e8 a2 20 00 00       	call   8027b6 <sys_cputc>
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
  800720:	e8 30 1f 00 00       	call   802655 <sys_cgetc>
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
  800749:	e8 98 21 00 00       	call   8028e6 <sys_getenvindex>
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
  800768:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076d:	a1 24 50 80 00       	mov    0x805024,%eax
  800772:	8a 40 18             	mov    0x18(%eax),%al
  800775:	84 c0                	test   %al,%al
  800777:	74 0d                	je     800786 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800779:	a1 24 50 80 00       	mov    0x805024,%eax
  80077e:	83 c0 18             	add    $0x18,%eax
  800781:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800786:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80078a:	7e 0a                	jle    800796 <libmain+0x59>
		binaryname = argv[0];
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800796:	83 ec 08             	sub    $0x8,%esp
  800799:	ff 75 0c             	pushl  0xc(%ebp)
  80079c:	ff 75 08             	pushl  0x8(%ebp)
  80079f:	e8 94 f8 ff ff       	call   800038 <_main>
  8007a4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a7:	a1 00 50 80 00       	mov    0x805000,%eax
  8007ac:	85 c0                	test   %eax,%eax
  8007ae:	0f 84 d4 01 00 00    	je     800988 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ba:	bb 97 3c 80 00       	mov    $0x803c97,%ebx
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
  8007f2:	e8 ef 22 00 00       	call   802ae6 <sys_utilities>
  8007f7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007fa:	e8 6f 1e 00 00       	call   80266e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 34 3b 80 00       	push   $0x803b34
  800807:	e8 7c 04 00 00       	call   800c88 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800812:	85 c0                	test   %eax,%eax
  800814:	74 58                	je     80086e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800816:	e8 e9 22 00 00       	call   802b04 <sys_get_optimal_num_faults>
  80081b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	bb fb 3c 80 00       	mov    $0x803cfb,%ebx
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
  800851:	e8 90 22 00 00       	call   802ae6 <sys_utilities>
  800856:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 dc             	pushl  -0x24(%ebp)
  80085f:	68 5c 3b 80 00       	push   $0x803b5c
  800864:	e8 1f 04 00 00       	call   800c88 <cprintf>
  800869:	83 c4 10             	add    $0x10,%esp
  80086c:	eb 59                	jmp    8008c7 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086e:	a1 24 50 80 00       	mov    0x805024,%eax
  800873:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800879:	a1 24 50 80 00       	mov    0x805024,%eax
  80087e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800884:	83 ec 04             	sub    $0x4,%esp
  800887:	52                   	push   %edx
  800888:	50                   	push   %eax
  800889:	68 80 3b 80 00       	push   $0x803b80
  80088e:	e8 f5 03 00 00       	call   800c88 <cprintf>
  800893:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800896:	a1 24 50 80 00       	mov    0x805024,%eax
  80089b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008a1:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a6:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008ac:	a1 24 50 80 00       	mov    0x805024,%eax
  8008b1:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b7:	51                   	push   %ecx
  8008b8:	52                   	push   %edx
  8008b9:	50                   	push   %eax
  8008ba:	68 ac 3b 80 00       	push   $0x803bac
  8008bf:	e8 c4 03 00 00       	call   800c88 <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c7:	a1 24 50 80 00       	mov    0x805024,%eax
  8008cc:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	50                   	push   %eax
  8008d6:	68 09 3c 80 00       	push   $0x803c09
  8008db:	e8 a8 03 00 00       	call   800c88 <cprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e3:	83 ec 0c             	sub    $0xc,%esp
  8008e6:	68 22 3c 80 00       	push   $0x803c22
  8008eb:	e8 98 03 00 00       	call   800c88 <cprintf>
  8008f0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008fa:	eb 29                	jmp    800925 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fc:	a1 24 50 80 00       	mov    0x805024,%eax
  800901:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800904:	81 c2 74 04 00 00    	add    $0x474,%edx
  80090a:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80090e:	83 ec 04             	sub    $0x4,%esp
  800911:	50                   	push   %eax
  800912:	ff 75 e4             	pushl  -0x1c(%ebp)
  800915:	68 3e 3c 80 00       	push   $0x803c3e
  80091a:	e8 69 03 00 00       	call   800c88 <cprintf>
  80091f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800922:	ff 45 e4             	incl   -0x1c(%ebp)
  800925:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800929:	7e d1                	jle    8008fc <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80092b:	83 ec 0c             	sub    $0xc,%esp
  80092e:	68 4d 3c 80 00       	push   $0x803c4d
  800933:	e8 50 03 00 00       	call   800c88 <cprintf>
  800938:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80093b:	a1 24 50 80 00       	mov    0x805024,%eax
  800940:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800946:	83 ec 08             	sub    $0x8,%esp
  800949:	50                   	push   %eax
  80094a:	68 54 3c 80 00       	push   $0x803c54
  80094f:	e8 34 03 00 00       	call   800c88 <cprintf>
  800954:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800957:	a1 24 50 80 00       	mov    0x805024,%eax
  80095c:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800962:	83 ec 08             	sub    $0x8,%esp
  800965:	50                   	push   %eax
  800966:	68 74 3c 80 00       	push   $0x803c74
  80096b:	e8 18 03 00 00       	call   800c88 <cprintf>
  800970:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800973:	83 ec 0c             	sub    $0xc,%esp
  800976:	68 34 3b 80 00       	push   $0x803b34
  80097b:	e8 08 03 00 00       	call   800c88 <cprintf>
  800980:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800983:	e8 00 1d 00 00       	call   802688 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800988:	e8 1f 00 00 00       	call   8009ac <exit>
}
  80098d:	90                   	nop
  80098e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800991:	5b                   	pop    %ebx
  800992:	5e                   	pop    %esi
  800993:	5f                   	pop    %edi
  800994:	5d                   	pop    %ebp
  800995:	c3                   	ret    

00800996 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800996:	55                   	push   %ebp
  800997:	89 e5                	mov    %esp,%ebp
  800999:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099c:	83 ec 0c             	sub    $0xc,%esp
  80099f:	6a 00                	push   $0x0
  8009a1:	e8 0c 1f 00 00       	call   8028b2 <sys_destroy_env>
  8009a6:	83 c4 10             	add    $0x10,%esp
}
  8009a9:	90                   	nop
  8009aa:	c9                   	leave  
  8009ab:	c3                   	ret    

008009ac <exit>:

void
exit(void)
{
  8009ac:	55                   	push   %ebp
  8009ad:	89 e5                	mov    %esp,%ebp
  8009af:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b2:	e8 61 1f 00 00       	call   802918 <sys_exit_env>
}
  8009b7:	90                   	nop
  8009b8:	c9                   	leave  
  8009b9:	c3                   	ret    

008009ba <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009ba:	55                   	push   %ebp
  8009bb:	89 e5                	mov    %esp,%ebp
  8009bd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009c0:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c3:	83 c0 04             	add    $0x4,%eax
  8009c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c9:	a1 28 51 80 00       	mov    0x805128,%eax
  8009ce:	85 c0                	test   %eax,%eax
  8009d0:	74 16                	je     8009e8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d2:	a1 28 51 80 00       	mov    0x805128,%eax
  8009d7:	83 ec 08             	sub    $0x8,%esp
  8009da:	50                   	push   %eax
  8009db:	68 60 3d 80 00       	push   $0x803d60
  8009e0:	e8 a3 02 00 00       	call   800c88 <cprintf>
  8009e5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e8:	a1 04 50 80 00       	mov    0x805004,%eax
  8009ed:	83 ec 0c             	sub    $0xc,%esp
  8009f0:	ff 75 0c             	pushl  0xc(%ebp)
  8009f3:	ff 75 08             	pushl  0x8(%ebp)
  8009f6:	50                   	push   %eax
  8009f7:	68 68 3d 80 00       	push   $0x803d68
  8009fc:	6a 74                	push   $0x74
  8009fe:	e8 b2 02 00 00       	call   800cb5 <cprintf_colored>
  800a03:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a06:	8b 45 10             	mov    0x10(%ebp),%eax
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0f:	50                   	push   %eax
  800a10:	e8 04 02 00 00       	call   800c19 <vcprintf>
  800a15:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a18:	83 ec 08             	sub    $0x8,%esp
  800a1b:	6a 00                	push   $0x0
  800a1d:	68 90 3d 80 00       	push   $0x803d90
  800a22:	e8 f2 01 00 00       	call   800c19 <vcprintf>
  800a27:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a2a:	e8 7d ff ff ff       	call   8009ac <exit>

	// should not return here
	while (1) ;
  800a2f:	eb fe                	jmp    800a2f <_panic+0x75>

00800a31 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a31:	55                   	push   %ebp
  800a32:	89 e5                	mov    %esp,%ebp
  800a34:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a37:	a1 24 50 80 00       	mov    0x805024,%eax
  800a3c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a45:	39 c2                	cmp    %eax,%edx
  800a47:	74 14                	je     800a5d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a49:	83 ec 04             	sub    $0x4,%esp
  800a4c:	68 94 3d 80 00       	push   $0x803d94
  800a51:	6a 26                	push   $0x26
  800a53:	68 e0 3d 80 00       	push   $0x803de0
  800a58:	e8 5d ff ff ff       	call   8009ba <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a64:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a6b:	e9 c5 00 00 00       	jmp    800b35 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a73:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7d:	01 d0                	add    %edx,%eax
  800a7f:	8b 00                	mov    (%eax),%eax
  800a81:	85 c0                	test   %eax,%eax
  800a83:	75 08                	jne    800a8d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a85:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a88:	e9 a5 00 00 00       	jmp    800b32 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a94:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a9b:	eb 69                	jmp    800b06 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9d:	a1 24 50 80 00       	mov    0x805024,%eax
  800aa2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aa8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aab:	89 d0                	mov    %edx,%eax
  800aad:	01 c0                	add    %eax,%eax
  800aaf:	01 d0                	add    %edx,%eax
  800ab1:	c1 e0 03             	shl    $0x3,%eax
  800ab4:	01 c8                	add    %ecx,%eax
  800ab6:	8a 40 04             	mov    0x4(%eax),%al
  800ab9:	84 c0                	test   %al,%al
  800abb:	75 46                	jne    800b03 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abd:	a1 24 50 80 00       	mov    0x805024,%eax
  800ac2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ac8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800acb:	89 d0                	mov    %edx,%eax
  800acd:	01 c0                	add    %eax,%eax
  800acf:	01 d0                	add    %edx,%eax
  800ad1:	c1 e0 03             	shl    $0x3,%eax
  800ad4:	01 c8                	add    %ecx,%eax
  800ad6:	8b 00                	mov    (%eax),%eax
  800ad8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800adb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ade:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aef:	8b 45 08             	mov    0x8(%ebp),%eax
  800af2:	01 c8                	add    %ecx,%eax
  800af4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af6:	39 c2                	cmp    %eax,%edx
  800af8:	75 09                	jne    800b03 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800afa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b01:	eb 15                	jmp    800b18 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b03:	ff 45 e8             	incl   -0x18(%ebp)
  800b06:	a1 24 50 80 00       	mov    0x805024,%eax
  800b0b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b11:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b14:	39 c2                	cmp    %eax,%edx
  800b16:	77 85                	ja     800a9d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b18:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1c:	75 14                	jne    800b32 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1e:	83 ec 04             	sub    $0x4,%esp
  800b21:	68 ec 3d 80 00       	push   $0x803dec
  800b26:	6a 3a                	push   $0x3a
  800b28:	68 e0 3d 80 00       	push   $0x803de0
  800b2d:	e8 88 fe ff ff       	call   8009ba <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b32:	ff 45 f0             	incl   -0x10(%ebp)
  800b35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b38:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b3b:	0f 8c 2f ff ff ff    	jl     800a70 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b41:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b48:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4f:	eb 26                	jmp    800b77 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b51:	a1 24 50 80 00       	mov    0x805024,%eax
  800b56:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b5c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5f:	89 d0                	mov    %edx,%eax
  800b61:	01 c0                	add    %eax,%eax
  800b63:	01 d0                	add    %edx,%eax
  800b65:	c1 e0 03             	shl    $0x3,%eax
  800b68:	01 c8                	add    %ecx,%eax
  800b6a:	8a 40 04             	mov    0x4(%eax),%al
  800b6d:	3c 01                	cmp    $0x1,%al
  800b6f:	75 03                	jne    800b74 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b71:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b74:	ff 45 e0             	incl   -0x20(%ebp)
  800b77:	a1 24 50 80 00       	mov    0x805024,%eax
  800b7c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b82:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b85:	39 c2                	cmp    %eax,%edx
  800b87:	77 c8                	ja     800b51 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8f:	74 14                	je     800ba5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b91:	83 ec 04             	sub    $0x4,%esp
  800b94:	68 40 3e 80 00       	push   $0x803e40
  800b99:	6a 44                	push   $0x44
  800b9b:	68 e0 3d 80 00       	push   $0x803de0
  800ba0:	e8 15 fe ff ff       	call   8009ba <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba5:	90                   	nop
  800ba6:	c9                   	leave  
  800ba7:	c3                   	ret    

00800ba8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba8:	55                   	push   %ebp
  800ba9:	89 e5                	mov    %esp,%ebp
  800bab:	53                   	push   %ebx
  800bac:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800baf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb2:	8b 00                	mov    (%eax),%eax
  800bb4:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bba:	89 0a                	mov    %ecx,(%edx)
  800bbc:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbf:	88 d1                	mov    %dl,%cl
  800bc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcb:	8b 00                	mov    (%eax),%eax
  800bcd:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd2:	75 30                	jne    800c04 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd4:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800bda:	a0 40 50 80 00       	mov    0x805040,%al
  800bdf:	0f b6 c0             	movzbl %al,%eax
  800be2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be5:	8b 09                	mov    (%ecx),%ecx
  800be7:	89 cb                	mov    %ecx,%ebx
  800be9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bec:	83 c1 08             	add    $0x8,%ecx
  800bef:	52                   	push   %edx
  800bf0:	50                   	push   %eax
  800bf1:	53                   	push   %ebx
  800bf2:	51                   	push   %ecx
  800bf3:	e8 32 1a 00 00       	call   80262a <sys_cputs>
  800bf8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c07:	8b 40 04             	mov    0x4(%eax),%eax
  800c0a:	8d 50 01             	lea    0x1(%eax),%edx
  800c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c10:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c13:	90                   	nop
  800c14:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c17:	c9                   	leave  
  800c18:	c3                   	ret    

00800c19 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c19:	55                   	push   %ebp
  800c1a:	89 e5                	mov    %esp,%ebp
  800c1c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c22:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c29:	00 00 00 
	b.cnt = 0;
  800c2c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c33:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c36:	ff 75 0c             	pushl  0xc(%ebp)
  800c39:	ff 75 08             	pushl  0x8(%ebp)
  800c3c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c42:	50                   	push   %eax
  800c43:	68 a8 0b 80 00       	push   $0x800ba8
  800c48:	e8 5a 02 00 00       	call   800ea7 <vprintfmt>
  800c4d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c50:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c56:	a0 40 50 80 00       	mov    0x805040,%al
  800c5b:	0f b6 c0             	movzbl %al,%eax
  800c5e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c64:	52                   	push   %edx
  800c65:	50                   	push   %eax
  800c66:	51                   	push   %ecx
  800c67:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6d:	83 c0 08             	add    $0x8,%eax
  800c70:	50                   	push   %eax
  800c71:	e8 b4 19 00 00       	call   80262a <sys_cputs>
  800c76:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c79:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800c80:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c86:	c9                   	leave  
  800c87:	c3                   	ret    

00800c88 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c88:	55                   	push   %ebp
  800c89:	89 e5                	mov    %esp,%ebp
  800c8b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8e:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800c95:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c98:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca4:	50                   	push   %eax
  800ca5:	e8 6f ff ff ff       	call   800c19 <vcprintf>
  800caa:	83 c4 10             	add    $0x10,%esp
  800cad:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb3:	c9                   	leave  
  800cb4:	c3                   	ret    

00800cb5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
  800cb8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbb:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	c1 e0 08             	shl    $0x8,%eax
  800cc8:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800ccd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cd0:	83 c0 04             	add    $0x4,%eax
  800cd3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	83 ec 08             	sub    $0x8,%esp
  800cdc:	ff 75 f4             	pushl  -0xc(%ebp)
  800cdf:	50                   	push   %eax
  800ce0:	e8 34 ff ff ff       	call   800c19 <vcprintf>
  800ce5:	83 c4 10             	add    $0x10,%esp
  800ce8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ceb:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800cf2:	07 00 00 

	return cnt;
  800cf5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf8:	c9                   	leave  
  800cf9:	c3                   	ret    

00800cfa <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cfa:	55                   	push   %ebp
  800cfb:	89 e5                	mov    %esp,%ebp
  800cfd:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d00:	e8 69 19 00 00       	call   80266e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d05:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d08:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0e:	83 ec 08             	sub    $0x8,%esp
  800d11:	ff 75 f4             	pushl  -0xc(%ebp)
  800d14:	50                   	push   %eax
  800d15:	e8 ff fe ff ff       	call   800c19 <vcprintf>
  800d1a:	83 c4 10             	add    $0x10,%esp
  800d1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d20:	e8 63 19 00 00       	call   802688 <sys_unlock_cons>
	return cnt;
  800d25:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d28:	c9                   	leave  
  800d29:	c3                   	ret    

00800d2a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d2a:	55                   	push   %ebp
  800d2b:	89 e5                	mov    %esp,%ebp
  800d2d:	53                   	push   %ebx
  800d2e:	83 ec 14             	sub    $0x14,%esp
  800d31:	8b 45 10             	mov    0x10(%ebp),%eax
  800d34:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d37:	8b 45 14             	mov    0x14(%ebp),%eax
  800d3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3d:	8b 45 18             	mov    0x18(%ebp),%eax
  800d40:	ba 00 00 00 00       	mov    $0x0,%edx
  800d45:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d48:	77 55                	ja     800d9f <printnum+0x75>
  800d4a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4d:	72 05                	jb     800d54 <printnum+0x2a>
  800d4f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d52:	77 4b                	ja     800d9f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d54:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d57:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d5a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d62:	52                   	push   %edx
  800d63:	50                   	push   %eax
  800d64:	ff 75 f4             	pushl  -0xc(%ebp)
  800d67:	ff 75 f0             	pushl  -0x10(%ebp)
  800d6a:	e8 5d 29 00 00       	call   8036cc <__udivdi3>
  800d6f:	83 c4 10             	add    $0x10,%esp
  800d72:	83 ec 04             	sub    $0x4,%esp
  800d75:	ff 75 20             	pushl  0x20(%ebp)
  800d78:	53                   	push   %ebx
  800d79:	ff 75 18             	pushl  0x18(%ebp)
  800d7c:	52                   	push   %edx
  800d7d:	50                   	push   %eax
  800d7e:	ff 75 0c             	pushl  0xc(%ebp)
  800d81:	ff 75 08             	pushl  0x8(%ebp)
  800d84:	e8 a1 ff ff ff       	call   800d2a <printnum>
  800d89:	83 c4 20             	add    $0x20,%esp
  800d8c:	eb 1a                	jmp    800da8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8e:	83 ec 08             	sub    $0x8,%esp
  800d91:	ff 75 0c             	pushl  0xc(%ebp)
  800d94:	ff 75 20             	pushl  0x20(%ebp)
  800d97:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9a:	ff d0                	call   *%eax
  800d9c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9f:	ff 4d 1c             	decl   0x1c(%ebp)
  800da2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da6:	7f e6                	jg     800d8e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dab:	bb 00 00 00 00       	mov    $0x0,%ebx
  800db0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db6:	53                   	push   %ebx
  800db7:	51                   	push   %ecx
  800db8:	52                   	push   %edx
  800db9:	50                   	push   %eax
  800dba:	e8 1d 2a 00 00       	call   8037dc <__umoddi3>
  800dbf:	83 c4 10             	add    $0x10,%esp
  800dc2:	05 b4 40 80 00       	add    $0x8040b4,%eax
  800dc7:	8a 00                	mov    (%eax),%al
  800dc9:	0f be c0             	movsbl %al,%eax
  800dcc:	83 ec 08             	sub    $0x8,%esp
  800dcf:	ff 75 0c             	pushl  0xc(%ebp)
  800dd2:	50                   	push   %eax
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	ff d0                	call   *%eax
  800dd8:	83 c4 10             	add    $0x10,%esp
}
  800ddb:	90                   	nop
  800ddc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ddf:	c9                   	leave  
  800de0:	c3                   	ret    

00800de1 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800de1:	55                   	push   %ebp
  800de2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de8:	7e 1c                	jle    800e06 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	8b 00                	mov    (%eax),%eax
  800def:	8d 50 08             	lea    0x8(%eax),%edx
  800df2:	8b 45 08             	mov    0x8(%ebp),%eax
  800df5:	89 10                	mov    %edx,(%eax)
  800df7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfa:	8b 00                	mov    (%eax),%eax
  800dfc:	83 e8 08             	sub    $0x8,%eax
  800dff:	8b 50 04             	mov    0x4(%eax),%edx
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	eb 40                	jmp    800e46 <getuint+0x65>
	else if (lflag)
  800e06:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0a:	74 1e                	je     800e2a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0f:	8b 00                	mov    (%eax),%eax
  800e11:	8d 50 04             	lea    0x4(%eax),%edx
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 10                	mov    %edx,(%eax)
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	8b 00                	mov    (%eax),%eax
  800e1e:	83 e8 04             	sub    $0x4,%eax
  800e21:	8b 00                	mov    (%eax),%eax
  800e23:	ba 00 00 00 00       	mov    $0x0,%edx
  800e28:	eb 1c                	jmp    800e46 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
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
}
  800e46:	5d                   	pop    %ebp
  800e47:	c3                   	ret    

00800e48 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e48:	55                   	push   %ebp
  800e49:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e4b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4f:	7e 1c                	jle    800e6d <getint+0x25>
		return va_arg(*ap, long long);
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8b 00                	mov    (%eax),%eax
  800e56:	8d 50 08             	lea    0x8(%eax),%edx
  800e59:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5c:	89 10                	mov    %edx,(%eax)
  800e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e61:	8b 00                	mov    (%eax),%eax
  800e63:	83 e8 08             	sub    $0x8,%eax
  800e66:	8b 50 04             	mov    0x4(%eax),%edx
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	eb 38                	jmp    800ea5 <getint+0x5d>
	else if (lflag)
  800e6d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e71:	74 1a                	je     800e8d <getint+0x45>
		return va_arg(*ap, long);
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8b 00                	mov    (%eax),%eax
  800e78:	8d 50 04             	lea    0x4(%eax),%edx
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	89 10                	mov    %edx,(%eax)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8b 00                	mov    (%eax),%eax
  800e85:	83 e8 04             	sub    $0x4,%eax
  800e88:	8b 00                	mov    (%eax),%eax
  800e8a:	99                   	cltd   
  800e8b:	eb 18                	jmp    800ea5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	8b 00                	mov    (%eax),%eax
  800e92:	8d 50 04             	lea    0x4(%eax),%edx
  800e95:	8b 45 08             	mov    0x8(%ebp),%eax
  800e98:	89 10                	mov    %edx,(%eax)
  800e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9d:	8b 00                	mov    (%eax),%eax
  800e9f:	83 e8 04             	sub    $0x4,%eax
  800ea2:	8b 00                	mov    (%eax),%eax
  800ea4:	99                   	cltd   
}
  800ea5:	5d                   	pop    %ebp
  800ea6:	c3                   	ret    

00800ea7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea7:	55                   	push   %ebp
  800ea8:	89 e5                	mov    %esp,%ebp
  800eaa:	56                   	push   %esi
  800eab:	53                   	push   %ebx
  800eac:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eaf:	eb 17                	jmp    800ec8 <vprintfmt+0x21>
			if (ch == '\0')
  800eb1:	85 db                	test   %ebx,%ebx
  800eb3:	0f 84 c1 03 00 00    	je     80127a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb9:	83 ec 08             	sub    $0x8,%esp
  800ebc:	ff 75 0c             	pushl  0xc(%ebp)
  800ebf:	53                   	push   %ebx
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	ff d0                	call   *%eax
  800ec5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecb:	8d 50 01             	lea    0x1(%eax),%edx
  800ece:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	0f b6 d8             	movzbl %al,%ebx
  800ed6:	83 fb 25             	cmp    $0x25,%ebx
  800ed9:	75 d6                	jne    800eb1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800edb:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800edf:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eed:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800efb:	8b 45 10             	mov    0x10(%ebp),%eax
  800efe:	8d 50 01             	lea    0x1(%eax),%edx
  800f01:	89 55 10             	mov    %edx,0x10(%ebp)
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	0f b6 d8             	movzbl %al,%ebx
  800f09:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0c:	83 f8 5b             	cmp    $0x5b,%eax
  800f0f:	0f 87 3d 03 00 00    	ja     801252 <vprintfmt+0x3ab>
  800f15:	8b 04 85 d8 40 80 00 	mov    0x8040d8(,%eax,4),%eax
  800f1c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f22:	eb d7                	jmp    800efb <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f24:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f28:	eb d1                	jmp    800efb <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f31:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f34:	89 d0                	mov    %edx,%eax
  800f36:	c1 e0 02             	shl    $0x2,%eax
  800f39:	01 d0                	add    %edx,%eax
  800f3b:	01 c0                	add    %eax,%eax
  800f3d:	01 d8                	add    %ebx,%eax
  800f3f:	83 e8 30             	sub    $0x30,%eax
  800f42:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f45:	8b 45 10             	mov    0x10(%ebp),%eax
  800f48:	8a 00                	mov    (%eax),%al
  800f4a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4d:	83 fb 2f             	cmp    $0x2f,%ebx
  800f50:	7e 3e                	jle    800f90 <vprintfmt+0xe9>
  800f52:	83 fb 39             	cmp    $0x39,%ebx
  800f55:	7f 39                	jg     800f90 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f57:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f5a:	eb d5                	jmp    800f31 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5c:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5f:	83 c0 04             	add    $0x4,%eax
  800f62:	89 45 14             	mov    %eax,0x14(%ebp)
  800f65:	8b 45 14             	mov    0x14(%ebp),%eax
  800f68:	83 e8 04             	sub    $0x4,%eax
  800f6b:	8b 00                	mov    (%eax),%eax
  800f6d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f70:	eb 1f                	jmp    800f91 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f76:	79 83                	jns    800efb <vprintfmt+0x54>
				width = 0;
  800f78:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7f:	e9 77 ff ff ff       	jmp    800efb <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f84:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f8b:	e9 6b ff ff ff       	jmp    800efb <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f90:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f91:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f95:	0f 89 60 ff ff ff    	jns    800efb <vprintfmt+0x54>
				width = precision, precision = -1;
  800f9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fa1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa8:	e9 4e ff ff ff       	jmp    800efb <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fad:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fb0:	e9 46 ff ff ff       	jmp    800efb <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb5:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb8:	83 c0 04             	add    $0x4,%eax
  800fbb:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbe:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc1:	83 e8 04             	sub    $0x4,%eax
  800fc4:	8b 00                	mov    (%eax),%eax
  800fc6:	83 ec 08             	sub    $0x8,%esp
  800fc9:	ff 75 0c             	pushl  0xc(%ebp)
  800fcc:	50                   	push   %eax
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd0:	ff d0                	call   *%eax
  800fd2:	83 c4 10             	add    $0x10,%esp
			break;
  800fd5:	e9 9b 02 00 00       	jmp    801275 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fda:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdd:	83 c0 04             	add    $0x4,%eax
  800fe0:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe3:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe6:	83 e8 04             	sub    $0x4,%eax
  800fe9:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800feb:	85 db                	test   %ebx,%ebx
  800fed:	79 02                	jns    800ff1 <vprintfmt+0x14a>
				err = -err;
  800fef:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ff1:	83 fb 64             	cmp    $0x64,%ebx
  800ff4:	7f 0b                	jg     801001 <vprintfmt+0x15a>
  800ff6:	8b 34 9d 20 3f 80 00 	mov    0x803f20(,%ebx,4),%esi
  800ffd:	85 f6                	test   %esi,%esi
  800fff:	75 19                	jne    80101a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801001:	53                   	push   %ebx
  801002:	68 c5 40 80 00       	push   $0x8040c5
  801007:	ff 75 0c             	pushl  0xc(%ebp)
  80100a:	ff 75 08             	pushl  0x8(%ebp)
  80100d:	e8 70 02 00 00       	call   801282 <printfmt>
  801012:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801015:	e9 5b 02 00 00       	jmp    801275 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80101a:	56                   	push   %esi
  80101b:	68 ce 40 80 00       	push   $0x8040ce
  801020:	ff 75 0c             	pushl  0xc(%ebp)
  801023:	ff 75 08             	pushl  0x8(%ebp)
  801026:	e8 57 02 00 00       	call   801282 <printfmt>
  80102b:	83 c4 10             	add    $0x10,%esp
			break;
  80102e:	e9 42 02 00 00       	jmp    801275 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801033:	8b 45 14             	mov    0x14(%ebp),%eax
  801036:	83 c0 04             	add    $0x4,%eax
  801039:	89 45 14             	mov    %eax,0x14(%ebp)
  80103c:	8b 45 14             	mov    0x14(%ebp),%eax
  80103f:	83 e8 04             	sub    $0x4,%eax
  801042:	8b 30                	mov    (%eax),%esi
  801044:	85 f6                	test   %esi,%esi
  801046:	75 05                	jne    80104d <vprintfmt+0x1a6>
				p = "(null)";
  801048:	be d1 40 80 00       	mov    $0x8040d1,%esi
			if (width > 0 && padc != '-')
  80104d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801051:	7e 6d                	jle    8010c0 <vprintfmt+0x219>
  801053:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801057:	74 67                	je     8010c0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801059:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105c:	83 ec 08             	sub    $0x8,%esp
  80105f:	50                   	push   %eax
  801060:	56                   	push   %esi
  801061:	e8 26 05 00 00       	call   80158c <strnlen>
  801066:	83 c4 10             	add    $0x10,%esp
  801069:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106c:	eb 16                	jmp    801084 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801072:	83 ec 08             	sub    $0x8,%esp
  801075:	ff 75 0c             	pushl  0xc(%ebp)
  801078:	50                   	push   %eax
  801079:	8b 45 08             	mov    0x8(%ebp),%eax
  80107c:	ff d0                	call   *%eax
  80107e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801081:	ff 4d e4             	decl   -0x1c(%ebp)
  801084:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801088:	7f e4                	jg     80106e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80108a:	eb 34                	jmp    8010c0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801090:	74 1c                	je     8010ae <vprintfmt+0x207>
  801092:	83 fb 1f             	cmp    $0x1f,%ebx
  801095:	7e 05                	jle    80109c <vprintfmt+0x1f5>
  801097:	83 fb 7e             	cmp    $0x7e,%ebx
  80109a:	7e 12                	jle    8010ae <vprintfmt+0x207>
					putch('?', putdat);
  80109c:	83 ec 08             	sub    $0x8,%esp
  80109f:	ff 75 0c             	pushl  0xc(%ebp)
  8010a2:	6a 3f                	push   $0x3f
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	ff d0                	call   *%eax
  8010a9:	83 c4 10             	add    $0x10,%esp
  8010ac:	eb 0f                	jmp    8010bd <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ae:	83 ec 08             	sub    $0x8,%esp
  8010b1:	ff 75 0c             	pushl  0xc(%ebp)
  8010b4:	53                   	push   %ebx
  8010b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b8:	ff d0                	call   *%eax
  8010ba:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010bd:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c0:	89 f0                	mov    %esi,%eax
  8010c2:	8d 70 01             	lea    0x1(%eax),%esi
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	0f be d8             	movsbl %al,%ebx
  8010ca:	85 db                	test   %ebx,%ebx
  8010cc:	74 24                	je     8010f2 <vprintfmt+0x24b>
  8010ce:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d2:	78 b8                	js     80108c <vprintfmt+0x1e5>
  8010d4:	ff 4d e0             	decl   -0x20(%ebp)
  8010d7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010db:	79 af                	jns    80108c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010dd:	eb 13                	jmp    8010f2 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010df:	83 ec 08             	sub    $0x8,%esp
  8010e2:	ff 75 0c             	pushl  0xc(%ebp)
  8010e5:	6a 20                	push   $0x20
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	ff d0                	call   *%eax
  8010ec:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ef:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f6:	7f e7                	jg     8010df <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f8:	e9 78 01 00 00       	jmp    801275 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fd:	83 ec 08             	sub    $0x8,%esp
  801100:	ff 75 e8             	pushl  -0x18(%ebp)
  801103:	8d 45 14             	lea    0x14(%ebp),%eax
  801106:	50                   	push   %eax
  801107:	e8 3c fd ff ff       	call   800e48 <getint>
  80110c:	83 c4 10             	add    $0x10,%esp
  80110f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801112:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801115:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801118:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111b:	85 d2                	test   %edx,%edx
  80111d:	79 23                	jns    801142 <vprintfmt+0x29b>
				putch('-', putdat);
  80111f:	83 ec 08             	sub    $0x8,%esp
  801122:	ff 75 0c             	pushl  0xc(%ebp)
  801125:	6a 2d                	push   $0x2d
  801127:	8b 45 08             	mov    0x8(%ebp),%eax
  80112a:	ff d0                	call   *%eax
  80112c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801132:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801135:	f7 d8                	neg    %eax
  801137:	83 d2 00             	adc    $0x0,%edx
  80113a:	f7 da                	neg    %edx
  80113c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801142:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801149:	e9 bc 00 00 00       	jmp    80120a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114e:	83 ec 08             	sub    $0x8,%esp
  801151:	ff 75 e8             	pushl  -0x18(%ebp)
  801154:	8d 45 14             	lea    0x14(%ebp),%eax
  801157:	50                   	push   %eax
  801158:	e8 84 fc ff ff       	call   800de1 <getuint>
  80115d:	83 c4 10             	add    $0x10,%esp
  801160:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801163:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801166:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116d:	e9 98 00 00 00       	jmp    80120a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801172:	83 ec 08             	sub    $0x8,%esp
  801175:	ff 75 0c             	pushl  0xc(%ebp)
  801178:	6a 58                	push   $0x58
  80117a:	8b 45 08             	mov    0x8(%ebp),%eax
  80117d:	ff d0                	call   *%eax
  80117f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801182:	83 ec 08             	sub    $0x8,%esp
  801185:	ff 75 0c             	pushl  0xc(%ebp)
  801188:	6a 58                	push   $0x58
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	ff d0                	call   *%eax
  80118f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801192:	83 ec 08             	sub    $0x8,%esp
  801195:	ff 75 0c             	pushl  0xc(%ebp)
  801198:	6a 58                	push   $0x58
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	ff d0                	call   *%eax
  80119f:	83 c4 10             	add    $0x10,%esp
			break;
  8011a2:	e9 ce 00 00 00       	jmp    801275 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a7:	83 ec 08             	sub    $0x8,%esp
  8011aa:	ff 75 0c             	pushl  0xc(%ebp)
  8011ad:	6a 30                	push   $0x30
  8011af:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b2:	ff d0                	call   *%eax
  8011b4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b7:	83 ec 08             	sub    $0x8,%esp
  8011ba:	ff 75 0c             	pushl  0xc(%ebp)
  8011bd:	6a 78                	push   $0x78
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	ff d0                	call   *%eax
  8011c4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ca:	83 c0 04             	add    $0x4,%eax
  8011cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8011d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d3:	83 e8 04             	sub    $0x4,%eax
  8011d6:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011db:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e9:	eb 1f                	jmp    80120a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011eb:	83 ec 08             	sub    $0x8,%esp
  8011ee:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f4:	50                   	push   %eax
  8011f5:	e8 e7 fb ff ff       	call   800de1 <getuint>
  8011fa:	83 c4 10             	add    $0x10,%esp
  8011fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801200:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801203:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80120a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801211:	83 ec 04             	sub    $0x4,%esp
  801214:	52                   	push   %edx
  801215:	ff 75 e4             	pushl  -0x1c(%ebp)
  801218:	50                   	push   %eax
  801219:	ff 75 f4             	pushl  -0xc(%ebp)
  80121c:	ff 75 f0             	pushl  -0x10(%ebp)
  80121f:	ff 75 0c             	pushl  0xc(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	e8 00 fb ff ff       	call   800d2a <printnum>
  80122a:	83 c4 20             	add    $0x20,%esp
			break;
  80122d:	eb 46                	jmp    801275 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122f:	83 ec 08             	sub    $0x8,%esp
  801232:	ff 75 0c             	pushl  0xc(%ebp)
  801235:	53                   	push   %ebx
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	ff d0                	call   *%eax
  80123b:	83 c4 10             	add    $0x10,%esp
			break;
  80123e:	eb 35                	jmp    801275 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801240:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801247:	eb 2c                	jmp    801275 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801249:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801250:	eb 23                	jmp    801275 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801252:	83 ec 08             	sub    $0x8,%esp
  801255:	ff 75 0c             	pushl  0xc(%ebp)
  801258:	6a 25                	push   $0x25
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	ff d0                	call   *%eax
  80125f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801262:	ff 4d 10             	decl   0x10(%ebp)
  801265:	eb 03                	jmp    80126a <vprintfmt+0x3c3>
  801267:	ff 4d 10             	decl   0x10(%ebp)
  80126a:	8b 45 10             	mov    0x10(%ebp),%eax
  80126d:	48                   	dec    %eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	3c 25                	cmp    $0x25,%al
  801272:	75 f3                	jne    801267 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801274:	90                   	nop
		}
	}
  801275:	e9 35 fc ff ff       	jmp    800eaf <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80127a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80127b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127e:	5b                   	pop    %ebx
  80127f:	5e                   	pop    %esi
  801280:	5d                   	pop    %ebp
  801281:	c3                   	ret    

00801282 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801282:	55                   	push   %ebp
  801283:	89 e5                	mov    %esp,%ebp
  801285:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801288:	8d 45 10             	lea    0x10(%ebp),%eax
  80128b:	83 c0 04             	add    $0x4,%eax
  80128e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801291:	8b 45 10             	mov    0x10(%ebp),%eax
  801294:	ff 75 f4             	pushl  -0xc(%ebp)
  801297:	50                   	push   %eax
  801298:	ff 75 0c             	pushl  0xc(%ebp)
  80129b:	ff 75 08             	pushl  0x8(%ebp)
  80129e:	e8 04 fc ff ff       	call   800ea7 <vprintfmt>
  8012a3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a6:	90                   	nop
  8012a7:	c9                   	leave  
  8012a8:	c3                   	ret    

008012a9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a9:	55                   	push   %ebp
  8012aa:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012af:	8b 40 08             	mov    0x8(%eax),%eax
  8012b2:	8d 50 01             	lea    0x1(%eax),%edx
  8012b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	8b 10                	mov    (%eax),%edx
  8012c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c3:	8b 40 04             	mov    0x4(%eax),%eax
  8012c6:	39 c2                	cmp    %eax,%edx
  8012c8:	73 12                	jae    8012dc <sprintputch+0x33>
		*b->buf++ = ch;
  8012ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cd:	8b 00                	mov    (%eax),%eax
  8012cf:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d5:	89 0a                	mov    %ecx,(%edx)
  8012d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8012da:	88 10                	mov    %dl,(%eax)
}
  8012dc:	90                   	nop
  8012dd:	5d                   	pop    %ebp
  8012de:	c3                   	ret    

008012df <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012df:	55                   	push   %ebp
  8012e0:	89 e5                	mov    %esp,%ebp
  8012e2:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ee:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f4:	01 d0                	add    %edx,%eax
  8012f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801300:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801304:	74 06                	je     80130c <vsnprintf+0x2d>
  801306:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80130a:	7f 07                	jg     801313 <vsnprintf+0x34>
		return -E_INVAL;
  80130c:	b8 03 00 00 00       	mov    $0x3,%eax
  801311:	eb 20                	jmp    801333 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801313:	ff 75 14             	pushl  0x14(%ebp)
  801316:	ff 75 10             	pushl  0x10(%ebp)
  801319:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131c:	50                   	push   %eax
  80131d:	68 a9 12 80 00       	push   $0x8012a9
  801322:	e8 80 fb ff ff       	call   800ea7 <vprintfmt>
  801327:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80132a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801330:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801333:	c9                   	leave  
  801334:	c3                   	ret    

00801335 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801335:	55                   	push   %ebp
  801336:	89 e5                	mov    %esp,%ebp
  801338:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80133b:	8d 45 10             	lea    0x10(%ebp),%eax
  80133e:	83 c0 04             	add    $0x4,%eax
  801341:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801344:	8b 45 10             	mov    0x10(%ebp),%eax
  801347:	ff 75 f4             	pushl  -0xc(%ebp)
  80134a:	50                   	push   %eax
  80134b:	ff 75 0c             	pushl  0xc(%ebp)
  80134e:	ff 75 08             	pushl  0x8(%ebp)
  801351:	e8 89 ff ff ff       	call   8012df <vsnprintf>
  801356:	83 c4 10             	add    $0x10,%esp
  801359:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135f:	c9                   	leave  
  801360:	c3                   	ret    

00801361 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801361:	55                   	push   %ebp
  801362:	89 e5                	mov    %esp,%ebp
  801364:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801367:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80136b:	74 13                	je     801380 <readline+0x1f>
		cprintf("%s", prompt);
  80136d:	83 ec 08             	sub    $0x8,%esp
  801370:	ff 75 08             	pushl  0x8(%ebp)
  801373:	68 48 42 80 00       	push   $0x804248
  801378:	e8 0b f9 ff ff       	call   800c88 <cprintf>
  80137d:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801380:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801387:	83 ec 0c             	sub    $0xc,%esp
  80138a:	6a 00                	push   $0x0
  80138c:	e8 a2 f3 ff ff       	call   800733 <iscons>
  801391:	83 c4 10             	add    $0x10,%esp
  801394:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801397:	e8 7e f3 ff ff       	call   80071a <getchar>
  80139c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80139f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8013a3:	79 22                	jns    8013c7 <readline+0x66>
			if (c != -E_EOF)
  8013a5:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8013a9:	0f 84 ad 00 00 00    	je     80145c <readline+0xfb>
				cprintf("read error: %e\n", c);
  8013af:	83 ec 08             	sub    $0x8,%esp
  8013b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8013b5:	68 4b 42 80 00       	push   $0x80424b
  8013ba:	e8 c9 f8 ff ff       	call   800c88 <cprintf>
  8013bf:	83 c4 10             	add    $0x10,%esp
			break;
  8013c2:	e9 95 00 00 00       	jmp    80145c <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8013c7:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013cb:	7e 34                	jle    801401 <readline+0xa0>
  8013cd:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013d4:	7f 2b                	jg     801401 <readline+0xa0>
			if (echoing)
  8013d6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013da:	74 0e                	je     8013ea <readline+0x89>
				cputchar(c);
  8013dc:	83 ec 0c             	sub    $0xc,%esp
  8013df:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e2:	e8 14 f3 ff ff       	call   8006fb <cputchar>
  8013e7:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8013ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ed:	8d 50 01             	lea    0x1(%eax),%edx
  8013f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013f3:	89 c2                	mov    %eax,%edx
  8013f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f8:	01 d0                	add    %edx,%eax
  8013fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013fd:	88 10                	mov    %dl,(%eax)
  8013ff:	eb 56                	jmp    801457 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  801401:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801405:	75 1f                	jne    801426 <readline+0xc5>
  801407:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80140b:	7e 19                	jle    801426 <readline+0xc5>
			if (echoing)
  80140d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801411:	74 0e                	je     801421 <readline+0xc0>
				cputchar(c);
  801413:	83 ec 0c             	sub    $0xc,%esp
  801416:	ff 75 ec             	pushl  -0x14(%ebp)
  801419:	e8 dd f2 ff ff       	call   8006fb <cputchar>
  80141e:	83 c4 10             	add    $0x10,%esp

			i--;
  801421:	ff 4d f4             	decl   -0xc(%ebp)
  801424:	eb 31                	jmp    801457 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801426:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80142a:	74 0a                	je     801436 <readline+0xd5>
  80142c:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801430:	0f 85 61 ff ff ff    	jne    801397 <readline+0x36>
			if (echoing)
  801436:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80143a:	74 0e                	je     80144a <readline+0xe9>
				cputchar(c);
  80143c:	83 ec 0c             	sub    $0xc,%esp
  80143f:	ff 75 ec             	pushl  -0x14(%ebp)
  801442:	e8 b4 f2 ff ff       	call   8006fb <cputchar>
  801447:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80144a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80144d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801450:	01 d0                	add    %edx,%eax
  801452:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801455:	eb 06                	jmp    80145d <readline+0xfc>
		}
	}
  801457:	e9 3b ff ff ff       	jmp    801397 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80145c:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80145d:	90                   	nop
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
  801463:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801466:	e8 03 12 00 00       	call   80266e <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80146b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146f:	74 13                	je     801484 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801471:	83 ec 08             	sub    $0x8,%esp
  801474:	ff 75 08             	pushl  0x8(%ebp)
  801477:	68 48 42 80 00       	push   $0x804248
  80147c:	e8 07 f8 ff ff       	call   800c88 <cprintf>
  801481:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801484:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80148b:	83 ec 0c             	sub    $0xc,%esp
  80148e:	6a 00                	push   $0x0
  801490:	e8 9e f2 ff ff       	call   800733 <iscons>
  801495:	83 c4 10             	add    $0x10,%esp
  801498:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80149b:	e8 7a f2 ff ff       	call   80071a <getchar>
  8014a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  8014a3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8014a7:	79 22                	jns    8014cb <atomic_readline+0x6b>
				if (c != -E_EOF)
  8014a9:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8014ad:	0f 84 ad 00 00 00    	je     801560 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8014b3:	83 ec 08             	sub    $0x8,%esp
  8014b6:	ff 75 ec             	pushl  -0x14(%ebp)
  8014b9:	68 4b 42 80 00       	push   $0x80424b
  8014be:	e8 c5 f7 ff ff       	call   800c88 <cprintf>
  8014c3:	83 c4 10             	add    $0x10,%esp
				break;
  8014c6:	e9 95 00 00 00       	jmp    801560 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8014cb:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014cf:	7e 34                	jle    801505 <atomic_readline+0xa5>
  8014d1:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014d8:	7f 2b                	jg     801505 <atomic_readline+0xa5>
				if (echoing)
  8014da:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014de:	74 0e                	je     8014ee <atomic_readline+0x8e>
					cputchar(c);
  8014e0:	83 ec 0c             	sub    $0xc,%esp
  8014e3:	ff 75 ec             	pushl  -0x14(%ebp)
  8014e6:	e8 10 f2 ff ff       	call   8006fb <cputchar>
  8014eb:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8014ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014f1:	8d 50 01             	lea    0x1(%eax),%edx
  8014f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014f7:	89 c2                	mov    %eax,%edx
  8014f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fc:	01 d0                	add    %edx,%eax
  8014fe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801501:	88 10                	mov    %dl,(%eax)
  801503:	eb 56                	jmp    80155b <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  801505:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801509:	75 1f                	jne    80152a <atomic_readline+0xca>
  80150b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80150f:	7e 19                	jle    80152a <atomic_readline+0xca>
				if (echoing)
  801511:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801515:	74 0e                	je     801525 <atomic_readline+0xc5>
					cputchar(c);
  801517:	83 ec 0c             	sub    $0xc,%esp
  80151a:	ff 75 ec             	pushl  -0x14(%ebp)
  80151d:	e8 d9 f1 ff ff       	call   8006fb <cputchar>
  801522:	83 c4 10             	add    $0x10,%esp
				i--;
  801525:	ff 4d f4             	decl   -0xc(%ebp)
  801528:	eb 31                	jmp    80155b <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  80152a:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80152e:	74 0a                	je     80153a <atomic_readline+0xda>
  801530:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801534:	0f 85 61 ff ff ff    	jne    80149b <atomic_readline+0x3b>
				if (echoing)
  80153a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80153e:	74 0e                	je     80154e <atomic_readline+0xee>
					cputchar(c);
  801540:	83 ec 0c             	sub    $0xc,%esp
  801543:	ff 75 ec             	pushl  -0x14(%ebp)
  801546:	e8 b0 f1 ff ff       	call   8006fb <cputchar>
  80154b:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80154e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801551:	8b 45 0c             	mov    0xc(%ebp),%eax
  801554:	01 d0                	add    %edx,%eax
  801556:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801559:	eb 06                	jmp    801561 <atomic_readline+0x101>
			}
		}
  80155b:	e9 3b ff ff ff       	jmp    80149b <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801560:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801561:	e8 22 11 00 00       	call   802688 <sys_unlock_cons>
}
  801566:	90                   	nop
  801567:	c9                   	leave  
  801568:	c3                   	ret    

00801569 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80156f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801576:	eb 06                	jmp    80157e <strlen+0x15>
		n++;
  801578:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80157b:	ff 45 08             	incl   0x8(%ebp)
  80157e:	8b 45 08             	mov    0x8(%ebp),%eax
  801581:	8a 00                	mov    (%eax),%al
  801583:	84 c0                	test   %al,%al
  801585:	75 f1                	jne    801578 <strlen+0xf>
		n++;
	return n;
  801587:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80158a:	c9                   	leave  
  80158b:	c3                   	ret    

0080158c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80158c:	55                   	push   %ebp
  80158d:	89 e5                	mov    %esp,%ebp
  80158f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801592:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801599:	eb 09                	jmp    8015a4 <strnlen+0x18>
		n++;
  80159b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80159e:	ff 45 08             	incl   0x8(%ebp)
  8015a1:	ff 4d 0c             	decl   0xc(%ebp)
  8015a4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015a8:	74 09                	je     8015b3 <strnlen+0x27>
  8015aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ad:	8a 00                	mov    (%eax),%al
  8015af:	84 c0                	test   %al,%al
  8015b1:	75 e8                	jne    80159b <strnlen+0xf>
		n++;
	return n;
  8015b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015b6:	c9                   	leave  
  8015b7:	c3                   	ret    

008015b8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8015b8:	55                   	push   %ebp
  8015b9:	89 e5                	mov    %esp,%ebp
  8015bb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8015c4:	90                   	nop
  8015c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c8:	8d 50 01             	lea    0x1(%eax),%edx
  8015cb:	89 55 08             	mov    %edx,0x8(%ebp)
  8015ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015d4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8015d7:	8a 12                	mov    (%edx),%dl
  8015d9:	88 10                	mov    %dl,(%eax)
  8015db:	8a 00                	mov    (%eax),%al
  8015dd:	84 c0                	test   %al,%al
  8015df:	75 e4                	jne    8015c5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8015e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015e4:	c9                   	leave  
  8015e5:	c3                   	ret    

008015e6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
  8015e9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8015ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8015f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015f9:	eb 1f                	jmp    80161a <strncpy+0x34>
		*dst++ = *src;
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	8d 50 01             	lea    0x1(%eax),%edx
  801601:	89 55 08             	mov    %edx,0x8(%ebp)
  801604:	8b 55 0c             	mov    0xc(%ebp),%edx
  801607:	8a 12                	mov    (%edx),%dl
  801609:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80160b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160e:	8a 00                	mov    (%eax),%al
  801610:	84 c0                	test   %al,%al
  801612:	74 03                	je     801617 <strncpy+0x31>
			src++;
  801614:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801617:	ff 45 fc             	incl   -0x4(%ebp)
  80161a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80161d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801620:	72 d9                	jb     8015fb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801622:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801625:	c9                   	leave  
  801626:	c3                   	ret    

00801627 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
  80162a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80162d:	8b 45 08             	mov    0x8(%ebp),%eax
  801630:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801633:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801637:	74 30                	je     801669 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801639:	eb 16                	jmp    801651 <strlcpy+0x2a>
			*dst++ = *src++;
  80163b:	8b 45 08             	mov    0x8(%ebp),%eax
  80163e:	8d 50 01             	lea    0x1(%eax),%edx
  801641:	89 55 08             	mov    %edx,0x8(%ebp)
  801644:	8b 55 0c             	mov    0xc(%ebp),%edx
  801647:	8d 4a 01             	lea    0x1(%edx),%ecx
  80164a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80164d:	8a 12                	mov    (%edx),%dl
  80164f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801651:	ff 4d 10             	decl   0x10(%ebp)
  801654:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801658:	74 09                	je     801663 <strlcpy+0x3c>
  80165a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165d:	8a 00                	mov    (%eax),%al
  80165f:	84 c0                	test   %al,%al
  801661:	75 d8                	jne    80163b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801669:	8b 55 08             	mov    0x8(%ebp),%edx
  80166c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80166f:	29 c2                	sub    %eax,%edx
  801671:	89 d0                	mov    %edx,%eax
}
  801673:	c9                   	leave  
  801674:	c3                   	ret    

00801675 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801678:	eb 06                	jmp    801680 <strcmp+0xb>
		p++, q++;
  80167a:	ff 45 08             	incl   0x8(%ebp)
  80167d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8a 00                	mov    (%eax),%al
  801685:	84 c0                	test   %al,%al
  801687:	74 0e                	je     801697 <strcmp+0x22>
  801689:	8b 45 08             	mov    0x8(%ebp),%eax
  80168c:	8a 10                	mov    (%eax),%dl
  80168e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801691:	8a 00                	mov    (%eax),%al
  801693:	38 c2                	cmp    %al,%dl
  801695:	74 e3                	je     80167a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	8a 00                	mov    (%eax),%al
  80169c:	0f b6 d0             	movzbl %al,%edx
  80169f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a2:	8a 00                	mov    (%eax),%al
  8016a4:	0f b6 c0             	movzbl %al,%eax
  8016a7:	29 c2                	sub    %eax,%edx
  8016a9:	89 d0                	mov    %edx,%eax
}
  8016ab:	5d                   	pop    %ebp
  8016ac:	c3                   	ret    

008016ad <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8016ad:	55                   	push   %ebp
  8016ae:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8016b0:	eb 09                	jmp    8016bb <strncmp+0xe>
		n--, p++, q++;
  8016b2:	ff 4d 10             	decl   0x10(%ebp)
  8016b5:	ff 45 08             	incl   0x8(%ebp)
  8016b8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8016bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016bf:	74 17                	je     8016d8 <strncmp+0x2b>
  8016c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c4:	8a 00                	mov    (%eax),%al
  8016c6:	84 c0                	test   %al,%al
  8016c8:	74 0e                	je     8016d8 <strncmp+0x2b>
  8016ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cd:	8a 10                	mov    (%eax),%dl
  8016cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d2:	8a 00                	mov    (%eax),%al
  8016d4:	38 c2                	cmp    %al,%dl
  8016d6:	74 da                	je     8016b2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8016d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016dc:	75 07                	jne    8016e5 <strncmp+0x38>
		return 0;
  8016de:	b8 00 00 00 00       	mov    $0x0,%eax
  8016e3:	eb 14                	jmp    8016f9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8016e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e8:	8a 00                	mov    (%eax),%al
  8016ea:	0f b6 d0             	movzbl %al,%edx
  8016ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f0:	8a 00                	mov    (%eax),%al
  8016f2:	0f b6 c0             	movzbl %al,%eax
  8016f5:	29 c2                	sub    %eax,%edx
  8016f7:	89 d0                	mov    %edx,%eax
}
  8016f9:	5d                   	pop    %ebp
  8016fa:	c3                   	ret    

008016fb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8016fb:	55                   	push   %ebp
  8016fc:	89 e5                	mov    %esp,%ebp
  8016fe:	83 ec 04             	sub    $0x4,%esp
  801701:	8b 45 0c             	mov    0xc(%ebp),%eax
  801704:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801707:	eb 12                	jmp    80171b <strchr+0x20>
		if (*s == c)
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	8a 00                	mov    (%eax),%al
  80170e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801711:	75 05                	jne    801718 <strchr+0x1d>
			return (char *) s;
  801713:	8b 45 08             	mov    0x8(%ebp),%eax
  801716:	eb 11                	jmp    801729 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801718:	ff 45 08             	incl   0x8(%ebp)
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	8a 00                	mov    (%eax),%al
  801720:	84 c0                	test   %al,%al
  801722:	75 e5                	jne    801709 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801724:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 04             	sub    $0x4,%esp
  801731:	8b 45 0c             	mov    0xc(%ebp),%eax
  801734:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801737:	eb 0d                	jmp    801746 <strfind+0x1b>
		if (*s == c)
  801739:	8b 45 08             	mov    0x8(%ebp),%eax
  80173c:	8a 00                	mov    (%eax),%al
  80173e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801741:	74 0e                	je     801751 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801743:	ff 45 08             	incl   0x8(%ebp)
  801746:	8b 45 08             	mov    0x8(%ebp),%eax
  801749:	8a 00                	mov    (%eax),%al
  80174b:	84 c0                	test   %al,%al
  80174d:	75 ea                	jne    801739 <strfind+0xe>
  80174f:	eb 01                	jmp    801752 <strfind+0x27>
		if (*s == c)
			break;
  801751:	90                   	nop
	return (char *) s;
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
  80175a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801763:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801767:	76 63                	jbe    8017cc <memset+0x75>
		uint64 data_block = c;
  801769:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176c:	99                   	cltd   
  80176d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801770:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801773:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801776:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801779:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80177d:	c1 e0 08             	shl    $0x8,%eax
  801780:	09 45 f0             	or     %eax,-0x10(%ebp)
  801783:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801786:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801789:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80178c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801790:	c1 e0 10             	shl    $0x10,%eax
  801793:	09 45 f0             	or     %eax,-0x10(%ebp)
  801796:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801799:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80179f:	89 c2                	mov    %eax,%edx
  8017a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8017a9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8017ac:	eb 18                	jmp    8017c6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8017ae:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017b1:	8d 41 08             	lea    0x8(%ecx),%eax
  8017b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8017b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017bd:	89 01                	mov    %eax,(%ecx)
  8017bf:	89 51 04             	mov    %edx,0x4(%ecx)
  8017c2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8017c6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017ca:	77 e2                	ja     8017ae <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8017cc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017d0:	74 23                	je     8017f5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8017d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8017d8:	eb 0e                	jmp    8017e8 <memset+0x91>
			*p8++ = (uint8)c;
  8017da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017dd:	8d 50 01             	lea    0x1(%eax),%edx
  8017e0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8017e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8017eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017ee:	89 55 10             	mov    %edx,0x10(%ebp)
  8017f1:	85 c0                	test   %eax,%eax
  8017f3:	75 e5                	jne    8017da <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
  8017fd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801800:	8b 45 0c             	mov    0xc(%ebp),%eax
  801803:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801806:	8b 45 08             	mov    0x8(%ebp),%eax
  801809:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80180c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801810:	76 24                	jbe    801836 <memcpy+0x3c>
		while(n >= 8){
  801812:	eb 1c                	jmp    801830 <memcpy+0x36>
			*d64 = *s64;
  801814:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801817:	8b 50 04             	mov    0x4(%eax),%edx
  80181a:	8b 00                	mov    (%eax),%eax
  80181c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80181f:	89 01                	mov    %eax,(%ecx)
  801821:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801824:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801828:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80182c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801830:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801834:	77 de                	ja     801814 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801836:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80183a:	74 31                	je     80186d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80183c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80183f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801842:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801845:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801848:	eb 16                	jmp    801860 <memcpy+0x66>
			*d8++ = *s8++;
  80184a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184d:	8d 50 01             	lea    0x1(%eax),%edx
  801850:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801853:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801856:	8d 4a 01             	lea    0x1(%edx),%ecx
  801859:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80185c:	8a 12                	mov    (%edx),%dl
  80185e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801860:	8b 45 10             	mov    0x10(%ebp),%eax
  801863:	8d 50 ff             	lea    -0x1(%eax),%edx
  801866:	89 55 10             	mov    %edx,0x10(%ebp)
  801869:	85 c0                	test   %eax,%eax
  80186b:	75 dd                	jne    80184a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80186d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801870:	c9                   	leave  
  801871:	c3                   	ret    

00801872 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801872:	55                   	push   %ebp
  801873:	89 e5                	mov    %esp,%ebp
  801875:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801878:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80187e:	8b 45 08             	mov    0x8(%ebp),%eax
  801881:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801884:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801887:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80188a:	73 50                	jae    8018dc <memmove+0x6a>
  80188c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80188f:	8b 45 10             	mov    0x10(%ebp),%eax
  801892:	01 d0                	add    %edx,%eax
  801894:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801897:	76 43                	jbe    8018dc <memmove+0x6a>
		s += n;
  801899:	8b 45 10             	mov    0x10(%ebp),%eax
  80189c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80189f:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018a5:	eb 10                	jmp    8018b7 <memmove+0x45>
			*--d = *--s;
  8018a7:	ff 4d f8             	decl   -0x8(%ebp)
  8018aa:	ff 4d fc             	decl   -0x4(%ebp)
  8018ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018b0:	8a 10                	mov    (%eax),%dl
  8018b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8018b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018bd:	89 55 10             	mov    %edx,0x10(%ebp)
  8018c0:	85 c0                	test   %eax,%eax
  8018c2:	75 e3                	jne    8018a7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8018c4:	eb 23                	jmp    8018e9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8018c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c9:	8d 50 01             	lea    0x1(%eax),%edx
  8018cc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018d2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018d5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8018d8:	8a 12                	mov    (%edx),%dl
  8018da:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8018dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8018df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e5:	85 c0                	test   %eax,%eax
  8018e7:	75 dd                	jne    8018c6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8018e9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018ec:	c9                   	leave  
  8018ed:	c3                   	ret    

008018ee <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8018ee:	55                   	push   %ebp
  8018ef:	89 e5                	mov    %esp,%ebp
  8018f1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8018f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8018fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801900:	eb 2a                	jmp    80192c <memcmp+0x3e>
		if (*s1 != *s2)
  801902:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801905:	8a 10                	mov    (%eax),%dl
  801907:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80190a:	8a 00                	mov    (%eax),%al
  80190c:	38 c2                	cmp    %al,%dl
  80190e:	74 16                	je     801926 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801910:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801913:	8a 00                	mov    (%eax),%al
  801915:	0f b6 d0             	movzbl %al,%edx
  801918:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191b:	8a 00                	mov    (%eax),%al
  80191d:	0f b6 c0             	movzbl %al,%eax
  801920:	29 c2                	sub    %eax,%edx
  801922:	89 d0                	mov    %edx,%eax
  801924:	eb 18                	jmp    80193e <memcmp+0x50>
		s1++, s2++;
  801926:	ff 45 fc             	incl   -0x4(%ebp)
  801929:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80192c:	8b 45 10             	mov    0x10(%ebp),%eax
  80192f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801932:	89 55 10             	mov    %edx,0x10(%ebp)
  801935:	85 c0                	test   %eax,%eax
  801937:	75 c9                	jne    801902 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801939:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80193e:	c9                   	leave  
  80193f:	c3                   	ret    

00801940 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801940:	55                   	push   %ebp
  801941:	89 e5                	mov    %esp,%ebp
  801943:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801946:	8b 55 08             	mov    0x8(%ebp),%edx
  801949:	8b 45 10             	mov    0x10(%ebp),%eax
  80194c:	01 d0                	add    %edx,%eax
  80194e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801951:	eb 15                	jmp    801968 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801953:	8b 45 08             	mov    0x8(%ebp),%eax
  801956:	8a 00                	mov    (%eax),%al
  801958:	0f b6 d0             	movzbl %al,%edx
  80195b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195e:	0f b6 c0             	movzbl %al,%eax
  801961:	39 c2                	cmp    %eax,%edx
  801963:	74 0d                	je     801972 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801965:	ff 45 08             	incl   0x8(%ebp)
  801968:	8b 45 08             	mov    0x8(%ebp),%eax
  80196b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80196e:	72 e3                	jb     801953 <memfind+0x13>
  801970:	eb 01                	jmp    801973 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801972:	90                   	nop
	return (void *) s;
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801976:	c9                   	leave  
  801977:	c3                   	ret    

00801978 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801978:	55                   	push   %ebp
  801979:	89 e5                	mov    %esp,%ebp
  80197b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80197e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801985:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80198c:	eb 03                	jmp    801991 <strtol+0x19>
		s++;
  80198e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801991:	8b 45 08             	mov    0x8(%ebp),%eax
  801994:	8a 00                	mov    (%eax),%al
  801996:	3c 20                	cmp    $0x20,%al
  801998:	74 f4                	je     80198e <strtol+0x16>
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	8a 00                	mov    (%eax),%al
  80199f:	3c 09                	cmp    $0x9,%al
  8019a1:	74 eb                	je     80198e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	8a 00                	mov    (%eax),%al
  8019a8:	3c 2b                	cmp    $0x2b,%al
  8019aa:	75 05                	jne    8019b1 <strtol+0x39>
		s++;
  8019ac:	ff 45 08             	incl   0x8(%ebp)
  8019af:	eb 13                	jmp    8019c4 <strtol+0x4c>
	else if (*s == '-')
  8019b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b4:	8a 00                	mov    (%eax),%al
  8019b6:	3c 2d                	cmp    $0x2d,%al
  8019b8:	75 0a                	jne    8019c4 <strtol+0x4c>
		s++, neg = 1;
  8019ba:	ff 45 08             	incl   0x8(%ebp)
  8019bd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8019c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019c8:	74 06                	je     8019d0 <strtol+0x58>
  8019ca:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8019ce:	75 20                	jne    8019f0 <strtol+0x78>
  8019d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	3c 30                	cmp    $0x30,%al
  8019d7:	75 17                	jne    8019f0 <strtol+0x78>
  8019d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019dc:	40                   	inc    %eax
  8019dd:	8a 00                	mov    (%eax),%al
  8019df:	3c 78                	cmp    $0x78,%al
  8019e1:	75 0d                	jne    8019f0 <strtol+0x78>
		s += 2, base = 16;
  8019e3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8019e7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8019ee:	eb 28                	jmp    801a18 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8019f0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019f4:	75 15                	jne    801a0b <strtol+0x93>
  8019f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f9:	8a 00                	mov    (%eax),%al
  8019fb:	3c 30                	cmp    $0x30,%al
  8019fd:	75 0c                	jne    801a0b <strtol+0x93>
		s++, base = 8;
  8019ff:	ff 45 08             	incl   0x8(%ebp)
  801a02:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a09:	eb 0d                	jmp    801a18 <strtol+0xa0>
	else if (base == 0)
  801a0b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a0f:	75 07                	jne    801a18 <strtol+0xa0>
		base = 10;
  801a11:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801a18:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1b:	8a 00                	mov    (%eax),%al
  801a1d:	3c 2f                	cmp    $0x2f,%al
  801a1f:	7e 19                	jle    801a3a <strtol+0xc2>
  801a21:	8b 45 08             	mov    0x8(%ebp),%eax
  801a24:	8a 00                	mov    (%eax),%al
  801a26:	3c 39                	cmp    $0x39,%al
  801a28:	7f 10                	jg     801a3a <strtol+0xc2>
			dig = *s - '0';
  801a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2d:	8a 00                	mov    (%eax),%al
  801a2f:	0f be c0             	movsbl %al,%eax
  801a32:	83 e8 30             	sub    $0x30,%eax
  801a35:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a38:	eb 42                	jmp    801a7c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3d:	8a 00                	mov    (%eax),%al
  801a3f:	3c 60                	cmp    $0x60,%al
  801a41:	7e 19                	jle    801a5c <strtol+0xe4>
  801a43:	8b 45 08             	mov    0x8(%ebp),%eax
  801a46:	8a 00                	mov    (%eax),%al
  801a48:	3c 7a                	cmp    $0x7a,%al
  801a4a:	7f 10                	jg     801a5c <strtol+0xe4>
			dig = *s - 'a' + 10;
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4f:	8a 00                	mov    (%eax),%al
  801a51:	0f be c0             	movsbl %al,%eax
  801a54:	83 e8 57             	sub    $0x57,%eax
  801a57:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a5a:	eb 20                	jmp    801a7c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	8a 00                	mov    (%eax),%al
  801a61:	3c 40                	cmp    $0x40,%al
  801a63:	7e 39                	jle    801a9e <strtol+0x126>
  801a65:	8b 45 08             	mov    0x8(%ebp),%eax
  801a68:	8a 00                	mov    (%eax),%al
  801a6a:	3c 5a                	cmp    $0x5a,%al
  801a6c:	7f 30                	jg     801a9e <strtol+0x126>
			dig = *s - 'A' + 10;
  801a6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a71:	8a 00                	mov    (%eax),%al
  801a73:	0f be c0             	movsbl %al,%eax
  801a76:	83 e8 37             	sub    $0x37,%eax
  801a79:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801a7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801a82:	7d 19                	jge    801a9d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801a84:	ff 45 08             	incl   0x8(%ebp)
  801a87:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a8a:	0f af 45 10          	imul   0x10(%ebp),%eax
  801a8e:	89 c2                	mov    %eax,%edx
  801a90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a93:	01 d0                	add    %edx,%eax
  801a95:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801a98:	e9 7b ff ff ff       	jmp    801a18 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801a9d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801a9e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801aa2:	74 08                	je     801aac <strtol+0x134>
		*endptr = (char *) s;
  801aa4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aa7:	8b 55 08             	mov    0x8(%ebp),%edx
  801aaa:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801aac:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801ab0:	74 07                	je     801ab9 <strtol+0x141>
  801ab2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ab5:	f7 d8                	neg    %eax
  801ab7:	eb 03                	jmp    801abc <strtol+0x144>
  801ab9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801abc:	c9                   	leave  
  801abd:	c3                   	ret    

00801abe <ltostr>:

void
ltostr(long value, char *str)
{
  801abe:	55                   	push   %ebp
  801abf:	89 e5                	mov    %esp,%ebp
  801ac1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801ac4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801acb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ad2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ad6:	79 13                	jns    801aeb <ltostr+0x2d>
	{
		neg = 1;
  801ad8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801adf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801ae5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801ae8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801af3:	99                   	cltd   
  801af4:	f7 f9                	idiv   %ecx
  801af6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801af9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801afc:	8d 50 01             	lea    0x1(%eax),%edx
  801aff:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b02:	89 c2                	mov    %eax,%edx
  801b04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b07:	01 d0                	add    %edx,%eax
  801b09:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b0c:	83 c2 30             	add    $0x30,%edx
  801b0f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b11:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b14:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801b19:	f7 e9                	imul   %ecx
  801b1b:	c1 fa 02             	sar    $0x2,%edx
  801b1e:	89 c8                	mov    %ecx,%eax
  801b20:	c1 f8 1f             	sar    $0x1f,%eax
  801b23:	29 c2                	sub    %eax,%edx
  801b25:	89 d0                	mov    %edx,%eax
  801b27:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801b2a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b2e:	75 bb                	jne    801aeb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801b30:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801b37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b3a:	48                   	dec    %eax
  801b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801b3e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b42:	74 3d                	je     801b81 <ltostr+0xc3>
		start = 1 ;
  801b44:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801b4b:	eb 34                	jmp    801b81 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801b4d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801b5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b60:	01 c2                	add    %eax,%edx
  801b62:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801b65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b68:	01 c8                	add    %ecx,%eax
  801b6a:	8a 00                	mov    (%eax),%al
  801b6c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801b6e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801b71:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b74:	01 c2                	add    %eax,%edx
  801b76:	8a 45 eb             	mov    -0x15(%ebp),%al
  801b79:	88 02                	mov    %al,(%edx)
		start++ ;
  801b7b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801b7e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801b81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b84:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b87:	7c c4                	jl     801b4d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801b89:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801b8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8f:	01 d0                	add    %edx,%eax
  801b91:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801b94:	90                   	nop
  801b95:	c9                   	leave  
  801b96:	c3                   	ret    

00801b97 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801b97:	55                   	push   %ebp
  801b98:	89 e5                	mov    %esp,%ebp
  801b9a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801b9d:	ff 75 08             	pushl  0x8(%ebp)
  801ba0:	e8 c4 f9 ff ff       	call   801569 <strlen>
  801ba5:	83 c4 04             	add    $0x4,%esp
  801ba8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801bab:	ff 75 0c             	pushl  0xc(%ebp)
  801bae:	e8 b6 f9 ff ff       	call   801569 <strlen>
  801bb3:	83 c4 04             	add    $0x4,%esp
  801bb6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801bb9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801bc0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bc7:	eb 17                	jmp    801be0 <strcconcat+0x49>
		final[s] = str1[s] ;
  801bc9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bcc:	8b 45 10             	mov    0x10(%ebp),%eax
  801bcf:	01 c2                	add    %eax,%edx
  801bd1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd7:	01 c8                	add    %ecx,%eax
  801bd9:	8a 00                	mov    (%eax),%al
  801bdb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801bdd:	ff 45 fc             	incl   -0x4(%ebp)
  801be0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801be6:	7c e1                	jl     801bc9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801be8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801bef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801bf6:	eb 1f                	jmp    801c17 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801bf8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bfb:	8d 50 01             	lea    0x1(%eax),%edx
  801bfe:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c01:	89 c2                	mov    %eax,%edx
  801c03:	8b 45 10             	mov    0x10(%ebp),%eax
  801c06:	01 c2                	add    %eax,%edx
  801c08:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0e:	01 c8                	add    %ecx,%eax
  801c10:	8a 00                	mov    (%eax),%al
  801c12:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c14:	ff 45 f8             	incl   -0x8(%ebp)
  801c17:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c1a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c1d:	7c d9                	jl     801bf8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801c1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c22:	8b 45 10             	mov    0x10(%ebp),%eax
  801c25:	01 d0                	add    %edx,%eax
  801c27:	c6 00 00             	movb   $0x0,(%eax)
}
  801c2a:	90                   	nop
  801c2b:	c9                   	leave  
  801c2c:	c3                   	ret    

00801c2d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801c2d:	55                   	push   %ebp
  801c2e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801c30:	8b 45 14             	mov    0x14(%ebp),%eax
  801c33:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801c39:	8b 45 14             	mov    0x14(%ebp),%eax
  801c3c:	8b 00                	mov    (%eax),%eax
  801c3e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c45:	8b 45 10             	mov    0x10(%ebp),%eax
  801c48:	01 d0                	add    %edx,%eax
  801c4a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c50:	eb 0c                	jmp    801c5e <strsplit+0x31>
			*string++ = 0;
  801c52:	8b 45 08             	mov    0x8(%ebp),%eax
  801c55:	8d 50 01             	lea    0x1(%eax),%edx
  801c58:	89 55 08             	mov    %edx,0x8(%ebp)
  801c5b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c61:	8a 00                	mov    (%eax),%al
  801c63:	84 c0                	test   %al,%al
  801c65:	74 18                	je     801c7f <strsplit+0x52>
  801c67:	8b 45 08             	mov    0x8(%ebp),%eax
  801c6a:	8a 00                	mov    (%eax),%al
  801c6c:	0f be c0             	movsbl %al,%eax
  801c6f:	50                   	push   %eax
  801c70:	ff 75 0c             	pushl  0xc(%ebp)
  801c73:	e8 83 fa ff ff       	call   8016fb <strchr>
  801c78:	83 c4 08             	add    $0x8,%esp
  801c7b:	85 c0                	test   %eax,%eax
  801c7d:	75 d3                	jne    801c52 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c82:	8a 00                	mov    (%eax),%al
  801c84:	84 c0                	test   %al,%al
  801c86:	74 5a                	je     801ce2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801c88:	8b 45 14             	mov    0x14(%ebp),%eax
  801c8b:	8b 00                	mov    (%eax),%eax
  801c8d:	83 f8 0f             	cmp    $0xf,%eax
  801c90:	75 07                	jne    801c99 <strsplit+0x6c>
		{
			return 0;
  801c92:	b8 00 00 00 00       	mov    $0x0,%eax
  801c97:	eb 66                	jmp    801cff <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801c99:	8b 45 14             	mov    0x14(%ebp),%eax
  801c9c:	8b 00                	mov    (%eax),%eax
  801c9e:	8d 48 01             	lea    0x1(%eax),%ecx
  801ca1:	8b 55 14             	mov    0x14(%ebp),%edx
  801ca4:	89 0a                	mov    %ecx,(%edx)
  801ca6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cad:	8b 45 10             	mov    0x10(%ebp),%eax
  801cb0:	01 c2                	add    %eax,%edx
  801cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cb7:	eb 03                	jmp    801cbc <strsplit+0x8f>
			string++;
  801cb9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbf:	8a 00                	mov    (%eax),%al
  801cc1:	84 c0                	test   %al,%al
  801cc3:	74 8b                	je     801c50 <strsplit+0x23>
  801cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc8:	8a 00                	mov    (%eax),%al
  801cca:	0f be c0             	movsbl %al,%eax
  801ccd:	50                   	push   %eax
  801cce:	ff 75 0c             	pushl  0xc(%ebp)
  801cd1:	e8 25 fa ff ff       	call   8016fb <strchr>
  801cd6:	83 c4 08             	add    $0x8,%esp
  801cd9:	85 c0                	test   %eax,%eax
  801cdb:	74 dc                	je     801cb9 <strsplit+0x8c>
			string++;
	}
  801cdd:	e9 6e ff ff ff       	jmp    801c50 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ce2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ce3:	8b 45 14             	mov    0x14(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cef:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf2:	01 d0                	add    %edx,%eax
  801cf4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801cfa:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801cff:	c9                   	leave  
  801d00:	c3                   	ret    

00801d01 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d01:	55                   	push   %ebp
  801d02:	89 e5                	mov    %esp,%ebp
  801d04:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d07:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d0d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d14:	eb 4a                	jmp    801d60 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d19:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1c:	01 c2                	add    %eax,%edx
  801d1e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d21:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d24:	01 c8                	add    %ecx,%eax
  801d26:	8a 00                	mov    (%eax),%al
  801d28:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801d2a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d30:	01 d0                	add    %edx,%eax
  801d32:	8a 00                	mov    (%eax),%al
  801d34:	3c 40                	cmp    $0x40,%al
  801d36:	7e 25                	jle    801d5d <str2lower+0x5c>
  801d38:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3e:	01 d0                	add    %edx,%eax
  801d40:	8a 00                	mov    (%eax),%al
  801d42:	3c 5a                	cmp    $0x5a,%al
  801d44:	7f 17                	jg     801d5d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801d46:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d49:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4c:	01 d0                	add    %edx,%eax
  801d4e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d51:	8b 55 08             	mov    0x8(%ebp),%edx
  801d54:	01 ca                	add    %ecx,%edx
  801d56:	8a 12                	mov    (%edx),%dl
  801d58:	83 c2 20             	add    $0x20,%edx
  801d5b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801d5d:	ff 45 fc             	incl   -0x4(%ebp)
  801d60:	ff 75 0c             	pushl  0xc(%ebp)
  801d63:	e8 01 f8 ff ff       	call   801569 <strlen>
  801d68:	83 c4 04             	add    $0x4,%esp
  801d6b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d6e:	7f a6                	jg     801d16 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801d70:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801d73:	c9                   	leave  
  801d74:	c3                   	ret    

00801d75 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801d75:	55                   	push   %ebp
  801d76:	89 e5                	mov    %esp,%ebp
  801d78:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801d7b:	a1 10 50 80 00       	mov    0x805010,%eax
  801d80:	85 c0                	test   %eax,%eax
  801d82:	74 2d                	je     801db1 <uheap_init+0x3c>
	{
		buddy_init();
  801d84:	e8 e9 0d 00 00       	call   802b72 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801d89:	e8 93 0c 00 00       	call   802a21 <sys_get_uheap_strategy>
  801d8e:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801d93:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801d9a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801d9d:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801da4:	00 00 80 
		__firstTimeFlag = 0;
  801da7:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801dae:	00 00 00 
	}
}
  801db1:	90                   	nop
  801db2:	c9                   	leave  
  801db3:	c3                   	ret    

00801db4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801db4:	55                   	push   %ebp
  801db5:	89 e5                	mov    %esp,%ebp
  801db7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801dba:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801dc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801dc3:	05 00 00 00 80       	add    $0x80000000,%eax
  801dc8:	c1 e8 0c             	shr    $0xc,%eax
  801dcb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801dce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd9:	05 00 00 08 00       	add    $0x80000,%eax
  801dde:	c1 e0 0c             	shl    $0xc,%eax
}
  801de1:	5d                   	pop    %ebp
  801de2:	c3                   	ret    

00801de3 <uremgap>:

void uremgap(uint32 curgap)
{
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801de6:	8b 45 08             	mov    0x8(%ebp),%eax
  801de9:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801df0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801df5:	74 1d                	je     801e14 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801df7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfa:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e01:	8b 55 08             	mov    0x8(%ebp),%edx
  801e04:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801e0b:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801e12:	eb 0f                	jmp    801e23 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801e14:	8b 45 08             	mov    0x8(%ebp),%eax
  801e17:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801e1e:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801e23:	8b 45 08             	mov    0x8(%ebp),%eax
  801e26:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801e2d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e32:	74 1d                	je     801e51 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801e34:	8b 45 08             	mov    0x8(%ebp),%eax
  801e37:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801e3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e41:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801e48:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801e4f:	eb 0f                	jmp    801e60 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801e51:	8b 45 08             	mov    0x8(%ebp),%eax
  801e54:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e5b:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801e6a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e71:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801e78:	00 00 00 a0 
}
  801e7c:	90                   	nop
  801e7d:	5d                   	pop    %ebp
  801e7e:	c3                   	ret    

00801e7f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e85:	8b 55 08             	mov    0x8(%ebp),%edx
  801e88:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801e8f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801e96:	75 1a                	jne    801eb2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801e98:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801e9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea1:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801ea8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eab:	a3 08 50 80 00       	mov    %eax,0x805008
  801eb0:	eb 21                	jmp    801ed3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb5:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801ebc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ebf:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecc:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ed3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801edd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ee2:	74 16                	je     801efa <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801ee4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee7:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801eee:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef1:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801ef8:	eb 08                	jmp    801f02 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801efa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801efd:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801f02:	90                   	nop
  801f03:	5d                   	pop    %ebp
  801f04:	c3                   	ret    

00801f05 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801f05:	55                   	push   %ebp
  801f06:	89 e5                	mov    %esp,%ebp
  801f08:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801f0b:	83 ec 0c             	sub    $0xc,%esp
  801f0e:	68 00 10 00 00       	push   $0x1000
  801f13:	e8 7b 00 00 00       	call   801f93 <malloc>
  801f18:	83 c4 10             	add    $0x10,%esp
  801f1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801f1e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f22:	75 07                	jne    801f2b <create_buddy_space+0x26>
  801f24:	b8 00 00 00 00       	mov    $0x0,%eax
  801f29:	eb 22                	jmp    801f4d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801f2b:	83 ec 0c             	sub    $0xc,%esp
  801f2e:	ff 75 f4             	pushl  -0xc(%ebp)
  801f31:	e8 7e fe ff ff       	call   801db4 <ugetindex>
  801f36:	83 c4 10             	add    $0x10,%esp
  801f39:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3f:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801f46:	01 00 00 00 
	return va;
  801f4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f4d:	c9                   	leave  
  801f4e:	c3                   	ret    

00801f4f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801f4f:	55                   	push   %ebp
  801f50:	89 e5                	mov    %esp,%ebp
  801f52:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801f55:	8b 45 08             	mov    0x8(%ebp),%eax
  801f58:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f63:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801f66:	ff 75 08             	pushl  0x8(%ebp)
  801f69:	e8 46 fe ff ff       	call   801db4 <ugetindex>
  801f6e:	83 c4 04             	add    $0x4,%esp
  801f71:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801f74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f77:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801f7e:	00 00 00 00 
	free(va);
  801f82:	83 ec 0c             	sub    $0xc,%esp
  801f85:	ff 75 08             	pushl  0x8(%ebp)
  801f88:	e8 50 02 00 00       	call   8021dd <free>
  801f8d:	83 c4 10             	add    $0x10,%esp
}
  801f90:	90                   	nop
  801f91:	c9                   	leave  
  801f92:	c3                   	ret    

00801f93 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801f93:	55                   	push   %ebp
  801f94:	89 e5                	mov    %esp,%ebp
  801f96:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f99:	e8 d7 fd ff ff       	call   801d75 <uheap_init>
	if (size == 0) return NULL ;
  801f9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fa2:	75 0a                	jne    801fae <malloc+0x1b>
  801fa4:	b8 00 00 00 00       	mov    $0x0,%eax
  801fa9:	e9 2d 02 00 00       	jmp    8021db <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801fae:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb1:	83 c0 0a             	add    $0xa,%eax
  801fb4:	3d 00 08 00 00       	cmp    $0x800,%eax
  801fb9:	77 13                	ja     801fce <malloc+0x3b>
  801fbb:	83 ec 0c             	sub    $0xc,%esp
  801fbe:	ff 75 08             	pushl  0x8(%ebp)
  801fc1:	e8 66 0c 00 00       	call   802c2c <alloc_block>
  801fc6:	83 c4 10             	add    $0x10,%esp
  801fc9:	e9 0d 02 00 00       	jmp    8021db <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801fce:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801fd5:	8b 55 08             	mov    0x8(%ebp),%edx
  801fd8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fdb:	01 d0                	add    %edx,%eax
  801fdd:	48                   	dec    %eax
  801fde:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801fe1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fe4:	ba 00 00 00 00       	mov    $0x0,%edx
  801fe9:	f7 75 ec             	divl   -0x14(%ebp)
  801fec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fef:	29 d0                	sub    %edx,%eax
  801ff1:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ff4:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ffb:	76 0a                	jbe    802007 <malloc+0x74>
  801ffd:	b8 00 00 00 00       	mov    $0x0,%eax
  802002:	e9 d4 01 00 00       	jmp    8021db <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  802007:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80200e:	a1 08 50 80 00       	mov    0x805008,%eax
  802013:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802016:	eb 4b                	jmp    802063 <malloc+0xd0>
	{
		if(usz[cur] == size){
  802018:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802022:	3b 45 08             	cmp    0x8(%ebp),%eax
  802025:	75 08                	jne    80202f <malloc+0x9c>
			mx = cur;
  802027:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80202d:	eb 3d                	jmp    80206c <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80202f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802036:	74 18                	je     802050 <malloc+0xbd>
  802038:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80203b:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802042:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802045:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80204c:	39 c2                	cmp    %eax,%edx
  80204e:	73 06                	jae    802056 <malloc+0xc3>
  802050:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802053:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802056:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802059:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802060:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802063:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80206a:	75 ac                	jne    802018 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80206c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802073:	0f 84 a3 00 00 00    	je     80211c <malloc+0x189>
  802079:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80207c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802083:	3b 45 08             	cmp    0x8(%ebp),%eax
  802086:	0f 86 90 00 00 00    	jbe    80211c <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  80208c:	83 ec 0c             	sub    $0xc,%esp
  80208f:	ff 75 f0             	pushl  -0x10(%ebp)
  802092:	e8 3c fd ff ff       	call   801dd3 <ugetaddr>
  802097:	83 c4 10             	add    $0x10,%esp
  80209a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80209d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a0:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020a7:	2b 45 08             	sub    0x8(%ebp),%eax
  8020aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8020ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b0:	c1 e8 0c             	shr    $0xc,%eax
  8020b3:	89 c2                	mov    %eax,%edx
  8020b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b8:	01 d0                	add    %edx,%eax
  8020ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8020bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020c0:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8020ca:	83 ec 0c             	sub    $0xc,%esp
  8020cd:	ff 75 f0             	pushl  -0x10(%ebp)
  8020d0:	e8 0e fd ff ff       	call   801de3 <uremgap>
  8020d5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8020d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020db:	8b 55 08             	mov    0x8(%ebp),%edx
  8020de:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  8020e5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020eb:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  8020f2:	83 ec 08             	sub    $0x8,%esp
  8020f5:	ff 75 dc             	pushl  -0x24(%ebp)
  8020f8:	ff 75 d8             	pushl  -0x28(%ebp)
  8020fb:	e8 7f fd ff ff       	call   801e7f <uaddgap>
  802100:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  802103:	83 ec 08             	sub    $0x8,%esp
  802106:	ff 75 08             	pushl  0x8(%ebp)
  802109:	ff 75 e4             	pushl  -0x1c(%ebp)
  80210c:	e8 45 0a 00 00       	call   802b56 <sys_allocate_user_mem>
  802111:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802114:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802117:	e9 bf 00 00 00       	jmp    8021db <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80211c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802123:	74 51                	je     802176 <malloc+0x1e3>
  802125:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802128:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80212f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802132:	75 42                	jne    802176 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  802134:	83 ec 0c             	sub    $0xc,%esp
  802137:	ff 75 f0             	pushl  -0x10(%ebp)
  80213a:	e8 94 fc ff ff       	call   801dd3 <ugetaddr>
  80213f:	83 c4 10             	add    $0x10,%esp
  802142:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802145:	83 ec 0c             	sub    $0xc,%esp
  802148:	ff 75 f0             	pushl  -0x10(%ebp)
  80214b:	e8 93 fc ff ff       	call   801de3 <uremgap>
  802150:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802156:	8b 55 08             	mov    0x8(%ebp),%edx
  802159:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802160:	83 ec 08             	sub    $0x8,%esp
  802163:	ff 75 08             	pushl  0x8(%ebp)
  802166:	ff 75 d4             	pushl  -0x2c(%ebp)
  802169:	e8 e8 09 00 00       	call   802b56 <sys_allocate_user_mem>
  80216e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802171:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802174:	eb 65                	jmp    8021db <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802176:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80217b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802180:	29 c2                	sub    %eax,%edx
  802182:	89 d0                	mov    %edx,%eax
  802184:	3b 45 08             	cmp    0x8(%ebp),%eax
  802187:	73 07                	jae    802190 <malloc+0x1fd>
  802189:	b8 00 00 00 00       	mov    $0x0,%eax
  80218e:	eb 4b                	jmp    8021db <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802190:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802195:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802198:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80219b:	83 ec 0c             	sub    $0xc,%esp
  80219e:	50                   	push   %eax
  80219f:	e8 10 fc ff ff       	call   801db4 <ugetindex>
  8021a4:	83 c4 10             	add    $0x10,%esp
  8021a7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8021aa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8021ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8021b0:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  8021b7:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8021bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c0:	01 d0                	add    %edx,%eax
  8021c2:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8021c7:	83 ec 08             	sub    $0x8,%esp
  8021ca:	ff 75 08             	pushl  0x8(%ebp)
  8021cd:	ff 75 d0             	pushl  -0x30(%ebp)
  8021d0:	e8 81 09 00 00       	call   802b56 <sys_allocate_user_mem>
  8021d5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021d8:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
  8021e0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8021e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021ec:	85 c0                	test   %eax,%eax
  8021ee:	0f 89 fd 01 00 00    	jns    8023f1 <free+0x214>
  8021f4:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021f9:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8021fc:	0f 83 ef 01 00 00    	jae    8023f1 <free+0x214>
  802202:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802206:	0f 84 e5 01 00 00    	je     8023f1 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80220c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80220f:	50                   	push   %eax
  802210:	e8 9f fb ff ff       	call   801db4 <ugetindex>
  802215:	83 c4 04             	add    $0x4,%esp
  802218:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80221b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80221e:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802225:	85 c0                	test   %eax,%eax
  802227:	74 13                	je     80223c <free+0x5f>
		free_block(virtual_address);
  802229:	83 ec 0c             	sub    $0xc,%esp
  80222c:	ff 75 08             	pushl  0x8(%ebp)
  80222f:	e8 ae 0e 00 00       	call   8030e2 <free_block>
  802234:	83 c4 10             	add    $0x10,%esp
		return;
  802237:	e9 b9 01 00 00       	jmp    8023f5 <free+0x218>
	}
	uint32 size = usz[index];
  80223c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80223f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802246:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802249:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80224c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80224f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802256:	a1 08 50 80 00       	mov    0x805008,%eax
  80225b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80225e:	eb 1b                	jmp    80227b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802260:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802263:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802266:	73 1e                	jae    802286 <free+0xa9>
  802268:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80226b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80226e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802271:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802278:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80227b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802282:	75 dc                	jne    802260 <free+0x83>
  802284:	eb 01                	jmp    802287 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802286:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802287:	83 ec 08             	sub    $0x8,%esp
  80228a:	ff 75 e0             	pushl  -0x20(%ebp)
  80228d:	ff 75 f0             	pushl  -0x10(%ebp)
  802290:	e8 ea fb ff ff       	call   801e7f <uaddgap>
  802295:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802298:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229b:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8022a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8022a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a8:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8022af:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8022b2:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8022b9:	74 55                	je     802310 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8022bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022be:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8022c5:	c1 e8 0c             	shr    $0xc,%eax
  8022c8:	89 c2                	mov    %eax,%edx
  8022ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022cd:	01 d0                	add    %edx,%eax
  8022cf:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8022d2:	75 3c                	jne    802310 <free+0x133>
			usz[cur] += usz[nxt];
  8022d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d7:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8022de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022e1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8022e8:	01 c2                	add    %eax,%edx
  8022ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022ed:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8022f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022f7:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8022fe:	00 00 00 00 
			uremgap(nxt);
  802302:	83 ec 0c             	sub    $0xc,%esp
  802305:	ff 75 dc             	pushl  -0x24(%ebp)
  802308:	e8 d6 fa ff ff       	call   801de3 <uremgap>
  80230d:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802310:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802317:	74 5b                	je     802374 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802319:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80231c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802323:	c1 e8 0c             	shr    $0xc,%eax
  802326:	89 c2                	mov    %eax,%edx
  802328:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80232b:	01 d0                	add    %edx,%eax
  80232d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802330:	75 42                	jne    802374 <free+0x197>
			usz[prv] += usz[cur];
  802332:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802335:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  80233c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80233f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802346:	01 c2                	add    %eax,%edx
  802348:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80234b:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802352:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802355:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  80235c:	00 00 00 00 
			uremgap(cur);
  802360:	83 ec 0c             	sub    $0xc,%esp
  802363:	ff 75 e0             	pushl  -0x20(%ebp)
  802366:	e8 78 fa ff ff       	call   801de3 <uremgap>
  80236b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80236e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802371:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802374:	83 ec 08             	sub    $0x8,%esp
  802377:	ff 75 e4             	pushl  -0x1c(%ebp)
  80237a:	ff 75 ec             	pushl  -0x14(%ebp)
  80237d:	e8 b8 07 00 00       	call   802b3a <sys_free_user_mem>
  802382:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802385:	eb 5c                	jmp    8023e3 <free+0x206>
		uint32 tmp = ULastGap;
  802387:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80238c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80238f:	83 ec 0c             	sub    $0xc,%esp
  802392:	ff 75 d4             	pushl  -0x2c(%ebp)
  802395:	e8 39 fa ff ff       	call   801dd3 <ugetaddr>
  80239a:	83 c4 10             	add    $0x10,%esp
  80239d:	89 c2                	mov    %eax,%edx
  80239f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023a2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023a9:	01 c2                	add    %eax,%edx
  8023ab:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8023b0:	39 c2                	cmp    %eax,%edx
  8023b2:	75 40                	jne    8023f4 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8023b4:	83 ec 0c             	sub    $0xc,%esp
  8023b7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8023ba:	e8 14 fa ff ff       	call   801dd3 <ugetaddr>
  8023bf:	83 c4 10             	add    $0x10,%esp
  8023c2:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8023c7:	83 ec 0c             	sub    $0xc,%esp
  8023ca:	ff 75 d4             	pushl  -0x2c(%ebp)
  8023cd:	e8 11 fa ff ff       	call   801de3 <uremgap>
  8023d2:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8023d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023d8:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8023df:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8023e3:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8023e8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8023ed:	75 98                	jne    802387 <free+0x1aa>
  8023ef:	eb 04                	jmp    8023f5 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8023f1:	90                   	nop
  8023f2:	eb 01                	jmp    8023f5 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8023f4:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8023f5:	c9                   	leave  
  8023f6:	c3                   	ret    

008023f7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8023f7:	55                   	push   %ebp
  8023f8:	89 e5                	mov    %esp,%ebp
  8023fa:	83 ec 38             	sub    $0x38,%esp
  8023fd:	8b 45 10             	mov    0x10(%ebp),%eax
  802400:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802403:	e8 6d f9 ff ff       	call   801d75 <uheap_init>
	if (size == 0) return NULL ;
  802408:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80240c:	75 0a                	jne    802418 <smalloc+0x21>
  80240e:	b8 00 00 00 00       	mov    $0x0,%eax
  802413:	e9 93 00 00 00       	jmp    8024ab <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802418:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80241f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802422:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802425:	01 d0                	add    %edx,%eax
  802427:	48                   	dec    %eax
  802428:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80242b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80242e:	ba 00 00 00 00       	mov    $0x0,%edx
  802433:	f7 75 f4             	divl   -0xc(%ebp)
  802436:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802439:	29 d0                	sub    %edx,%eax
  80243b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80243e:	83 ec 0c             	sub    $0xc,%esp
  802441:	ff 75 ec             	pushl  -0x14(%ebp)
  802444:	e8 4a fb ff ff       	call   801f93 <malloc>
  802449:	83 c4 10             	add    $0x10,%esp
  80244c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80244f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802453:	75 07                	jne    80245c <smalloc+0x65>
  802455:	b8 00 00 00 00       	mov    $0x0,%eax
  80245a:	eb 4f                	jmp    8024ab <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80245c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802460:	ff 75 e8             	pushl  -0x18(%ebp)
  802463:	50                   	push   %eax
  802464:	ff 75 0c             	pushl  0xc(%ebp)
  802467:	ff 75 08             	pushl  0x8(%ebp)
  80246a:	e8 87 03 00 00       	call   8027f6 <sys_create_shared_object>
  80246f:	83 c4 10             	add    $0x10,%esp
  802472:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802475:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802479:	7f 15                	jg     802490 <smalloc+0x99>
		free(va);
  80247b:	83 ec 0c             	sub    $0xc,%esp
  80247e:	ff 75 e8             	pushl  -0x18(%ebp)
  802481:	e8 57 fd ff ff       	call   8021dd <free>
  802486:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802489:	b8 00 00 00 00       	mov    $0x0,%eax
  80248e:	eb 1b                	jmp    8024ab <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802490:	83 ec 0c             	sub    $0xc,%esp
  802493:	ff 75 e8             	pushl  -0x18(%ebp)
  802496:	e8 19 f9 ff ff       	call   801db4 <ugetindex>
  80249b:	83 c4 10             	add    $0x10,%esp
  80249e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8024a1:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8024a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
  8024b0:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024b3:	e8 bd f8 ff ff       	call   801d75 <uheap_init>
	//==============================================================
	int size = 0;
  8024b8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8024bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c2:	83 ec 04             	sub    $0x4,%esp
  8024c5:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8024c8:	52                   	push   %edx
  8024c9:	ff 75 0c             	pushl  0xc(%ebp)
  8024cc:	50                   	push   %eax
  8024cd:	e8 4e 03 00 00       	call   802820 <sys_get_share_info>
  8024d2:	83 c4 10             	add    $0x10,%esp
  8024d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8024d8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8024dc:	7f 0a                	jg     8024e8 <sget+0x3b>
  8024de:	b8 00 00 00 00       	mov    $0x0,%eax
  8024e3:	e9 91 00 00 00       	jmp    802579 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8024e8:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8024ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f2:	89 c2                	mov    %eax,%edx
  8024f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f7:	01 d0                	add    %edx,%eax
  8024f9:	48                   	dec    %eax
  8024fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802500:	ba 00 00 00 00       	mov    $0x0,%edx
  802505:	f7 75 f0             	divl   -0x10(%ebp)
  802508:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80250b:	29 d0                	sub    %edx,%eax
  80250d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802510:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802513:	83 ec 0c             	sub    $0xc,%esp
  802516:	50                   	push   %eax
  802517:	e8 77 fa ff ff       	call   801f93 <malloc>
  80251c:	83 c4 10             	add    $0x10,%esp
  80251f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802522:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802526:	75 07                	jne    80252f <sget+0x82>
  802528:	b8 00 00 00 00       	mov    $0x0,%eax
  80252d:	eb 4a                	jmp    802579 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80252f:	83 ec 08             	sub    $0x8,%esp
  802532:	ff 75 e8             	pushl  -0x18(%ebp)
  802535:	ff 75 f4             	pushl  -0xc(%ebp)
  802538:	e8 01 03 00 00       	call   80283e <sys_get_shared_object>
  80253d:	83 c4 10             	add    $0x10,%esp
  802540:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802543:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802547:	74 15                	je     80255e <sget+0xb1>
		free(va);
  802549:	83 ec 0c             	sub    $0xc,%esp
  80254c:	ff 75 e8             	pushl  -0x18(%ebp)
  80254f:	e8 89 fc ff ff       	call   8021dd <free>
  802554:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802557:	b8 00 00 00 00       	mov    $0x0,%eax
  80255c:	eb 1b                	jmp    802579 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80255e:	83 ec 0c             	sub    $0xc,%esp
  802561:	ff 75 e8             	pushl  -0x18(%ebp)
  802564:	e8 4b f8 ff ff       	call   801db4 <ugetindex>
  802569:	83 c4 10             	add    $0x10,%esp
  80256c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80256f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802576:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802579:	c9                   	leave  
  80257a:	c3                   	ret    

0080257b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80257b:	55                   	push   %ebp
  80257c:	89 e5                	mov    %esp,%ebp
  80257e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802581:	8b 45 08             	mov    0x8(%ebp),%eax
  802584:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802587:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80258a:	85 c0                	test   %eax,%eax
  80258c:	79 6b                	jns    8025f9 <sfree+0x7e>
  80258e:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802593:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802596:	73 61                	jae    8025f9 <sfree+0x7e>
  802598:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259b:	25 ff 0f 00 00       	and    $0xfff,%eax
  8025a0:	85 c0                	test   %eax,%eax
  8025a2:	75 55                	jne    8025f9 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8025a4:	ff 75 08             	pushl  0x8(%ebp)
  8025a7:	e8 08 f8 ff ff       	call   801db4 <ugetindex>
  8025ac:	83 c4 04             	add    $0x4,%esp
  8025af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8025b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b5:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8025bc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8025bf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8025c3:	74 37                	je     8025fc <sfree+0x81>
  8025c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c8:	83 ec 08             	sub    $0x8,%esp
  8025cb:	ff 75 08             	pushl  0x8(%ebp)
  8025ce:	50                   	push   %eax
  8025cf:	e8 87 02 00 00       	call   80285b <sys_delete_shared_object>
  8025d4:	83 c4 10             	add    $0x10,%esp
  8025d7:	85 c0                	test   %eax,%eax
  8025d9:	75 21                	jne    8025fc <sfree+0x81>
	Shared_ID[i]=0;
  8025db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025de:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8025e5:	00 00 00 00 
	free(virtual_address);
  8025e9:	83 ec 0c             	sub    $0xc,%esp
  8025ec:	ff 75 08             	pushl  0x8(%ebp)
  8025ef:	e8 e9 fb ff ff       	call   8021dd <free>
  8025f4:	83 c4 10             	add    $0x10,%esp
  8025f7:	eb 04                	jmp    8025fd <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8025f9:	90                   	nop
  8025fa:	eb 01                	jmp    8025fd <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8025fc:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8025fd:	c9                   	leave  
  8025fe:	c3                   	ret    

008025ff <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8025ff:	55                   	push   %ebp
  802600:	89 e5                	mov    %esp,%ebp
  802602:	57                   	push   %edi
  802603:	56                   	push   %esi
  802604:	53                   	push   %ebx
  802605:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802608:	8b 45 08             	mov    0x8(%ebp),%eax
  80260b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80260e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802611:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802614:	8b 7d 18             	mov    0x18(%ebp),%edi
  802617:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80261a:	cd 30                	int    $0x30
  80261c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80261f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802622:	83 c4 10             	add    $0x10,%esp
  802625:	5b                   	pop    %ebx
  802626:	5e                   	pop    %esi
  802627:	5f                   	pop    %edi
  802628:	5d                   	pop    %ebp
  802629:	c3                   	ret    

0080262a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80262a:	55                   	push   %ebp
  80262b:	89 e5                	mov    %esp,%ebp
  80262d:	83 ec 04             	sub    $0x4,%esp
  802630:	8b 45 10             	mov    0x10(%ebp),%eax
  802633:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802636:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802639:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80263d:	8b 45 08             	mov    0x8(%ebp),%eax
  802640:	6a 00                	push   $0x0
  802642:	51                   	push   %ecx
  802643:	52                   	push   %edx
  802644:	ff 75 0c             	pushl  0xc(%ebp)
  802647:	50                   	push   %eax
  802648:	6a 00                	push   $0x0
  80264a:	e8 b0 ff ff ff       	call   8025ff <syscall>
  80264f:	83 c4 18             	add    $0x18,%esp
}
  802652:	90                   	nop
  802653:	c9                   	leave  
  802654:	c3                   	ret    

00802655 <sys_cgetc>:

int
sys_cgetc(void)
{
  802655:	55                   	push   %ebp
  802656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 02                	push   $0x2
  802664:	e8 96 ff ff ff       	call   8025ff <syscall>
  802669:	83 c4 18             	add    $0x18,%esp
}
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802671:	6a 00                	push   $0x0
  802673:	6a 00                	push   $0x0
  802675:	6a 00                	push   $0x0
  802677:	6a 00                	push   $0x0
  802679:	6a 00                	push   $0x0
  80267b:	6a 03                	push   $0x3
  80267d:	e8 7d ff ff ff       	call   8025ff <syscall>
  802682:	83 c4 18             	add    $0x18,%esp
}
  802685:	90                   	nop
  802686:	c9                   	leave  
  802687:	c3                   	ret    

00802688 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802688:	55                   	push   %ebp
  802689:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	6a 04                	push   $0x4
  802697:	e8 63 ff ff ff       	call   8025ff <syscall>
  80269c:	83 c4 18             	add    $0x18,%esp
}
  80269f:	90                   	nop
  8026a0:	c9                   	leave  
  8026a1:	c3                   	ret    

008026a2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8026a2:	55                   	push   %ebp
  8026a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8026a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	52                   	push   %edx
  8026b2:	50                   	push   %eax
  8026b3:	6a 08                	push   $0x8
  8026b5:	e8 45 ff ff ff       	call   8025ff <syscall>
  8026ba:	83 c4 18             	add    $0x18,%esp
}
  8026bd:	c9                   	leave  
  8026be:	c3                   	ret    

008026bf <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026bf:	55                   	push   %ebp
  8026c0:	89 e5                	mov    %esp,%ebp
  8026c2:	56                   	push   %esi
  8026c3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026c4:	8b 75 18             	mov    0x18(%ebp),%esi
  8026c7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026ca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d3:	56                   	push   %esi
  8026d4:	53                   	push   %ebx
  8026d5:	51                   	push   %ecx
  8026d6:	52                   	push   %edx
  8026d7:	50                   	push   %eax
  8026d8:	6a 09                	push   $0x9
  8026da:	e8 20 ff ff ff       	call   8025ff <syscall>
  8026df:	83 c4 18             	add    $0x18,%esp
}
  8026e2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026e5:	5b                   	pop    %ebx
  8026e6:	5e                   	pop    %esi
  8026e7:	5d                   	pop    %ebp
  8026e8:	c3                   	ret    

008026e9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8026e9:	55                   	push   %ebp
  8026ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	ff 75 08             	pushl  0x8(%ebp)
  8026f7:	6a 0a                	push   $0xa
  8026f9:	e8 01 ff ff ff       	call   8025ff <syscall>
  8026fe:	83 c4 18             	add    $0x18,%esp
}
  802701:	c9                   	leave  
  802702:	c3                   	ret    

00802703 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802703:	55                   	push   %ebp
  802704:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802706:	6a 00                	push   $0x0
  802708:	6a 00                	push   $0x0
  80270a:	6a 00                	push   $0x0
  80270c:	ff 75 0c             	pushl  0xc(%ebp)
  80270f:	ff 75 08             	pushl  0x8(%ebp)
  802712:	6a 0b                	push   $0xb
  802714:	e8 e6 fe ff ff       	call   8025ff <syscall>
  802719:	83 c4 18             	add    $0x18,%esp
}
  80271c:	c9                   	leave  
  80271d:	c3                   	ret    

0080271e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80271e:	55                   	push   %ebp
  80271f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 0c                	push   $0xc
  80272d:	e8 cd fe ff ff       	call   8025ff <syscall>
  802732:	83 c4 18             	add    $0x18,%esp
}
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 0d                	push   $0xd
  802746:	e8 b4 fe ff ff       	call   8025ff <syscall>
  80274b:	83 c4 18             	add    $0x18,%esp
}
  80274e:	c9                   	leave  
  80274f:	c3                   	ret    

00802750 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802750:	55                   	push   %ebp
  802751:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802753:	6a 00                	push   $0x0
  802755:	6a 00                	push   $0x0
  802757:	6a 00                	push   $0x0
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 0e                	push   $0xe
  80275f:	e8 9b fe ff ff       	call   8025ff <syscall>
  802764:	83 c4 18             	add    $0x18,%esp
}
  802767:	c9                   	leave  
  802768:	c3                   	ret    

00802769 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802769:	55                   	push   %ebp
  80276a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	6a 0f                	push   $0xf
  802778:	e8 82 fe ff ff       	call   8025ff <syscall>
  80277d:	83 c4 18             	add    $0x18,%esp
}
  802780:	c9                   	leave  
  802781:	c3                   	ret    

00802782 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802782:	55                   	push   %ebp
  802783:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	ff 75 08             	pushl  0x8(%ebp)
  802790:	6a 10                	push   $0x10
  802792:	e8 68 fe ff ff       	call   8025ff <syscall>
  802797:	83 c4 18             	add    $0x18,%esp
}
  80279a:	c9                   	leave  
  80279b:	c3                   	ret    

0080279c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80279c:	55                   	push   %ebp
  80279d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 00                	push   $0x0
  8027a7:	6a 00                	push   $0x0
  8027a9:	6a 11                	push   $0x11
  8027ab:	e8 4f fe ff ff       	call   8025ff <syscall>
  8027b0:	83 c4 18             	add    $0x18,%esp
}
  8027b3:	90                   	nop
  8027b4:	c9                   	leave  
  8027b5:	c3                   	ret    

008027b6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8027b6:	55                   	push   %ebp
  8027b7:	89 e5                	mov    %esp,%ebp
  8027b9:	83 ec 04             	sub    $0x4,%esp
  8027bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027c2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 00                	push   $0x0
  8027cc:	6a 00                	push   $0x0
  8027ce:	50                   	push   %eax
  8027cf:	6a 01                	push   $0x1
  8027d1:	e8 29 fe ff ff       	call   8025ff <syscall>
  8027d6:	83 c4 18             	add    $0x18,%esp
}
  8027d9:	90                   	nop
  8027da:	c9                   	leave  
  8027db:	c3                   	ret    

008027dc <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027dc:	55                   	push   %ebp
  8027dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 14                	push   $0x14
  8027eb:	e8 0f fe ff ff       	call   8025ff <syscall>
  8027f0:	83 c4 18             	add    $0x18,%esp
}
  8027f3:	90                   	nop
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
  8027f9:	83 ec 04             	sub    $0x4,%esp
  8027fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ff:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802802:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802805:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802809:	8b 45 08             	mov    0x8(%ebp),%eax
  80280c:	6a 00                	push   $0x0
  80280e:	51                   	push   %ecx
  80280f:	52                   	push   %edx
  802810:	ff 75 0c             	pushl  0xc(%ebp)
  802813:	50                   	push   %eax
  802814:	6a 15                	push   $0x15
  802816:	e8 e4 fd ff ff       	call   8025ff <syscall>
  80281b:	83 c4 18             	add    $0x18,%esp
}
  80281e:	c9                   	leave  
  80281f:	c3                   	ret    

00802820 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802820:	55                   	push   %ebp
  802821:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802823:	8b 55 10             	mov    0x10(%ebp),%edx
  802826:	8b 45 0c             	mov    0xc(%ebp),%eax
  802829:	6a 00                	push   $0x0
  80282b:	6a 00                	push   $0x0
  80282d:	52                   	push   %edx
  80282e:	50                   	push   %eax
  80282f:	ff 75 08             	pushl  0x8(%ebp)
  802832:	6a 16                	push   $0x16
  802834:	e8 c6 fd ff ff       	call   8025ff <syscall>
  802839:	83 c4 18             	add    $0x18,%esp
}
  80283c:	c9                   	leave  
  80283d:	c3                   	ret    

0080283e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80283e:	55                   	push   %ebp
  80283f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802841:	8b 55 0c             	mov    0xc(%ebp),%edx
  802844:	8b 45 08             	mov    0x8(%ebp),%eax
  802847:	6a 00                	push   $0x0
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	52                   	push   %edx
  80284e:	50                   	push   %eax
  80284f:	6a 17                	push   $0x17
  802851:	e8 a9 fd ff ff       	call   8025ff <syscall>
  802856:	83 c4 18             	add    $0x18,%esp
}
  802859:	c9                   	leave  
  80285a:	c3                   	ret    

0080285b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80285b:	55                   	push   %ebp
  80285c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80285e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802861:	8b 45 08             	mov    0x8(%ebp),%eax
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	52                   	push   %edx
  80286b:	50                   	push   %eax
  80286c:	6a 18                	push   $0x18
  80286e:	e8 8c fd ff ff       	call   8025ff <syscall>
  802873:	83 c4 18             	add    $0x18,%esp
}
  802876:	c9                   	leave  
  802877:	c3                   	ret    

00802878 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802878:	55                   	push   %ebp
  802879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80287b:	8b 45 08             	mov    0x8(%ebp),%eax
  80287e:	6a 00                	push   $0x0
  802880:	ff 75 14             	pushl  0x14(%ebp)
  802883:	ff 75 10             	pushl  0x10(%ebp)
  802886:	ff 75 0c             	pushl  0xc(%ebp)
  802889:	50                   	push   %eax
  80288a:	6a 19                	push   $0x19
  80288c:	e8 6e fd ff ff       	call   8025ff <syscall>
  802891:	83 c4 18             	add    $0x18,%esp
}
  802894:	c9                   	leave  
  802895:	c3                   	ret    

00802896 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802896:	55                   	push   %ebp
  802897:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802899:	8b 45 08             	mov    0x8(%ebp),%eax
  80289c:	6a 00                	push   $0x0
  80289e:	6a 00                	push   $0x0
  8028a0:	6a 00                	push   $0x0
  8028a2:	6a 00                	push   $0x0
  8028a4:	50                   	push   %eax
  8028a5:	6a 1a                	push   $0x1a
  8028a7:	e8 53 fd ff ff       	call   8025ff <syscall>
  8028ac:	83 c4 18             	add    $0x18,%esp
}
  8028af:	90                   	nop
  8028b0:	c9                   	leave  
  8028b1:	c3                   	ret    

008028b2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028b2:	55                   	push   %ebp
  8028b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	50                   	push   %eax
  8028c1:	6a 1b                	push   $0x1b
  8028c3:	e8 37 fd ff ff       	call   8025ff <syscall>
  8028c8:	83 c4 18             	add    $0x18,%esp
}
  8028cb:	c9                   	leave  
  8028cc:	c3                   	ret    

008028cd <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028cd:	55                   	push   %ebp
  8028ce:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 05                	push   $0x5
  8028dc:	e8 1e fd ff ff       	call   8025ff <syscall>
  8028e1:	83 c4 18             	add    $0x18,%esp
}
  8028e4:	c9                   	leave  
  8028e5:	c3                   	ret    

008028e6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8028e6:	55                   	push   %ebp
  8028e7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8028e9:	6a 00                	push   $0x0
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 06                	push   $0x6
  8028f5:	e8 05 fd ff ff       	call   8025ff <syscall>
  8028fa:	83 c4 18             	add    $0x18,%esp
}
  8028fd:	c9                   	leave  
  8028fe:	c3                   	ret    

008028ff <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8028ff:	55                   	push   %ebp
  802900:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802902:	6a 00                	push   $0x0
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	6a 00                	push   $0x0
  80290c:	6a 07                	push   $0x7
  80290e:	e8 ec fc ff ff       	call   8025ff <syscall>
  802913:	83 c4 18             	add    $0x18,%esp
}
  802916:	c9                   	leave  
  802917:	c3                   	ret    

00802918 <sys_exit_env>:


void sys_exit_env(void)
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80291b:	6a 00                	push   $0x0
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 00                	push   $0x0
  802925:	6a 1c                	push   $0x1c
  802927:	e8 d3 fc ff ff       	call   8025ff <syscall>
  80292c:	83 c4 18             	add    $0x18,%esp
}
  80292f:	90                   	nop
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	ff 75 10             	pushl  0x10(%ebp)
  80293c:	ff 75 0c             	pushl  0xc(%ebp)
  80293f:	ff 75 08             	pushl  0x8(%ebp)
  802942:	6a 13                	push   $0x13
  802944:	e8 b6 fc ff ff       	call   8025ff <syscall>
  802949:	83 c4 18             	add    $0x18,%esp
	return ;
  80294c:	90                   	nop
}
  80294d:	c9                   	leave  
  80294e:	c3                   	ret    

0080294f <sys_rcr2>:
uint32 sys_rcr2()
{
  80294f:	55                   	push   %ebp
  802950:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802952:	6a 00                	push   $0x0
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	6a 00                	push   $0x0
  80295a:	6a 00                	push   $0x0
  80295c:	6a 1e                	push   $0x1e
  80295e:	e8 9c fc ff ff       	call   8025ff <syscall>
  802963:	83 c4 18             	add    $0x18,%esp
}
  802966:	c9                   	leave  
  802967:	c3                   	ret    

00802968 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802968:	55                   	push   %ebp
  802969:	89 e5                	mov    %esp,%ebp
  80296b:	83 ec 04             	sub    $0x4,%esp
  80296e:	8b 45 08             	mov    0x8(%ebp),%eax
  802971:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802974:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	50                   	push   %eax
  802981:	6a 1f                	push   $0x1f
  802983:	e8 77 fc ff ff       	call   8025ff <syscall>
  802988:	83 c4 18             	add    $0x18,%esp
	return ;
  80298b:	90                   	nop
}
  80298c:	c9                   	leave  
  80298d:	c3                   	ret    

0080298e <rsttst>:
void rsttst()
{
  80298e:	55                   	push   %ebp
  80298f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802991:	6a 00                	push   $0x0
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 00                	push   $0x0
  80299b:	6a 21                	push   $0x21
  80299d:	e8 5d fc ff ff       	call   8025ff <syscall>
  8029a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8029a5:	90                   	nop
}
  8029a6:	c9                   	leave  
  8029a7:	c3                   	ret    

008029a8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8029a8:	55                   	push   %ebp
  8029a9:	89 e5                	mov    %esp,%ebp
  8029ab:	83 ec 04             	sub    $0x4,%esp
  8029ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8029b1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029b4:	8b 55 18             	mov    0x18(%ebp),%edx
  8029b7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029bb:	52                   	push   %edx
  8029bc:	50                   	push   %eax
  8029bd:	ff 75 10             	pushl  0x10(%ebp)
  8029c0:	ff 75 0c             	pushl  0xc(%ebp)
  8029c3:	ff 75 08             	pushl  0x8(%ebp)
  8029c6:	6a 20                	push   $0x20
  8029c8:	e8 32 fc ff ff       	call   8025ff <syscall>
  8029cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8029d0:	90                   	nop
}
  8029d1:	c9                   	leave  
  8029d2:	c3                   	ret    

008029d3 <chktst>:
void chktst(uint32 n)
{
  8029d3:	55                   	push   %ebp
  8029d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029d6:	6a 00                	push   $0x0
  8029d8:	6a 00                	push   $0x0
  8029da:	6a 00                	push   $0x0
  8029dc:	6a 00                	push   $0x0
  8029de:	ff 75 08             	pushl  0x8(%ebp)
  8029e1:	6a 22                	push   $0x22
  8029e3:	e8 17 fc ff ff       	call   8025ff <syscall>
  8029e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8029eb:	90                   	nop
}
  8029ec:	c9                   	leave  
  8029ed:	c3                   	ret    

008029ee <inctst>:

void inctst()
{
  8029ee:	55                   	push   %ebp
  8029ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8029f1:	6a 00                	push   $0x0
  8029f3:	6a 00                	push   $0x0
  8029f5:	6a 00                	push   $0x0
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	6a 23                	push   $0x23
  8029fd:	e8 fd fb ff ff       	call   8025ff <syscall>
  802a02:	83 c4 18             	add    $0x18,%esp
	return ;
  802a05:	90                   	nop
}
  802a06:	c9                   	leave  
  802a07:	c3                   	ret    

00802a08 <gettst>:
uint32 gettst()
{
  802a08:	55                   	push   %ebp
  802a09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a0b:	6a 00                	push   $0x0
  802a0d:	6a 00                	push   $0x0
  802a0f:	6a 00                	push   $0x0
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	6a 24                	push   $0x24
  802a17:	e8 e3 fb ff ff       	call   8025ff <syscall>
  802a1c:	83 c4 18             	add    $0x18,%esp
}
  802a1f:	c9                   	leave  
  802a20:	c3                   	ret    

00802a21 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a21:	55                   	push   %ebp
  802a22:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a24:	6a 00                	push   $0x0
  802a26:	6a 00                	push   $0x0
  802a28:	6a 00                	push   $0x0
  802a2a:	6a 00                	push   $0x0
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 25                	push   $0x25
  802a30:	e8 ca fb ff ff       	call   8025ff <syscall>
  802a35:	83 c4 18             	add    $0x18,%esp
  802a38:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802a3d:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802a42:	c9                   	leave  
  802a43:	c3                   	ret    

00802a44 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a44:	55                   	push   %ebp
  802a45:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a47:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4a:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a4f:	6a 00                	push   $0x0
  802a51:	6a 00                	push   $0x0
  802a53:	6a 00                	push   $0x0
  802a55:	6a 00                	push   $0x0
  802a57:	ff 75 08             	pushl  0x8(%ebp)
  802a5a:	6a 26                	push   $0x26
  802a5c:	e8 9e fb ff ff       	call   8025ff <syscall>
  802a61:	83 c4 18             	add    $0x18,%esp
	return ;
  802a64:	90                   	nop
}
  802a65:	c9                   	leave  
  802a66:	c3                   	ret    

00802a67 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a67:	55                   	push   %ebp
  802a68:	89 e5                	mov    %esp,%ebp
  802a6a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a6b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a6e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a71:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a74:	8b 45 08             	mov    0x8(%ebp),%eax
  802a77:	6a 00                	push   $0x0
  802a79:	53                   	push   %ebx
  802a7a:	51                   	push   %ecx
  802a7b:	52                   	push   %edx
  802a7c:	50                   	push   %eax
  802a7d:	6a 27                	push   $0x27
  802a7f:	e8 7b fb ff ff       	call   8025ff <syscall>
  802a84:	83 c4 18             	add    $0x18,%esp
}
  802a87:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802a8a:	c9                   	leave  
  802a8b:	c3                   	ret    

00802a8c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802a8c:	55                   	push   %ebp
  802a8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802a8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a92:	8b 45 08             	mov    0x8(%ebp),%eax
  802a95:	6a 00                	push   $0x0
  802a97:	6a 00                	push   $0x0
  802a99:	6a 00                	push   $0x0
  802a9b:	52                   	push   %edx
  802a9c:	50                   	push   %eax
  802a9d:	6a 28                	push   $0x28
  802a9f:	e8 5b fb ff ff       	call   8025ff <syscall>
  802aa4:	83 c4 18             	add    $0x18,%esp
}
  802aa7:	c9                   	leave  
  802aa8:	c3                   	ret    

00802aa9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802aa9:	55                   	push   %ebp
  802aaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802aac:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802aaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab5:	6a 00                	push   $0x0
  802ab7:	51                   	push   %ecx
  802ab8:	ff 75 10             	pushl  0x10(%ebp)
  802abb:	52                   	push   %edx
  802abc:	50                   	push   %eax
  802abd:	6a 29                	push   $0x29
  802abf:	e8 3b fb ff ff       	call   8025ff <syscall>
  802ac4:	83 c4 18             	add    $0x18,%esp
}
  802ac7:	c9                   	leave  
  802ac8:	c3                   	ret    

00802ac9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802ac9:	55                   	push   %ebp
  802aca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802acc:	6a 00                	push   $0x0
  802ace:	6a 00                	push   $0x0
  802ad0:	ff 75 10             	pushl  0x10(%ebp)
  802ad3:	ff 75 0c             	pushl  0xc(%ebp)
  802ad6:	ff 75 08             	pushl  0x8(%ebp)
  802ad9:	6a 12                	push   $0x12
  802adb:	e8 1f fb ff ff       	call   8025ff <syscall>
  802ae0:	83 c4 18             	add    $0x18,%esp
	return ;
  802ae3:	90                   	nop
}
  802ae4:	c9                   	leave  
  802ae5:	c3                   	ret    

00802ae6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802ae6:	55                   	push   %ebp
  802ae7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ae9:	8b 55 0c             	mov    0xc(%ebp),%edx
  802aec:	8b 45 08             	mov    0x8(%ebp),%eax
  802aef:	6a 00                	push   $0x0
  802af1:	6a 00                	push   $0x0
  802af3:	6a 00                	push   $0x0
  802af5:	52                   	push   %edx
  802af6:	50                   	push   %eax
  802af7:	6a 2a                	push   $0x2a
  802af9:	e8 01 fb ff ff       	call   8025ff <syscall>
  802afe:	83 c4 18             	add    $0x18,%esp
	return;
  802b01:	90                   	nop
}
  802b02:	c9                   	leave  
  802b03:	c3                   	ret    

00802b04 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b04:	55                   	push   %ebp
  802b05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b07:	6a 00                	push   $0x0
  802b09:	6a 00                	push   $0x0
  802b0b:	6a 00                	push   $0x0
  802b0d:	6a 00                	push   $0x0
  802b0f:	6a 00                	push   $0x0
  802b11:	6a 2b                	push   $0x2b
  802b13:	e8 e7 fa ff ff       	call   8025ff <syscall>
  802b18:	83 c4 18             	add    $0x18,%esp
}
  802b1b:	c9                   	leave  
  802b1c:	c3                   	ret    

00802b1d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b1d:	55                   	push   %ebp
  802b1e:	89 e5                	mov    %esp,%ebp
  802b20:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b23:	83 ec 04             	sub    $0x4,%esp
  802b26:	68 5b 42 80 00       	push   $0x80425b
  802b2b:	68 0a 01 00 00       	push   $0x10a
  802b30:	68 6b 42 80 00       	push   $0x80426b
  802b35:	e8 80 de ff ff       	call   8009ba <_panic>

00802b3a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b3a:	55                   	push   %ebp
  802b3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b3d:	6a 00                	push   $0x0
  802b3f:	6a 00                	push   $0x0
  802b41:	6a 00                	push   $0x0
  802b43:	ff 75 0c             	pushl  0xc(%ebp)
  802b46:	ff 75 08             	pushl  0x8(%ebp)
  802b49:	6a 33                	push   $0x33
  802b4b:	e8 af fa ff ff       	call   8025ff <syscall>
  802b50:	83 c4 18             	add    $0x18,%esp
	return;
  802b53:	90                   	nop
}
  802b54:	c9                   	leave  
  802b55:	c3                   	ret    

00802b56 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b56:	55                   	push   %ebp
  802b57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b59:	6a 00                	push   $0x0
  802b5b:	6a 00                	push   $0x0
  802b5d:	6a 00                	push   $0x0
  802b5f:	ff 75 0c             	pushl  0xc(%ebp)
  802b62:	ff 75 08             	pushl  0x8(%ebp)
  802b65:	6a 34                	push   $0x34
  802b67:	e8 93 fa ff ff       	call   8025ff <syscall>
  802b6c:	83 c4 18             	add    $0x18,%esp
	return ;
  802b6f:	90                   	nop
}
  802b70:	c9                   	leave  
  802b71:	c3                   	ret    

00802b72 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b72:	55                   	push   %ebp
  802b73:	89 e5                	mov    %esp,%ebp
  802b75:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b78:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802b7f:	eb 36                	jmp    802bb7 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802b81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b84:	c1 e0 04             	shl    $0x4,%eax
  802b87:	05 60 50 80 00       	add    $0x805060,%eax
  802b8c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b95:	c1 e0 04             	shl    $0x4,%eax
  802b98:	05 64 50 80 00       	add    $0x805064,%eax
  802b9d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ba3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ba6:	c1 e0 04             	shl    $0x4,%eax
  802ba9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bb4:	ff 45 fc             	incl   -0x4(%ebp)
  802bb7:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802bbb:	7e c4                	jle    802b81 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802bbd:	90                   	nop
  802bbe:	c9                   	leave  
  802bbf:	c3                   	ret    

00802bc0 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802bc0:	55                   	push   %ebp
  802bc1:	89 e5                	mov    %esp,%ebp
  802bc3:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bc6:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bcd:	eb 24                	jmp    802bf3 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bd2:	c1 e0 04             	shl    $0x4,%eax
  802bd5:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bda:	8b 00                	mov    (%eax),%eax
  802bdc:	83 ec 04             	sub    $0x4,%esp
  802bdf:	50                   	push   %eax
  802be0:	ff 75 f4             	pushl  -0xc(%ebp)
  802be3:	68 7c 42 80 00       	push   $0x80427c
  802be8:	e8 9b e0 ff ff       	call   800c88 <cprintf>
  802bed:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bf0:	ff 45 f4             	incl   -0xc(%ebp)
  802bf3:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802bf7:	7e d6                	jle    802bcf <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802bf9:	90                   	nop
  802bfa:	c9                   	leave  
  802bfb:	c3                   	ret    

00802bfc <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802bfc:	55                   	push   %ebp
  802bfd:	89 e5                	mov    %esp,%ebp
  802bff:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c02:	8b 45 08             	mov    0x8(%ebp),%eax
  802c05:	83 e8 0a             	sub    $0xa,%eax
  802c08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c14:	8a 00                	mov    (%eax),%al
  802c16:	0f b6 c0             	movzbl %al,%eax
  802c19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802c1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c1f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c24:	88 c1                	mov    %al,%cl
  802c26:	d3 e2                	shl    %cl,%edx
  802c28:	89 d0                	mov    %edx,%eax

}
  802c2a:	c9                   	leave  
  802c2b:	c3                   	ret    

00802c2c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c2c:	55                   	push   %ebp
  802c2d:	89 e5                	mov    %esp,%ebp
  802c2f:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c32:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c36:	75 0a                	jne    802c42 <alloc_block+0x16>
  802c38:	b8 00 00 00 00       	mov    $0x0,%eax
  802c3d:	e9 9e 04 00 00       	jmp    8030e0 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c42:	8b 45 08             	mov    0x8(%ebp),%eax
  802c45:	83 c0 0a             	add    $0xa,%eax
  802c48:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c4b:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c52:	eb 1e                	jmp    802c72 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c57:	ba 01 00 00 00       	mov    $0x1,%edx
  802c5c:	88 c1                	mov    %al,%cl
  802c5e:	d3 e2                	shl    %cl,%edx
  802c60:	89 d0                	mov    %edx,%eax
  802c62:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802c65:	72 08                	jb     802c6f <alloc_block+0x43>
			level=i;
  802c67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c6d:	eb 09                	jmp    802c78 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c6f:	ff 45 f0             	incl   -0x10(%ebp)
  802c72:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c76:	7e dc                	jle    802c54 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802c78:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802c7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c82:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802c85:	eb 23                	jmp    802caa <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802c87:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c8a:	c1 e0 04             	shl    $0x4,%eax
  802c8d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c92:	8b 00                	mov    (%eax),%eax
  802c94:	85 c0                	test   %eax,%eax
  802c96:	74 0f                	je     802ca7 <alloc_block+0x7b>
			found = 1;
  802c98:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802c9f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ca2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802ca5:	eb 09                	jmp    802cb0 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ca7:	ff 45 e4             	incl   -0x1c(%ebp)
  802caa:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802cae:	7e d7                	jle    802c87 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802cb0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802cb4:	0f 85 4e 03 00 00    	jne    803008 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802cba:	e8 46 f2 ff ff       	call   801f05 <create_buddy_space>
  802cbf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802cc2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802cc6:	75 0a                	jne    802cd2 <alloc_block+0xa6>
  802cc8:	b8 00 00 00 00       	mov    $0x0,%eax
  802ccd:	e9 0e 04 00 00       	jmp    8030e0 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802cd2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cd5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802cd8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cdb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802cde:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ce1:	05 00 08 00 00       	add    $0x800,%eax
  802ce6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ce9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cec:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802cef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cf2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802cf6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cf9:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802cfc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d03:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d06:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d09:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d0d:	75 14                	jne    802d23 <alloc_block+0xf7>
  802d0f:	83 ec 04             	sub    $0x4,%esp
  802d12:	68 8c 42 80 00       	push   $0x80428c
  802d17:	6a 5a                	push   $0x5a
  802d19:	68 af 42 80 00       	push   $0x8042af
  802d1e:	e8 97 dc ff ff       	call   8009ba <_panic>
  802d23:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802d29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d2c:	89 50 02             	mov    %edx,0x2(%eax)
  802d2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d32:	8b 40 02             	mov    0x2(%eax),%eax
  802d35:	85 c0                	test   %eax,%eax
  802d37:	74 0d                	je     802d46 <alloc_block+0x11a>
  802d39:	a1 10 51 80 00       	mov    0x805110,%eax
  802d3e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d41:	89 50 06             	mov    %edx,0x6(%eax)
  802d44:	eb 08                	jmp    802d4e <alloc_block+0x122>
  802d46:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d49:	a3 14 51 80 00       	mov    %eax,0x805114
  802d4e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d51:	a3 10 51 80 00       	mov    %eax,0x805110
  802d56:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d59:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d60:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802d65:	40                   	inc    %eax
  802d66:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802d6b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d6f:	75 14                	jne    802d85 <alloc_block+0x159>
  802d71:	83 ec 04             	sub    $0x4,%esp
  802d74:	68 8c 42 80 00       	push   $0x80428c
  802d79:	6a 5b                	push   $0x5b
  802d7b:	68 af 42 80 00       	push   $0x8042af
  802d80:	e8 35 dc ff ff       	call   8009ba <_panic>
  802d85:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802d8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d8e:	89 50 02             	mov    %edx,0x2(%eax)
  802d91:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d94:	8b 40 02             	mov    0x2(%eax),%eax
  802d97:	85 c0                	test   %eax,%eax
  802d99:	74 0d                	je     802da8 <alloc_block+0x17c>
  802d9b:	a1 10 51 80 00       	mov    0x805110,%eax
  802da0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802da3:	89 50 06             	mov    %edx,0x6(%eax)
  802da6:	eb 08                	jmp    802db0 <alloc_block+0x184>
  802da8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dab:	a3 14 51 80 00       	mov    %eax,0x805114
  802db0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db3:	a3 10 51 80 00       	mov    %eax,0x805110
  802db8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dbb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dc2:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802dc7:	40                   	inc    %eax
  802dc8:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802dcd:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802dd4:	e9 2f 02 00 00       	jmp    803008 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802dd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ddc:	c1 e0 04             	shl    $0x4,%eax
  802ddf:	05 60 50 80 00       	add    $0x805060,%eax
  802de4:	8b 00                	mov    (%eax),%eax
  802de6:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802de9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ded:	75 14                	jne    802e03 <alloc_block+0x1d7>
  802def:	83 ec 04             	sub    $0x4,%esp
  802df2:	68 c7 42 80 00       	push   $0x8042c7
  802df7:	6a 62                	push   $0x62
  802df9:	68 af 42 80 00       	push   $0x8042af
  802dfe:	e8 b7 db ff ff       	call   8009ba <_panic>
  802e03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e06:	8b 40 02             	mov    0x2(%eax),%eax
  802e09:	85 c0                	test   %eax,%eax
  802e0b:	74 11                	je     802e1e <alloc_block+0x1f2>
  802e0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e10:	8b 40 02             	mov    0x2(%eax),%eax
  802e13:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e16:	8b 52 06             	mov    0x6(%edx),%edx
  802e19:	89 50 06             	mov    %edx,0x6(%eax)
  802e1c:	eb 14                	jmp    802e32 <alloc_block+0x206>
  802e1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e21:	8b 40 06             	mov    0x6(%eax),%eax
  802e24:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e27:	c1 e2 04             	shl    $0x4,%edx
  802e2a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e30:	89 02                	mov    %eax,(%edx)
  802e32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e35:	8b 40 06             	mov    0x6(%eax),%eax
  802e38:	85 c0                	test   %eax,%eax
  802e3a:	74 11                	je     802e4d <alloc_block+0x221>
  802e3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e3f:	8b 40 06             	mov    0x6(%eax),%eax
  802e42:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e45:	8b 52 02             	mov    0x2(%edx),%edx
  802e48:	89 50 02             	mov    %edx,0x2(%eax)
  802e4b:	eb 14                	jmp    802e61 <alloc_block+0x235>
  802e4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e50:	8b 40 02             	mov    0x2(%eax),%eax
  802e53:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e56:	c1 e2 04             	shl    $0x4,%edx
  802e59:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e5f:	89 02                	mov    %eax,(%edx)
  802e61:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e64:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e6b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e6e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e78:	c1 e0 04             	shl    $0x4,%eax
  802e7b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e80:	8b 00                	mov    (%eax),%eax
  802e82:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e88:	c1 e0 04             	shl    $0x4,%eax
  802e8b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e90:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802e92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e95:	48                   	dec    %eax
  802e96:	ba 01 00 00 00       	mov    $0x1,%edx
  802e9b:	88 c1                	mov    %al,%cl
  802e9d:	d3 e2                	shl    %cl,%edx
  802e9f:	89 d0                	mov    %edx,%eax
  802ea1:	89 c2                	mov    %eax,%edx
  802ea3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea6:	31 d0                	xor    %edx,%eax
  802ea8:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802eab:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eae:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802eb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eb7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802eba:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ebc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ebf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ec3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802eca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ecd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ed3:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ed5:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ed9:	75 14                	jne    802eef <alloc_block+0x2c3>
  802edb:	83 ec 04             	sub    $0x4,%esp
  802ede:	68 8c 42 80 00       	push   $0x80428c
  802ee3:	6a 69                	push   $0x69
  802ee5:	68 af 42 80 00       	push   $0x8042af
  802eea:	e8 cb da ff ff       	call   8009ba <_panic>
  802eef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef2:	48                   	dec    %eax
  802ef3:	c1 e0 04             	shl    $0x4,%eax
  802ef6:	05 60 50 80 00       	add    $0x805060,%eax
  802efb:	8b 10                	mov    (%eax),%edx
  802efd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f00:	89 50 02             	mov    %edx,0x2(%eax)
  802f03:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f06:	8b 40 02             	mov    0x2(%eax),%eax
  802f09:	85 c0                	test   %eax,%eax
  802f0b:	74 16                	je     802f23 <alloc_block+0x2f7>
  802f0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f10:	48                   	dec    %eax
  802f11:	c1 e0 04             	shl    $0x4,%eax
  802f14:	05 60 50 80 00       	add    $0x805060,%eax
  802f19:	8b 00                	mov    (%eax),%eax
  802f1b:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802f1e:	89 50 06             	mov    %edx,0x6(%eax)
  802f21:	eb 12                	jmp    802f35 <alloc_block+0x309>
  802f23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f26:	48                   	dec    %eax
  802f27:	c1 e0 04             	shl    $0x4,%eax
  802f2a:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802f30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f33:	89 02                	mov    %eax,(%edx)
  802f35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f38:	48                   	dec    %eax
  802f39:	c1 e0 04             	shl    $0x4,%eax
  802f3c:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802f42:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f45:	89 02                	mov    %eax,(%edx)
  802f47:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f4a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f54:	48                   	dec    %eax
  802f55:	89 c2                	mov    %eax,%edx
  802f57:	c1 e2 04             	shl    $0x4,%edx
  802f5a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f60:	8b 12                	mov    (%edx),%edx
  802f62:	42                   	inc    %edx
  802f63:	c1 e0 04             	shl    $0x4,%eax
  802f66:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f6b:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802f6d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f71:	75 14                	jne    802f87 <alloc_block+0x35b>
  802f73:	83 ec 04             	sub    $0x4,%esp
  802f76:	68 8c 42 80 00       	push   $0x80428c
  802f7b:	6a 6a                	push   $0x6a
  802f7d:	68 af 42 80 00       	push   $0x8042af
  802f82:	e8 33 da ff ff       	call   8009ba <_panic>
  802f87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f8a:	48                   	dec    %eax
  802f8b:	c1 e0 04             	shl    $0x4,%eax
  802f8e:	05 60 50 80 00       	add    $0x805060,%eax
  802f93:	8b 10                	mov    (%eax),%edx
  802f95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f98:	89 50 02             	mov    %edx,0x2(%eax)
  802f9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f9e:	8b 40 02             	mov    0x2(%eax),%eax
  802fa1:	85 c0                	test   %eax,%eax
  802fa3:	74 16                	je     802fbb <alloc_block+0x38f>
  802fa5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fa8:	48                   	dec    %eax
  802fa9:	c1 e0 04             	shl    $0x4,%eax
  802fac:	05 60 50 80 00       	add    $0x805060,%eax
  802fb1:	8b 00                	mov    (%eax),%eax
  802fb3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802fb6:	89 50 06             	mov    %edx,0x6(%eax)
  802fb9:	eb 12                	jmp    802fcd <alloc_block+0x3a1>
  802fbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fbe:	48                   	dec    %eax
  802fbf:	c1 e0 04             	shl    $0x4,%eax
  802fc2:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802fc8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fcb:	89 02                	mov    %eax,(%edx)
  802fcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fd0:	48                   	dec    %eax
  802fd1:	c1 e0 04             	shl    $0x4,%eax
  802fd4:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802fda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fdd:	89 02                	mov    %eax,(%edx)
  802fdf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fe2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fec:	48                   	dec    %eax
  802fed:	89 c2                	mov    %eax,%edx
  802fef:	c1 e2 04             	shl    $0x4,%edx
  802ff2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ff8:	8b 12                	mov    (%edx),%edx
  802ffa:	42                   	inc    %edx
  802ffb:	c1 e0 04             	shl    $0x4,%eax
  802ffe:	05 6c 50 80 00       	add    $0x80506c,%eax
  803003:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803005:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803008:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80300b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80300e:	0f 87 c5 fd ff ff    	ja     802dd9 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803014:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803017:	c1 e0 04             	shl    $0x4,%eax
  80301a:	05 60 50 80 00       	add    $0x805060,%eax
  80301f:	8b 00                	mov    (%eax),%eax
  803021:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803024:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803028:	75 14                	jne    80303e <alloc_block+0x412>
  80302a:	83 ec 04             	sub    $0x4,%esp
  80302d:	68 c7 42 80 00       	push   $0x8042c7
  803032:	6a 6e                	push   $0x6e
  803034:	68 af 42 80 00       	push   $0x8042af
  803039:	e8 7c d9 ff ff       	call   8009ba <_panic>
  80303e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803041:	8b 40 02             	mov    0x2(%eax),%eax
  803044:	85 c0                	test   %eax,%eax
  803046:	74 11                	je     803059 <alloc_block+0x42d>
  803048:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80304b:	8b 40 02             	mov    0x2(%eax),%eax
  80304e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803051:	8b 52 06             	mov    0x6(%edx),%edx
  803054:	89 50 06             	mov    %edx,0x6(%eax)
  803057:	eb 14                	jmp    80306d <alloc_block+0x441>
  803059:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80305c:	8b 40 06             	mov    0x6(%eax),%eax
  80305f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803062:	c1 e2 04             	shl    $0x4,%edx
  803065:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80306b:	89 02                	mov    %eax,(%edx)
  80306d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803070:	8b 40 06             	mov    0x6(%eax),%eax
  803073:	85 c0                	test   %eax,%eax
  803075:	74 11                	je     803088 <alloc_block+0x45c>
  803077:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80307a:	8b 40 06             	mov    0x6(%eax),%eax
  80307d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803080:	8b 52 02             	mov    0x2(%edx),%edx
  803083:	89 50 02             	mov    %edx,0x2(%eax)
  803086:	eb 14                	jmp    80309c <alloc_block+0x470>
  803088:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80308b:	8b 40 02             	mov    0x2(%eax),%eax
  80308e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803091:	c1 e2 04             	shl    $0x4,%edx
  803094:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80309a:	89 02                	mov    %eax,(%edx)
  80309c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80309f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030a9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030b3:	c1 e0 04             	shl    $0x4,%eax
  8030b6:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030bb:	8b 00                	mov    (%eax),%eax
  8030bd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030c3:	c1 e0 04             	shl    $0x4,%eax
  8030c6:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030cb:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8030cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030d0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8030d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030d7:	83 c0 0a             	add    $0xa,%eax
  8030da:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8030dd:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8030e0:	c9                   	leave  
  8030e1:	c3                   	ret    

008030e2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8030e2:	55                   	push   %ebp
  8030e3:	89 e5                	mov    %esp,%ebp
  8030e5:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8030e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030eb:	83 e8 0a             	sub    $0xa,%eax
  8030ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8030f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8030f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fa:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030fe:	e9 1a 01 00 00       	jmp    80321d <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803103:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803106:	83 c0 0a             	add    $0xa,%eax
  803109:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80310c:	ff 75 ec             	pushl  -0x14(%ebp)
  80310f:	e8 e8 fa ff ff       	call   802bfc <get_block_size>
  803114:	83 c4 04             	add    $0x4,%esp
  803117:	33 45 f4             	xor    -0xc(%ebp),%eax
  80311a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80311d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803120:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803123:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803126:	8a 40 01             	mov    0x1(%eax),%al
  803129:	3c 01                	cmp    $0x1,%al
  80312b:	0f 85 f9 00 00 00    	jne    80322a <free_block+0x148>
  803131:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803134:	8a 10                	mov    (%eax),%dl
  803136:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803139:	8a 00                	mov    (%eax),%al
  80313b:	38 c2                	cmp    %al,%dl
  80313d:	0f 85 e7 00 00 00    	jne    80322a <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803143:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803146:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803149:	73 06                	jae    803151 <free_block+0x6f>
  80314b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803151:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803155:	75 17                	jne    80316e <free_block+0x8c>
  803157:	83 ec 04             	sub    $0x4,%esp
  80315a:	68 c7 42 80 00       	push   $0x8042c7
  80315f:	68 83 00 00 00       	push   $0x83
  803164:	68 af 42 80 00       	push   $0x8042af
  803169:	e8 4c d8 ff ff       	call   8009ba <_panic>
  80316e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803171:	8b 40 02             	mov    0x2(%eax),%eax
  803174:	85 c0                	test   %eax,%eax
  803176:	74 11                	je     803189 <free_block+0xa7>
  803178:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80317b:	8b 40 02             	mov    0x2(%eax),%eax
  80317e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803181:	8b 52 06             	mov    0x6(%edx),%edx
  803184:	89 50 06             	mov    %edx,0x6(%eax)
  803187:	eb 19                	jmp    8031a2 <free_block+0xc0>
  803189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80318c:	8a 00                	mov    (%eax),%al
  80318e:	0f b6 d0             	movzbl %al,%edx
  803191:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803194:	8b 40 06             	mov    0x6(%eax),%eax
  803197:	c1 e2 04             	shl    $0x4,%edx
  80319a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8031a0:	89 02                	mov    %eax,(%edx)
  8031a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a5:	8b 40 06             	mov    0x6(%eax),%eax
  8031a8:	85 c0                	test   %eax,%eax
  8031aa:	74 11                	je     8031bd <free_block+0xdb>
  8031ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031af:	8b 40 06             	mov    0x6(%eax),%eax
  8031b2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031b5:	8b 52 02             	mov    0x2(%edx),%edx
  8031b8:	89 50 02             	mov    %edx,0x2(%eax)
  8031bb:	eb 19                	jmp    8031d6 <free_block+0xf4>
  8031bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031c0:	8a 00                	mov    (%eax),%al
  8031c2:	0f b6 d0             	movzbl %al,%edx
  8031c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031c8:	8b 40 02             	mov    0x2(%eax),%eax
  8031cb:	c1 e2 04             	shl    $0x4,%edx
  8031ce:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8031d4:	89 02                	mov    %eax,(%edx)
  8031d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031d9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ed:	8a 00                	mov    (%eax),%al
  8031ef:	0f b6 c0             	movzbl %al,%eax
  8031f2:	89 c2                	mov    %eax,%edx
  8031f4:	c1 e2 04             	shl    $0x4,%edx
  8031f7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031fd:	8b 12                	mov    (%edx),%edx
  8031ff:	4a                   	dec    %edx
  803200:	c1 e0 04             	shl    $0x4,%eax
  803203:	05 6c 50 80 00       	add    $0x80506c,%eax
  803208:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80320a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80320d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803210:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803213:	8a 00                	mov    (%eax),%al
  803215:	8d 50 01             	lea    0x1(%eax),%edx
  803218:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80321b:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80321d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803220:	8a 00                	mov    (%eax),%al
  803222:	3c 0b                	cmp    $0xb,%al
  803224:	0f 86 d9 fe ff ff    	jbe    803103 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80322a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322d:	8a 00                	mov    (%eax),%al
  80322f:	3c 0b                	cmp    $0xb,%al
  803231:	76 1c                	jbe    80324f <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803233:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803236:	83 c0 0a             	add    $0xa,%eax
  803239:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80323c:	83 ec 0c             	sub    $0xc,%esp
  80323f:	ff 75 e0             	pushl  -0x20(%ebp)
  803242:	e8 08 ed ff ff       	call   801f4f <delete_buddy_space>
  803247:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80324a:	e9 af 00 00 00       	jmp    8032fe <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80324f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803253:	75 17                	jne    80326c <free_block+0x18a>
  803255:	83 ec 04             	sub    $0x4,%esp
  803258:	68 8c 42 80 00       	push   $0x80428c
  80325d:	68 8d 00 00 00       	push   $0x8d
  803262:	68 af 42 80 00       	push   $0x8042af
  803267:	e8 4e d7 ff ff       	call   8009ba <_panic>
  80326c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80326f:	8a 00                	mov    (%eax),%al
  803271:	0f b6 c0             	movzbl %al,%eax
  803274:	c1 e0 04             	shl    $0x4,%eax
  803277:	05 60 50 80 00       	add    $0x805060,%eax
  80327c:	8b 10                	mov    (%eax),%edx
  80327e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803281:	89 50 02             	mov    %edx,0x2(%eax)
  803284:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803287:	8b 40 02             	mov    0x2(%eax),%eax
  80328a:	85 c0                	test   %eax,%eax
  80328c:	74 1a                	je     8032a8 <free_block+0x1c6>
  80328e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803291:	8a 00                	mov    (%eax),%al
  803293:	0f b6 c0             	movzbl %al,%eax
  803296:	c1 e0 04             	shl    $0x4,%eax
  803299:	05 60 50 80 00       	add    $0x805060,%eax
  80329e:	8b 00                	mov    (%eax),%eax
  8032a0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032a3:	89 50 06             	mov    %edx,0x6(%eax)
  8032a6:	eb 16                	jmp    8032be <free_block+0x1dc>
  8032a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ab:	8a 00                	mov    (%eax),%al
  8032ad:	0f b6 c0             	movzbl %al,%eax
  8032b0:	c1 e0 04             	shl    $0x4,%eax
  8032b3:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8032b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032bc:	89 02                	mov    %eax,(%edx)
  8032be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032c1:	8a 00                	mov    (%eax),%al
  8032c3:	0f b6 c0             	movzbl %al,%eax
  8032c6:	c1 e0 04             	shl    $0x4,%eax
  8032c9:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8032cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032d2:	89 02                	mov    %eax,(%edx)
  8032d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e1:	8a 00                	mov    (%eax),%al
  8032e3:	0f b6 c0             	movzbl %al,%eax
  8032e6:	89 c2                	mov    %eax,%edx
  8032e8:	c1 e2 04             	shl    $0x4,%edx
  8032eb:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032f1:	8b 12                	mov    (%edx),%edx
  8032f3:	42                   	inc    %edx
  8032f4:	c1 e0 04             	shl    $0x4,%eax
  8032f7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032fc:	89 10                	mov    %edx,(%eax)
}
  8032fe:	90                   	nop
  8032ff:	c9                   	leave  
  803300:	c3                   	ret    

00803301 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803301:	55                   	push   %ebp
  803302:	89 e5                	mov    %esp,%ebp
  803304:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  803307:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80330b:	75 13                	jne    803320 <realloc_block+0x1f>
  80330d:	83 ec 0c             	sub    $0xc,%esp
  803310:	ff 75 0c             	pushl  0xc(%ebp)
  803313:	e8 14 f9 ff ff       	call   802c2c <alloc_block>
  803318:	83 c4 10             	add    $0x10,%esp
  80331b:	e9 a7 03 00 00       	jmp    8036c7 <realloc_block+0x3c6>
	if(newSize==0){
  803320:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803324:	75 18                	jne    80333e <realloc_block+0x3d>
		free_block(va);
  803326:	83 ec 0c             	sub    $0xc,%esp
  803329:	ff 75 08             	pushl  0x8(%ebp)
  80332c:	e8 b1 fd ff ff       	call   8030e2 <free_block>
  803331:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803334:	b8 00 00 00 00       	mov    $0x0,%eax
  803339:	e9 89 03 00 00       	jmp    8036c7 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80333e:	8b 45 08             	mov    0x8(%ebp),%eax
  803341:	83 e8 0a             	sub    $0xa,%eax
  803344:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803347:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80334a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80334d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803350:	83 c0 0a             	add    $0xa,%eax
  803353:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803356:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80335d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803364:	eb 1e                	jmp    803384 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803366:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803369:	ba 01 00 00 00       	mov    $0x1,%edx
  80336e:	88 c1                	mov    %al,%cl
  803370:	d3 e2                	shl    %cl,%edx
  803372:	89 d0                	mov    %edx,%eax
  803374:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803377:	72 08                	jb     803381 <realloc_block+0x80>
			needed_level=i;
  803379:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80337c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80337f:	eb 09                	jmp    80338a <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803381:	ff 45 f0             	incl   -0x10(%ebp)
  803384:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803388:	7e dc                	jle    803366 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80338a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80338e:	75 0a                	jne    80339a <realloc_block+0x99>
  803390:	b8 00 00 00 00       	mov    $0x0,%eax
  803395:	e9 2d 03 00 00       	jmp    8036c7 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80339a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80339d:	8a 00                	mov    (%eax),%al
  80339f:	0f b6 c0             	movzbl %al,%eax
  8033a2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033a5:	0f 8c 0b 01 00 00    	jl     8034b6 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8033ab:	e9 ed 00 00 00       	jmp    80349d <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8033b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033b3:	8a 00                	mov    (%eax),%al
  8033b5:	0f b6 c0             	movzbl %al,%eax
  8033b8:	48                   	dec    %eax
  8033b9:	ba 01 00 00 00       	mov    $0x1,%edx
  8033be:	88 c1                	mov    %al,%cl
  8033c0:	d3 e2                	shl    %cl,%edx
  8033c2:	89 d0                	mov    %edx,%eax
  8033c4:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8033c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8033ca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033cd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8033d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d3:	8a 00                	mov    (%eax),%al
  8033d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8033d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033db:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8033dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e0:	8a 10                	mov    (%eax),%dl
  8033e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033e5:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8033e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033ea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8033ee:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8033f2:	75 17                	jne    80340b <realloc_block+0x10a>
  8033f4:	83 ec 04             	sub    $0x4,%esp
  8033f7:	68 8c 42 80 00       	push   $0x80428c
  8033fc:	68 b4 00 00 00       	push   $0xb4
  803401:	68 af 42 80 00       	push   $0x8042af
  803406:	e8 af d5 ff ff       	call   8009ba <_panic>
  80340b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80340e:	8a 00                	mov    (%eax),%al
  803410:	0f b6 c0             	movzbl %al,%eax
  803413:	c1 e0 04             	shl    $0x4,%eax
  803416:	05 60 50 80 00       	add    $0x805060,%eax
  80341b:	8b 10                	mov    (%eax),%edx
  80341d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803420:	89 50 02             	mov    %edx,0x2(%eax)
  803423:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803426:	8b 40 02             	mov    0x2(%eax),%eax
  803429:	85 c0                	test   %eax,%eax
  80342b:	74 1a                	je     803447 <realloc_block+0x146>
  80342d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803430:	8a 00                	mov    (%eax),%al
  803432:	0f b6 c0             	movzbl %al,%eax
  803435:	c1 e0 04             	shl    $0x4,%eax
  803438:	05 60 50 80 00       	add    $0x805060,%eax
  80343d:	8b 00                	mov    (%eax),%eax
  80343f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803442:	89 50 06             	mov    %edx,0x6(%eax)
  803445:	eb 16                	jmp    80345d <realloc_block+0x15c>
  803447:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80344a:	8a 00                	mov    (%eax),%al
  80344c:	0f b6 c0             	movzbl %al,%eax
  80344f:	c1 e0 04             	shl    $0x4,%eax
  803452:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803458:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80345b:	89 02                	mov    %eax,(%edx)
  80345d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803460:	8a 00                	mov    (%eax),%al
  803462:	0f b6 c0             	movzbl %al,%eax
  803465:	c1 e0 04             	shl    $0x4,%eax
  803468:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80346e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803471:	89 02                	mov    %eax,(%edx)
  803473:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803476:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80347d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803480:	8a 00                	mov    (%eax),%al
  803482:	0f b6 c0             	movzbl %al,%eax
  803485:	89 c2                	mov    %eax,%edx
  803487:	c1 e2 04             	shl    $0x4,%edx
  80348a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803490:	8b 12                	mov    (%edx),%edx
  803492:	42                   	inc    %edx
  803493:	c1 e0 04             	shl    $0x4,%eax
  803496:	05 6c 50 80 00       	add    $0x80506c,%eax
  80349b:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80349d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034a0:	8a 00                	mov    (%eax),%al
  8034a2:	0f b6 c0             	movzbl %al,%eax
  8034a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034a8:	0f 8f 02 ff ff ff    	jg     8033b0 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8034ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b1:	e9 11 02 00 00       	jmp    8036c7 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8034b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034b9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8034bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034bf:	8a 00                	mov    (%eax),%al
  8034c1:	0f b6 c0             	movzbl %al,%eax
  8034c4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8034c7:	eb 42                	jmp    80350b <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8034c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8034d1:	88 c1                	mov    %al,%cl
  8034d3:	d3 e2                	shl    %cl,%edx
  8034d5:	89 d0                	mov    %edx,%eax
  8034d7:	33 45 ec             	xor    -0x14(%ebp),%eax
  8034da:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8034dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034e0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8034e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034e6:	8a 40 01             	mov    0x1(%eax),%al
  8034e9:	3c 01                	cmp    $0x1,%al
  8034eb:	75 26                	jne    803513 <realloc_block+0x212>
  8034ed:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034f0:	8a 00                	mov    (%eax),%al
  8034f2:	0f b6 c0             	movzbl %al,%eax
  8034f5:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8034f8:	75 19                	jne    803513 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8034fa:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034fd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803500:	73 06                	jae    803508 <realloc_block+0x207>
  803502:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803505:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803508:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80350b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80350e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803511:	7c b6                	jl     8034c9 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803513:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803516:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803519:	0f 85 56 01 00 00    	jne    803675 <realloc_block+0x374>
		check_address=address;
  80351f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803522:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803525:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803528:	8a 00                	mov    (%eax),%al
  80352a:	0f b6 c0             	movzbl %al,%eax
  80352d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803530:	e9 e4 00 00 00       	jmp    803619 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803535:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803538:	ba 01 00 00 00       	mov    $0x1,%edx
  80353d:	88 c1                	mov    %al,%cl
  80353f:	d3 e2                	shl    %cl,%edx
  803541:	89 d0                	mov    %edx,%eax
  803543:	33 45 ec             	xor    -0x14(%ebp),%eax
  803546:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803549:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80354c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80354f:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803553:	75 17                	jne    80356c <realloc_block+0x26b>
  803555:	83 ec 04             	sub    $0x4,%esp
  803558:	68 c7 42 80 00       	push   $0x8042c7
  80355d:	68 ca 00 00 00       	push   $0xca
  803562:	68 af 42 80 00       	push   $0x8042af
  803567:	e8 4e d4 ff ff       	call   8009ba <_panic>
  80356c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80356f:	8b 40 02             	mov    0x2(%eax),%eax
  803572:	85 c0                	test   %eax,%eax
  803574:	74 11                	je     803587 <realloc_block+0x286>
  803576:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803579:	8b 40 02             	mov    0x2(%eax),%eax
  80357c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80357f:	8b 52 06             	mov    0x6(%edx),%edx
  803582:	89 50 06             	mov    %edx,0x6(%eax)
  803585:	eb 19                	jmp    8035a0 <realloc_block+0x29f>
  803587:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80358a:	8a 00                	mov    (%eax),%al
  80358c:	0f b6 d0             	movzbl %al,%edx
  80358f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803592:	8b 40 06             	mov    0x6(%eax),%eax
  803595:	c1 e2 04             	shl    $0x4,%edx
  803598:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80359e:	89 02                	mov    %eax,(%edx)
  8035a0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035a3:	8b 40 06             	mov    0x6(%eax),%eax
  8035a6:	85 c0                	test   %eax,%eax
  8035a8:	74 11                	je     8035bb <realloc_block+0x2ba>
  8035aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035ad:	8b 40 06             	mov    0x6(%eax),%eax
  8035b0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8035b3:	8b 52 02             	mov    0x2(%edx),%edx
  8035b6:	89 50 02             	mov    %edx,0x2(%eax)
  8035b9:	eb 19                	jmp    8035d4 <realloc_block+0x2d3>
  8035bb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035be:	8a 00                	mov    (%eax),%al
  8035c0:	0f b6 d0             	movzbl %al,%edx
  8035c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035c6:	8b 40 02             	mov    0x2(%eax),%eax
  8035c9:	c1 e2 04             	shl    $0x4,%edx
  8035cc:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8035d2:	89 02                	mov    %eax,(%edx)
  8035d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035d7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8035de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035e1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035e8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035eb:	8a 00                	mov    (%eax),%al
  8035ed:	0f b6 c0             	movzbl %al,%eax
  8035f0:	89 c2                	mov    %eax,%edx
  8035f2:	c1 e2 04             	shl    $0x4,%edx
  8035f5:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8035fb:	8b 12                	mov    (%edx),%edx
  8035fd:	4a                   	dec    %edx
  8035fe:	c1 e0 04             	shl    $0x4,%eax
  803601:	05 6c 50 80 00       	add    $0x80506c,%eax
  803606:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803608:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80360b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80360e:	73 06                	jae    803616 <realloc_block+0x315>
  803610:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803613:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803616:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803619:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80361c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80361f:	0f 8c 10 ff ff ff    	jl     803535 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803625:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803628:	83 c0 0a             	add    $0xa,%eax
  80362b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80362e:	8b 45 08             	mov    0x8(%ebp),%eax
  803631:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803634:	74 23                	je     803659 <realloc_block+0x358>
  803636:	83 ec 0c             	sub    $0xc,%esp
  803639:	ff 75 08             	pushl  0x8(%ebp)
  80363c:	e8 bb f5 ff ff       	call   802bfc <get_block_size>
  803641:	83 c4 10             	add    $0x10,%esp
  803644:	83 e8 0a             	sub    $0xa,%eax
  803647:	83 ec 04             	sub    $0x4,%esp
  80364a:	50                   	push   %eax
  80364b:	ff 75 08             	pushl  0x8(%ebp)
  80364e:	ff 75 c0             	pushl  -0x40(%ebp)
  803651:	e8 1c e2 ff ff       	call   801872 <memmove>
  803656:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803659:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80365c:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80365f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803662:	88 c2                	mov    %al,%dl
  803664:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803667:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803669:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80366c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803670:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803673:	eb 52                	jmp    8036c7 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803675:	83 ec 0c             	sub    $0xc,%esp
  803678:	ff 75 0c             	pushl  0xc(%ebp)
  80367b:	e8 ac f5 ff ff       	call   802c2c <alloc_block>
  803680:	83 c4 10             	add    $0x10,%esp
  803683:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803686:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80368a:	74 36                	je     8036c2 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80368c:	83 ec 0c             	sub    $0xc,%esp
  80368f:	ff 75 08             	pushl  0x8(%ebp)
  803692:	e8 65 f5 ff ff       	call   802bfc <get_block_size>
  803697:	83 c4 10             	add    $0x10,%esp
  80369a:	83 e8 0a             	sub    $0xa,%eax
  80369d:	83 ec 04             	sub    $0x4,%esp
  8036a0:	50                   	push   %eax
  8036a1:	ff 75 08             	pushl  0x8(%ebp)
  8036a4:	ff 75 b8             	pushl  -0x48(%ebp)
  8036a7:	e8 4e e1 ff ff       	call   8017fa <memcpy>
  8036ac:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8036af:	83 ec 0c             	sub    $0xc,%esp
  8036b2:	ff 75 08             	pushl  0x8(%ebp)
  8036b5:	e8 28 fa ff ff       	call   8030e2 <free_block>
  8036ba:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8036bd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8036c0:	eb 05                	jmp    8036c7 <realloc_block+0x3c6>
	}
	return NULL;
  8036c2:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8036c7:	c9                   	leave  
  8036c8:	c3                   	ret    
  8036c9:	66 90                	xchg   %ax,%ax
  8036cb:	90                   	nop

008036cc <__udivdi3>:
  8036cc:	55                   	push   %ebp
  8036cd:	57                   	push   %edi
  8036ce:	56                   	push   %esi
  8036cf:	53                   	push   %ebx
  8036d0:	83 ec 1c             	sub    $0x1c,%esp
  8036d3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8036d7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8036db:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036df:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8036e3:	89 ca                	mov    %ecx,%edx
  8036e5:	89 f8                	mov    %edi,%eax
  8036e7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8036eb:	85 f6                	test   %esi,%esi
  8036ed:	75 2d                	jne    80371c <__udivdi3+0x50>
  8036ef:	39 cf                	cmp    %ecx,%edi
  8036f1:	77 65                	ja     803758 <__udivdi3+0x8c>
  8036f3:	89 fd                	mov    %edi,%ebp
  8036f5:	85 ff                	test   %edi,%edi
  8036f7:	75 0b                	jne    803704 <__udivdi3+0x38>
  8036f9:	b8 01 00 00 00       	mov    $0x1,%eax
  8036fe:	31 d2                	xor    %edx,%edx
  803700:	f7 f7                	div    %edi
  803702:	89 c5                	mov    %eax,%ebp
  803704:	31 d2                	xor    %edx,%edx
  803706:	89 c8                	mov    %ecx,%eax
  803708:	f7 f5                	div    %ebp
  80370a:	89 c1                	mov    %eax,%ecx
  80370c:	89 d8                	mov    %ebx,%eax
  80370e:	f7 f5                	div    %ebp
  803710:	89 cf                	mov    %ecx,%edi
  803712:	89 fa                	mov    %edi,%edx
  803714:	83 c4 1c             	add    $0x1c,%esp
  803717:	5b                   	pop    %ebx
  803718:	5e                   	pop    %esi
  803719:	5f                   	pop    %edi
  80371a:	5d                   	pop    %ebp
  80371b:	c3                   	ret    
  80371c:	39 ce                	cmp    %ecx,%esi
  80371e:	77 28                	ja     803748 <__udivdi3+0x7c>
  803720:	0f bd fe             	bsr    %esi,%edi
  803723:	83 f7 1f             	xor    $0x1f,%edi
  803726:	75 40                	jne    803768 <__udivdi3+0x9c>
  803728:	39 ce                	cmp    %ecx,%esi
  80372a:	72 0a                	jb     803736 <__udivdi3+0x6a>
  80372c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803730:	0f 87 9e 00 00 00    	ja     8037d4 <__udivdi3+0x108>
  803736:	b8 01 00 00 00       	mov    $0x1,%eax
  80373b:	89 fa                	mov    %edi,%edx
  80373d:	83 c4 1c             	add    $0x1c,%esp
  803740:	5b                   	pop    %ebx
  803741:	5e                   	pop    %esi
  803742:	5f                   	pop    %edi
  803743:	5d                   	pop    %ebp
  803744:	c3                   	ret    
  803745:	8d 76 00             	lea    0x0(%esi),%esi
  803748:	31 ff                	xor    %edi,%edi
  80374a:	31 c0                	xor    %eax,%eax
  80374c:	89 fa                	mov    %edi,%edx
  80374e:	83 c4 1c             	add    $0x1c,%esp
  803751:	5b                   	pop    %ebx
  803752:	5e                   	pop    %esi
  803753:	5f                   	pop    %edi
  803754:	5d                   	pop    %ebp
  803755:	c3                   	ret    
  803756:	66 90                	xchg   %ax,%ax
  803758:	89 d8                	mov    %ebx,%eax
  80375a:	f7 f7                	div    %edi
  80375c:	31 ff                	xor    %edi,%edi
  80375e:	89 fa                	mov    %edi,%edx
  803760:	83 c4 1c             	add    $0x1c,%esp
  803763:	5b                   	pop    %ebx
  803764:	5e                   	pop    %esi
  803765:	5f                   	pop    %edi
  803766:	5d                   	pop    %ebp
  803767:	c3                   	ret    
  803768:	bd 20 00 00 00       	mov    $0x20,%ebp
  80376d:	89 eb                	mov    %ebp,%ebx
  80376f:	29 fb                	sub    %edi,%ebx
  803771:	89 f9                	mov    %edi,%ecx
  803773:	d3 e6                	shl    %cl,%esi
  803775:	89 c5                	mov    %eax,%ebp
  803777:	88 d9                	mov    %bl,%cl
  803779:	d3 ed                	shr    %cl,%ebp
  80377b:	89 e9                	mov    %ebp,%ecx
  80377d:	09 f1                	or     %esi,%ecx
  80377f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803783:	89 f9                	mov    %edi,%ecx
  803785:	d3 e0                	shl    %cl,%eax
  803787:	89 c5                	mov    %eax,%ebp
  803789:	89 d6                	mov    %edx,%esi
  80378b:	88 d9                	mov    %bl,%cl
  80378d:	d3 ee                	shr    %cl,%esi
  80378f:	89 f9                	mov    %edi,%ecx
  803791:	d3 e2                	shl    %cl,%edx
  803793:	8b 44 24 08          	mov    0x8(%esp),%eax
  803797:	88 d9                	mov    %bl,%cl
  803799:	d3 e8                	shr    %cl,%eax
  80379b:	09 c2                	or     %eax,%edx
  80379d:	89 d0                	mov    %edx,%eax
  80379f:	89 f2                	mov    %esi,%edx
  8037a1:	f7 74 24 0c          	divl   0xc(%esp)
  8037a5:	89 d6                	mov    %edx,%esi
  8037a7:	89 c3                	mov    %eax,%ebx
  8037a9:	f7 e5                	mul    %ebp
  8037ab:	39 d6                	cmp    %edx,%esi
  8037ad:	72 19                	jb     8037c8 <__udivdi3+0xfc>
  8037af:	74 0b                	je     8037bc <__udivdi3+0xf0>
  8037b1:	89 d8                	mov    %ebx,%eax
  8037b3:	31 ff                	xor    %edi,%edi
  8037b5:	e9 58 ff ff ff       	jmp    803712 <__udivdi3+0x46>
  8037ba:	66 90                	xchg   %ax,%ax
  8037bc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8037c0:	89 f9                	mov    %edi,%ecx
  8037c2:	d3 e2                	shl    %cl,%edx
  8037c4:	39 c2                	cmp    %eax,%edx
  8037c6:	73 e9                	jae    8037b1 <__udivdi3+0xe5>
  8037c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8037cb:	31 ff                	xor    %edi,%edi
  8037cd:	e9 40 ff ff ff       	jmp    803712 <__udivdi3+0x46>
  8037d2:	66 90                	xchg   %ax,%ax
  8037d4:	31 c0                	xor    %eax,%eax
  8037d6:	e9 37 ff ff ff       	jmp    803712 <__udivdi3+0x46>
  8037db:	90                   	nop

008037dc <__umoddi3>:
  8037dc:	55                   	push   %ebp
  8037dd:	57                   	push   %edi
  8037de:	56                   	push   %esi
  8037df:	53                   	push   %ebx
  8037e0:	83 ec 1c             	sub    $0x1c,%esp
  8037e3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8037e7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8037eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037ef:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8037f3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8037f7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8037fb:	89 f3                	mov    %esi,%ebx
  8037fd:	89 fa                	mov    %edi,%edx
  8037ff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803803:	89 34 24             	mov    %esi,(%esp)
  803806:	85 c0                	test   %eax,%eax
  803808:	75 1a                	jne    803824 <__umoddi3+0x48>
  80380a:	39 f7                	cmp    %esi,%edi
  80380c:	0f 86 a2 00 00 00    	jbe    8038b4 <__umoddi3+0xd8>
  803812:	89 c8                	mov    %ecx,%eax
  803814:	89 f2                	mov    %esi,%edx
  803816:	f7 f7                	div    %edi
  803818:	89 d0                	mov    %edx,%eax
  80381a:	31 d2                	xor    %edx,%edx
  80381c:	83 c4 1c             	add    $0x1c,%esp
  80381f:	5b                   	pop    %ebx
  803820:	5e                   	pop    %esi
  803821:	5f                   	pop    %edi
  803822:	5d                   	pop    %ebp
  803823:	c3                   	ret    
  803824:	39 f0                	cmp    %esi,%eax
  803826:	0f 87 ac 00 00 00    	ja     8038d8 <__umoddi3+0xfc>
  80382c:	0f bd e8             	bsr    %eax,%ebp
  80382f:	83 f5 1f             	xor    $0x1f,%ebp
  803832:	0f 84 ac 00 00 00    	je     8038e4 <__umoddi3+0x108>
  803838:	bf 20 00 00 00       	mov    $0x20,%edi
  80383d:	29 ef                	sub    %ebp,%edi
  80383f:	89 fe                	mov    %edi,%esi
  803841:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803845:	89 e9                	mov    %ebp,%ecx
  803847:	d3 e0                	shl    %cl,%eax
  803849:	89 d7                	mov    %edx,%edi
  80384b:	89 f1                	mov    %esi,%ecx
  80384d:	d3 ef                	shr    %cl,%edi
  80384f:	09 c7                	or     %eax,%edi
  803851:	89 e9                	mov    %ebp,%ecx
  803853:	d3 e2                	shl    %cl,%edx
  803855:	89 14 24             	mov    %edx,(%esp)
  803858:	89 d8                	mov    %ebx,%eax
  80385a:	d3 e0                	shl    %cl,%eax
  80385c:	89 c2                	mov    %eax,%edx
  80385e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803862:	d3 e0                	shl    %cl,%eax
  803864:	89 44 24 04          	mov    %eax,0x4(%esp)
  803868:	8b 44 24 08          	mov    0x8(%esp),%eax
  80386c:	89 f1                	mov    %esi,%ecx
  80386e:	d3 e8                	shr    %cl,%eax
  803870:	09 d0                	or     %edx,%eax
  803872:	d3 eb                	shr    %cl,%ebx
  803874:	89 da                	mov    %ebx,%edx
  803876:	f7 f7                	div    %edi
  803878:	89 d3                	mov    %edx,%ebx
  80387a:	f7 24 24             	mull   (%esp)
  80387d:	89 c6                	mov    %eax,%esi
  80387f:	89 d1                	mov    %edx,%ecx
  803881:	39 d3                	cmp    %edx,%ebx
  803883:	0f 82 87 00 00 00    	jb     803910 <__umoddi3+0x134>
  803889:	0f 84 91 00 00 00    	je     803920 <__umoddi3+0x144>
  80388f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803893:	29 f2                	sub    %esi,%edx
  803895:	19 cb                	sbb    %ecx,%ebx
  803897:	89 d8                	mov    %ebx,%eax
  803899:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80389d:	d3 e0                	shl    %cl,%eax
  80389f:	89 e9                	mov    %ebp,%ecx
  8038a1:	d3 ea                	shr    %cl,%edx
  8038a3:	09 d0                	or     %edx,%eax
  8038a5:	89 e9                	mov    %ebp,%ecx
  8038a7:	d3 eb                	shr    %cl,%ebx
  8038a9:	89 da                	mov    %ebx,%edx
  8038ab:	83 c4 1c             	add    $0x1c,%esp
  8038ae:	5b                   	pop    %ebx
  8038af:	5e                   	pop    %esi
  8038b0:	5f                   	pop    %edi
  8038b1:	5d                   	pop    %ebp
  8038b2:	c3                   	ret    
  8038b3:	90                   	nop
  8038b4:	89 fd                	mov    %edi,%ebp
  8038b6:	85 ff                	test   %edi,%edi
  8038b8:	75 0b                	jne    8038c5 <__umoddi3+0xe9>
  8038ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8038bf:	31 d2                	xor    %edx,%edx
  8038c1:	f7 f7                	div    %edi
  8038c3:	89 c5                	mov    %eax,%ebp
  8038c5:	89 f0                	mov    %esi,%eax
  8038c7:	31 d2                	xor    %edx,%edx
  8038c9:	f7 f5                	div    %ebp
  8038cb:	89 c8                	mov    %ecx,%eax
  8038cd:	f7 f5                	div    %ebp
  8038cf:	89 d0                	mov    %edx,%eax
  8038d1:	e9 44 ff ff ff       	jmp    80381a <__umoddi3+0x3e>
  8038d6:	66 90                	xchg   %ax,%ax
  8038d8:	89 c8                	mov    %ecx,%eax
  8038da:	89 f2                	mov    %esi,%edx
  8038dc:	83 c4 1c             	add    $0x1c,%esp
  8038df:	5b                   	pop    %ebx
  8038e0:	5e                   	pop    %esi
  8038e1:	5f                   	pop    %edi
  8038e2:	5d                   	pop    %ebp
  8038e3:	c3                   	ret    
  8038e4:	3b 04 24             	cmp    (%esp),%eax
  8038e7:	72 06                	jb     8038ef <__umoddi3+0x113>
  8038e9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8038ed:	77 0f                	ja     8038fe <__umoddi3+0x122>
  8038ef:	89 f2                	mov    %esi,%edx
  8038f1:	29 f9                	sub    %edi,%ecx
  8038f3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8038f7:	89 14 24             	mov    %edx,(%esp)
  8038fa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038fe:	8b 44 24 04          	mov    0x4(%esp),%eax
  803902:	8b 14 24             	mov    (%esp),%edx
  803905:	83 c4 1c             	add    $0x1c,%esp
  803908:	5b                   	pop    %ebx
  803909:	5e                   	pop    %esi
  80390a:	5f                   	pop    %edi
  80390b:	5d                   	pop    %ebp
  80390c:	c3                   	ret    
  80390d:	8d 76 00             	lea    0x0(%esi),%esi
  803910:	2b 04 24             	sub    (%esp),%eax
  803913:	19 fa                	sbb    %edi,%edx
  803915:	89 d1                	mov    %edx,%ecx
  803917:	89 c6                	mov    %eax,%esi
  803919:	e9 71 ff ff ff       	jmp    80388f <__umoddi3+0xb3>
  80391e:	66 90                	xchg   %ax,%ax
  803920:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803924:	72 ea                	jb     803910 <__umoddi3+0x134>
  803926:	89 d9                	mov    %ebx,%ecx
  803928:	e9 62 ff ff ff       	jmp    80388f <__umoddi3+0xb3>
