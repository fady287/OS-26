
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
  800041:	e8 77 25 00 00       	call   8025bd <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 38 80 00       	push   $0x803840
  80004e:	e8 35 0c 00 00       	call   800c88 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 38 80 00       	push   $0x803842
  80005e:	e8 25 0c 00 00       	call   800c88 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 58 38 80 00       	push   $0x803858
  80006e:	e8 15 0c 00 00       	call   800c88 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 38 80 00       	push   $0x803842
  80007e:	e8 05 0c 00 00       	call   800c88 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 38 80 00       	push   $0x803840
  80008e:	e8 f5 0b 00 00       	call   800c88 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 70 38 80 00       	push   $0x803870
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
  8000d0:	e8 ad 1e 00 00       	call   801f82 <malloc>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 90 38 80 00       	push   $0x803890
  8000e3:	e8 a0 0b 00 00       	call   800c88 <cprintf>
  8000e8:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000eb:	83 ec 0c             	sub    $0xc,%esp
  8000ee:	68 b2 38 80 00       	push   $0x8038b2
  8000f3:	e8 90 0b 00 00       	call   800c88 <cprintf>
  8000f8:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000fb:	83 ec 0c             	sub    $0xc,%esp
  8000fe:	68 c0 38 80 00       	push   $0x8038c0
  800103:	e8 80 0b 00 00       	call   800c88 <cprintf>
  800108:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  80010b:	83 ec 0c             	sub    $0xc,%esp
  80010e:	68 cf 38 80 00       	push   $0x8038cf
  800113:	e8 70 0b 00 00       	call   800c88 <cprintf>
  800118:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 df 38 80 00       	push   $0x8038df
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
  800162:	e8 70 24 00 00       	call   8025d7 <sys_unlock_cons>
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
  8001d7:	e8 e1 23 00 00       	call   8025bd <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	68 e8 38 80 00       	push   $0x8038e8
  8001e4:	e8 9f 0a 00 00       	call   800c88 <cprintf>
  8001e9:	83 c4 10             	add    $0x10,%esp
			//PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ec:	e8 e6 23 00 00       	call   8025d7 <sys_unlock_cons>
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
  80020e:	68 1c 39 80 00       	push   $0x80391c
  800213:	6a 51                	push   $0x51
  800215:	68 3e 39 80 00       	push   $0x80393e
  80021a:	e8 9b 07 00 00       	call   8009ba <_panic>
		else
		{
//			sys_lock_cons();
			sys_lock_cons();
  80021f:	e8 99 23 00 00       	call   8025bd <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 58 39 80 00       	push   $0x803958
  80022c:	e8 57 0a 00 00       	call   800c88 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 8c 39 80 00       	push   $0x80398c
  80023c:	e8 47 0a 00 00       	call   800c88 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 c0 39 80 00       	push   $0x8039c0
  80024c:	e8 37 0a 00 00       	call   800c88 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800254:	e8 7e 23 00 00       	call   8025d7 <sys_unlock_cons>
		}

		//free(Elements) ;

//		sys_lock_cons();
		sys_lock_cons();
  800259:	e8 5f 23 00 00       	call   8025bd <sys_lock_cons>
		{
			Chose = 0 ;
  80025e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800262:	eb 42                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800264:	83 ec 0c             	sub    $0xc,%esp
  800267:	68 f2 39 80 00       	push   $0x8039f2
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
  8002b2:	e8 20 23 00 00       	call   8025d7 <sys_unlock_cons>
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
  800446:	68 40 38 80 00       	push   $0x803840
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
  800468:	68 10 3a 80 00       	push   $0x803a10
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
  800496:	68 15 3a 80 00       	push   $0x803a15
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
  80053c:	e8 41 1a 00 00       	call   801f82 <malloc>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800547:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054a:	c1 e0 02             	shl    $0x2,%eax
  80054d:	83 ec 0c             	sub    $0xc,%esp
  800550:	50                   	push   %eax
  800551:	e8 2c 1a 00 00       	call   801f82 <malloc>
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
  80070f:	e8 f1 1f 00 00       	call   802705 <sys_cputc>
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
  800720:	e8 7f 1e 00 00       	call   8025a4 <sys_cgetc>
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
  800749:	e8 e7 20 00 00       	call   802835 <sys_getenvindex>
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
  8007ba:	bb 97 3b 80 00       	mov    $0x803b97,%ebx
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
  8007f2:	e8 3e 22 00 00       	call   802a35 <sys_utilities>
  8007f7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007fa:	e8 be 1d 00 00       	call   8025bd <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 34 3a 80 00       	push   $0x803a34
  800807:	e8 7c 04 00 00       	call   800c88 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800812:	85 c0                	test   %eax,%eax
  800814:	74 58                	je     80086e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800816:	e8 38 22 00 00       	call   802a53 <sys_get_optimal_num_faults>
  80081b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	bb fb 3b 80 00       	mov    $0x803bfb,%ebx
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
  800851:	e8 df 21 00 00       	call   802a35 <sys_utilities>
  800856:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 dc             	pushl  -0x24(%ebp)
  80085f:	68 5c 3a 80 00       	push   $0x803a5c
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
  800889:	68 80 3a 80 00       	push   $0x803a80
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
  8008ba:	68 ac 3a 80 00       	push   $0x803aac
  8008bf:	e8 c4 03 00 00       	call   800c88 <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c7:	a1 24 50 80 00       	mov    0x805024,%eax
  8008cc:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	50                   	push   %eax
  8008d6:	68 09 3b 80 00       	push   $0x803b09
  8008db:	e8 a8 03 00 00       	call   800c88 <cprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e3:	83 ec 0c             	sub    $0xc,%esp
  8008e6:	68 22 3b 80 00       	push   $0x803b22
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
  800915:	68 3e 3b 80 00       	push   $0x803b3e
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
  80092e:	68 4d 3b 80 00       	push   $0x803b4d
  800933:	e8 50 03 00 00       	call   800c88 <cprintf>
  800938:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80093b:	a1 24 50 80 00       	mov    0x805024,%eax
  800940:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800946:	83 ec 08             	sub    $0x8,%esp
  800949:	50                   	push   %eax
  80094a:	68 54 3b 80 00       	push   $0x803b54
  80094f:	e8 34 03 00 00       	call   800c88 <cprintf>
  800954:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800957:	a1 24 50 80 00       	mov    0x805024,%eax
  80095c:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800962:	83 ec 08             	sub    $0x8,%esp
  800965:	50                   	push   %eax
  800966:	68 74 3b 80 00       	push   $0x803b74
  80096b:	e8 18 03 00 00       	call   800c88 <cprintf>
  800970:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800973:	83 ec 0c             	sub    $0xc,%esp
  800976:	68 34 3a 80 00       	push   $0x803a34
  80097b:	e8 08 03 00 00       	call   800c88 <cprintf>
  800980:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800983:	e8 4f 1c 00 00       	call   8025d7 <sys_unlock_cons>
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
  8009a1:	e8 5b 1e 00 00       	call   802801 <sys_destroy_env>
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
  8009b2:	e8 b0 1e 00 00       	call   802867 <sys_exit_env>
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
  8009db:	68 60 3c 80 00       	push   $0x803c60
  8009e0:	e8 a3 02 00 00       	call   800c88 <cprintf>
  8009e5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e8:	a1 04 50 80 00       	mov    0x805004,%eax
  8009ed:	83 ec 0c             	sub    $0xc,%esp
  8009f0:	ff 75 0c             	pushl  0xc(%ebp)
  8009f3:	ff 75 08             	pushl  0x8(%ebp)
  8009f6:	50                   	push   %eax
  8009f7:	68 68 3c 80 00       	push   $0x803c68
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
  800a1d:	68 90 3c 80 00       	push   $0x803c90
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
  800a4c:	68 94 3c 80 00       	push   $0x803c94
  800a51:	6a 26                	push   $0x26
  800a53:	68 e0 3c 80 00       	push   $0x803ce0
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
  800b21:	68 ec 3c 80 00       	push   $0x803cec
  800b26:	6a 3a                	push   $0x3a
  800b28:	68 e0 3c 80 00       	push   $0x803ce0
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
  800b94:	68 40 3d 80 00       	push   $0x803d40
  800b99:	6a 44                	push   $0x44
  800b9b:	68 e0 3c 80 00       	push   $0x803ce0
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
  800bf3:	e8 81 19 00 00       	call   802579 <sys_cputs>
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
  800c71:	e8 03 19 00 00       	call   802579 <sys_cputs>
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
  800d00:	e8 b8 18 00 00       	call   8025bd <sys_lock_cons>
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
  800d20:	e8 b2 18 00 00       	call   8025d7 <sys_unlock_cons>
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
  800d6a:	e8 5d 28 00 00       	call   8035cc <__udivdi3>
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
  800dba:	e8 1d 29 00 00       	call   8036dc <__umoddi3>
  800dbf:	83 c4 10             	add    $0x10,%esp
  800dc2:	05 b4 3f 80 00       	add    $0x803fb4,%eax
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
  800f15:	8b 04 85 d8 3f 80 00 	mov    0x803fd8(,%eax,4),%eax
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
  800ff6:	8b 34 9d 20 3e 80 00 	mov    0x803e20(,%ebx,4),%esi
  800ffd:	85 f6                	test   %esi,%esi
  800fff:	75 19                	jne    80101a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801001:	53                   	push   %ebx
  801002:	68 c5 3f 80 00       	push   $0x803fc5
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
  80101b:	68 ce 3f 80 00       	push   $0x803fce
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
  801048:	be d1 3f 80 00       	mov    $0x803fd1,%esi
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
  801373:	68 48 41 80 00       	push   $0x804148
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
  8013b5:	68 4b 41 80 00       	push   $0x80414b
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
  801466:	e8 52 11 00 00       	call   8025bd <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80146b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146f:	74 13                	je     801484 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801471:	83 ec 08             	sub    $0x8,%esp
  801474:	ff 75 08             	pushl  0x8(%ebp)
  801477:	68 48 41 80 00       	push   $0x804148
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
  8014b9:	68 4b 41 80 00       	push   $0x80414b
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
  801561:	e8 71 10 00 00       	call   8025d7 <sys_unlock_cons>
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
  801d84:	e8 38 0d 00 00       	call   802ac1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801d89:	e8 e2 0b 00 00       	call   802970 <sys_get_uheap_strategy>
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
  801de9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801df0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801df5:	74 1d                	je     801e14 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801df7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e01:	8b 55 08             	mov    0x8(%ebp),%edx
  801e04:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801e0b:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801e12:	eb 0f                	jmp    801e23 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801e14:	8b 45 08             	mov    0x8(%ebp),%eax
  801e17:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e1e:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801e23:	8b 45 08             	mov    0x8(%ebp),%eax
  801e26:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e2d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e32:	74 1d                	je     801e51 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801e34:	8b 45 08             	mov    0x8(%ebp),%eax
  801e37:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e41:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801e48:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801e4f:	eb 0f                	jmp    801e60 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801e51:	8b 45 08             	mov    0x8(%ebp),%eax
  801e54:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e5b:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801e6a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e71:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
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
  801e88:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801e8f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801e96:	75 1a                	jne    801eb2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801e98:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801e9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801ea8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eab:	a3 08 50 80 00       	mov    %eax,0x805008
  801eb0:	eb 21                	jmp    801ed3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb5:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801ebc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ebf:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecc:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ed3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801edd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ee2:	74 16                	je     801efa <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801ee4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801eee:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef1:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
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
  801f13:	e8 6a 00 00 00       	call   801f82 <malloc>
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
  801f3f:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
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
	uint32 index = ugetindex(va);
  801f55:	ff 75 08             	pushl  0x8(%ebp)
  801f58:	e8 57 fe ff ff       	call   801db4 <ugetindex>
  801f5d:	83 c4 04             	add    $0x4,%esp
  801f60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801f63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f66:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801f6d:	00 00 00 00 
	free(va);
  801f71:	83 ec 0c             	sub    $0xc,%esp
  801f74:	ff 75 08             	pushl  0x8(%ebp)
  801f77:	e8 4c 02 00 00       	call   8021c8 <free>
  801f7c:	83 c4 10             	add    $0x10,%esp
}
  801f7f:	90                   	nop
  801f80:	c9                   	leave  
  801f81:	c3                   	ret    

00801f82 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801f82:	55                   	push   %ebp
  801f83:	89 e5                	mov    %esp,%ebp
  801f85:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f88:	e8 e8 fd ff ff       	call   801d75 <uheap_init>
	if (size == 0) return NULL ;
  801f8d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f91:	75 0a                	jne    801f9d <malloc+0x1b>
  801f93:	b8 00 00 00 00       	mov    $0x0,%eax
  801f98:	e9 29 02 00 00       	jmp    8021c6 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801f9d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801fa4:	77 13                	ja     801fb9 <malloc+0x37>
  801fa6:	83 ec 0c             	sub    $0xc,%esp
  801fa9:	ff 75 08             	pushl  0x8(%ebp)
  801fac:	e8 ca 0b 00 00       	call   802b7b <alloc_block>
  801fb1:	83 c4 10             	add    $0x10,%esp
  801fb4:	e9 0d 02 00 00       	jmp    8021c6 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801fb9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801fc0:	76 0a                	jbe    801fcc <malloc+0x4a>
  801fc2:	b8 00 00 00 00       	mov    $0x0,%eax
  801fc7:	e9 fa 01 00 00       	jmp    8021c6 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801fcc:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801fd3:	8b 55 08             	mov    0x8(%ebp),%edx
  801fd6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd9:	01 d0                	add    %edx,%eax
  801fdb:	48                   	dec    %eax
  801fdc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801fdf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fe2:	ba 00 00 00 00       	mov    $0x0,%edx
  801fe7:	f7 75 ec             	divl   -0x14(%ebp)
  801fea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fed:	29 d0                	sub    %edx,%eax
  801fef:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801ff2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ff9:	a1 08 50 80 00       	mov    0x805008,%eax
  801ffe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802001:	eb 4b                	jmp    80204e <malloc+0xcc>
	{
		if(usz[cur] == size){
  802003:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802006:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80200d:	3b 45 08             	cmp    0x8(%ebp),%eax
  802010:	75 08                	jne    80201a <malloc+0x98>
			mx = cur;
  802012:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802015:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802018:	eb 3d                	jmp    802057 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80201a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802021:	74 18                	je     80203b <malloc+0xb9>
  802023:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802026:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80202d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802030:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802037:	39 c2                	cmp    %eax,%edx
  802039:	73 06                	jae    802041 <malloc+0xbf>
  80203b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802041:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802044:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80204b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80204e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802055:	75 ac                	jne    802003 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802057:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80205e:	0f 84 a3 00 00 00    	je     802107 <malloc+0x185>
  802064:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802067:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80206e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802071:	0f 86 90 00 00 00    	jbe    802107 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802077:	83 ec 0c             	sub    $0xc,%esp
  80207a:	ff 75 f0             	pushl  -0x10(%ebp)
  80207d:	e8 51 fd ff ff       	call   801dd3 <ugetaddr>
  802082:	83 c4 10             	add    $0x10,%esp
  802085:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208b:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802092:	2b 45 08             	sub    0x8(%ebp),%eax
  802095:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802098:	8b 45 08             	mov    0x8(%ebp),%eax
  80209b:	c1 e8 0c             	shr    $0xc,%eax
  80209e:	89 c2                	mov    %eax,%edx
  8020a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a3:	01 d0                	add    %edx,%eax
  8020a5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8020a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ab:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020b2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8020b5:	83 ec 0c             	sub    $0xc,%esp
  8020b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8020bb:	e8 23 fd ff ff       	call   801de3 <uremgap>
  8020c0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8020c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8020c9:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  8020d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020d6:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  8020dd:	83 ec 08             	sub    $0x8,%esp
  8020e0:	ff 75 dc             	pushl  -0x24(%ebp)
  8020e3:	ff 75 d8             	pushl  -0x28(%ebp)
  8020e6:	e8 94 fd ff ff       	call   801e7f <uaddgap>
  8020eb:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8020ee:	83 ec 08             	sub    $0x8,%esp
  8020f1:	ff 75 08             	pushl  0x8(%ebp)
  8020f4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020f7:	e8 a9 09 00 00       	call   802aa5 <sys_allocate_user_mem>
  8020fc:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8020ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802102:	e9 bf 00 00 00       	jmp    8021c6 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802107:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80210e:	74 51                	je     802161 <malloc+0x1df>
  802110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802113:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80211a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80211d:	75 42                	jne    802161 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80211f:	83 ec 0c             	sub    $0xc,%esp
  802122:	ff 75 f0             	pushl  -0x10(%ebp)
  802125:	e8 a9 fc ff ff       	call   801dd3 <ugetaddr>
  80212a:	83 c4 10             	add    $0x10,%esp
  80212d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802130:	83 ec 0c             	sub    $0xc,%esp
  802133:	ff 75 f0             	pushl  -0x10(%ebp)
  802136:	e8 a8 fc ff ff       	call   801de3 <uremgap>
  80213b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80213e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802141:	8b 55 08             	mov    0x8(%ebp),%edx
  802144:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80214b:	83 ec 08             	sub    $0x8,%esp
  80214e:	ff 75 08             	pushl  0x8(%ebp)
  802151:	ff 75 d4             	pushl  -0x2c(%ebp)
  802154:	e8 4c 09 00 00       	call   802aa5 <sys_allocate_user_mem>
  802159:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80215c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80215f:	eb 65                	jmp    8021c6 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802161:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802166:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80216b:	29 c2                	sub    %eax,%edx
  80216d:	89 d0                	mov    %edx,%eax
  80216f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802172:	73 07                	jae    80217b <malloc+0x1f9>
  802174:	b8 00 00 00 00       	mov    $0x0,%eax
  802179:	eb 4b                	jmp    8021c6 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80217b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802180:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802183:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802186:	83 ec 0c             	sub    $0xc,%esp
  802189:	50                   	push   %eax
  80218a:	e8 25 fc ff ff       	call   801db4 <ugetindex>
  80218f:	83 c4 10             	add    $0x10,%esp
  802192:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802195:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802198:	8b 55 08             	mov    0x8(%ebp),%edx
  80219b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  8021a2:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8021a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ab:	01 d0                	add    %edx,%eax
  8021ad:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8021b2:	83 ec 08             	sub    $0x8,%esp
  8021b5:	ff 75 08             	pushl  0x8(%ebp)
  8021b8:	ff 75 d0             	pushl  -0x30(%ebp)
  8021bb:	e8 e5 08 00 00       	call   802aa5 <sys_allocate_user_mem>
  8021c0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021c3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8021c6:	c9                   	leave  
  8021c7:	c3                   	ret    

008021c8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8021c8:	55                   	push   %ebp
  8021c9:	89 e5                	mov    %esp,%ebp
  8021cb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8021ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021d7:	85 c0                	test   %eax,%eax
  8021d9:	0f 89 fd 01 00 00    	jns    8023dc <free+0x214>
  8021df:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021e4:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8021e7:	0f 83 ef 01 00 00    	jae    8023dc <free+0x214>
  8021ed:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8021f1:	0f 84 e5 01 00 00    	je     8023dc <free+0x214>
	uint32 index = ugetindex((void*)va);
  8021f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021fa:	50                   	push   %eax
  8021fb:	e8 b4 fb ff ff       	call   801db4 <ugetindex>
  802200:	83 c4 04             	add    $0x4,%esp
  802203:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802206:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802209:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802210:	85 c0                	test   %eax,%eax
  802212:	74 13                	je     802227 <free+0x5f>
		free_block(virtual_address);
  802214:	83 ec 0c             	sub    $0xc,%esp
  802217:	ff 75 08             	pushl  0x8(%ebp)
  80221a:	e8 12 0e 00 00       	call   803031 <free_block>
  80221f:	83 c4 10             	add    $0x10,%esp
		return;
  802222:	e9 b9 01 00 00       	jmp    8023e0 <free+0x218>
	}
	uint32 size = usz[index];
  802227:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222a:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802231:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802234:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802237:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80223a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802241:	a1 08 50 80 00       	mov    0x805008,%eax
  802246:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802249:	eb 1b                	jmp    802266 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80224b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802251:	73 1e                	jae    802271 <free+0xa9>
  802253:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802256:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802259:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80225c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802263:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802266:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80226d:	75 dc                	jne    80224b <free+0x83>
  80226f:	eb 01                	jmp    802272 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802271:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802272:	83 ec 08             	sub    $0x8,%esp
  802275:	ff 75 e0             	pushl  -0x20(%ebp)
  802278:	ff 75 f0             	pushl  -0x10(%ebp)
  80227b:	e8 ff fb ff ff       	call   801e7f <uaddgap>
  802280:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802283:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802286:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80228d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802290:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802293:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80229a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80229d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8022a4:	74 55                	je     8022fb <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8022a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a9:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8022b0:	c1 e8 0c             	shr    $0xc,%eax
  8022b3:	89 c2                	mov    %eax,%edx
  8022b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022b8:	01 d0                	add    %edx,%eax
  8022ba:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8022bd:	75 3c                	jne    8022fb <free+0x133>
			usz[cur] += usz[nxt];
  8022bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c2:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8022c9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022cc:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8022d3:	01 c2                	add    %eax,%edx
  8022d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d8:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  8022df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022e2:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8022e9:	00 00 00 00 
			uremgap(nxt);
  8022ed:	83 ec 0c             	sub    $0xc,%esp
  8022f0:	ff 75 dc             	pushl  -0x24(%ebp)
  8022f3:	e8 eb fa ff ff       	call   801de3 <uremgap>
  8022f8:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8022fb:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802302:	74 5b                	je     80235f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802304:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802307:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80230e:	c1 e8 0c             	shr    $0xc,%eax
  802311:	89 c2                	mov    %eax,%edx
  802313:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802316:	01 d0                	add    %edx,%eax
  802318:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80231b:	75 42                	jne    80235f <free+0x197>
			usz[prv] += usz[cur];
  80231d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802320:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802327:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80232a:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802331:	01 c2                	add    %eax,%edx
  802333:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802336:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  80233d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802340:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802347:	00 00 00 00 
			uremgap(cur);
  80234b:	83 ec 0c             	sub    $0xc,%esp
  80234e:	ff 75 e0             	pushl  -0x20(%ebp)
  802351:	e8 8d fa ff ff       	call   801de3 <uremgap>
  802356:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802359:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80235c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80235f:	83 ec 08             	sub    $0x8,%esp
  802362:	ff 75 e4             	pushl  -0x1c(%ebp)
  802365:	ff 75 ec             	pushl  -0x14(%ebp)
  802368:	e8 1c 07 00 00       	call   802a89 <sys_free_user_mem>
  80236d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802370:	eb 5c                	jmp    8023ce <free+0x206>
		uint32 tmp = ULastGap;
  802372:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802377:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80237a:	83 ec 0c             	sub    $0xc,%esp
  80237d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802380:	e8 4e fa ff ff       	call   801dd3 <ugetaddr>
  802385:	83 c4 10             	add    $0x10,%esp
  802388:	89 c2                	mov    %eax,%edx
  80238a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80238d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802394:	01 c2                	add    %eax,%edx
  802396:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80239b:	39 c2                	cmp    %eax,%edx
  80239d:	75 40                	jne    8023df <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80239f:	83 ec 0c             	sub    $0xc,%esp
  8023a2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8023a5:	e8 29 fa ff ff       	call   801dd3 <ugetaddr>
  8023aa:	83 c4 10             	add    $0x10,%esp
  8023ad:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8023b2:	83 ec 0c             	sub    $0xc,%esp
  8023b5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8023b8:	e8 26 fa ff ff       	call   801de3 <uremgap>
  8023bd:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8023c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023c3:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023ca:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8023ce:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8023d3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8023d8:	75 98                	jne    802372 <free+0x1aa>
  8023da:	eb 04                	jmp    8023e0 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8023dc:	90                   	nop
  8023dd:	eb 01                	jmp    8023e0 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8023df:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8023e0:	c9                   	leave  
  8023e1:	c3                   	ret    

008023e2 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8023e2:	55                   	push   %ebp
  8023e3:	89 e5                	mov    %esp,%ebp
  8023e5:	83 ec 38             	sub    $0x38,%esp
  8023e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8023eb:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023ee:	e8 82 f9 ff ff       	call   801d75 <uheap_init>
	if (size == 0) return NULL ;
  8023f3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023f7:	75 0a                	jne    802403 <smalloc+0x21>
  8023f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8023fe:	e9 87 00 00 00       	jmp    80248a <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802403:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80240a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80240d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802410:	01 d0                	add    %edx,%eax
  802412:	48                   	dec    %eax
  802413:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802416:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802419:	ba 00 00 00 00       	mov    $0x0,%edx
  80241e:	f7 75 f4             	divl   -0xc(%ebp)
  802421:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802424:	29 d0                	sub    %edx,%eax
  802426:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802429:	83 ec 0c             	sub    $0xc,%esp
  80242c:	ff 75 ec             	pushl  -0x14(%ebp)
  80242f:	e8 4e fb ff ff       	call   801f82 <malloc>
  802434:	83 c4 10             	add    $0x10,%esp
  802437:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80243a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80243e:	75 07                	jne    802447 <smalloc+0x65>
  802440:	b8 00 00 00 00       	mov    $0x0,%eax
  802445:	eb 43                	jmp    80248a <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802447:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80244b:	ff 75 e8             	pushl  -0x18(%ebp)
  80244e:	50                   	push   %eax
  80244f:	ff 75 0c             	pushl  0xc(%ebp)
  802452:	ff 75 08             	pushl  0x8(%ebp)
  802455:	e8 eb 02 00 00       	call   802745 <sys_create_shared_object>
  80245a:	83 c4 10             	add    $0x10,%esp
  80245d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802460:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802464:	74 0c                	je     802472 <smalloc+0x90>
  802466:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80246a:	74 06                	je     802472 <smalloc+0x90>
  80246c:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802470:	75 15                	jne    802487 <smalloc+0xa5>
		free(va);
  802472:	83 ec 0c             	sub    $0xc,%esp
  802475:	ff 75 e8             	pushl  -0x18(%ebp)
  802478:	e8 4b fd ff ff       	call   8021c8 <free>
  80247d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802480:	b8 00 00 00 00       	mov    $0x0,%eax
  802485:	eb 03                	jmp    80248a <smalloc+0xa8>
	}
	return va;
  802487:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80248a:	c9                   	leave  
  80248b:	c3                   	ret    

0080248c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80248c:	55                   	push   %ebp
  80248d:	89 e5                	mov    %esp,%ebp
  80248f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802492:	e8 de f8 ff ff       	call   801d75 <uheap_init>
	//==============================================================
	int size = 0;
  802497:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80249e:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a1:	83 ec 04             	sub    $0x4,%esp
  8024a4:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8024a7:	52                   	push   %edx
  8024a8:	ff 75 0c             	pushl  0xc(%ebp)
  8024ab:	50                   	push   %eax
  8024ac:	e8 be 02 00 00       	call   80276f <sys_get_share_info>
  8024b1:	83 c4 10             	add    $0x10,%esp
  8024b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8024b7:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8024bb:	75 07                	jne    8024c4 <sget+0x38>
  8024bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8024c2:	eb 6b                	jmp    80252f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8024c4:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8024cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024ce:	89 c2                	mov    %eax,%edx
  8024d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024d3:	01 d0                	add    %edx,%eax
  8024d5:	48                   	dec    %eax
  8024d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8024e1:	f7 75 f0             	divl   -0x10(%ebp)
  8024e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e7:	29 d0                	sub    %edx,%eax
  8024e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8024ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024ef:	83 ec 0c             	sub    $0xc,%esp
  8024f2:	50                   	push   %eax
  8024f3:	e8 8a fa ff ff       	call   801f82 <malloc>
  8024f8:	83 c4 10             	add    $0x10,%esp
  8024fb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8024fe:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802502:	75 07                	jne    80250b <sget+0x7f>
  802504:	b8 00 00 00 00       	mov    $0x0,%eax
  802509:	eb 24                	jmp    80252f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80250b:	83 ec 08             	sub    $0x8,%esp
  80250e:	ff 75 e8             	pushl  -0x18(%ebp)
  802511:	ff 75 f4             	pushl  -0xc(%ebp)
  802514:	e8 74 02 00 00       	call   80278d <sys_get_shared_object>
  802519:	83 c4 10             	add    $0x10,%esp
  80251c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80251f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802523:	75 05                	jne    80252a <sget+0x9e>
  802525:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802528:	eb 05                	jmp    80252f <sget+0xa3>
	else return NULL;
  80252a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80252f:	c9                   	leave  
  802530:	c3                   	ret    

00802531 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802531:	55                   	push   %ebp
  802532:	89 e5                	mov    %esp,%ebp
  802534:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802537:	83 ec 04             	sub    $0x4,%esp
  80253a:	68 5c 41 80 00       	push   $0x80415c
  80253f:	68 0f 01 00 00       	push   $0x10f
  802544:	68 80 41 80 00       	push   $0x804180
  802549:	e8 6c e4 ff ff       	call   8009ba <_panic>

0080254e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80254e:	55                   	push   %ebp
  80254f:	89 e5                	mov    %esp,%ebp
  802551:	57                   	push   %edi
  802552:	56                   	push   %esi
  802553:	53                   	push   %ebx
  802554:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802557:	8b 45 08             	mov    0x8(%ebp),%eax
  80255a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80255d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802560:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802563:	8b 7d 18             	mov    0x18(%ebp),%edi
  802566:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802569:	cd 30                	int    $0x30
  80256b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80256e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802571:	83 c4 10             	add    $0x10,%esp
  802574:	5b                   	pop    %ebx
  802575:	5e                   	pop    %esi
  802576:	5f                   	pop    %edi
  802577:	5d                   	pop    %ebp
  802578:	c3                   	ret    

00802579 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802579:	55                   	push   %ebp
  80257a:	89 e5                	mov    %esp,%ebp
  80257c:	83 ec 04             	sub    $0x4,%esp
  80257f:	8b 45 10             	mov    0x10(%ebp),%eax
  802582:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802585:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802588:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80258c:	8b 45 08             	mov    0x8(%ebp),%eax
  80258f:	6a 00                	push   $0x0
  802591:	51                   	push   %ecx
  802592:	52                   	push   %edx
  802593:	ff 75 0c             	pushl  0xc(%ebp)
  802596:	50                   	push   %eax
  802597:	6a 00                	push   $0x0
  802599:	e8 b0 ff ff ff       	call   80254e <syscall>
  80259e:	83 c4 18             	add    $0x18,%esp
}
  8025a1:	90                   	nop
  8025a2:	c9                   	leave  
  8025a3:	c3                   	ret    

008025a4 <sys_cgetc>:

int
sys_cgetc(void)
{
  8025a4:	55                   	push   %ebp
  8025a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 02                	push   $0x2
  8025b3:	e8 96 ff ff ff       	call   80254e <syscall>
  8025b8:	83 c4 18             	add    $0x18,%esp
}
  8025bb:	c9                   	leave  
  8025bc:	c3                   	ret    

008025bd <sys_lock_cons>:

void sys_lock_cons(void)
{
  8025bd:	55                   	push   %ebp
  8025be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 03                	push   $0x3
  8025cc:	e8 7d ff ff ff       	call   80254e <syscall>
  8025d1:	83 c4 18             	add    $0x18,%esp
}
  8025d4:	90                   	nop
  8025d5:	c9                   	leave  
  8025d6:	c3                   	ret    

008025d7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8025d7:	55                   	push   %ebp
  8025d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	6a 04                	push   $0x4
  8025e6:	e8 63 ff ff ff       	call   80254e <syscall>
  8025eb:	83 c4 18             	add    $0x18,%esp
}
  8025ee:	90                   	nop
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8025f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 00                	push   $0x0
  802600:	52                   	push   %edx
  802601:	50                   	push   %eax
  802602:	6a 08                	push   $0x8
  802604:	e8 45 ff ff ff       	call   80254e <syscall>
  802609:	83 c4 18             	add    $0x18,%esp
}
  80260c:	c9                   	leave  
  80260d:	c3                   	ret    

0080260e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80260e:	55                   	push   %ebp
  80260f:	89 e5                	mov    %esp,%ebp
  802611:	56                   	push   %esi
  802612:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802613:	8b 75 18             	mov    0x18(%ebp),%esi
  802616:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802619:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80261c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80261f:	8b 45 08             	mov    0x8(%ebp),%eax
  802622:	56                   	push   %esi
  802623:	53                   	push   %ebx
  802624:	51                   	push   %ecx
  802625:	52                   	push   %edx
  802626:	50                   	push   %eax
  802627:	6a 09                	push   $0x9
  802629:	e8 20 ff ff ff       	call   80254e <syscall>
  80262e:	83 c4 18             	add    $0x18,%esp
}
  802631:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802634:	5b                   	pop    %ebx
  802635:	5e                   	pop    %esi
  802636:	5d                   	pop    %ebp
  802637:	c3                   	ret    

00802638 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802638:	55                   	push   %ebp
  802639:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80263b:	6a 00                	push   $0x0
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	ff 75 08             	pushl  0x8(%ebp)
  802646:	6a 0a                	push   $0xa
  802648:	e8 01 ff ff ff       	call   80254e <syscall>
  80264d:	83 c4 18             	add    $0x18,%esp
}
  802650:	c9                   	leave  
  802651:	c3                   	ret    

00802652 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802652:	55                   	push   %ebp
  802653:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802655:	6a 00                	push   $0x0
  802657:	6a 00                	push   $0x0
  802659:	6a 00                	push   $0x0
  80265b:	ff 75 0c             	pushl  0xc(%ebp)
  80265e:	ff 75 08             	pushl  0x8(%ebp)
  802661:	6a 0b                	push   $0xb
  802663:	e8 e6 fe ff ff       	call   80254e <syscall>
  802668:	83 c4 18             	add    $0x18,%esp
}
  80266b:	c9                   	leave  
  80266c:	c3                   	ret    

0080266d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80266d:	55                   	push   %ebp
  80266e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 0c                	push   $0xc
  80267c:	e8 cd fe ff ff       	call   80254e <syscall>
  802681:	83 c4 18             	add    $0x18,%esp
}
  802684:	c9                   	leave  
  802685:	c3                   	ret    

00802686 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802686:	55                   	push   %ebp
  802687:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 0d                	push   $0xd
  802695:	e8 b4 fe ff ff       	call   80254e <syscall>
  80269a:	83 c4 18             	add    $0x18,%esp
}
  80269d:	c9                   	leave  
  80269e:	c3                   	ret    

0080269f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80269f:	55                   	push   %ebp
  8026a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 00                	push   $0x0
  8026aa:	6a 00                	push   $0x0
  8026ac:	6a 0e                	push   $0xe
  8026ae:	e8 9b fe ff ff       	call   80254e <syscall>
  8026b3:	83 c4 18             	add    $0x18,%esp
}
  8026b6:	c9                   	leave  
  8026b7:	c3                   	ret    

008026b8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8026b8:	55                   	push   %ebp
  8026b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8026bb:	6a 00                	push   $0x0
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 00                	push   $0x0
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 0f                	push   $0xf
  8026c7:	e8 82 fe ff ff       	call   80254e <syscall>
  8026cc:	83 c4 18             	add    $0x18,%esp
}
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 00                	push   $0x0
  8026da:	6a 00                	push   $0x0
  8026dc:	ff 75 08             	pushl  0x8(%ebp)
  8026df:	6a 10                	push   $0x10
  8026e1:	e8 68 fe ff ff       	call   80254e <syscall>
  8026e6:	83 c4 18             	add    $0x18,%esp
}
  8026e9:	c9                   	leave  
  8026ea:	c3                   	ret    

008026eb <sys_scarce_memory>:

void sys_scarce_memory()
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 11                	push   $0x11
  8026fa:	e8 4f fe ff ff       	call   80254e <syscall>
  8026ff:	83 c4 18             	add    $0x18,%esp
}
  802702:	90                   	nop
  802703:	c9                   	leave  
  802704:	c3                   	ret    

00802705 <sys_cputc>:

void
sys_cputc(const char c)
{
  802705:	55                   	push   %ebp
  802706:	89 e5                	mov    %esp,%ebp
  802708:	83 ec 04             	sub    $0x4,%esp
  80270b:	8b 45 08             	mov    0x8(%ebp),%eax
  80270e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802711:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	50                   	push   %eax
  80271e:	6a 01                	push   $0x1
  802720:	e8 29 fe ff ff       	call   80254e <syscall>
  802725:	83 c4 18             	add    $0x18,%esp
}
  802728:	90                   	nop
  802729:	c9                   	leave  
  80272a:	c3                   	ret    

0080272b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80272b:	55                   	push   %ebp
  80272c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 14                	push   $0x14
  80273a:	e8 0f fe ff ff       	call   80254e <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
}
  802742:	90                   	nop
  802743:	c9                   	leave  
  802744:	c3                   	ret    

00802745 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802745:	55                   	push   %ebp
  802746:	89 e5                	mov    %esp,%ebp
  802748:	83 ec 04             	sub    $0x4,%esp
  80274b:	8b 45 10             	mov    0x10(%ebp),%eax
  80274e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802751:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802754:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802758:	8b 45 08             	mov    0x8(%ebp),%eax
  80275b:	6a 00                	push   $0x0
  80275d:	51                   	push   %ecx
  80275e:	52                   	push   %edx
  80275f:	ff 75 0c             	pushl  0xc(%ebp)
  802762:	50                   	push   %eax
  802763:	6a 15                	push   $0x15
  802765:	e8 e4 fd ff ff       	call   80254e <syscall>
  80276a:	83 c4 18             	add    $0x18,%esp
}
  80276d:	c9                   	leave  
  80276e:	c3                   	ret    

0080276f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80276f:	55                   	push   %ebp
  802770:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802772:	8b 55 10             	mov    0x10(%ebp),%edx
  802775:	8b 45 0c             	mov    0xc(%ebp),%eax
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	52                   	push   %edx
  80277d:	50                   	push   %eax
  80277e:	ff 75 08             	pushl  0x8(%ebp)
  802781:	6a 16                	push   $0x16
  802783:	e8 c6 fd ff ff       	call   80254e <syscall>
  802788:	83 c4 18             	add    $0x18,%esp
}
  80278b:	c9                   	leave  
  80278c:	c3                   	ret    

0080278d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80278d:	55                   	push   %ebp
  80278e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802790:	8b 55 0c             	mov    0xc(%ebp),%edx
  802793:	8b 45 08             	mov    0x8(%ebp),%eax
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	52                   	push   %edx
  80279d:	50                   	push   %eax
  80279e:	6a 17                	push   $0x17
  8027a0:	e8 a9 fd ff ff       	call   80254e <syscall>
  8027a5:	83 c4 18             	add    $0x18,%esp
}
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8027ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	52                   	push   %edx
  8027ba:	50                   	push   %eax
  8027bb:	6a 18                	push   $0x18
  8027bd:	e8 8c fd ff ff       	call   80254e <syscall>
  8027c2:	83 c4 18             	add    $0x18,%esp
}
  8027c5:	c9                   	leave  
  8027c6:	c3                   	ret    

008027c7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8027ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cd:	6a 00                	push   $0x0
  8027cf:	ff 75 14             	pushl  0x14(%ebp)
  8027d2:	ff 75 10             	pushl  0x10(%ebp)
  8027d5:	ff 75 0c             	pushl  0xc(%ebp)
  8027d8:	50                   	push   %eax
  8027d9:	6a 19                	push   $0x19
  8027db:	e8 6e fd ff ff       	call   80254e <syscall>
  8027e0:	83 c4 18             	add    $0x18,%esp
}
  8027e3:	c9                   	leave  
  8027e4:	c3                   	ret    

008027e5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8027e5:	55                   	push   %ebp
  8027e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8027e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	50                   	push   %eax
  8027f4:	6a 1a                	push   $0x1a
  8027f6:	e8 53 fd ff ff       	call   80254e <syscall>
  8027fb:	83 c4 18             	add    $0x18,%esp
}
  8027fe:	90                   	nop
  8027ff:	c9                   	leave  
  802800:	c3                   	ret    

00802801 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802801:	55                   	push   %ebp
  802802:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802804:	8b 45 08             	mov    0x8(%ebp),%eax
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	50                   	push   %eax
  802810:	6a 1b                	push   $0x1b
  802812:	e8 37 fd ff ff       	call   80254e <syscall>
  802817:	83 c4 18             	add    $0x18,%esp
}
  80281a:	c9                   	leave  
  80281b:	c3                   	ret    

0080281c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 00                	push   $0x0
  802827:	6a 00                	push   $0x0
  802829:	6a 05                	push   $0x5
  80282b:	e8 1e fd ff ff       	call   80254e <syscall>
  802830:	83 c4 18             	add    $0x18,%esp
}
  802833:	c9                   	leave  
  802834:	c3                   	ret    

00802835 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802835:	55                   	push   %ebp
  802836:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802838:	6a 00                	push   $0x0
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	6a 06                	push   $0x6
  802844:	e8 05 fd ff ff       	call   80254e <syscall>
  802849:	83 c4 18             	add    $0x18,%esp
}
  80284c:	c9                   	leave  
  80284d:	c3                   	ret    

0080284e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80284e:	55                   	push   %ebp
  80284f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 07                	push   $0x7
  80285d:	e8 ec fc ff ff       	call   80254e <syscall>
  802862:	83 c4 18             	add    $0x18,%esp
}
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <sys_exit_env>:


void sys_exit_env(void)
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80286a:	6a 00                	push   $0x0
  80286c:	6a 00                	push   $0x0
  80286e:	6a 00                	push   $0x0
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	6a 1c                	push   $0x1c
  802876:	e8 d3 fc ff ff       	call   80254e <syscall>
  80287b:	83 c4 18             	add    $0x18,%esp
}
  80287e:	90                   	nop
  80287f:	c9                   	leave  
  802880:	c3                   	ret    

00802881 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802881:	55                   	push   %ebp
  802882:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	ff 75 10             	pushl  0x10(%ebp)
  80288b:	ff 75 0c             	pushl  0xc(%ebp)
  80288e:	ff 75 08             	pushl  0x8(%ebp)
  802891:	6a 13                	push   $0x13
  802893:	e8 b6 fc ff ff       	call   80254e <syscall>
  802898:	83 c4 18             	add    $0x18,%esp
	return ;
  80289b:	90                   	nop
}
  80289c:	c9                   	leave  
  80289d:	c3                   	ret    

0080289e <sys_rcr2>:
uint32 sys_rcr2()
{
  80289e:	55                   	push   %ebp
  80289f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8028a1:	6a 00                	push   $0x0
  8028a3:	6a 00                	push   $0x0
  8028a5:	6a 00                	push   $0x0
  8028a7:	6a 00                	push   $0x0
  8028a9:	6a 00                	push   $0x0
  8028ab:	6a 1e                	push   $0x1e
  8028ad:	e8 9c fc ff ff       	call   80254e <syscall>
  8028b2:	83 c4 18             	add    $0x18,%esp
}
  8028b5:	c9                   	leave  
  8028b6:	c3                   	ret    

008028b7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8028b7:	55                   	push   %ebp
  8028b8:	89 e5                	mov    %esp,%ebp
  8028ba:	83 ec 04             	sub    $0x4,%esp
  8028bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8028c3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8028c7:	6a 00                	push   $0x0
  8028c9:	6a 00                	push   $0x0
  8028cb:	6a 00                	push   $0x0
  8028cd:	6a 00                	push   $0x0
  8028cf:	50                   	push   %eax
  8028d0:	6a 1f                	push   $0x1f
  8028d2:	e8 77 fc ff ff       	call   80254e <syscall>
  8028d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8028da:	90                   	nop
}
  8028db:	c9                   	leave  
  8028dc:	c3                   	ret    

008028dd <rsttst>:
void rsttst()
{
  8028dd:	55                   	push   %ebp
  8028de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8028e0:	6a 00                	push   $0x0
  8028e2:	6a 00                	push   $0x0
  8028e4:	6a 00                	push   $0x0
  8028e6:	6a 00                	push   $0x0
  8028e8:	6a 00                	push   $0x0
  8028ea:	6a 21                	push   $0x21
  8028ec:	e8 5d fc ff ff       	call   80254e <syscall>
  8028f1:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f4:	90                   	nop
}
  8028f5:	c9                   	leave  
  8028f6:	c3                   	ret    

008028f7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8028f7:	55                   	push   %ebp
  8028f8:	89 e5                	mov    %esp,%ebp
  8028fa:	83 ec 04             	sub    $0x4,%esp
  8028fd:	8b 45 14             	mov    0x14(%ebp),%eax
  802900:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802903:	8b 55 18             	mov    0x18(%ebp),%edx
  802906:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80290a:	52                   	push   %edx
  80290b:	50                   	push   %eax
  80290c:	ff 75 10             	pushl  0x10(%ebp)
  80290f:	ff 75 0c             	pushl  0xc(%ebp)
  802912:	ff 75 08             	pushl  0x8(%ebp)
  802915:	6a 20                	push   $0x20
  802917:	e8 32 fc ff ff       	call   80254e <syscall>
  80291c:	83 c4 18             	add    $0x18,%esp
	return ;
  80291f:	90                   	nop
}
  802920:	c9                   	leave  
  802921:	c3                   	ret    

00802922 <chktst>:
void chktst(uint32 n)
{
  802922:	55                   	push   %ebp
  802923:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802925:	6a 00                	push   $0x0
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	ff 75 08             	pushl  0x8(%ebp)
  802930:	6a 22                	push   $0x22
  802932:	e8 17 fc ff ff       	call   80254e <syscall>
  802937:	83 c4 18             	add    $0x18,%esp
	return ;
  80293a:	90                   	nop
}
  80293b:	c9                   	leave  
  80293c:	c3                   	ret    

0080293d <inctst>:

void inctst()
{
  80293d:	55                   	push   %ebp
  80293e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802940:	6a 00                	push   $0x0
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 23                	push   $0x23
  80294c:	e8 fd fb ff ff       	call   80254e <syscall>
  802951:	83 c4 18             	add    $0x18,%esp
	return ;
  802954:	90                   	nop
}
  802955:	c9                   	leave  
  802956:	c3                   	ret    

00802957 <gettst>:
uint32 gettst()
{
  802957:	55                   	push   %ebp
  802958:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80295a:	6a 00                	push   $0x0
  80295c:	6a 00                	push   $0x0
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	6a 00                	push   $0x0
  802964:	6a 24                	push   $0x24
  802966:	e8 e3 fb ff ff       	call   80254e <syscall>
  80296b:	83 c4 18             	add    $0x18,%esp
}
  80296e:	c9                   	leave  
  80296f:	c3                   	ret    

00802970 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802970:	55                   	push   %ebp
  802971:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802973:	6a 00                	push   $0x0
  802975:	6a 00                	push   $0x0
  802977:	6a 00                	push   $0x0
  802979:	6a 00                	push   $0x0
  80297b:	6a 00                	push   $0x0
  80297d:	6a 25                	push   $0x25
  80297f:	e8 ca fb ff ff       	call   80254e <syscall>
  802984:	83 c4 18             	add    $0x18,%esp
  802987:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  80298c:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802991:	c9                   	leave  
  802992:	c3                   	ret    

00802993 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802993:	55                   	push   %ebp
  802994:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802996:	8b 45 08             	mov    0x8(%ebp),%eax
  802999:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80299e:	6a 00                	push   $0x0
  8029a0:	6a 00                	push   $0x0
  8029a2:	6a 00                	push   $0x0
  8029a4:	6a 00                	push   $0x0
  8029a6:	ff 75 08             	pushl  0x8(%ebp)
  8029a9:	6a 26                	push   $0x26
  8029ab:	e8 9e fb ff ff       	call   80254e <syscall>
  8029b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8029b3:	90                   	nop
}
  8029b4:	c9                   	leave  
  8029b5:	c3                   	ret    

008029b6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8029b6:	55                   	push   %ebp
  8029b7:	89 e5                	mov    %esp,%ebp
  8029b9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8029ba:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8029bd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8029c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c6:	6a 00                	push   $0x0
  8029c8:	53                   	push   %ebx
  8029c9:	51                   	push   %ecx
  8029ca:	52                   	push   %edx
  8029cb:	50                   	push   %eax
  8029cc:	6a 27                	push   $0x27
  8029ce:	e8 7b fb ff ff       	call   80254e <syscall>
  8029d3:	83 c4 18             	add    $0x18,%esp
}
  8029d6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8029de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e4:	6a 00                	push   $0x0
  8029e6:	6a 00                	push   $0x0
  8029e8:	6a 00                	push   $0x0
  8029ea:	52                   	push   %edx
  8029eb:	50                   	push   %eax
  8029ec:	6a 28                	push   $0x28
  8029ee:	e8 5b fb ff ff       	call   80254e <syscall>
  8029f3:	83 c4 18             	add    $0x18,%esp
}
  8029f6:	c9                   	leave  
  8029f7:	c3                   	ret    

008029f8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8029f8:	55                   	push   %ebp
  8029f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8029fb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a01:	8b 45 08             	mov    0x8(%ebp),%eax
  802a04:	6a 00                	push   $0x0
  802a06:	51                   	push   %ecx
  802a07:	ff 75 10             	pushl  0x10(%ebp)
  802a0a:	52                   	push   %edx
  802a0b:	50                   	push   %eax
  802a0c:	6a 29                	push   $0x29
  802a0e:	e8 3b fb ff ff       	call   80254e <syscall>
  802a13:	83 c4 18             	add    $0x18,%esp
}
  802a16:	c9                   	leave  
  802a17:	c3                   	ret    

00802a18 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802a18:	55                   	push   %ebp
  802a19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802a1b:	6a 00                	push   $0x0
  802a1d:	6a 00                	push   $0x0
  802a1f:	ff 75 10             	pushl  0x10(%ebp)
  802a22:	ff 75 0c             	pushl  0xc(%ebp)
  802a25:	ff 75 08             	pushl  0x8(%ebp)
  802a28:	6a 12                	push   $0x12
  802a2a:	e8 1f fb ff ff       	call   80254e <syscall>
  802a2f:	83 c4 18             	add    $0x18,%esp
	return ;
  802a32:	90                   	nop
}
  802a33:	c9                   	leave  
  802a34:	c3                   	ret    

00802a35 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802a35:	55                   	push   %ebp
  802a36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802a38:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 00                	push   $0x0
  802a44:	52                   	push   %edx
  802a45:	50                   	push   %eax
  802a46:	6a 2a                	push   $0x2a
  802a48:	e8 01 fb ff ff       	call   80254e <syscall>
  802a4d:	83 c4 18             	add    $0x18,%esp
	return;
  802a50:	90                   	nop
}
  802a51:	c9                   	leave  
  802a52:	c3                   	ret    

00802a53 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802a53:	55                   	push   %ebp
  802a54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802a56:	6a 00                	push   $0x0
  802a58:	6a 00                	push   $0x0
  802a5a:	6a 00                	push   $0x0
  802a5c:	6a 00                	push   $0x0
  802a5e:	6a 00                	push   $0x0
  802a60:	6a 2b                	push   $0x2b
  802a62:	e8 e7 fa ff ff       	call   80254e <syscall>
  802a67:	83 c4 18             	add    $0x18,%esp
}
  802a6a:	c9                   	leave  
  802a6b:	c3                   	ret    

00802a6c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a6c:	55                   	push   %ebp
  802a6d:	89 e5                	mov    %esp,%ebp
  802a6f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a72:	83 ec 04             	sub    $0x4,%esp
  802a75:	68 8c 41 80 00       	push   $0x80418c
  802a7a:	68 0a 01 00 00       	push   $0x10a
  802a7f:	68 9c 41 80 00       	push   $0x80419c
  802a84:	e8 31 df ff ff       	call   8009ba <_panic>

00802a89 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a89:	55                   	push   %ebp
  802a8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a8c:	6a 00                	push   $0x0
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 00                	push   $0x0
  802a92:	ff 75 0c             	pushl  0xc(%ebp)
  802a95:	ff 75 08             	pushl  0x8(%ebp)
  802a98:	6a 33                	push   $0x33
  802a9a:	e8 af fa ff ff       	call   80254e <syscall>
  802a9f:	83 c4 18             	add    $0x18,%esp
	return;
  802aa2:	90                   	nop
}
  802aa3:	c9                   	leave  
  802aa4:	c3                   	ret    

00802aa5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802aa5:	55                   	push   %ebp
  802aa6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802aa8:	6a 00                	push   $0x0
  802aaa:	6a 00                	push   $0x0
  802aac:	6a 00                	push   $0x0
  802aae:	ff 75 0c             	pushl  0xc(%ebp)
  802ab1:	ff 75 08             	pushl  0x8(%ebp)
  802ab4:	6a 34                	push   $0x34
  802ab6:	e8 93 fa ff ff       	call   80254e <syscall>
  802abb:	83 c4 18             	add    $0x18,%esp
	return ;
  802abe:	90                   	nop
}
  802abf:	c9                   	leave  
  802ac0:	c3                   	ret    

00802ac1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802ac1:	55                   	push   %ebp
  802ac2:	89 e5                	mov    %esp,%ebp
  802ac4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ac7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ace:	eb 36                	jmp    802b06 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ad0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad3:	c1 e0 04             	shl    $0x4,%eax
  802ad6:	05 60 50 80 00       	add    $0x805060,%eax
  802adb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ae1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae4:	c1 e0 04             	shl    $0x4,%eax
  802ae7:	05 64 50 80 00       	add    $0x805064,%eax
  802aec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802af2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802af5:	c1 e0 04             	shl    $0x4,%eax
  802af8:	05 6c 50 80 00       	add    $0x80506c,%eax
  802afd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b03:	ff 45 fc             	incl   -0x4(%ebp)
  802b06:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802b0a:	7e c4                	jle    802ad0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802b0c:	90                   	nop
  802b0d:	c9                   	leave  
  802b0e:	c3                   	ret    

00802b0f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802b0f:	55                   	push   %ebp
  802b10:	89 e5                	mov    %esp,%ebp
  802b12:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b15:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802b1c:	eb 24                	jmp    802b42 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802b1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b21:	c1 e0 04             	shl    $0x4,%eax
  802b24:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b29:	8b 00                	mov    (%eax),%eax
  802b2b:	83 ec 04             	sub    $0x4,%esp
  802b2e:	50                   	push   %eax
  802b2f:	ff 75 f4             	pushl  -0xc(%ebp)
  802b32:	68 ac 41 80 00       	push   $0x8041ac
  802b37:	e8 4c e1 ff ff       	call   800c88 <cprintf>
  802b3c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b3f:	ff 45 f4             	incl   -0xc(%ebp)
  802b42:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b46:	7e d6                	jle    802b1e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802b48:	90                   	nop
  802b49:	c9                   	leave  
  802b4a:	c3                   	ret    

00802b4b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802b4b:	55                   	push   %ebp
  802b4c:	89 e5                	mov    %esp,%ebp
  802b4e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802b51:	8b 45 08             	mov    0x8(%ebp),%eax
  802b54:	83 e8 0a             	sub    $0xa,%eax
  802b57:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802b5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802b60:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b63:	8a 00                	mov    (%eax),%al
  802b65:	0f b6 c0             	movzbl %al,%eax
  802b68:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802b6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b6e:	ba 01 00 00 00       	mov    $0x1,%edx
  802b73:	88 c1                	mov    %al,%cl
  802b75:	d3 e2                	shl    %cl,%edx
  802b77:	89 d0                	mov    %edx,%eax

}
  802b79:	c9                   	leave  
  802b7a:	c3                   	ret    

00802b7b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b7b:	55                   	push   %ebp
  802b7c:	89 e5                	mov    %esp,%ebp
  802b7e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b81:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b85:	75 0a                	jne    802b91 <alloc_block+0x16>
  802b87:	b8 00 00 00 00       	mov    $0x0,%eax
  802b8c:	e9 9e 04 00 00       	jmp    80302f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b91:	8b 45 08             	mov    0x8(%ebp),%eax
  802b94:	83 c0 0a             	add    $0xa,%eax
  802b97:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b9a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ba1:	eb 1e                	jmp    802bc1 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802ba3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba6:	ba 01 00 00 00       	mov    $0x1,%edx
  802bab:	88 c1                	mov    %al,%cl
  802bad:	d3 e2                	shl    %cl,%edx
  802baf:	89 d0                	mov    %edx,%eax
  802bb1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802bb4:	72 08                	jb     802bbe <alloc_block+0x43>
			level=i;
  802bb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802bbc:	eb 09                	jmp    802bc7 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802bbe:	ff 45 f0             	incl   -0x10(%ebp)
  802bc1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bc5:	7e dc                	jle    802ba3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802bc7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bd1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802bd4:	eb 23                	jmp    802bf9 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802bd6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bd9:	c1 e0 04             	shl    $0x4,%eax
  802bdc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802be1:	8b 00                	mov    (%eax),%eax
  802be3:	85 c0                	test   %eax,%eax
  802be5:	74 0f                	je     802bf6 <alloc_block+0x7b>
			found = 1;
  802be7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802bee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bf1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802bf4:	eb 09                	jmp    802bff <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bf6:	ff 45 e4             	incl   -0x1c(%ebp)
  802bf9:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802bfd:	7e d7                	jle    802bd6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802bff:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802c03:	0f 85 4e 03 00 00    	jne    802f57 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802c09:	e8 f7 f2 ff ff       	call   801f05 <create_buddy_space>
  802c0e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802c11:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802c15:	75 0a                	jne    802c21 <alloc_block+0xa6>
  802c17:	b8 00 00 00 00       	mov    $0x0,%eax
  802c1c:	e9 0e 04 00 00       	jmp    80302f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802c21:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c24:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802c27:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c2a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802c2d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c30:	05 00 08 00 00       	add    $0x800,%eax
  802c35:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802c38:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c3b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802c3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c41:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802c45:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c48:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802c4b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c4e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802c52:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c55:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802c58:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802c5c:	75 14                	jne    802c72 <alloc_block+0xf7>
  802c5e:	83 ec 04             	sub    $0x4,%esp
  802c61:	68 bc 41 80 00       	push   $0x8041bc
  802c66:	6a 5a                	push   $0x5a
  802c68:	68 df 41 80 00       	push   $0x8041df
  802c6d:	e8 48 dd ff ff       	call   8009ba <_panic>
  802c72:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c7b:	89 50 02             	mov    %edx,0x2(%eax)
  802c7e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c81:	8b 40 02             	mov    0x2(%eax),%eax
  802c84:	85 c0                	test   %eax,%eax
  802c86:	74 0d                	je     802c95 <alloc_block+0x11a>
  802c88:	a1 10 51 80 00       	mov    0x805110,%eax
  802c8d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c90:	89 50 06             	mov    %edx,0x6(%eax)
  802c93:	eb 08                	jmp    802c9d <alloc_block+0x122>
  802c95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c98:	a3 14 51 80 00       	mov    %eax,0x805114
  802c9d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ca0:	a3 10 51 80 00       	mov    %eax,0x805110
  802ca5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ca8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802caf:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802cb4:	40                   	inc    %eax
  802cb5:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802cba:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cbe:	75 14                	jne    802cd4 <alloc_block+0x159>
  802cc0:	83 ec 04             	sub    $0x4,%esp
  802cc3:	68 bc 41 80 00       	push   $0x8041bc
  802cc8:	6a 5b                	push   $0x5b
  802cca:	68 df 41 80 00       	push   $0x8041df
  802ccf:	e8 e6 dc ff ff       	call   8009ba <_panic>
  802cd4:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802cda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cdd:	89 50 02             	mov    %edx,0x2(%eax)
  802ce0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce3:	8b 40 02             	mov    0x2(%eax),%eax
  802ce6:	85 c0                	test   %eax,%eax
  802ce8:	74 0d                	je     802cf7 <alloc_block+0x17c>
  802cea:	a1 10 51 80 00       	mov    0x805110,%eax
  802cef:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cf2:	89 50 06             	mov    %edx,0x6(%eax)
  802cf5:	eb 08                	jmp    802cff <alloc_block+0x184>
  802cf7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfa:	a3 14 51 80 00       	mov    %eax,0x805114
  802cff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d02:	a3 10 51 80 00       	mov    %eax,0x805110
  802d07:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d0a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d11:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802d16:	40                   	inc    %eax
  802d17:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802d1c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802d23:	e9 2f 02 00 00       	jmp    802f57 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802d28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2b:	c1 e0 04             	shl    $0x4,%eax
  802d2e:	05 60 50 80 00       	add    $0x805060,%eax
  802d33:	8b 00                	mov    (%eax),%eax
  802d35:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802d38:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d3c:	75 14                	jne    802d52 <alloc_block+0x1d7>
  802d3e:	83 ec 04             	sub    $0x4,%esp
  802d41:	68 f7 41 80 00       	push   $0x8041f7
  802d46:	6a 62                	push   $0x62
  802d48:	68 df 41 80 00       	push   $0x8041df
  802d4d:	e8 68 dc ff ff       	call   8009ba <_panic>
  802d52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d55:	8b 40 02             	mov    0x2(%eax),%eax
  802d58:	85 c0                	test   %eax,%eax
  802d5a:	74 11                	je     802d6d <alloc_block+0x1f2>
  802d5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d5f:	8b 40 02             	mov    0x2(%eax),%eax
  802d62:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d65:	8b 52 06             	mov    0x6(%edx),%edx
  802d68:	89 50 06             	mov    %edx,0x6(%eax)
  802d6b:	eb 14                	jmp    802d81 <alloc_block+0x206>
  802d6d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d70:	8b 40 06             	mov    0x6(%eax),%eax
  802d73:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d76:	c1 e2 04             	shl    $0x4,%edx
  802d79:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802d7f:	89 02                	mov    %eax,(%edx)
  802d81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d84:	8b 40 06             	mov    0x6(%eax),%eax
  802d87:	85 c0                	test   %eax,%eax
  802d89:	74 11                	je     802d9c <alloc_block+0x221>
  802d8b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8e:	8b 40 06             	mov    0x6(%eax),%eax
  802d91:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d94:	8b 52 02             	mov    0x2(%edx),%edx
  802d97:	89 50 02             	mov    %edx,0x2(%eax)
  802d9a:	eb 14                	jmp    802db0 <alloc_block+0x235>
  802d9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9f:	8b 40 02             	mov    0x2(%eax),%eax
  802da2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802da5:	c1 e2 04             	shl    $0x4,%edx
  802da8:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802dae:	89 02                	mov    %eax,(%edx)
  802db0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dbd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc7:	c1 e0 04             	shl    $0x4,%eax
  802dca:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dcf:	8b 00                	mov    (%eax),%eax
  802dd1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd7:	c1 e0 04             	shl    $0x4,%eax
  802dda:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ddf:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802de1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de4:	48                   	dec    %eax
  802de5:	ba 01 00 00 00       	mov    $0x1,%edx
  802dea:	88 c1                	mov    %al,%cl
  802dec:	d3 e2                	shl    %cl,%edx
  802dee:	89 d0                	mov    %edx,%eax
  802df0:	89 c2                	mov    %eax,%edx
  802df2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df5:	31 d0                	xor    %edx,%eax
  802df7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802dfa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dfd:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802e00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e03:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e06:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e09:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802e0b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e0e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802e12:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e15:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802e19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e22:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802e24:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802e28:	75 14                	jne    802e3e <alloc_block+0x2c3>
  802e2a:	83 ec 04             	sub    $0x4,%esp
  802e2d:	68 bc 41 80 00       	push   $0x8041bc
  802e32:	6a 69                	push   $0x69
  802e34:	68 df 41 80 00       	push   $0x8041df
  802e39:	e8 7c db ff ff       	call   8009ba <_panic>
  802e3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e41:	48                   	dec    %eax
  802e42:	c1 e0 04             	shl    $0x4,%eax
  802e45:	05 60 50 80 00       	add    $0x805060,%eax
  802e4a:	8b 10                	mov    (%eax),%edx
  802e4c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e4f:	89 50 02             	mov    %edx,0x2(%eax)
  802e52:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e55:	8b 40 02             	mov    0x2(%eax),%eax
  802e58:	85 c0                	test   %eax,%eax
  802e5a:	74 16                	je     802e72 <alloc_block+0x2f7>
  802e5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e5f:	48                   	dec    %eax
  802e60:	c1 e0 04             	shl    $0x4,%eax
  802e63:	05 60 50 80 00       	add    $0x805060,%eax
  802e68:	8b 00                	mov    (%eax),%eax
  802e6a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e6d:	89 50 06             	mov    %edx,0x6(%eax)
  802e70:	eb 12                	jmp    802e84 <alloc_block+0x309>
  802e72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e75:	48                   	dec    %eax
  802e76:	c1 e0 04             	shl    $0x4,%eax
  802e79:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e7f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e82:	89 02                	mov    %eax,(%edx)
  802e84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e87:	48                   	dec    %eax
  802e88:	c1 e0 04             	shl    $0x4,%eax
  802e8b:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e91:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e94:	89 02                	mov    %eax,(%edx)
  802e96:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e99:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea3:	48                   	dec    %eax
  802ea4:	89 c2                	mov    %eax,%edx
  802ea6:	c1 e2 04             	shl    $0x4,%edx
  802ea9:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802eaf:	8b 12                	mov    (%edx),%edx
  802eb1:	42                   	inc    %edx
  802eb2:	c1 e0 04             	shl    $0x4,%eax
  802eb5:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eba:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802ebc:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ec0:	75 14                	jne    802ed6 <alloc_block+0x35b>
  802ec2:	83 ec 04             	sub    $0x4,%esp
  802ec5:	68 bc 41 80 00       	push   $0x8041bc
  802eca:	6a 6a                	push   $0x6a
  802ecc:	68 df 41 80 00       	push   $0x8041df
  802ed1:	e8 e4 da ff ff       	call   8009ba <_panic>
  802ed6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed9:	48                   	dec    %eax
  802eda:	c1 e0 04             	shl    $0x4,%eax
  802edd:	05 60 50 80 00       	add    $0x805060,%eax
  802ee2:	8b 10                	mov    (%eax),%edx
  802ee4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee7:	89 50 02             	mov    %edx,0x2(%eax)
  802eea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eed:	8b 40 02             	mov    0x2(%eax),%eax
  802ef0:	85 c0                	test   %eax,%eax
  802ef2:	74 16                	je     802f0a <alloc_block+0x38f>
  802ef4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef7:	48                   	dec    %eax
  802ef8:	c1 e0 04             	shl    $0x4,%eax
  802efb:	05 60 50 80 00       	add    $0x805060,%eax
  802f00:	8b 00                	mov    (%eax),%eax
  802f02:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f05:	89 50 06             	mov    %edx,0x6(%eax)
  802f08:	eb 12                	jmp    802f1c <alloc_block+0x3a1>
  802f0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f0d:	48                   	dec    %eax
  802f0e:	c1 e0 04             	shl    $0x4,%eax
  802f11:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802f17:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f1a:	89 02                	mov    %eax,(%edx)
  802f1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1f:	48                   	dec    %eax
  802f20:	c1 e0 04             	shl    $0x4,%eax
  802f23:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802f29:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f2c:	89 02                	mov    %eax,(%edx)
  802f2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f31:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f3b:	48                   	dec    %eax
  802f3c:	89 c2                	mov    %eax,%edx
  802f3e:	c1 e2 04             	shl    $0x4,%edx
  802f41:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f47:	8b 12                	mov    (%edx),%edx
  802f49:	42                   	inc    %edx
  802f4a:	c1 e0 04             	shl    $0x4,%eax
  802f4d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f52:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802f54:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802f57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f5a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f5d:	0f 87 c5 fd ff ff    	ja     802d28 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802f63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f66:	c1 e0 04             	shl    $0x4,%eax
  802f69:	05 60 50 80 00       	add    $0x805060,%eax
  802f6e:	8b 00                	mov    (%eax),%eax
  802f70:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f73:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f77:	75 14                	jne    802f8d <alloc_block+0x412>
  802f79:	83 ec 04             	sub    $0x4,%esp
  802f7c:	68 f7 41 80 00       	push   $0x8041f7
  802f81:	6a 6e                	push   $0x6e
  802f83:	68 df 41 80 00       	push   $0x8041df
  802f88:	e8 2d da ff ff       	call   8009ba <_panic>
  802f8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f90:	8b 40 02             	mov    0x2(%eax),%eax
  802f93:	85 c0                	test   %eax,%eax
  802f95:	74 11                	je     802fa8 <alloc_block+0x42d>
  802f97:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f9a:	8b 40 02             	mov    0x2(%eax),%eax
  802f9d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802fa0:	8b 52 06             	mov    0x6(%edx),%edx
  802fa3:	89 50 06             	mov    %edx,0x6(%eax)
  802fa6:	eb 14                	jmp    802fbc <alloc_block+0x441>
  802fa8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fab:	8b 40 06             	mov    0x6(%eax),%eax
  802fae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802fb1:	c1 e2 04             	shl    $0x4,%edx
  802fb4:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fba:	89 02                	mov    %eax,(%edx)
  802fbc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fbf:	8b 40 06             	mov    0x6(%eax),%eax
  802fc2:	85 c0                	test   %eax,%eax
  802fc4:	74 11                	je     802fd7 <alloc_block+0x45c>
  802fc6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fc9:	8b 40 06             	mov    0x6(%eax),%eax
  802fcc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802fcf:	8b 52 02             	mov    0x2(%edx),%edx
  802fd2:	89 50 02             	mov    %edx,0x2(%eax)
  802fd5:	eb 14                	jmp    802feb <alloc_block+0x470>
  802fd7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fda:	8b 40 02             	mov    0x2(%eax),%eax
  802fdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802fe0:	c1 e2 04             	shl    $0x4,%edx
  802fe3:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fe9:	89 02                	mov    %eax,(%edx)
  802feb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fee:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ff5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ff8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803002:	c1 e0 04             	shl    $0x4,%eax
  803005:	05 6c 50 80 00       	add    $0x80506c,%eax
  80300a:	8b 00                	mov    (%eax),%eax
  80300c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80300f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803012:	c1 e0 04             	shl    $0x4,%eax
  803015:	05 6c 50 80 00       	add    $0x80506c,%eax
  80301a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80301c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80301f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803023:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803026:	83 c0 0a             	add    $0xa,%eax
  803029:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80302c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80302f:	c9                   	leave  
  803030:	c3                   	ret    

00803031 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803031:	55                   	push   %ebp
  803032:	89 e5                	mov    %esp,%ebp
  803034:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803037:	8b 45 08             	mov    0x8(%ebp),%eax
  80303a:	83 e8 0a             	sub    $0xa,%eax
  80303d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803040:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803043:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803046:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803049:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80304d:	e9 1a 01 00 00       	jmp    80316c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803055:	83 c0 0a             	add    $0xa,%eax
  803058:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80305b:	ff 75 ec             	pushl  -0x14(%ebp)
  80305e:	e8 e8 fa ff ff       	call   802b4b <get_block_size>
  803063:	83 c4 04             	add    $0x4,%esp
  803066:	33 45 f4             	xor    -0xc(%ebp),%eax
  803069:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80306c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80306f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803072:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803075:	8a 40 01             	mov    0x1(%eax),%al
  803078:	3c 01                	cmp    $0x1,%al
  80307a:	0f 85 f9 00 00 00    	jne    803179 <free_block+0x148>
  803080:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803083:	8a 10                	mov    (%eax),%dl
  803085:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803088:	8a 00                	mov    (%eax),%al
  80308a:	38 c2                	cmp    %al,%dl
  80308c:	0f 85 e7 00 00 00    	jne    803179 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803092:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803095:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803098:	73 06                	jae    8030a0 <free_block+0x6f>
  80309a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80309d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8030a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8030a4:	75 17                	jne    8030bd <free_block+0x8c>
  8030a6:	83 ec 04             	sub    $0x4,%esp
  8030a9:	68 f7 41 80 00       	push   $0x8041f7
  8030ae:	68 83 00 00 00       	push   $0x83
  8030b3:	68 df 41 80 00       	push   $0x8041df
  8030b8:	e8 fd d8 ff ff       	call   8009ba <_panic>
  8030bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c0:	8b 40 02             	mov    0x2(%eax),%eax
  8030c3:	85 c0                	test   %eax,%eax
  8030c5:	74 11                	je     8030d8 <free_block+0xa7>
  8030c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ca:	8b 40 02             	mov    0x2(%eax),%eax
  8030cd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030d0:	8b 52 06             	mov    0x6(%edx),%edx
  8030d3:	89 50 06             	mov    %edx,0x6(%eax)
  8030d6:	eb 19                	jmp    8030f1 <free_block+0xc0>
  8030d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030db:	8a 00                	mov    (%eax),%al
  8030dd:	0f b6 d0             	movzbl %al,%edx
  8030e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030e3:	8b 40 06             	mov    0x6(%eax),%eax
  8030e6:	c1 e2 04             	shl    $0x4,%edx
  8030e9:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8030ef:	89 02                	mov    %eax,(%edx)
  8030f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f4:	8b 40 06             	mov    0x6(%eax),%eax
  8030f7:	85 c0                	test   %eax,%eax
  8030f9:	74 11                	je     80310c <free_block+0xdb>
  8030fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030fe:	8b 40 06             	mov    0x6(%eax),%eax
  803101:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803104:	8b 52 02             	mov    0x2(%edx),%edx
  803107:	89 50 02             	mov    %edx,0x2(%eax)
  80310a:	eb 19                	jmp    803125 <free_block+0xf4>
  80310c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80310f:	8a 00                	mov    (%eax),%al
  803111:	0f b6 d0             	movzbl %al,%edx
  803114:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803117:	8b 40 02             	mov    0x2(%eax),%eax
  80311a:	c1 e2 04             	shl    $0x4,%edx
  80311d:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803123:	89 02                	mov    %eax,(%edx)
  803125:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803128:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80312f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803132:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803139:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80313c:	8a 00                	mov    (%eax),%al
  80313e:	0f b6 c0             	movzbl %al,%eax
  803141:	89 c2                	mov    %eax,%edx
  803143:	c1 e2 04             	shl    $0x4,%edx
  803146:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80314c:	8b 12                	mov    (%edx),%edx
  80314e:	4a                   	dec    %edx
  80314f:	c1 e0 04             	shl    $0x4,%eax
  803152:	05 6c 50 80 00       	add    $0x80506c,%eax
  803157:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803159:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80315f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803162:	8a 00                	mov    (%eax),%al
  803164:	8d 50 01             	lea    0x1(%eax),%edx
  803167:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80316c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316f:	8a 00                	mov    (%eax),%al
  803171:	3c 0b                	cmp    $0xb,%al
  803173:	0f 86 d9 fe ff ff    	jbe    803052 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803179:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317c:	8a 00                	mov    (%eax),%al
  80317e:	3c 0b                	cmp    $0xb,%al
  803180:	76 1c                	jbe    80319e <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803182:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803185:	83 c0 0a             	add    $0xa,%eax
  803188:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80318b:	83 ec 0c             	sub    $0xc,%esp
  80318e:	ff 75 e0             	pushl  -0x20(%ebp)
  803191:	e8 b9 ed ff ff       	call   801f4f <delete_buddy_space>
  803196:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803199:	e9 af 00 00 00       	jmp    80324d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80319e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8031a2:	75 17                	jne    8031bb <free_block+0x18a>
  8031a4:	83 ec 04             	sub    $0x4,%esp
  8031a7:	68 bc 41 80 00       	push   $0x8041bc
  8031ac:	68 8d 00 00 00       	push   $0x8d
  8031b1:	68 df 41 80 00       	push   $0x8041df
  8031b6:	e8 ff d7 ff ff       	call   8009ba <_panic>
  8031bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031be:	8a 00                	mov    (%eax),%al
  8031c0:	0f b6 c0             	movzbl %al,%eax
  8031c3:	c1 e0 04             	shl    $0x4,%eax
  8031c6:	05 60 50 80 00       	add    $0x805060,%eax
  8031cb:	8b 10                	mov    (%eax),%edx
  8031cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d0:	89 50 02             	mov    %edx,0x2(%eax)
  8031d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d6:	8b 40 02             	mov    0x2(%eax),%eax
  8031d9:	85 c0                	test   %eax,%eax
  8031db:	74 1a                	je     8031f7 <free_block+0x1c6>
  8031dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e0:	8a 00                	mov    (%eax),%al
  8031e2:	0f b6 c0             	movzbl %al,%eax
  8031e5:	c1 e0 04             	shl    $0x4,%eax
  8031e8:	05 60 50 80 00       	add    $0x805060,%eax
  8031ed:	8b 00                	mov    (%eax),%eax
  8031ef:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8031f2:	89 50 06             	mov    %edx,0x6(%eax)
  8031f5:	eb 16                	jmp    80320d <free_block+0x1dc>
  8031f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031fa:	8a 00                	mov    (%eax),%al
  8031fc:	0f b6 c0             	movzbl %al,%eax
  8031ff:	c1 e0 04             	shl    $0x4,%eax
  803202:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803208:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320b:	89 02                	mov    %eax,(%edx)
  80320d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803210:	8a 00                	mov    (%eax),%al
  803212:	0f b6 c0             	movzbl %al,%eax
  803215:	c1 e0 04             	shl    $0x4,%eax
  803218:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80321e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803221:	89 02                	mov    %eax,(%edx)
  803223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803226:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80322d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803230:	8a 00                	mov    (%eax),%al
  803232:	0f b6 c0             	movzbl %al,%eax
  803235:	89 c2                	mov    %eax,%edx
  803237:	c1 e2 04             	shl    $0x4,%edx
  80323a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803240:	8b 12                	mov    (%edx),%edx
  803242:	42                   	inc    %edx
  803243:	c1 e0 04             	shl    $0x4,%eax
  803246:	05 6c 50 80 00       	add    $0x80506c,%eax
  80324b:	89 10                	mov    %edx,(%eax)
}
  80324d:	90                   	nop
  80324e:	c9                   	leave  
  80324f:	c3                   	ret    

00803250 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803250:	55                   	push   %ebp
  803251:	89 e5                	mov    %esp,%ebp
  803253:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  803256:	8b 45 08             	mov    0x8(%ebp),%eax
  803259:	83 e8 0a             	sub    $0xa,%eax
  80325c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80325f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803262:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803265:	8b 45 0c             	mov    0xc(%ebp),%eax
  803268:	83 c0 0a             	add    $0xa,%eax
  80326b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80326e:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803275:	eb 1e                	jmp    803295 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  803277:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80327a:	ba 01 00 00 00       	mov    $0x1,%edx
  80327f:	88 c1                	mov    %al,%cl
  803281:	d3 e2                	shl    %cl,%edx
  803283:	89 d0                	mov    %edx,%eax
  803285:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803288:	72 08                	jb     803292 <realloc_block+0x42>
			needed_level=i;
  80328a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80328d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803290:	eb 09                	jmp    80329b <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803292:	ff 45 f0             	incl   -0x10(%ebp)
  803295:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803299:	7e dc                	jle    803277 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  80329b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329e:	8a 00                	mov    (%eax),%al
  8032a0:	0f b6 c0             	movzbl %al,%eax
  8032a3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032a6:	0f 8c 0b 01 00 00    	jl     8033b7 <realloc_block+0x167>
		while(cur->level>needed_level){
  8032ac:	e9 ed 00 00 00       	jmp    80339e <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  8032b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b4:	8a 00                	mov    (%eax),%al
  8032b6:	0f b6 c0             	movzbl %al,%eax
  8032b9:	48                   	dec    %eax
  8032ba:	ba 01 00 00 00       	mov    $0x1,%edx
  8032bf:	88 c1                	mov    %al,%cl
  8032c1:	d3 e2                	shl    %cl,%edx
  8032c3:	89 d0                	mov    %edx,%eax
  8032c5:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8032c8:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8032cb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032ce:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8032d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032d4:	8a 00                	mov    (%eax),%al
  8032d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032d9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032dc:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8032de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032e1:	8a 10                	mov    (%eax),%dl
  8032e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e6:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8032e8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032eb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8032ef:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8032f3:	75 17                	jne    80330c <realloc_block+0xbc>
  8032f5:	83 ec 04             	sub    $0x4,%esp
  8032f8:	68 bc 41 80 00       	push   $0x8041bc
  8032fd:	68 ae 00 00 00       	push   $0xae
  803302:	68 df 41 80 00       	push   $0x8041df
  803307:	e8 ae d6 ff ff       	call   8009ba <_panic>
  80330c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80330f:	8a 00                	mov    (%eax),%al
  803311:	0f b6 c0             	movzbl %al,%eax
  803314:	c1 e0 04             	shl    $0x4,%eax
  803317:	05 60 50 80 00       	add    $0x805060,%eax
  80331c:	8b 10                	mov    (%eax),%edx
  80331e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803321:	89 50 02             	mov    %edx,0x2(%eax)
  803324:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803327:	8b 40 02             	mov    0x2(%eax),%eax
  80332a:	85 c0                	test   %eax,%eax
  80332c:	74 1a                	je     803348 <realloc_block+0xf8>
  80332e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803331:	8a 00                	mov    (%eax),%al
  803333:	0f b6 c0             	movzbl %al,%eax
  803336:	c1 e0 04             	shl    $0x4,%eax
  803339:	05 60 50 80 00       	add    $0x805060,%eax
  80333e:	8b 00                	mov    (%eax),%eax
  803340:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803343:	89 50 06             	mov    %edx,0x6(%eax)
  803346:	eb 16                	jmp    80335e <realloc_block+0x10e>
  803348:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80334b:	8a 00                	mov    (%eax),%al
  80334d:	0f b6 c0             	movzbl %al,%eax
  803350:	c1 e0 04             	shl    $0x4,%eax
  803353:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803359:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80335c:	89 02                	mov    %eax,(%edx)
  80335e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803361:	8a 00                	mov    (%eax),%al
  803363:	0f b6 c0             	movzbl %al,%eax
  803366:	c1 e0 04             	shl    $0x4,%eax
  803369:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80336f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803372:	89 02                	mov    %eax,(%edx)
  803374:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803377:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80337e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803381:	8a 00                	mov    (%eax),%al
  803383:	0f b6 c0             	movzbl %al,%eax
  803386:	89 c2                	mov    %eax,%edx
  803388:	c1 e2 04             	shl    $0x4,%edx
  80338b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803391:	8b 12                	mov    (%edx),%edx
  803393:	42                   	inc    %edx
  803394:	c1 e0 04             	shl    $0x4,%eax
  803397:	05 6c 50 80 00       	add    $0x80506c,%eax
  80339c:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80339e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033a1:	8a 00                	mov    (%eax),%al
  8033a3:	0f b6 c0             	movzbl %al,%eax
  8033a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033a9:	0f 8f 02 ff ff ff    	jg     8032b1 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8033af:	8b 45 08             	mov    0x8(%ebp),%eax
  8033b2:	e9 11 02 00 00       	jmp    8035c8 <realloc_block+0x378>
	}
	uint32 check_address=address;
  8033b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8033bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033c0:	8a 00                	mov    (%eax),%al
  8033c2:	0f b6 c0             	movzbl %al,%eax
  8033c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8033c8:	eb 42                	jmp    80340c <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8033ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8033d2:	88 c1                	mov    %al,%cl
  8033d4:	d3 e2                	shl    %cl,%edx
  8033d6:	89 d0                	mov    %edx,%eax
  8033d8:	33 45 ec             	xor    -0x14(%ebp),%eax
  8033db:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033de:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033e1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8033e4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033e7:	8a 40 01             	mov    0x1(%eax),%al
  8033ea:	3c 01                	cmp    $0x1,%al
  8033ec:	75 26                	jne    803414 <realloc_block+0x1c4>
  8033ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033f1:	8a 00                	mov    (%eax),%al
  8033f3:	0f b6 c0             	movzbl %al,%eax
  8033f6:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8033f9:	75 19                	jne    803414 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8033fb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033fe:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803401:	73 06                	jae    803409 <realloc_block+0x1b9>
  803403:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803406:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803409:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80340c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80340f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803412:	7c b6                	jl     8033ca <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803414:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803417:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80341a:	0f 85 56 01 00 00    	jne    803576 <realloc_block+0x326>
		check_address=address;
  803420:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803423:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803426:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803429:	8a 00                	mov    (%eax),%al
  80342b:	0f b6 c0             	movzbl %al,%eax
  80342e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803431:	e9 e4 00 00 00       	jmp    80351a <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803436:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803439:	ba 01 00 00 00       	mov    $0x1,%edx
  80343e:	88 c1                	mov    %al,%cl
  803440:	d3 e2                	shl    %cl,%edx
  803442:	89 d0                	mov    %edx,%eax
  803444:	33 45 ec             	xor    -0x14(%ebp),%eax
  803447:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80344a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80344d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803450:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803454:	75 17                	jne    80346d <realloc_block+0x21d>
  803456:	83 ec 04             	sub    $0x4,%esp
  803459:	68 f7 41 80 00       	push   $0x8041f7
  80345e:	68 c4 00 00 00       	push   $0xc4
  803463:	68 df 41 80 00       	push   $0x8041df
  803468:	e8 4d d5 ff ff       	call   8009ba <_panic>
  80346d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803470:	8b 40 02             	mov    0x2(%eax),%eax
  803473:	85 c0                	test   %eax,%eax
  803475:	74 11                	je     803488 <realloc_block+0x238>
  803477:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80347a:	8b 40 02             	mov    0x2(%eax),%eax
  80347d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803480:	8b 52 06             	mov    0x6(%edx),%edx
  803483:	89 50 06             	mov    %edx,0x6(%eax)
  803486:	eb 19                	jmp    8034a1 <realloc_block+0x251>
  803488:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80348b:	8a 00                	mov    (%eax),%al
  80348d:	0f b6 d0             	movzbl %al,%edx
  803490:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803493:	8b 40 06             	mov    0x6(%eax),%eax
  803496:	c1 e2 04             	shl    $0x4,%edx
  803499:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80349f:	89 02                	mov    %eax,(%edx)
  8034a1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034a4:	8b 40 06             	mov    0x6(%eax),%eax
  8034a7:	85 c0                	test   %eax,%eax
  8034a9:	74 11                	je     8034bc <realloc_block+0x26c>
  8034ab:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034ae:	8b 40 06             	mov    0x6(%eax),%eax
  8034b1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8034b4:	8b 52 02             	mov    0x2(%edx),%edx
  8034b7:	89 50 02             	mov    %edx,0x2(%eax)
  8034ba:	eb 19                	jmp    8034d5 <realloc_block+0x285>
  8034bc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034bf:	8a 00                	mov    (%eax),%al
  8034c1:	0f b6 d0             	movzbl %al,%edx
  8034c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034c7:	8b 40 02             	mov    0x2(%eax),%eax
  8034ca:	c1 e2 04             	shl    $0x4,%edx
  8034cd:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8034d3:	89 02                	mov    %eax,(%edx)
  8034d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034d8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8034df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034e2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8034e9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034ec:	8a 00                	mov    (%eax),%al
  8034ee:	0f b6 c0             	movzbl %al,%eax
  8034f1:	89 c2                	mov    %eax,%edx
  8034f3:	c1 e2 04             	shl    $0x4,%edx
  8034f6:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8034fc:	8b 12                	mov    (%edx),%edx
  8034fe:	4a                   	dec    %edx
  8034ff:	c1 e0 04             	shl    $0x4,%eax
  803502:	05 6c 50 80 00       	add    $0x80506c,%eax
  803507:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803509:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80350c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80350f:	73 06                	jae    803517 <realloc_block+0x2c7>
  803511:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803514:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803517:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80351a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80351d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803520:	0f 8c 10 ff ff ff    	jl     803436 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803526:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803529:	83 c0 0a             	add    $0xa,%eax
  80352c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80352f:	8b 45 08             	mov    0x8(%ebp),%eax
  803532:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803535:	74 23                	je     80355a <realloc_block+0x30a>
  803537:	83 ec 0c             	sub    $0xc,%esp
  80353a:	ff 75 08             	pushl  0x8(%ebp)
  80353d:	e8 09 f6 ff ff       	call   802b4b <get_block_size>
  803542:	83 c4 10             	add    $0x10,%esp
  803545:	83 e8 0a             	sub    $0xa,%eax
  803548:	83 ec 04             	sub    $0x4,%esp
  80354b:	50                   	push   %eax
  80354c:	ff 75 08             	pushl  0x8(%ebp)
  80354f:	ff 75 c0             	pushl  -0x40(%ebp)
  803552:	e8 1b e3 ff ff       	call   801872 <memmove>
  803557:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80355a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80355d:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803563:	88 c2                	mov    %al,%dl
  803565:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803568:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80356a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80356d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803571:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803574:	eb 52                	jmp    8035c8 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  803576:	83 ec 0c             	sub    $0xc,%esp
  803579:	ff 75 0c             	pushl  0xc(%ebp)
  80357c:	e8 fa f5 ff ff       	call   802b7b <alloc_block>
  803581:	83 c4 10             	add    $0x10,%esp
  803584:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803587:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80358b:	74 36                	je     8035c3 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80358d:	83 ec 0c             	sub    $0xc,%esp
  803590:	ff 75 08             	pushl  0x8(%ebp)
  803593:	e8 b3 f5 ff ff       	call   802b4b <get_block_size>
  803598:	83 c4 10             	add    $0x10,%esp
  80359b:	83 e8 0a             	sub    $0xa,%eax
  80359e:	83 ec 04             	sub    $0x4,%esp
  8035a1:	50                   	push   %eax
  8035a2:	ff 75 08             	pushl  0x8(%ebp)
  8035a5:	ff 75 b8             	pushl  -0x48(%ebp)
  8035a8:	e8 4d e2 ff ff       	call   8017fa <memcpy>
  8035ad:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8035b0:	83 ec 0c             	sub    $0xc,%esp
  8035b3:	ff 75 08             	pushl  0x8(%ebp)
  8035b6:	e8 76 fa ff ff       	call   803031 <free_block>
  8035bb:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8035be:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8035c1:	eb 05                	jmp    8035c8 <realloc_block+0x378>
	}
	return NULL;
  8035c3:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8035c8:	c9                   	leave  
  8035c9:	c3                   	ret    
  8035ca:	66 90                	xchg   %ax,%ax

008035cc <__udivdi3>:
  8035cc:	55                   	push   %ebp
  8035cd:	57                   	push   %edi
  8035ce:	56                   	push   %esi
  8035cf:	53                   	push   %ebx
  8035d0:	83 ec 1c             	sub    $0x1c,%esp
  8035d3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8035d7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8035db:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035df:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035e3:	89 ca                	mov    %ecx,%edx
  8035e5:	89 f8                	mov    %edi,%eax
  8035e7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035eb:	85 f6                	test   %esi,%esi
  8035ed:	75 2d                	jne    80361c <__udivdi3+0x50>
  8035ef:	39 cf                	cmp    %ecx,%edi
  8035f1:	77 65                	ja     803658 <__udivdi3+0x8c>
  8035f3:	89 fd                	mov    %edi,%ebp
  8035f5:	85 ff                	test   %edi,%edi
  8035f7:	75 0b                	jne    803604 <__udivdi3+0x38>
  8035f9:	b8 01 00 00 00       	mov    $0x1,%eax
  8035fe:	31 d2                	xor    %edx,%edx
  803600:	f7 f7                	div    %edi
  803602:	89 c5                	mov    %eax,%ebp
  803604:	31 d2                	xor    %edx,%edx
  803606:	89 c8                	mov    %ecx,%eax
  803608:	f7 f5                	div    %ebp
  80360a:	89 c1                	mov    %eax,%ecx
  80360c:	89 d8                	mov    %ebx,%eax
  80360e:	f7 f5                	div    %ebp
  803610:	89 cf                	mov    %ecx,%edi
  803612:	89 fa                	mov    %edi,%edx
  803614:	83 c4 1c             	add    $0x1c,%esp
  803617:	5b                   	pop    %ebx
  803618:	5e                   	pop    %esi
  803619:	5f                   	pop    %edi
  80361a:	5d                   	pop    %ebp
  80361b:	c3                   	ret    
  80361c:	39 ce                	cmp    %ecx,%esi
  80361e:	77 28                	ja     803648 <__udivdi3+0x7c>
  803620:	0f bd fe             	bsr    %esi,%edi
  803623:	83 f7 1f             	xor    $0x1f,%edi
  803626:	75 40                	jne    803668 <__udivdi3+0x9c>
  803628:	39 ce                	cmp    %ecx,%esi
  80362a:	72 0a                	jb     803636 <__udivdi3+0x6a>
  80362c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803630:	0f 87 9e 00 00 00    	ja     8036d4 <__udivdi3+0x108>
  803636:	b8 01 00 00 00       	mov    $0x1,%eax
  80363b:	89 fa                	mov    %edi,%edx
  80363d:	83 c4 1c             	add    $0x1c,%esp
  803640:	5b                   	pop    %ebx
  803641:	5e                   	pop    %esi
  803642:	5f                   	pop    %edi
  803643:	5d                   	pop    %ebp
  803644:	c3                   	ret    
  803645:	8d 76 00             	lea    0x0(%esi),%esi
  803648:	31 ff                	xor    %edi,%edi
  80364a:	31 c0                	xor    %eax,%eax
  80364c:	89 fa                	mov    %edi,%edx
  80364e:	83 c4 1c             	add    $0x1c,%esp
  803651:	5b                   	pop    %ebx
  803652:	5e                   	pop    %esi
  803653:	5f                   	pop    %edi
  803654:	5d                   	pop    %ebp
  803655:	c3                   	ret    
  803656:	66 90                	xchg   %ax,%ax
  803658:	89 d8                	mov    %ebx,%eax
  80365a:	f7 f7                	div    %edi
  80365c:	31 ff                	xor    %edi,%edi
  80365e:	89 fa                	mov    %edi,%edx
  803660:	83 c4 1c             	add    $0x1c,%esp
  803663:	5b                   	pop    %ebx
  803664:	5e                   	pop    %esi
  803665:	5f                   	pop    %edi
  803666:	5d                   	pop    %ebp
  803667:	c3                   	ret    
  803668:	bd 20 00 00 00       	mov    $0x20,%ebp
  80366d:	89 eb                	mov    %ebp,%ebx
  80366f:	29 fb                	sub    %edi,%ebx
  803671:	89 f9                	mov    %edi,%ecx
  803673:	d3 e6                	shl    %cl,%esi
  803675:	89 c5                	mov    %eax,%ebp
  803677:	88 d9                	mov    %bl,%cl
  803679:	d3 ed                	shr    %cl,%ebp
  80367b:	89 e9                	mov    %ebp,%ecx
  80367d:	09 f1                	or     %esi,%ecx
  80367f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803683:	89 f9                	mov    %edi,%ecx
  803685:	d3 e0                	shl    %cl,%eax
  803687:	89 c5                	mov    %eax,%ebp
  803689:	89 d6                	mov    %edx,%esi
  80368b:	88 d9                	mov    %bl,%cl
  80368d:	d3 ee                	shr    %cl,%esi
  80368f:	89 f9                	mov    %edi,%ecx
  803691:	d3 e2                	shl    %cl,%edx
  803693:	8b 44 24 08          	mov    0x8(%esp),%eax
  803697:	88 d9                	mov    %bl,%cl
  803699:	d3 e8                	shr    %cl,%eax
  80369b:	09 c2                	or     %eax,%edx
  80369d:	89 d0                	mov    %edx,%eax
  80369f:	89 f2                	mov    %esi,%edx
  8036a1:	f7 74 24 0c          	divl   0xc(%esp)
  8036a5:	89 d6                	mov    %edx,%esi
  8036a7:	89 c3                	mov    %eax,%ebx
  8036a9:	f7 e5                	mul    %ebp
  8036ab:	39 d6                	cmp    %edx,%esi
  8036ad:	72 19                	jb     8036c8 <__udivdi3+0xfc>
  8036af:	74 0b                	je     8036bc <__udivdi3+0xf0>
  8036b1:	89 d8                	mov    %ebx,%eax
  8036b3:	31 ff                	xor    %edi,%edi
  8036b5:	e9 58 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036ba:	66 90                	xchg   %ax,%ax
  8036bc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8036c0:	89 f9                	mov    %edi,%ecx
  8036c2:	d3 e2                	shl    %cl,%edx
  8036c4:	39 c2                	cmp    %eax,%edx
  8036c6:	73 e9                	jae    8036b1 <__udivdi3+0xe5>
  8036c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8036cb:	31 ff                	xor    %edi,%edi
  8036cd:	e9 40 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036d2:	66 90                	xchg   %ax,%ax
  8036d4:	31 c0                	xor    %eax,%eax
  8036d6:	e9 37 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036db:	90                   	nop

008036dc <__umoddi3>:
  8036dc:	55                   	push   %ebp
  8036dd:	57                   	push   %edi
  8036de:	56                   	push   %esi
  8036df:	53                   	push   %ebx
  8036e0:	83 ec 1c             	sub    $0x1c,%esp
  8036e3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036e7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036ef:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036f3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036f7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036fb:	89 f3                	mov    %esi,%ebx
  8036fd:	89 fa                	mov    %edi,%edx
  8036ff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803703:	89 34 24             	mov    %esi,(%esp)
  803706:	85 c0                	test   %eax,%eax
  803708:	75 1a                	jne    803724 <__umoddi3+0x48>
  80370a:	39 f7                	cmp    %esi,%edi
  80370c:	0f 86 a2 00 00 00    	jbe    8037b4 <__umoddi3+0xd8>
  803712:	89 c8                	mov    %ecx,%eax
  803714:	89 f2                	mov    %esi,%edx
  803716:	f7 f7                	div    %edi
  803718:	89 d0                	mov    %edx,%eax
  80371a:	31 d2                	xor    %edx,%edx
  80371c:	83 c4 1c             	add    $0x1c,%esp
  80371f:	5b                   	pop    %ebx
  803720:	5e                   	pop    %esi
  803721:	5f                   	pop    %edi
  803722:	5d                   	pop    %ebp
  803723:	c3                   	ret    
  803724:	39 f0                	cmp    %esi,%eax
  803726:	0f 87 ac 00 00 00    	ja     8037d8 <__umoddi3+0xfc>
  80372c:	0f bd e8             	bsr    %eax,%ebp
  80372f:	83 f5 1f             	xor    $0x1f,%ebp
  803732:	0f 84 ac 00 00 00    	je     8037e4 <__umoddi3+0x108>
  803738:	bf 20 00 00 00       	mov    $0x20,%edi
  80373d:	29 ef                	sub    %ebp,%edi
  80373f:	89 fe                	mov    %edi,%esi
  803741:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803745:	89 e9                	mov    %ebp,%ecx
  803747:	d3 e0                	shl    %cl,%eax
  803749:	89 d7                	mov    %edx,%edi
  80374b:	89 f1                	mov    %esi,%ecx
  80374d:	d3 ef                	shr    %cl,%edi
  80374f:	09 c7                	or     %eax,%edi
  803751:	89 e9                	mov    %ebp,%ecx
  803753:	d3 e2                	shl    %cl,%edx
  803755:	89 14 24             	mov    %edx,(%esp)
  803758:	89 d8                	mov    %ebx,%eax
  80375a:	d3 e0                	shl    %cl,%eax
  80375c:	89 c2                	mov    %eax,%edx
  80375e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803762:	d3 e0                	shl    %cl,%eax
  803764:	89 44 24 04          	mov    %eax,0x4(%esp)
  803768:	8b 44 24 08          	mov    0x8(%esp),%eax
  80376c:	89 f1                	mov    %esi,%ecx
  80376e:	d3 e8                	shr    %cl,%eax
  803770:	09 d0                	or     %edx,%eax
  803772:	d3 eb                	shr    %cl,%ebx
  803774:	89 da                	mov    %ebx,%edx
  803776:	f7 f7                	div    %edi
  803778:	89 d3                	mov    %edx,%ebx
  80377a:	f7 24 24             	mull   (%esp)
  80377d:	89 c6                	mov    %eax,%esi
  80377f:	89 d1                	mov    %edx,%ecx
  803781:	39 d3                	cmp    %edx,%ebx
  803783:	0f 82 87 00 00 00    	jb     803810 <__umoddi3+0x134>
  803789:	0f 84 91 00 00 00    	je     803820 <__umoddi3+0x144>
  80378f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803793:	29 f2                	sub    %esi,%edx
  803795:	19 cb                	sbb    %ecx,%ebx
  803797:	89 d8                	mov    %ebx,%eax
  803799:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80379d:	d3 e0                	shl    %cl,%eax
  80379f:	89 e9                	mov    %ebp,%ecx
  8037a1:	d3 ea                	shr    %cl,%edx
  8037a3:	09 d0                	or     %edx,%eax
  8037a5:	89 e9                	mov    %ebp,%ecx
  8037a7:	d3 eb                	shr    %cl,%ebx
  8037a9:	89 da                	mov    %ebx,%edx
  8037ab:	83 c4 1c             	add    $0x1c,%esp
  8037ae:	5b                   	pop    %ebx
  8037af:	5e                   	pop    %esi
  8037b0:	5f                   	pop    %edi
  8037b1:	5d                   	pop    %ebp
  8037b2:	c3                   	ret    
  8037b3:	90                   	nop
  8037b4:	89 fd                	mov    %edi,%ebp
  8037b6:	85 ff                	test   %edi,%edi
  8037b8:	75 0b                	jne    8037c5 <__umoddi3+0xe9>
  8037ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8037bf:	31 d2                	xor    %edx,%edx
  8037c1:	f7 f7                	div    %edi
  8037c3:	89 c5                	mov    %eax,%ebp
  8037c5:	89 f0                	mov    %esi,%eax
  8037c7:	31 d2                	xor    %edx,%edx
  8037c9:	f7 f5                	div    %ebp
  8037cb:	89 c8                	mov    %ecx,%eax
  8037cd:	f7 f5                	div    %ebp
  8037cf:	89 d0                	mov    %edx,%eax
  8037d1:	e9 44 ff ff ff       	jmp    80371a <__umoddi3+0x3e>
  8037d6:	66 90                	xchg   %ax,%ax
  8037d8:	89 c8                	mov    %ecx,%eax
  8037da:	89 f2                	mov    %esi,%edx
  8037dc:	83 c4 1c             	add    $0x1c,%esp
  8037df:	5b                   	pop    %ebx
  8037e0:	5e                   	pop    %esi
  8037e1:	5f                   	pop    %edi
  8037e2:	5d                   	pop    %ebp
  8037e3:	c3                   	ret    
  8037e4:	3b 04 24             	cmp    (%esp),%eax
  8037e7:	72 06                	jb     8037ef <__umoddi3+0x113>
  8037e9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037ed:	77 0f                	ja     8037fe <__umoddi3+0x122>
  8037ef:	89 f2                	mov    %esi,%edx
  8037f1:	29 f9                	sub    %edi,%ecx
  8037f3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037f7:	89 14 24             	mov    %edx,(%esp)
  8037fa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037fe:	8b 44 24 04          	mov    0x4(%esp),%eax
  803802:	8b 14 24             	mov    (%esp),%edx
  803805:	83 c4 1c             	add    $0x1c,%esp
  803808:	5b                   	pop    %ebx
  803809:	5e                   	pop    %esi
  80380a:	5f                   	pop    %edi
  80380b:	5d                   	pop    %ebp
  80380c:	c3                   	ret    
  80380d:	8d 76 00             	lea    0x0(%esi),%esi
  803810:	2b 04 24             	sub    (%esp),%eax
  803813:	19 fa                	sbb    %edi,%edx
  803815:	89 d1                	mov    %edx,%ecx
  803817:	89 c6                	mov    %eax,%esi
  803819:	e9 71 ff ff ff       	jmp    80378f <__umoddi3+0xb3>
  80381e:	66 90                	xchg   %ax,%ax
  803820:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803824:	72 ea                	jb     803810 <__umoddi3+0x134>
  803826:	89 d9                	mov    %ebx,%ecx
  803828:	e9 62 ff ff ff       	jmp    80378f <__umoddi3+0xb3>
