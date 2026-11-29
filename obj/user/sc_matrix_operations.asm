
obj/user/sc_matrix_operations:     file format elf32-i386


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
  800031:	e8 05 0a 00 00       	call   800a3b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements);
int64** MatrixAddition(int **M1, int **M2, int NumOfElements);
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 34 01 00 00    	sub    $0x134,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 ec 03 00 00 00 	movl   $0x3,-0x14(%ebp)
	int NumOfRep = 0;
  800050:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	do
	{
		val = 0;
  800057:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80005e:	e8 3d 25 00 00       	call   8025a0 <sys_lock_cons>
		{
			cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 c0 34 80 00       	push   $0x8034c0
  80006b:	e8 f9 0e 00 00       	call   800f69 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 c4 34 80 00       	push   $0x8034c4
  80007b:	e8 e9 0e 00 00       	call   800f69 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 e8 34 80 00       	push   $0x8034e8
  80008b:	e8 d9 0e 00 00       	call   800f69 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 c4 34 80 00       	push   $0x8034c4
  80009b:	e8 c9 0e 00 00       	call   800f69 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 c0 34 80 00       	push   $0x8034c0
  8000ab:	e8 b9 0e 00 00       	call   800f69 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

			//readline("Enter the number of elements: ", Line);
			//NumOfElements = strtol(Line, NULL, 10) ;
			NumOfElements = 250 ;						//Add & Sub
  8000b3:	c7 45 ec fa 00 00 00 	movl   $0xfa,-0x14(%ebp)
			if (NumOfRep % 3 == 2) 	NumOfElements = 200 ;	//Mul
  8000ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000bd:	b9 03 00 00 00       	mov    $0x3,%ecx
  8000c2:	99                   	cltd   
  8000c3:	f7 f9                	idiv   %ecx
  8000c5:	89 d0                	mov    %edx,%eax
  8000c7:	83 f8 02             	cmp    $0x2,%eax
  8000ca:	75 07                	jne    8000d3 <_main+0x9b>
  8000cc:	c7 45 ec c8 00 00 00 	movl   $0xc8,-0x14(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000d3:	83 ec 08             	sub    $0x8,%esp
  8000d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d9:	68 0c 35 80 00       	push   $0x80350c
  8000de:	e8 86 0e 00 00       	call   800f69 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 2e 35 80 00       	push   $0x80352e
  8000ee:	e8 76 0e 00 00       	call   800f69 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000f9:	83 c0 02             	add    $0x2,%eax
  8000fc:	83 f8 04             	cmp    $0x4,%eax
  8000ff:	77 16                	ja     800117 <_main+0xdf>
  800101:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 37 35 80 00       	push   $0x803537
  80010d:	e8 57 0e 00 00       	call   800f69 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
  800115:	eb 40                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  800117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80011a:	83 e8 03             	sub    $0x3,%eax
  80011d:	83 f8 02             	cmp    $0x2,%eax
  800120:	77 16                	ja     800138 <_main+0x100>
  800122:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800126:	83 ec 0c             	sub    $0xc,%esp
  800129:	68 45 35 80 00       	push   $0x803545
  80012e:	e8 36 0e 00 00       	call   800f69 <cprintf>
  800133:	83 c4 10             	add    $0x10,%esp
  800136:	eb 1f                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  800138:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80013b:	83 e8 06             	sub    $0x6,%eax
  80013e:	83 f8 02             	cmp    $0x2,%eax
  800141:	77 14                	ja     800157 <_main+0x11f>
  800143:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800147:	83 ec 0c             	sub    $0xc,%esp
  80014a:	68 53 35 80 00       	push   $0x803553
  80014f:	e8 15 0e 00 00       	call   800f69 <cprintf>
  800154:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800157:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80015b:	74 10                	je     80016d <_main+0x135>
  80015d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800161:	74 0a                	je     80016d <_main+0x135>
  800163:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800167:	0f 85 79 ff ff ff    	jne    8000e6 <_main+0xae>

			if (Chose == 'b')
  80016d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800171:	75 07                	jne    80017a <_main+0x142>
			{
				//			readline("Enter the value to be initialized: ", Line);
				//			val = strtol(Line, NULL, 10) ;
				val = 1;
  800173:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
			}
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  80017a:	e8 3b 24 00 00       	call   8025ba <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  80017f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800182:	c1 e0 02             	shl    $0x2,%eax
  800185:	83 ec 0c             	sub    $0xc,%esp
  800188:	50                   	push   %eax
  800189:	e8 cd 1e 00 00       	call   80205b <malloc>
  80018e:	83 c4 10             	add    $0x10,%esp
  800191:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  800194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800197:	c1 e0 02             	shl    $0x2,%eax
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	50                   	push   %eax
  80019e:	e8 b8 1e 00 00       	call   80205b <malloc>
  8001a3:	83 c4 10             	add    $0x10,%esp
  8001a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001a9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b0:	eb 4b                	jmp    8001fd <_main+0x1c5>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001bf:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001c5:	c1 e0 02             	shl    $0x2,%eax
  8001c8:	83 ec 0c             	sub    $0xc,%esp
  8001cb:	50                   	push   %eax
  8001cc:	e8 8a 1e 00 00       	call   80205b <malloc>
  8001d1:	83 c4 10             	add    $0x10,%esp
  8001d4:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8001e3:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001e9:	c1 e0 02             	shl    $0x2,%eax
  8001ec:	83 ec 0c             	sub    $0xc,%esp
  8001ef:	50                   	push   %eax
  8001f0:	e8 66 1e 00 00       	call   80205b <malloc>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  8001fa:	ff 45 e4             	incl   -0x1c(%ebp)
  8001fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800200:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  800203:	7c ad                	jl     8001b2 <_main+0x17a>
		}

		//cprintf("matrices are created\n");

		int  i ;
		switch (Chose)
  800205:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800209:	83 f8 62             	cmp    $0x62,%eax
  80020c:	74 2e                	je     80023c <_main+0x204>
  80020e:	83 f8 63             	cmp    $0x63,%eax
  800211:	74 53                	je     800266 <_main+0x22e>
  800213:	83 f8 61             	cmp    $0x61,%eax
  800216:	75 72                	jne    80028a <_main+0x252>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	ff 75 ec             	pushl  -0x14(%ebp)
  80021e:	ff 75 d8             	pushl  -0x28(%ebp)
  800221:	e8 e2 05 00 00       	call   800808 <InitializeAscending>
  800226:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  800229:	83 ec 08             	sub    $0x8,%esp
  80022c:	ff 75 ec             	pushl  -0x14(%ebp)
  80022f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800232:	e8 d1 05 00 00       	call   800808 <InitializeAscending>
  800237:	83 c4 10             	add    $0x10,%esp
			break ;
  80023a:	eb 70                	jmp    8002ac <_main+0x274>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  80023c:	83 ec 04             	sub    $0x4,%esp
  80023f:	ff 75 f0             	pushl  -0x10(%ebp)
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	ff 75 d8             	pushl  -0x28(%ebp)
  800248:	e8 0a 06 00 00       	call   800857 <InitializeIdentical>
  80024d:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800250:	83 ec 04             	sub    $0x4,%esp
  800253:	ff 75 f0             	pushl  -0x10(%ebp)
  800256:	ff 75 ec             	pushl  -0x14(%ebp)
  800259:	ff 75 d4             	pushl  -0x2c(%ebp)
  80025c:	e8 f6 05 00 00       	call   800857 <InitializeIdentical>
  800261:	83 c4 10             	add    $0x10,%esp
			break ;
  800264:	eb 46                	jmp    8002ac <_main+0x274>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	ff 75 ec             	pushl  -0x14(%ebp)
  80026c:	ff 75 d8             	pushl  -0x28(%ebp)
  80026f:	e8 32 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800274:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 ec             	pushl  -0x14(%ebp)
  80027d:	ff 75 d4             	pushl  -0x2c(%ebp)
  800280:	e8 21 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800285:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  800288:	eb 22                	jmp    8002ac <_main+0x274>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 ec             	pushl  -0x14(%ebp)
  800290:	ff 75 d8             	pushl  -0x28(%ebp)
  800293:	e8 0e 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800298:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80029b:	83 ec 08             	sub    $0x8,%esp
  80029e:	ff 75 ec             	pushl  -0x14(%ebp)
  8002a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8002a4:	e8 fd 05 00 00       	call   8008a6 <InitializeSemiRandom>
  8002a9:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002ac:	e8 ef 22 00 00       	call   8025a0 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	68 2e 35 80 00       	push   $0x80352e
  8002b9:	e8 ab 0c 00 00       	call   800f69 <cprintf>
  8002be:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep % 3 == 0) 		{ Chose = 'a'; cprintf("a) Add (+) \n");}
  8002c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8002c4:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002c9:	99                   	cltd   
  8002ca:	f7 f9                	idiv   %ecx
  8002cc:	89 d0                	mov    %edx,%eax
  8002ce:	85 c0                	test   %eax,%eax
  8002d0:	75 16                	jne    8002e8 <_main+0x2b0>
  8002d2:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  8002d6:	83 ec 0c             	sub    $0xc,%esp
  8002d9:	68 63 35 80 00       	push   $0x803563
  8002de:	e8 86 0c 00 00       	call   800f69 <cprintf>
  8002e3:	83 c4 10             	add    $0x10,%esp
  8002e6:	eb 4e                	jmp    800336 <_main+0x2fe>
				else if (NumOfRep%3 == 1) 	{ Chose = 'b'; cprintf("b) Sub (-) \n");}
  8002e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8002eb:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002f0:	99                   	cltd   
  8002f1:	f7 f9                	idiv   %ecx
  8002f3:	89 d0                	mov    %edx,%eax
  8002f5:	83 f8 01             	cmp    $0x1,%eax
  8002f8:	75 16                	jne    800310 <_main+0x2d8>
  8002fa:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  8002fe:	83 ec 0c             	sub    $0xc,%esp
  800301:	68 70 35 80 00       	push   $0x803570
  800306:	e8 5e 0c 00 00       	call   800f69 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
  80030e:	eb 26                	jmp    800336 <_main+0x2fe>
				else if (NumOfRep%3 == 2) 	{ Chose = 'c'; cprintf("c) Mul (x) \n");}
  800310:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800313:	b9 03 00 00 00       	mov    $0x3,%ecx
  800318:	99                   	cltd   
  800319:	f7 f9                	idiv   %ecx
  80031b:	89 d0                	mov    %edx,%eax
  80031d:	83 f8 02             	cmp    $0x2,%eax
  800320:	75 14                	jne    800336 <_main+0x2fe>
  800322:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800326:	83 ec 0c             	sub    $0xc,%esp
  800329:	68 7d 35 80 00       	push   $0x80357d
  80032e:	e8 36 0c 00 00       	call   800f69 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800336:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80033a:	74 10                	je     80034c <_main+0x314>
  80033c:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800340:	74 0a                	je     80034c <_main+0x314>
  800342:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800346:	0f 85 65 ff ff ff    	jne    8002b1 <_main+0x279>
		}
		sys_unlock_cons();
  80034c:	e8 69 22 00 00       	call   8025ba <sys_unlock_cons>


		int64** Res = NULL ;
  800351:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		switch (Chose)
  800358:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80035c:	83 f8 62             	cmp    $0x62,%eax
  80035f:	74 23                	je     800384 <_main+0x34c>
  800361:	83 f8 63             	cmp    $0x63,%eax
  800364:	74 37                	je     80039d <_main+0x365>
  800366:	83 f8 61             	cmp    $0x61,%eax
  800369:	75 4b                	jne    8003b6 <_main+0x37e>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  80036b:	83 ec 04             	sub    $0x4,%esp
  80036e:	ff 75 ec             	pushl  -0x14(%ebp)
  800371:	ff 75 d4             	pushl  -0x2c(%ebp)
  800374:	ff 75 d8             	pushl  -0x28(%ebp)
  800377:	e8 d2 02 00 00       	call   80064e <MatrixAddition>
  80037c:	83 c4 10             	add    $0x10,%esp
  80037f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800382:	eb 49                	jmp    8003cd <_main+0x395>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  800384:	83 ec 04             	sub    $0x4,%esp
  800387:	ff 75 ec             	pushl  -0x14(%ebp)
  80038a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80038d:	ff 75 d8             	pushl  -0x28(%ebp)
  800390:	e8 95 03 00 00       	call   80072a <MatrixSubtraction>
  800395:	83 c4 10             	add    $0x10,%esp
  800398:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  80039b:	eb 30                	jmp    8003cd <_main+0x395>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  80039d:	83 ec 04             	sub    $0x4,%esp
  8003a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8003a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003a6:	ff 75 d8             	pushl  -0x28(%ebp)
  8003a9:	e8 50 01 00 00       	call   8004fe <MatrixMultiply>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003b4:	eb 17                	jmp    8003cd <_main+0x395>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003b6:	83 ec 04             	sub    $0x4,%esp
  8003b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8003bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003bf:	ff 75 d8             	pushl  -0x28(%ebp)
  8003c2:	e8 87 02 00 00       	call   80064e <MatrixAddition>
  8003c7:	83 c4 10             	add    $0x10,%esp
  8003ca:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
		}

		if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  8003cd:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8003d2:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8003d7:	76 17                	jbe    8003f0 <_main+0x3b8>
			panic("page alloc is invoked!!");
  8003d9:	83 ec 04             	sub    $0x4,%esp
  8003dc:	68 8a 35 80 00       	push   $0x80358a
  8003e1:	68 87 00 00 00       	push   $0x87
  8003e6:	68 a2 35 80 00       	push   $0x8035a2
  8003eb:	e8 ab 08 00 00       	call   800c9b <_panic>

		sys_lock_cons();
  8003f0:	e8 ab 21 00 00       	call   8025a0 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 be 35 80 00       	push   $0x8035be
  8003fd:	e8 67 0b 00 00       	call   800f69 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800405:	e8 b0 21 00 00       	call   8025ba <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  80040a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800411:	eb 5a                	jmp    80046d <_main+0x435>
		{
			free(M1[i]);
  800413:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800420:	01 d0                	add    %edx,%eax
  800422:	8b 00                	mov    (%eax),%eax
  800424:	83 ec 0c             	sub    $0xc,%esp
  800427:	50                   	push   %eax
  800428:	e8 74 1e 00 00       	call   8022a1 <free>
  80042d:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	50                   	push   %eax
  800445:	e8 57 1e 00 00       	call   8022a1 <free>
  80044a:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80044d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800450:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80045a:	01 d0                	add    %edx,%eax
  80045c:	8b 00                	mov    (%eax),%eax
  80045e:	83 ec 0c             	sub    $0xc,%esp
  800461:	50                   	push   %eax
  800462:	e8 3a 1e 00 00       	call   8022a1 <free>
  800467:	83 c4 10             	add    $0x10,%esp
		{
			cprintf("Operation is COMPLETED.\n");
		}
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  80046a:	ff 45 dc             	incl   -0x24(%ebp)
  80046d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800470:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  800473:	7c 9e                	jl     800413 <_main+0x3db>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 d8             	pushl  -0x28(%ebp)
  80047b:	e8 21 1e 00 00       	call   8022a1 <free>
  800480:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800483:	83 ec 0c             	sub    $0xc,%esp
  800486:	ff 75 d4             	pushl  -0x2c(%ebp)
  800489:	e8 13 1e 00 00       	call   8022a1 <free>
  80048e:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	ff 75 e0             	pushl  -0x20(%ebp)
  800497:	e8 05 1e 00 00       	call   8022a1 <free>
  80049c:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  80049f:	ff 45 e8             	incl   -0x18(%ebp)

		sys_lock_cons();
  8004a2:	e8 f9 20 00 00       	call   8025a0 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 d7 35 80 00       	push   $0x8035d7
  8004af:	e8 b5 0a 00 00       	call   800f69 <cprintf>
  8004b4:	83 c4 10             	add    $0x10,%esp
			if (NumOfRep == 9)
  8004b7:	83 7d e8 09          	cmpl   $0x9,-0x18(%ebp)
  8004bb:	75 06                	jne    8004c3 <_main+0x48b>
				Chose = 'n' ;
  8004bd:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
  8004c1:	eb 04                	jmp    8004c7 <_main+0x48f>
			else
				Chose = 'y' ;
  8004c3:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
			cputchar(Chose);
  8004c7:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8004cb:	83 ec 0c             	sub    $0xc,%esp
  8004ce:	50                   	push   %eax
  8004cf:	e8 25 05 00 00       	call   8009f9 <cputchar>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	6a 0a                	push   $0xa
  8004dc:	e8 18 05 00 00       	call   8009f9 <cputchar>
  8004e1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e4:	e8 d1 20 00 00       	call   8025ba <sys_unlock_cons>

	} while (Chose == 'y');
  8004e9:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004ed:	0f 84 64 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004f3:	e8 28 24 00 00       	call   802920 <inctst>
}
  8004f8:	90                   	nop
  8004f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004fc:	c9                   	leave  
  8004fd:	c3                   	ret    

008004fe <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004fe:	55                   	push   %ebp
  8004ff:	89 e5                	mov    %esp,%ebp
  800501:	57                   	push   %edi
  800502:	56                   	push   %esi
  800503:	53                   	push   %ebx
  800504:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800507:	8b 45 10             	mov    0x10(%ebp),%eax
  80050a:	c1 e0 03             	shl    $0x3,%eax
  80050d:	83 ec 0c             	sub    $0xc,%esp
  800510:	50                   	push   %eax
  800511:	e8 45 1b 00 00       	call   80205b <malloc>
  800516:	83 c4 10             	add    $0x10,%esp
  800519:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80051c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800523:	eb 27                	jmp    80054c <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800525:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800528:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800532:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800535:	8b 45 10             	mov    0x10(%ebp),%eax
  800538:	c1 e0 03             	shl    $0x3,%eax
  80053b:	83 ec 0c             	sub    $0xc,%esp
  80053e:	50                   	push   %eax
  80053f:	e8 17 1b 00 00       	call   80205b <malloc>
  800544:	83 c4 10             	add    $0x10,%esp
  800547:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800549:	ff 45 e4             	incl   -0x1c(%ebp)
  80054c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80054f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800552:	7c d1                	jl     800525 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800554:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80055b:	e9 d7 00 00 00       	jmp    800637 <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800560:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800567:	e9 bc 00 00 00       	jmp    800628 <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  80056c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80056f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800576:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	8b 00                	mov    (%eax),%eax
  80057d:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800580:	c1 e2 03             	shl    $0x3,%edx
  800583:	01 d0                	add    %edx,%eax
  800585:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80058b:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800592:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800599:	eb 7e                	jmp    800619 <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80059b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a8:	01 d0                	add    %edx,%eax
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005af:	c1 e2 03             	shl    $0x3,%edx
  8005b2:	8d 34 10             	lea    (%eax,%edx,1),%esi
  8005b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005c2:	01 d0                	add    %edx,%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005c9:	c1 e2 03             	shl    $0x3,%edx
  8005cc:	01 d0                	add    %edx,%eax
  8005ce:	8b 08                	mov    (%eax),%ecx
  8005d0:	8b 58 04             	mov    0x4(%eax),%ebx
  8005d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005d6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	01 d0                	add    %edx,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005e7:	c1 e2 02             	shl    $0x2,%edx
  8005ea:	01 d0                	add    %edx,%eax
  8005ec:	8b 10                	mov    (%eax),%edx
  8005ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005f1:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fb:	01 f8                	add    %edi,%eax
  8005fd:	8b 00                	mov    (%eax),%eax
  8005ff:	8b 7d dc             	mov    -0x24(%ebp),%edi
  800602:	c1 e7 02             	shl    $0x2,%edi
  800605:	01 f8                	add    %edi,%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	0f af c2             	imul   %edx,%eax
  80060c:	99                   	cltd   
  80060d:	01 c8                	add    %ecx,%eax
  80060f:	11 da                	adc    %ebx,%edx
  800611:	89 06                	mov    %eax,(%esi)
  800613:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  800616:	ff 45 d8             	incl   -0x28(%ebp)
  800619:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80061c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80061f:	0f 8c 76 ff ff ff    	jl     80059b <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800625:	ff 45 dc             	incl   -0x24(%ebp)
  800628:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80062b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80062e:	0f 8c 38 ff ff ff    	jl     80056c <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800634:	ff 45 e0             	incl   -0x20(%ebp)
  800637:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80063a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80063d:	0f 8c 1d ff ff ff    	jl     800560 <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800643:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  800646:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800649:	5b                   	pop    %ebx
  80064a:	5e                   	pop    %esi
  80064b:	5f                   	pop    %edi
  80064c:	5d                   	pop    %ebp
  80064d:	c3                   	ret    

0080064e <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  80064e:	55                   	push   %ebp
  80064f:	89 e5                	mov    %esp,%ebp
  800651:	53                   	push   %ebx
  800652:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800655:	8b 45 10             	mov    0x10(%ebp),%eax
  800658:	c1 e0 03             	shl    $0x3,%eax
  80065b:	83 ec 0c             	sub    $0xc,%esp
  80065e:	50                   	push   %eax
  80065f:	e8 f7 19 00 00       	call   80205b <malloc>
  800664:	83 c4 10             	add    $0x10,%esp
  800667:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80066a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800671:	eb 27                	jmp    80069a <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800673:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800676:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80067d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800680:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800683:	8b 45 10             	mov    0x10(%ebp),%eax
  800686:	c1 e0 03             	shl    $0x3,%eax
  800689:	83 ec 0c             	sub    $0xc,%esp
  80068c:	50                   	push   %eax
  80068d:	e8 c9 19 00 00       	call   80205b <malloc>
  800692:	83 c4 10             	add    $0x10,%esp
  800695:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800697:	ff 45 f4             	incl   -0xc(%ebp)
  80069a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80069d:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006a0:	7c d1                	jl     800673 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006a2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006a9:	eb 6f                	jmp    80071a <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006ab:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8006b2:	eb 5b                	jmp    80070f <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  8006b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006c1:	01 d0                	add    %edx,%eax
  8006c3:	8b 00                	mov    (%eax),%eax
  8006c5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c8:	c1 e2 03             	shl    $0x3,%edx
  8006cb:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	01 d0                	add    %edx,%eax
  8006dd:	8b 00                	mov    (%eax),%eax
  8006df:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006e2:	c1 e2 02             	shl    $0x2,%edx
  8006e5:	01 d0                	add    %edx,%eax
  8006e7:	8b 10                	mov    (%eax),%edx
  8006e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006ec:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f6:	01 d8                	add    %ebx,%eax
  8006f8:	8b 00                	mov    (%eax),%eax
  8006fa:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006fd:	c1 e3 02             	shl    $0x2,%ebx
  800700:	01 d8                	add    %ebx,%eax
  800702:	8b 00                	mov    (%eax),%eax
  800704:	01 d0                	add    %edx,%eax
  800706:	99                   	cltd   
  800707:	89 01                	mov    %eax,(%ecx)
  800709:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  80070c:	ff 45 ec             	incl   -0x14(%ebp)
  80070f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800712:	3b 45 10             	cmp    0x10(%ebp),%eax
  800715:	7c 9d                	jl     8006b4 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800717:	ff 45 f0             	incl   -0x10(%ebp)
  80071a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800720:	7c 89                	jl     8006ab <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800722:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800725:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800728:	c9                   	leave  
  800729:	c3                   	ret    

0080072a <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  80072a:	55                   	push   %ebp
  80072b:	89 e5                	mov    %esp,%ebp
  80072d:	53                   	push   %ebx
  80072e:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800731:	8b 45 10             	mov    0x10(%ebp),%eax
  800734:	c1 e0 03             	shl    $0x3,%eax
  800737:	83 ec 0c             	sub    $0xc,%esp
  80073a:	50                   	push   %eax
  80073b:	e8 1b 19 00 00       	call   80205b <malloc>
  800740:	83 c4 10             	add    $0x10,%esp
  800743:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800746:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80074d:	eb 27                	jmp    800776 <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  80074f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800752:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800759:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80075c:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80075f:	8b 45 10             	mov    0x10(%ebp),%eax
  800762:	c1 e0 03             	shl    $0x3,%eax
  800765:	83 ec 0c             	sub    $0xc,%esp
  800768:	50                   	push   %eax
  800769:	e8 ed 18 00 00       	call   80205b <malloc>
  80076e:	83 c4 10             	add    $0x10,%esp
  800771:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800773:	ff 45 f4             	incl   -0xc(%ebp)
  800776:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800779:	3b 45 10             	cmp    0x10(%ebp),%eax
  80077c:	7c d1                	jl     80074f <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  80077e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800785:	eb 71                	jmp    8007f8 <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800787:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80078e:	eb 5d                	jmp    8007ed <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  800790:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800793:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80079a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80079d:	01 d0                	add    %edx,%eax
  80079f:	8b 00                	mov    (%eax),%eax
  8007a1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007a4:	c1 e2 03             	shl    $0x3,%edx
  8007a7:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8007aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	01 d0                	add    %edx,%eax
  8007b9:	8b 00                	mov    (%eax),%eax
  8007bb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007be:	c1 e2 02             	shl    $0x2,%edx
  8007c1:	01 d0                	add    %edx,%eax
  8007c3:	8b 10                	mov    (%eax),%edx
  8007c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c8:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d2:	01 d8                	add    %ebx,%eax
  8007d4:	8b 00                	mov    (%eax),%eax
  8007d6:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007d9:	c1 e3 02             	shl    $0x2,%ebx
  8007dc:	01 d8                	add    %ebx,%eax
  8007de:	8b 00                	mov    (%eax),%eax
  8007e0:	29 c2                	sub    %eax,%edx
  8007e2:	89 d0                	mov    %edx,%eax
  8007e4:	99                   	cltd   
  8007e5:	89 01                	mov    %eax,(%ecx)
  8007e7:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007ea:	ff 45 ec             	incl   -0x14(%ebp)
  8007ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007f0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007f3:	7c 9b                	jl     800790 <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007f5:	ff 45 f0             	incl   -0x10(%ebp)
  8007f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007fb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007fe:	7c 87                	jl     800787 <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  800800:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800803:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800806:	c9                   	leave  
  800807:	c3                   	ret    

00800808 <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80080e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800815:	eb 35                	jmp    80084c <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800817:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80081e:	eb 21                	jmp    800841 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  800820:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800823:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	01 d0                	add    %edx,%eax
  80082f:	8b 00                	mov    (%eax),%eax
  800831:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800834:	c1 e2 02             	shl    $0x2,%edx
  800837:	01 c2                	add    %eax,%edx
  800839:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80083c:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80083e:	ff 45 f8             	incl   -0x8(%ebp)
  800841:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800844:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800847:	7c d7                	jl     800820 <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800849:	ff 45 fc             	incl   -0x4(%ebp)
  80084c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80084f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800852:	7c c3                	jl     800817 <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800854:	90                   	nop
  800855:	c9                   	leave  
  800856:	c3                   	ret    

00800857 <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  800857:	55                   	push   %ebp
  800858:	89 e5                	mov    %esp,%ebp
  80085a:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80085d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800864:	eb 35                	jmp    80089b <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800866:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80086d:	eb 21                	jmp    800890 <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  80086f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800872:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800879:	8b 45 08             	mov    0x8(%ebp),%eax
  80087c:	01 d0                	add    %edx,%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800883:	c1 e2 02             	shl    $0x2,%edx
  800886:	01 c2                	add    %eax,%edx
  800888:	8b 45 10             	mov    0x10(%ebp),%eax
  80088b:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80088d:	ff 45 f8             	incl   -0x8(%ebp)
  800890:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800893:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800896:	7c d7                	jl     80086f <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800898:	ff 45 fc             	incl   -0x4(%ebp)
  80089b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80089e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008a1:	7c c3                	jl     800866 <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  8008a3:	90                   	nop
  8008a4:	c9                   	leave  
  8008a5:	c3                   	ret    

008008a6 <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  8008a6:	55                   	push   %ebp
  8008a7:	89 e5                	mov    %esp,%ebp
  8008a9:	53                   	push   %ebx
  8008aa:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008ad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8008b4:	eb 56                	jmp    80090c <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008bd:	eb 42                	jmp    800901 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  8008bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	01 d0                	add    %edx,%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d3:	c1 e2 02             	shl    $0x2,%edx
  8008d6:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008d9:	0f 31                	rdtsc  
  8008db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008de:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008e4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008ea:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008f0:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008f3:	ba 00 00 00 00       	mov    $0x0,%edx
  8008f8:	f7 f3                	div    %ebx
  8008fa:	89 d0                	mov    %edx,%eax
  8008fc:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008fe:	ff 45 f4             	incl   -0xc(%ebp)
  800901:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800904:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800907:	7c b6                	jl     8008bf <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800909:	ff 45 f8             	incl   -0x8(%ebp)
  80090c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80090f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800912:	7c a2                	jl     8008b6 <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  800914:	90                   	nop
  800915:	83 c4 20             	add    $0x20,%esp
  800918:	5b                   	pop    %ebx
  800919:	5d                   	pop    %ebp
  80091a:	c3                   	ret    

0080091b <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  80091b:	55                   	push   %ebp
  80091c:	89 e5                	mov    %esp,%ebp
  80091e:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800921:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800928:	eb 53                	jmp    80097d <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80092a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800931:	eb 2f                	jmp    800962 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800933:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800936:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	01 d0                	add    %edx,%eax
  800942:	8b 00                	mov    (%eax),%eax
  800944:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800947:	c1 e2 02             	shl    $0x2,%edx
  80094a:	01 d0                	add    %edx,%eax
  80094c:	8b 00                	mov    (%eax),%eax
  80094e:	83 ec 08             	sub    $0x8,%esp
  800951:	50                   	push   %eax
  800952:	68 f5 35 80 00       	push   $0x8035f5
  800957:	e8 0d 06 00 00       	call   800f69 <cprintf>
  80095c:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80095f:	ff 45 f0             	incl   -0x10(%ebp)
  800962:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800965:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800968:	7c c9                	jl     800933 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  80096a:	83 ec 0c             	sub    $0xc,%esp
  80096d:	68 fc 35 80 00       	push   $0x8035fc
  800972:	e8 f2 05 00 00       	call   800f69 <cprintf>
  800977:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80097a:	ff 45 f4             	incl   -0xc(%ebp)
  80097d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800980:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800983:	7c a5                	jl     80092a <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800985:	90                   	nop
  800986:	c9                   	leave  
  800987:	c3                   	ret    

00800988 <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  800988:	55                   	push   %ebp
  800989:	89 e5                	mov    %esp,%ebp
  80098b:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80098e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800995:	eb 57                	jmp    8009ee <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800997:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80099e:	eb 33                	jmp    8009d3 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  8009a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	01 d0                	add    %edx,%eax
  8009af:	8b 00                	mov    (%eax),%eax
  8009b1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8009b4:	c1 e2 03             	shl    $0x3,%edx
  8009b7:	01 d0                	add    %edx,%eax
  8009b9:	8b 50 04             	mov    0x4(%eax),%edx
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	83 ec 04             	sub    $0x4,%esp
  8009c1:	52                   	push   %edx
  8009c2:	50                   	push   %eax
  8009c3:	68 00 36 80 00       	push   $0x803600
  8009c8:	e8 9c 05 00 00       	call   800f69 <cprintf>
  8009cd:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009d0:	ff 45 f0             	incl   -0x10(%ebp)
  8009d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d9:	7c c5                	jl     8009a0 <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009db:	83 ec 0c             	sub    $0xc,%esp
  8009de:	68 fc 35 80 00       	push   $0x8035fc
  8009e3:	e8 81 05 00 00       	call   800f69 <cprintf>
  8009e8:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009eb:	ff 45 f4             	incl   -0xc(%ebp)
  8009ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009f1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009f4:	7c a1                	jl     800997 <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009f6:	90                   	nop
  8009f7:	c9                   	leave  
  8009f8:	c3                   	ret    

008009f9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009f9:	55                   	push   %ebp
  8009fa:	89 e5                	mov    %esp,%ebp
  8009fc:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800a05:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800a09:	83 ec 0c             	sub    $0xc,%esp
  800a0c:	50                   	push   %eax
  800a0d:	e8 d6 1c 00 00       	call   8026e8 <sys_cputc>
  800a12:	83 c4 10             	add    $0x10,%esp
}
  800a15:	90                   	nop
  800a16:	c9                   	leave  
  800a17:	c3                   	ret    

00800a18 <getchar>:


int
getchar(void)
{
  800a18:	55                   	push   %ebp
  800a19:	89 e5                	mov    %esp,%ebp
  800a1b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800a1e:	e8 64 1b 00 00       	call   802587 <sys_cgetc>
  800a23:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a26:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a2a:	74 f2                	je     800a1e <getchar+0x6>
	return c;
  800a2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a2f:	c9                   	leave  
  800a30:	c3                   	ret    

00800a31 <iscons>:

int iscons(int fdnum)
{
  800a31:	55                   	push   %ebp
  800a32:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a34:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a39:	5d                   	pop    %ebp
  800a3a:	c3                   	ret    

00800a3b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a3b:	55                   	push   %ebp
  800a3c:	89 e5                	mov    %esp,%ebp
  800a3e:	57                   	push   %edi
  800a3f:	56                   	push   %esi
  800a40:	53                   	push   %ebx
  800a41:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a47:	e8 cc 1d 00 00       	call   802818 <sys_getenvindex>
  800a4c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a52:	89 d0                	mov    %edx,%eax
  800a54:	c1 e0 03             	shl    $0x3,%eax
  800a57:	01 d0                	add    %edx,%eax
  800a59:	c1 e0 07             	shl    $0x7,%eax
  800a5c:	29 d0                	sub    %edx,%eax
  800a5e:	c1 e0 02             	shl    $0x2,%eax
  800a61:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a66:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a6b:	a1 20 40 80 00       	mov    0x804020,%eax
  800a70:	8a 40 10             	mov    0x10(%eax),%al
  800a73:	84 c0                	test   %al,%al
  800a75:	74 0d                	je     800a84 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a77:	a1 20 40 80 00       	mov    0x804020,%eax
  800a7c:	83 c0 10             	add    $0x10,%eax
  800a7f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a84:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a88:	7e 0a                	jle    800a94 <libmain+0x59>
		binaryname = argv[0];
  800a8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8d:	8b 00                	mov    (%eax),%eax
  800a8f:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a94:	83 ec 08             	sub    $0x8,%esp
  800a97:	ff 75 0c             	pushl  0xc(%ebp)
  800a9a:	ff 75 08             	pushl  0x8(%ebp)
  800a9d:	e8 96 f5 ff ff       	call   800038 <_main>
  800aa2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800aa5:	a1 00 40 80 00       	mov    0x804000,%eax
  800aaa:	85 c0                	test   %eax,%eax
  800aac:	0f 84 b7 01 00 00    	je     800c69 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800ab2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ab8:	bb 48 37 80 00       	mov    $0x803748,%ebx
  800abd:	ba 0e 00 00 00       	mov    $0xe,%edx
  800ac2:	89 c7                	mov    %eax,%edi
  800ac4:	89 de                	mov    %ebx,%esi
  800ac6:	89 d1                	mov    %edx,%ecx
  800ac8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aca:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800ad0:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ad5:	b0 00                	mov    $0x0,%al
  800ad7:	89 d7                	mov    %edx,%edi
  800ad9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800adb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ae2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	50                   	push   %eax
  800ae9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800aef:	50                   	push   %eax
  800af0:	e8 23 1f 00 00       	call   802a18 <sys_utilities>
  800af5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800af8:	e8 a3 1a 00 00       	call   8025a0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800afd:	83 ec 0c             	sub    $0xc,%esp
  800b00:	68 24 36 80 00       	push   $0x803624
  800b05:	e8 5f 04 00 00       	call   800f69 <cprintf>
  800b0a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b10:	85 c0                	test   %eax,%eax
  800b12:	74 58                	je     800b6c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b14:	e8 1d 1f 00 00       	call   802a36 <sys_get_optimal_num_faults>
  800b19:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b1c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b22:	bb ac 37 80 00       	mov    $0x8037ac,%ebx
  800b27:	ba 11 00 00 00       	mov    $0x11,%edx
  800b2c:	89 c7                	mov    %eax,%edi
  800b2e:	89 de                	mov    %ebx,%esi
  800b30:	89 d1                	mov    %edx,%ecx
  800b32:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b34:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b37:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b3c:	b0 00                	mov    $0x0,%al
  800b3e:	89 d7                	mov    %edx,%edi
  800b40:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b42:	83 ec 08             	sub    $0x8,%esp
  800b45:	ff 75 dc             	pushl  -0x24(%ebp)
  800b48:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b4e:	50                   	push   %eax
  800b4f:	e8 c4 1e 00 00       	call   802a18 <sys_utilities>
  800b54:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800b5d:	68 4c 36 80 00       	push   $0x80364c
  800b62:	e8 02 04 00 00       	call   800f69 <cprintf>
  800b67:	83 c4 10             	add    $0x10,%esp
  800b6a:	eb 59                	jmp    800bc5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b6c:	a1 20 40 80 00       	mov    0x804020,%eax
  800b71:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800b77:	a1 20 40 80 00       	mov    0x804020,%eax
  800b7c:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800b82:	83 ec 04             	sub    $0x4,%esp
  800b85:	52                   	push   %edx
  800b86:	50                   	push   %eax
  800b87:	68 70 36 80 00       	push   $0x803670
  800b8c:	e8 d8 03 00 00       	call   800f69 <cprintf>
  800b91:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b94:	a1 20 40 80 00       	mov    0x804020,%eax
  800b99:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800b9f:	a1 20 40 80 00       	mov    0x804020,%eax
  800ba4:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800baa:	a1 20 40 80 00       	mov    0x804020,%eax
  800baf:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800bb5:	51                   	push   %ecx
  800bb6:	52                   	push   %edx
  800bb7:	50                   	push   %eax
  800bb8:	68 98 36 80 00       	push   $0x803698
  800bbd:	e8 a7 03 00 00       	call   800f69 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800bc5:	a1 20 40 80 00       	mov    0x804020,%eax
  800bca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 f0 36 80 00       	push   $0x8036f0
  800bd9:	e8 8b 03 00 00       	call   800f69 <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800be1:	83 ec 0c             	sub    $0xc,%esp
  800be4:	68 04 37 80 00       	push   $0x803704
  800be9:	e8 7b 03 00 00       	call   800f69 <cprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bf1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bf8:	eb 28                	jmp    800c22 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bfa:	a1 20 40 80 00       	mov    0x804020,%eax
  800bff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800c02:	81 c2 74 04 00 00    	add    $0x474,%edx
  800c08:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800c0b:	83 ec 04             	sub    $0x4,%esp
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c12:	68 1b 37 80 00       	push   $0x80371b
  800c17:	e8 4d 03 00 00       	call   800f69 <cprintf>
  800c1c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c1f:	ff 45 e4             	incl   -0x1c(%ebp)
  800c22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c26:	7e d2                	jle    800bfa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c28:	83 ec 0c             	sub    $0xc,%esp
  800c2b:	68 2a 37 80 00       	push   $0x80372a
  800c30:	e8 34 03 00 00       	call   800f69 <cprintf>
  800c35:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c38:	a1 20 40 80 00       	mov    0x804020,%eax
  800c3d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	50                   	push   %eax
  800c47:	68 2e 37 80 00       	push   $0x80372e
  800c4c:	e8 18 03 00 00       	call   800f69 <cprintf>
  800c51:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c54:	83 ec 0c             	sub    $0xc,%esp
  800c57:	68 24 36 80 00       	push   $0x803624
  800c5c:	e8 08 03 00 00       	call   800f69 <cprintf>
  800c61:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c64:	e8 51 19 00 00       	call   8025ba <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c69:	e8 1f 00 00 00       	call   800c8d <exit>
}
  800c6e:	90                   	nop
  800c6f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c72:	5b                   	pop    %ebx
  800c73:	5e                   	pop    %esi
  800c74:	5f                   	pop    %edi
  800c75:	5d                   	pop    %ebp
  800c76:	c3                   	ret    

00800c77 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c7d:	83 ec 0c             	sub    $0xc,%esp
  800c80:	6a 00                	push   $0x0
  800c82:	e8 5d 1b 00 00       	call   8027e4 <sys_destroy_env>
  800c87:	83 c4 10             	add    $0x10,%esp
}
  800c8a:	90                   	nop
  800c8b:	c9                   	leave  
  800c8c:	c3                   	ret    

00800c8d <exit>:

void
exit(void)
{
  800c8d:	55                   	push   %ebp
  800c8e:	89 e5                	mov    %esp,%ebp
  800c90:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c93:	e8 b2 1b 00 00       	call   80284a <sys_exit_env>
}
  800c98:	90                   	nop
  800c99:	c9                   	leave  
  800c9a:	c3                   	ret    

00800c9b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800c9b:	55                   	push   %ebp
  800c9c:	89 e5                	mov    %esp,%ebp
  800c9e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800ca1:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca4:	83 c0 04             	add    $0x4,%eax
  800ca7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800caa:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800caf:	85 c0                	test   %eax,%eax
  800cb1:	74 16                	je     800cc9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800cb3:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800cb8:	83 ec 08             	sub    $0x8,%esp
  800cbb:	50                   	push   %eax
  800cbc:	68 10 38 80 00       	push   $0x803810
  800cc1:	e8 a3 02 00 00       	call   800f69 <cprintf>
  800cc6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800cc9:	a1 04 40 80 00       	mov    0x804004,%eax
  800cce:	83 ec 0c             	sub    $0xc,%esp
  800cd1:	ff 75 0c             	pushl  0xc(%ebp)
  800cd4:	ff 75 08             	pushl  0x8(%ebp)
  800cd7:	50                   	push   %eax
  800cd8:	68 18 38 80 00       	push   $0x803818
  800cdd:	6a 74                	push   $0x74
  800cdf:	e8 b2 02 00 00       	call   800f96 <cprintf_colored>
  800ce4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800ce7:	8b 45 10             	mov    0x10(%ebp),%eax
  800cea:	83 ec 08             	sub    $0x8,%esp
  800ced:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf0:	50                   	push   %eax
  800cf1:	e8 04 02 00 00       	call   800efa <vcprintf>
  800cf6:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800cf9:	83 ec 08             	sub    $0x8,%esp
  800cfc:	6a 00                	push   $0x0
  800cfe:	68 40 38 80 00       	push   $0x803840
  800d03:	e8 f2 01 00 00       	call   800efa <vcprintf>
  800d08:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800d0b:	e8 7d ff ff ff       	call   800c8d <exit>

	// should not return here
	while (1) ;
  800d10:	eb fe                	jmp    800d10 <_panic+0x75>

00800d12 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800d12:	55                   	push   %ebp
  800d13:	89 e5                	mov    %esp,%ebp
  800d15:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800d18:	a1 20 40 80 00       	mov    0x804020,%eax
  800d1d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	39 c2                	cmp    %eax,%edx
  800d28:	74 14                	je     800d3e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800d2a:	83 ec 04             	sub    $0x4,%esp
  800d2d:	68 44 38 80 00       	push   $0x803844
  800d32:	6a 26                	push   $0x26
  800d34:	68 90 38 80 00       	push   $0x803890
  800d39:	e8 5d ff ff ff       	call   800c9b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800d3e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800d45:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d4c:	e9 c5 00 00 00       	jmp    800e16 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800d51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d54:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	01 d0                	add    %edx,%eax
  800d60:	8b 00                	mov    (%eax),%eax
  800d62:	85 c0                	test   %eax,%eax
  800d64:	75 08                	jne    800d6e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d66:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d69:	e9 a5 00 00 00       	jmp    800e13 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d6e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d75:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d7c:	eb 69                	jmp    800de7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d7e:	a1 20 40 80 00       	mov    0x804020,%eax
  800d83:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800d89:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d8c:	89 d0                	mov    %edx,%eax
  800d8e:	01 c0                	add    %eax,%eax
  800d90:	01 d0                	add    %edx,%eax
  800d92:	c1 e0 03             	shl    $0x3,%eax
  800d95:	01 c8                	add    %ecx,%eax
  800d97:	8a 40 04             	mov    0x4(%eax),%al
  800d9a:	84 c0                	test   %al,%al
  800d9c:	75 46                	jne    800de4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d9e:	a1 20 40 80 00       	mov    0x804020,%eax
  800da3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800da9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800dac:	89 d0                	mov    %edx,%eax
  800dae:	01 c0                	add    %eax,%eax
  800db0:	01 d0                	add    %edx,%eax
  800db2:	c1 e0 03             	shl    $0x3,%eax
  800db5:	01 c8                	add    %ecx,%eax
  800db7:	8b 00                	mov    (%eax),%eax
  800db9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800dbc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800dbf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800dc4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800dc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	01 c8                	add    %ecx,%eax
  800dd5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800dd7:	39 c2                	cmp    %eax,%edx
  800dd9:	75 09                	jne    800de4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ddb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800de2:	eb 15                	jmp    800df9 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800de4:	ff 45 e8             	incl   -0x18(%ebp)
  800de7:	a1 20 40 80 00       	mov    0x804020,%eax
  800dec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800df2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800df5:	39 c2                	cmp    %eax,%edx
  800df7:	77 85                	ja     800d7e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800df9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800dfd:	75 14                	jne    800e13 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800dff:	83 ec 04             	sub    $0x4,%esp
  800e02:	68 9c 38 80 00       	push   $0x80389c
  800e07:	6a 3a                	push   $0x3a
  800e09:	68 90 38 80 00       	push   $0x803890
  800e0e:	e8 88 fe ff ff       	call   800c9b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800e13:	ff 45 f0             	incl   -0x10(%ebp)
  800e16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e19:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800e1c:	0f 8c 2f ff ff ff    	jl     800d51 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800e22:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e29:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800e30:	eb 26                	jmp    800e58 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800e32:	a1 20 40 80 00       	mov    0x804020,%eax
  800e37:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800e3d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e40:	89 d0                	mov    %edx,%eax
  800e42:	01 c0                	add    %eax,%eax
  800e44:	01 d0                	add    %edx,%eax
  800e46:	c1 e0 03             	shl    $0x3,%eax
  800e49:	01 c8                	add    %ecx,%eax
  800e4b:	8a 40 04             	mov    0x4(%eax),%al
  800e4e:	3c 01                	cmp    $0x1,%al
  800e50:	75 03                	jne    800e55 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800e52:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e55:	ff 45 e0             	incl   -0x20(%ebp)
  800e58:	a1 20 40 80 00       	mov    0x804020,%eax
  800e5d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e66:	39 c2                	cmp    %eax,%edx
  800e68:	77 c8                	ja     800e32 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e6d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e70:	74 14                	je     800e86 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e72:	83 ec 04             	sub    $0x4,%esp
  800e75:	68 f0 38 80 00       	push   $0x8038f0
  800e7a:	6a 44                	push   $0x44
  800e7c:	68 90 38 80 00       	push   $0x803890
  800e81:	e8 15 fe ff ff       	call   800c9b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800e86:	90                   	nop
  800e87:	c9                   	leave  
  800e88:	c3                   	ret    

00800e89 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800e89:	55                   	push   %ebp
  800e8a:	89 e5                	mov    %esp,%ebp
  800e8c:	53                   	push   %ebx
  800e8d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800e90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e93:	8b 00                	mov    (%eax),%eax
  800e95:	8d 48 01             	lea    0x1(%eax),%ecx
  800e98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e9b:	89 0a                	mov    %ecx,(%edx)
  800e9d:	8b 55 08             	mov    0x8(%ebp),%edx
  800ea0:	88 d1                	mov    %dl,%cl
  800ea2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ea5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ea9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eac:	8b 00                	mov    (%eax),%eax
  800eae:	3d ff 00 00 00       	cmp    $0xff,%eax
  800eb3:	75 30                	jne    800ee5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800eb5:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800ebb:	a0 40 40 80 00       	mov    0x804040,%al
  800ec0:	0f b6 c0             	movzbl %al,%eax
  800ec3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ec6:	8b 09                	mov    (%ecx),%ecx
  800ec8:	89 cb                	mov    %ecx,%ebx
  800eca:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ecd:	83 c1 08             	add    $0x8,%ecx
  800ed0:	52                   	push   %edx
  800ed1:	50                   	push   %eax
  800ed2:	53                   	push   %ebx
  800ed3:	51                   	push   %ecx
  800ed4:	e8 83 16 00 00       	call   80255c <sys_cputs>
  800ed9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800edc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ee5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee8:	8b 40 04             	mov    0x4(%eax),%eax
  800eeb:	8d 50 01             	lea    0x1(%eax),%edx
  800eee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef1:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ef4:	90                   	nop
  800ef5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ef8:	c9                   	leave  
  800ef9:	c3                   	ret    

00800efa <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800efa:	55                   	push   %ebp
  800efb:	89 e5                	mov    %esp,%ebp
  800efd:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800f03:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800f0a:	00 00 00 
	b.cnt = 0;
  800f0d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800f14:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800f17:	ff 75 0c             	pushl  0xc(%ebp)
  800f1a:	ff 75 08             	pushl  0x8(%ebp)
  800f1d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f23:	50                   	push   %eax
  800f24:	68 89 0e 80 00       	push   $0x800e89
  800f29:	e8 5a 02 00 00       	call   801188 <vprintfmt>
  800f2e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800f31:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800f37:	a0 40 40 80 00       	mov    0x804040,%al
  800f3c:	0f b6 c0             	movzbl %al,%eax
  800f3f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800f45:	52                   	push   %edx
  800f46:	50                   	push   %eax
  800f47:	51                   	push   %ecx
  800f48:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f4e:	83 c0 08             	add    $0x8,%eax
  800f51:	50                   	push   %eax
  800f52:	e8 05 16 00 00       	call   80255c <sys_cputs>
  800f57:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f5a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800f61:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f67:	c9                   	leave  
  800f68:	c3                   	ret    

00800f69 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f6f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800f76:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f79:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	83 ec 08             	sub    $0x8,%esp
  800f82:	ff 75 f4             	pushl  -0xc(%ebp)
  800f85:	50                   	push   %eax
  800f86:	e8 6f ff ff ff       	call   800efa <vcprintf>
  800f8b:	83 c4 10             	add    $0x10,%esp
  800f8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800f91:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f94:	c9                   	leave  
  800f95:	c3                   	ret    

00800f96 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800f96:	55                   	push   %ebp
  800f97:	89 e5                	mov    %esp,%ebp
  800f99:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f9c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa6:	c1 e0 08             	shl    $0x8,%eax
  800fa9:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800fae:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fb1:	83 c0 04             	add    $0x4,%eax
  800fb4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800fb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fba:	83 ec 08             	sub    $0x8,%esp
  800fbd:	ff 75 f4             	pushl  -0xc(%ebp)
  800fc0:	50                   	push   %eax
  800fc1:	e8 34 ff ff ff       	call   800efa <vcprintf>
  800fc6:	83 c4 10             	add    $0x10,%esp
  800fc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800fcc:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800fd3:	07 00 00 

	return cnt;
  800fd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fd9:	c9                   	leave  
  800fda:	c3                   	ret    

00800fdb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800fdb:	55                   	push   %ebp
  800fdc:	89 e5                	mov    %esp,%ebp
  800fde:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800fe1:	e8 ba 15 00 00       	call   8025a0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800fe6:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fe9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	83 ec 08             	sub    $0x8,%esp
  800ff2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ff5:	50                   	push   %eax
  800ff6:	e8 ff fe ff ff       	call   800efa <vcprintf>
  800ffb:	83 c4 10             	add    $0x10,%esp
  800ffe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801001:	e8 b4 15 00 00       	call   8025ba <sys_unlock_cons>
	return cnt;
  801006:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801009:	c9                   	leave  
  80100a:	c3                   	ret    

0080100b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80100b:	55                   	push   %ebp
  80100c:	89 e5                	mov    %esp,%ebp
  80100e:	53                   	push   %ebx
  80100f:	83 ec 14             	sub    $0x14,%esp
  801012:	8b 45 10             	mov    0x10(%ebp),%eax
  801015:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801018:	8b 45 14             	mov    0x14(%ebp),%eax
  80101b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80101e:	8b 45 18             	mov    0x18(%ebp),%eax
  801021:	ba 00 00 00 00       	mov    $0x0,%edx
  801026:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801029:	77 55                	ja     801080 <printnum+0x75>
  80102b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80102e:	72 05                	jb     801035 <printnum+0x2a>
  801030:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801033:	77 4b                	ja     801080 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801035:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801038:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80103b:	8b 45 18             	mov    0x18(%ebp),%eax
  80103e:	ba 00 00 00 00       	mov    $0x0,%edx
  801043:	52                   	push   %edx
  801044:	50                   	push   %eax
  801045:	ff 75 f4             	pushl  -0xc(%ebp)
  801048:	ff 75 f0             	pushl  -0x10(%ebp)
  80104b:	e8 00 22 00 00       	call   803250 <__udivdi3>
  801050:	83 c4 10             	add    $0x10,%esp
  801053:	83 ec 04             	sub    $0x4,%esp
  801056:	ff 75 20             	pushl  0x20(%ebp)
  801059:	53                   	push   %ebx
  80105a:	ff 75 18             	pushl  0x18(%ebp)
  80105d:	52                   	push   %edx
  80105e:	50                   	push   %eax
  80105f:	ff 75 0c             	pushl  0xc(%ebp)
  801062:	ff 75 08             	pushl  0x8(%ebp)
  801065:	e8 a1 ff ff ff       	call   80100b <printnum>
  80106a:	83 c4 20             	add    $0x20,%esp
  80106d:	eb 1a                	jmp    801089 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80106f:	83 ec 08             	sub    $0x8,%esp
  801072:	ff 75 0c             	pushl  0xc(%ebp)
  801075:	ff 75 20             	pushl  0x20(%ebp)
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	ff d0                	call   *%eax
  80107d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801080:	ff 4d 1c             	decl   0x1c(%ebp)
  801083:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801087:	7f e6                	jg     80106f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801089:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80108c:	bb 00 00 00 00       	mov    $0x0,%ebx
  801091:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801094:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801097:	53                   	push   %ebx
  801098:	51                   	push   %ecx
  801099:	52                   	push   %edx
  80109a:	50                   	push   %eax
  80109b:	e8 c0 22 00 00       	call   803360 <__umoddi3>
  8010a0:	83 c4 10             	add    $0x10,%esp
  8010a3:	05 54 3b 80 00       	add    $0x803b54,%eax
  8010a8:	8a 00                	mov    (%eax),%al
  8010aa:	0f be c0             	movsbl %al,%eax
  8010ad:	83 ec 08             	sub    $0x8,%esp
  8010b0:	ff 75 0c             	pushl  0xc(%ebp)
  8010b3:	50                   	push   %eax
  8010b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b7:	ff d0                	call   *%eax
  8010b9:	83 c4 10             	add    $0x10,%esp
}
  8010bc:	90                   	nop
  8010bd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8010c0:	c9                   	leave  
  8010c1:	c3                   	ret    

008010c2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8010c2:	55                   	push   %ebp
  8010c3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010c5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010c9:	7e 1c                	jle    8010e7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8010cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ce:	8b 00                	mov    (%eax),%eax
  8010d0:	8d 50 08             	lea    0x8(%eax),%edx
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d6:	89 10                	mov    %edx,(%eax)
  8010d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010db:	8b 00                	mov    (%eax),%eax
  8010dd:	83 e8 08             	sub    $0x8,%eax
  8010e0:	8b 50 04             	mov    0x4(%eax),%edx
  8010e3:	8b 00                	mov    (%eax),%eax
  8010e5:	eb 40                	jmp    801127 <getuint+0x65>
	else if (lflag)
  8010e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010eb:	74 1e                	je     80110b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8010ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f0:	8b 00                	mov    (%eax),%eax
  8010f2:	8d 50 04             	lea    0x4(%eax),%edx
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	89 10                	mov    %edx,(%eax)
  8010fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fd:	8b 00                	mov    (%eax),%eax
  8010ff:	83 e8 04             	sub    $0x4,%eax
  801102:	8b 00                	mov    (%eax),%eax
  801104:	ba 00 00 00 00       	mov    $0x0,%edx
  801109:	eb 1c                	jmp    801127 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80110b:	8b 45 08             	mov    0x8(%ebp),%eax
  80110e:	8b 00                	mov    (%eax),%eax
  801110:	8d 50 04             	lea    0x4(%eax),%edx
  801113:	8b 45 08             	mov    0x8(%ebp),%eax
  801116:	89 10                	mov    %edx,(%eax)
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	8b 00                	mov    (%eax),%eax
  80111d:	83 e8 04             	sub    $0x4,%eax
  801120:	8b 00                	mov    (%eax),%eax
  801122:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801127:	5d                   	pop    %ebp
  801128:	c3                   	ret    

00801129 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801129:	55                   	push   %ebp
  80112a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80112c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801130:	7e 1c                	jle    80114e <getint+0x25>
		return va_arg(*ap, long long);
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
  801135:	8b 00                	mov    (%eax),%eax
  801137:	8d 50 08             	lea    0x8(%eax),%edx
  80113a:	8b 45 08             	mov    0x8(%ebp),%eax
  80113d:	89 10                	mov    %edx,(%eax)
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	8b 00                	mov    (%eax),%eax
  801144:	83 e8 08             	sub    $0x8,%eax
  801147:	8b 50 04             	mov    0x4(%eax),%edx
  80114a:	8b 00                	mov    (%eax),%eax
  80114c:	eb 38                	jmp    801186 <getint+0x5d>
	else if (lflag)
  80114e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801152:	74 1a                	je     80116e <getint+0x45>
		return va_arg(*ap, long);
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
  801157:	8b 00                	mov    (%eax),%eax
  801159:	8d 50 04             	lea    0x4(%eax),%edx
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	89 10                	mov    %edx,(%eax)
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	8b 00                	mov    (%eax),%eax
  801166:	83 e8 04             	sub    $0x4,%eax
  801169:	8b 00                	mov    (%eax),%eax
  80116b:	99                   	cltd   
  80116c:	eb 18                	jmp    801186 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	8b 00                	mov    (%eax),%eax
  801173:	8d 50 04             	lea    0x4(%eax),%edx
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	89 10                	mov    %edx,(%eax)
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8b 00                	mov    (%eax),%eax
  801180:	83 e8 04             	sub    $0x4,%eax
  801183:	8b 00                	mov    (%eax),%eax
  801185:	99                   	cltd   
}
  801186:	5d                   	pop    %ebp
  801187:	c3                   	ret    

00801188 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801188:	55                   	push   %ebp
  801189:	89 e5                	mov    %esp,%ebp
  80118b:	56                   	push   %esi
  80118c:	53                   	push   %ebx
  80118d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801190:	eb 17                	jmp    8011a9 <vprintfmt+0x21>
			if (ch == '\0')
  801192:	85 db                	test   %ebx,%ebx
  801194:	0f 84 c1 03 00 00    	je     80155b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80119a:	83 ec 08             	sub    $0x8,%esp
  80119d:	ff 75 0c             	pushl  0xc(%ebp)
  8011a0:	53                   	push   %ebx
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	ff d0                	call   *%eax
  8011a6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ac:	8d 50 01             	lea    0x1(%eax),%edx
  8011af:	89 55 10             	mov    %edx,0x10(%ebp)
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	0f b6 d8             	movzbl %al,%ebx
  8011b7:	83 fb 25             	cmp    $0x25,%ebx
  8011ba:	75 d6                	jne    801192 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8011bc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8011c0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8011c7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8011ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8011d5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8011dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011df:	8d 50 01             	lea    0x1(%eax),%edx
  8011e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	0f b6 d8             	movzbl %al,%ebx
  8011ea:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8011ed:	83 f8 5b             	cmp    $0x5b,%eax
  8011f0:	0f 87 3d 03 00 00    	ja     801533 <vprintfmt+0x3ab>
  8011f6:	8b 04 85 78 3b 80 00 	mov    0x803b78(,%eax,4),%eax
  8011fd:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8011ff:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801203:	eb d7                	jmp    8011dc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801205:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801209:	eb d1                	jmp    8011dc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80120b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801212:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801215:	89 d0                	mov    %edx,%eax
  801217:	c1 e0 02             	shl    $0x2,%eax
  80121a:	01 d0                	add    %edx,%eax
  80121c:	01 c0                	add    %eax,%eax
  80121e:	01 d8                	add    %ebx,%eax
  801220:	83 e8 30             	sub    $0x30,%eax
  801223:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801226:	8b 45 10             	mov    0x10(%ebp),%eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80122e:	83 fb 2f             	cmp    $0x2f,%ebx
  801231:	7e 3e                	jle    801271 <vprintfmt+0xe9>
  801233:	83 fb 39             	cmp    $0x39,%ebx
  801236:	7f 39                	jg     801271 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801238:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80123b:	eb d5                	jmp    801212 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80123d:	8b 45 14             	mov    0x14(%ebp),%eax
  801240:	83 c0 04             	add    $0x4,%eax
  801243:	89 45 14             	mov    %eax,0x14(%ebp)
  801246:	8b 45 14             	mov    0x14(%ebp),%eax
  801249:	83 e8 04             	sub    $0x4,%eax
  80124c:	8b 00                	mov    (%eax),%eax
  80124e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801251:	eb 1f                	jmp    801272 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801253:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801257:	79 83                	jns    8011dc <vprintfmt+0x54>
				width = 0;
  801259:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801260:	e9 77 ff ff ff       	jmp    8011dc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801265:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80126c:	e9 6b ff ff ff       	jmp    8011dc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801271:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801272:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801276:	0f 89 60 ff ff ff    	jns    8011dc <vprintfmt+0x54>
				width = precision, precision = -1;
  80127c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80127f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801282:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801289:	e9 4e ff ff ff       	jmp    8011dc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80128e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801291:	e9 46 ff ff ff       	jmp    8011dc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801296:	8b 45 14             	mov    0x14(%ebp),%eax
  801299:	83 c0 04             	add    $0x4,%eax
  80129c:	89 45 14             	mov    %eax,0x14(%ebp)
  80129f:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a2:	83 e8 04             	sub    $0x4,%eax
  8012a5:	8b 00                	mov    (%eax),%eax
  8012a7:	83 ec 08             	sub    $0x8,%esp
  8012aa:	ff 75 0c             	pushl  0xc(%ebp)
  8012ad:	50                   	push   %eax
  8012ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b1:	ff d0                	call   *%eax
  8012b3:	83 c4 10             	add    $0x10,%esp
			break;
  8012b6:	e9 9b 02 00 00       	jmp    801556 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8012bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8012be:	83 c0 04             	add    $0x4,%eax
  8012c1:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c7:	83 e8 04             	sub    $0x4,%eax
  8012ca:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8012cc:	85 db                	test   %ebx,%ebx
  8012ce:	79 02                	jns    8012d2 <vprintfmt+0x14a>
				err = -err;
  8012d0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8012d2:	83 fb 64             	cmp    $0x64,%ebx
  8012d5:	7f 0b                	jg     8012e2 <vprintfmt+0x15a>
  8012d7:	8b 34 9d c0 39 80 00 	mov    0x8039c0(,%ebx,4),%esi
  8012de:	85 f6                	test   %esi,%esi
  8012e0:	75 19                	jne    8012fb <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8012e2:	53                   	push   %ebx
  8012e3:	68 65 3b 80 00       	push   $0x803b65
  8012e8:	ff 75 0c             	pushl  0xc(%ebp)
  8012eb:	ff 75 08             	pushl  0x8(%ebp)
  8012ee:	e8 70 02 00 00       	call   801563 <printfmt>
  8012f3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8012f6:	e9 5b 02 00 00       	jmp    801556 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8012fb:	56                   	push   %esi
  8012fc:	68 6e 3b 80 00       	push   $0x803b6e
  801301:	ff 75 0c             	pushl  0xc(%ebp)
  801304:	ff 75 08             	pushl  0x8(%ebp)
  801307:	e8 57 02 00 00       	call   801563 <printfmt>
  80130c:	83 c4 10             	add    $0x10,%esp
			break;
  80130f:	e9 42 02 00 00       	jmp    801556 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801314:	8b 45 14             	mov    0x14(%ebp),%eax
  801317:	83 c0 04             	add    $0x4,%eax
  80131a:	89 45 14             	mov    %eax,0x14(%ebp)
  80131d:	8b 45 14             	mov    0x14(%ebp),%eax
  801320:	83 e8 04             	sub    $0x4,%eax
  801323:	8b 30                	mov    (%eax),%esi
  801325:	85 f6                	test   %esi,%esi
  801327:	75 05                	jne    80132e <vprintfmt+0x1a6>
				p = "(null)";
  801329:	be 71 3b 80 00       	mov    $0x803b71,%esi
			if (width > 0 && padc != '-')
  80132e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801332:	7e 6d                	jle    8013a1 <vprintfmt+0x219>
  801334:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801338:	74 67                	je     8013a1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80133a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80133d:	83 ec 08             	sub    $0x8,%esp
  801340:	50                   	push   %eax
  801341:	56                   	push   %esi
  801342:	e8 1e 03 00 00       	call   801665 <strnlen>
  801347:	83 c4 10             	add    $0x10,%esp
  80134a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80134d:	eb 16                	jmp    801365 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80134f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801353:	83 ec 08             	sub    $0x8,%esp
  801356:	ff 75 0c             	pushl  0xc(%ebp)
  801359:	50                   	push   %eax
  80135a:	8b 45 08             	mov    0x8(%ebp),%eax
  80135d:	ff d0                	call   *%eax
  80135f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801362:	ff 4d e4             	decl   -0x1c(%ebp)
  801365:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801369:	7f e4                	jg     80134f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80136b:	eb 34                	jmp    8013a1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80136d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801371:	74 1c                	je     80138f <vprintfmt+0x207>
  801373:	83 fb 1f             	cmp    $0x1f,%ebx
  801376:	7e 05                	jle    80137d <vprintfmt+0x1f5>
  801378:	83 fb 7e             	cmp    $0x7e,%ebx
  80137b:	7e 12                	jle    80138f <vprintfmt+0x207>
					putch('?', putdat);
  80137d:	83 ec 08             	sub    $0x8,%esp
  801380:	ff 75 0c             	pushl  0xc(%ebp)
  801383:	6a 3f                	push   $0x3f
  801385:	8b 45 08             	mov    0x8(%ebp),%eax
  801388:	ff d0                	call   *%eax
  80138a:	83 c4 10             	add    $0x10,%esp
  80138d:	eb 0f                	jmp    80139e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80138f:	83 ec 08             	sub    $0x8,%esp
  801392:	ff 75 0c             	pushl  0xc(%ebp)
  801395:	53                   	push   %ebx
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	ff d0                	call   *%eax
  80139b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80139e:	ff 4d e4             	decl   -0x1c(%ebp)
  8013a1:	89 f0                	mov    %esi,%eax
  8013a3:	8d 70 01             	lea    0x1(%eax),%esi
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	0f be d8             	movsbl %al,%ebx
  8013ab:	85 db                	test   %ebx,%ebx
  8013ad:	74 24                	je     8013d3 <vprintfmt+0x24b>
  8013af:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013b3:	78 b8                	js     80136d <vprintfmt+0x1e5>
  8013b5:	ff 4d e0             	decl   -0x20(%ebp)
  8013b8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013bc:	79 af                	jns    80136d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013be:	eb 13                	jmp    8013d3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8013c0:	83 ec 08             	sub    $0x8,%esp
  8013c3:	ff 75 0c             	pushl  0xc(%ebp)
  8013c6:	6a 20                	push   $0x20
  8013c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cb:	ff d0                	call   *%eax
  8013cd:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013d0:	ff 4d e4             	decl   -0x1c(%ebp)
  8013d3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013d7:	7f e7                	jg     8013c0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8013d9:	e9 78 01 00 00       	jmp    801556 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8013de:	83 ec 08             	sub    $0x8,%esp
  8013e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8013e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8013e7:	50                   	push   %eax
  8013e8:	e8 3c fd ff ff       	call   801129 <getint>
  8013ed:	83 c4 10             	add    $0x10,%esp
  8013f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8013f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013fc:	85 d2                	test   %edx,%edx
  8013fe:	79 23                	jns    801423 <vprintfmt+0x29b>
				putch('-', putdat);
  801400:	83 ec 08             	sub    $0x8,%esp
  801403:	ff 75 0c             	pushl  0xc(%ebp)
  801406:	6a 2d                	push   $0x2d
  801408:	8b 45 08             	mov    0x8(%ebp),%eax
  80140b:	ff d0                	call   *%eax
  80140d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801410:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801413:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801416:	f7 d8                	neg    %eax
  801418:	83 d2 00             	adc    $0x0,%edx
  80141b:	f7 da                	neg    %edx
  80141d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801420:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801423:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80142a:	e9 bc 00 00 00       	jmp    8014eb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80142f:	83 ec 08             	sub    $0x8,%esp
  801432:	ff 75 e8             	pushl  -0x18(%ebp)
  801435:	8d 45 14             	lea    0x14(%ebp),%eax
  801438:	50                   	push   %eax
  801439:	e8 84 fc ff ff       	call   8010c2 <getuint>
  80143e:	83 c4 10             	add    $0x10,%esp
  801441:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801444:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801447:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80144e:	e9 98 00 00 00       	jmp    8014eb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801453:	83 ec 08             	sub    $0x8,%esp
  801456:	ff 75 0c             	pushl  0xc(%ebp)
  801459:	6a 58                	push   $0x58
  80145b:	8b 45 08             	mov    0x8(%ebp),%eax
  80145e:	ff d0                	call   *%eax
  801460:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801463:	83 ec 08             	sub    $0x8,%esp
  801466:	ff 75 0c             	pushl  0xc(%ebp)
  801469:	6a 58                	push   $0x58
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	ff d0                	call   *%eax
  801470:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801473:	83 ec 08             	sub    $0x8,%esp
  801476:	ff 75 0c             	pushl  0xc(%ebp)
  801479:	6a 58                	push   $0x58
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
  80147e:	ff d0                	call   *%eax
  801480:	83 c4 10             	add    $0x10,%esp
			break;
  801483:	e9 ce 00 00 00       	jmp    801556 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801488:	83 ec 08             	sub    $0x8,%esp
  80148b:	ff 75 0c             	pushl  0xc(%ebp)
  80148e:	6a 30                	push   $0x30
  801490:	8b 45 08             	mov    0x8(%ebp),%eax
  801493:	ff d0                	call   *%eax
  801495:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801498:	83 ec 08             	sub    $0x8,%esp
  80149b:	ff 75 0c             	pushl  0xc(%ebp)
  80149e:	6a 78                	push   $0x78
  8014a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a3:	ff d0                	call   *%eax
  8014a5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8014a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014ab:	83 c0 04             	add    $0x4,%eax
  8014ae:	89 45 14             	mov    %eax,0x14(%ebp)
  8014b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b4:	83 e8 04             	sub    $0x4,%eax
  8014b7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8014b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014bc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8014c3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8014ca:	eb 1f                	jmp    8014eb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8014cc:	83 ec 08             	sub    $0x8,%esp
  8014cf:	ff 75 e8             	pushl  -0x18(%ebp)
  8014d2:	8d 45 14             	lea    0x14(%ebp),%eax
  8014d5:	50                   	push   %eax
  8014d6:	e8 e7 fb ff ff       	call   8010c2 <getuint>
  8014db:	83 c4 10             	add    $0x10,%esp
  8014de:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014e1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8014e4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8014eb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8014ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8014f2:	83 ec 04             	sub    $0x4,%esp
  8014f5:	52                   	push   %edx
  8014f6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8014f9:	50                   	push   %eax
  8014fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8014fd:	ff 75 f0             	pushl  -0x10(%ebp)
  801500:	ff 75 0c             	pushl  0xc(%ebp)
  801503:	ff 75 08             	pushl  0x8(%ebp)
  801506:	e8 00 fb ff ff       	call   80100b <printnum>
  80150b:	83 c4 20             	add    $0x20,%esp
			break;
  80150e:	eb 46                	jmp    801556 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801510:	83 ec 08             	sub    $0x8,%esp
  801513:	ff 75 0c             	pushl  0xc(%ebp)
  801516:	53                   	push   %ebx
  801517:	8b 45 08             	mov    0x8(%ebp),%eax
  80151a:	ff d0                	call   *%eax
  80151c:	83 c4 10             	add    $0x10,%esp
			break;
  80151f:	eb 35                	jmp    801556 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801521:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801528:	eb 2c                	jmp    801556 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80152a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801531:	eb 23                	jmp    801556 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801533:	83 ec 08             	sub    $0x8,%esp
  801536:	ff 75 0c             	pushl  0xc(%ebp)
  801539:	6a 25                	push   $0x25
  80153b:	8b 45 08             	mov    0x8(%ebp),%eax
  80153e:	ff d0                	call   *%eax
  801540:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801543:	ff 4d 10             	decl   0x10(%ebp)
  801546:	eb 03                	jmp    80154b <vprintfmt+0x3c3>
  801548:	ff 4d 10             	decl   0x10(%ebp)
  80154b:	8b 45 10             	mov    0x10(%ebp),%eax
  80154e:	48                   	dec    %eax
  80154f:	8a 00                	mov    (%eax),%al
  801551:	3c 25                	cmp    $0x25,%al
  801553:	75 f3                	jne    801548 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801555:	90                   	nop
		}
	}
  801556:	e9 35 fc ff ff       	jmp    801190 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80155b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80155c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80155f:	5b                   	pop    %ebx
  801560:	5e                   	pop    %esi
  801561:	5d                   	pop    %ebp
  801562:	c3                   	ret    

00801563 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
  801566:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801569:	8d 45 10             	lea    0x10(%ebp),%eax
  80156c:	83 c0 04             	add    $0x4,%eax
  80156f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801572:	8b 45 10             	mov    0x10(%ebp),%eax
  801575:	ff 75 f4             	pushl  -0xc(%ebp)
  801578:	50                   	push   %eax
  801579:	ff 75 0c             	pushl  0xc(%ebp)
  80157c:	ff 75 08             	pushl  0x8(%ebp)
  80157f:	e8 04 fc ff ff       	call   801188 <vprintfmt>
  801584:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801587:	90                   	nop
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80158d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801590:	8b 40 08             	mov    0x8(%eax),%eax
  801593:	8d 50 01             	lea    0x1(%eax),%edx
  801596:	8b 45 0c             	mov    0xc(%ebp),%eax
  801599:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80159c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159f:	8b 10                	mov    (%eax),%edx
  8015a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a4:	8b 40 04             	mov    0x4(%eax),%eax
  8015a7:	39 c2                	cmp    %eax,%edx
  8015a9:	73 12                	jae    8015bd <sprintputch+0x33>
		*b->buf++ = ch;
  8015ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ae:	8b 00                	mov    (%eax),%eax
  8015b0:	8d 48 01             	lea    0x1(%eax),%ecx
  8015b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b6:	89 0a                	mov    %ecx,(%edx)
  8015b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8015bb:	88 10                	mov    %dl,(%eax)
}
  8015bd:	90                   	nop
  8015be:	5d                   	pop    %ebp
  8015bf:	c3                   	ret    

008015c0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
  8015c3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8015cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	01 d0                	add    %edx,%eax
  8015d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8015e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015e5:	74 06                	je     8015ed <vsnprintf+0x2d>
  8015e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015eb:	7f 07                	jg     8015f4 <vsnprintf+0x34>
		return -E_INVAL;
  8015ed:	b8 03 00 00 00       	mov    $0x3,%eax
  8015f2:	eb 20                	jmp    801614 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8015f4:	ff 75 14             	pushl  0x14(%ebp)
  8015f7:	ff 75 10             	pushl  0x10(%ebp)
  8015fa:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8015fd:	50                   	push   %eax
  8015fe:	68 8a 15 80 00       	push   $0x80158a
  801603:	e8 80 fb ff ff       	call   801188 <vprintfmt>
  801608:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80160b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80160e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801611:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
  801619:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80161c:	8d 45 10             	lea    0x10(%ebp),%eax
  80161f:	83 c0 04             	add    $0x4,%eax
  801622:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801625:	8b 45 10             	mov    0x10(%ebp),%eax
  801628:	ff 75 f4             	pushl  -0xc(%ebp)
  80162b:	50                   	push   %eax
  80162c:	ff 75 0c             	pushl  0xc(%ebp)
  80162f:	ff 75 08             	pushl  0x8(%ebp)
  801632:	e8 89 ff ff ff       	call   8015c0 <vsnprintf>
  801637:	83 c4 10             	add    $0x10,%esp
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80163d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801648:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80164f:	eb 06                	jmp    801657 <strlen+0x15>
		n++;
  801651:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801654:	ff 45 08             	incl   0x8(%ebp)
  801657:	8b 45 08             	mov    0x8(%ebp),%eax
  80165a:	8a 00                	mov    (%eax),%al
  80165c:	84 c0                	test   %al,%al
  80165e:	75 f1                	jne    801651 <strlen+0xf>
		n++;
	return n;
  801660:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801663:	c9                   	leave  
  801664:	c3                   	ret    

00801665 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801665:	55                   	push   %ebp
  801666:	89 e5                	mov    %esp,%ebp
  801668:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80166b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801672:	eb 09                	jmp    80167d <strnlen+0x18>
		n++;
  801674:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801677:	ff 45 08             	incl   0x8(%ebp)
  80167a:	ff 4d 0c             	decl   0xc(%ebp)
  80167d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801681:	74 09                	je     80168c <strnlen+0x27>
  801683:	8b 45 08             	mov    0x8(%ebp),%eax
  801686:	8a 00                	mov    (%eax),%al
  801688:	84 c0                	test   %al,%al
  80168a:	75 e8                	jne    801674 <strnlen+0xf>
		n++;
	return n;
  80168c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80168f:	c9                   	leave  
  801690:	c3                   	ret    

00801691 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801691:	55                   	push   %ebp
  801692:	89 e5                	mov    %esp,%ebp
  801694:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80169d:	90                   	nop
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	8d 50 01             	lea    0x1(%eax),%edx
  8016a4:	89 55 08             	mov    %edx,0x8(%ebp)
  8016a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016aa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ad:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016b0:	8a 12                	mov    (%edx),%dl
  8016b2:	88 10                	mov    %dl,(%eax)
  8016b4:	8a 00                	mov    (%eax),%al
  8016b6:	84 c0                	test   %al,%al
  8016b8:	75 e4                	jne    80169e <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
  8016c2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016cb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016d2:	eb 1f                	jmp    8016f3 <strncpy+0x34>
		*dst++ = *src;
  8016d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d7:	8d 50 01             	lea    0x1(%eax),%edx
  8016da:	89 55 08             	mov    %edx,0x8(%ebp)
  8016dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e0:	8a 12                	mov    (%edx),%dl
  8016e2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	84 c0                	test   %al,%al
  8016eb:	74 03                	je     8016f0 <strncpy+0x31>
			src++;
  8016ed:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016f0:	ff 45 fc             	incl   -0x4(%ebp)
  8016f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016f9:	72 d9                	jb     8016d4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016fe:	c9                   	leave  
  8016ff:	c3                   	ret    

00801700 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801700:	55                   	push   %ebp
  801701:	89 e5                	mov    %esp,%ebp
  801703:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801706:	8b 45 08             	mov    0x8(%ebp),%eax
  801709:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80170c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801710:	74 30                	je     801742 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801712:	eb 16                	jmp    80172a <strlcpy+0x2a>
			*dst++ = *src++;
  801714:	8b 45 08             	mov    0x8(%ebp),%eax
  801717:	8d 50 01             	lea    0x1(%eax),%edx
  80171a:	89 55 08             	mov    %edx,0x8(%ebp)
  80171d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801720:	8d 4a 01             	lea    0x1(%edx),%ecx
  801723:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801726:	8a 12                	mov    (%edx),%dl
  801728:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80172a:	ff 4d 10             	decl   0x10(%ebp)
  80172d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801731:	74 09                	je     80173c <strlcpy+0x3c>
  801733:	8b 45 0c             	mov    0xc(%ebp),%eax
  801736:	8a 00                	mov    (%eax),%al
  801738:	84 c0                	test   %al,%al
  80173a:	75 d8                	jne    801714 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801742:	8b 55 08             	mov    0x8(%ebp),%edx
  801745:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801748:	29 c2                	sub    %eax,%edx
  80174a:	89 d0                	mov    %edx,%eax
}
  80174c:	c9                   	leave  
  80174d:	c3                   	ret    

0080174e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80174e:	55                   	push   %ebp
  80174f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801751:	eb 06                	jmp    801759 <strcmp+0xb>
		p++, q++;
  801753:	ff 45 08             	incl   0x8(%ebp)
  801756:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801759:	8b 45 08             	mov    0x8(%ebp),%eax
  80175c:	8a 00                	mov    (%eax),%al
  80175e:	84 c0                	test   %al,%al
  801760:	74 0e                	je     801770 <strcmp+0x22>
  801762:	8b 45 08             	mov    0x8(%ebp),%eax
  801765:	8a 10                	mov    (%eax),%dl
  801767:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176a:	8a 00                	mov    (%eax),%al
  80176c:	38 c2                	cmp    %al,%dl
  80176e:	74 e3                	je     801753 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	8a 00                	mov    (%eax),%al
  801775:	0f b6 d0             	movzbl %al,%edx
  801778:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177b:	8a 00                	mov    (%eax),%al
  80177d:	0f b6 c0             	movzbl %al,%eax
  801780:	29 c2                	sub    %eax,%edx
  801782:	89 d0                	mov    %edx,%eax
}
  801784:	5d                   	pop    %ebp
  801785:	c3                   	ret    

00801786 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801789:	eb 09                	jmp    801794 <strncmp+0xe>
		n--, p++, q++;
  80178b:	ff 4d 10             	decl   0x10(%ebp)
  80178e:	ff 45 08             	incl   0x8(%ebp)
  801791:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801794:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801798:	74 17                	je     8017b1 <strncmp+0x2b>
  80179a:	8b 45 08             	mov    0x8(%ebp),%eax
  80179d:	8a 00                	mov    (%eax),%al
  80179f:	84 c0                	test   %al,%al
  8017a1:	74 0e                	je     8017b1 <strncmp+0x2b>
  8017a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a6:	8a 10                	mov    (%eax),%dl
  8017a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ab:	8a 00                	mov    (%eax),%al
  8017ad:	38 c2                	cmp    %al,%dl
  8017af:	74 da                	je     80178b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b5:	75 07                	jne    8017be <strncmp+0x38>
		return 0;
  8017b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8017bc:	eb 14                	jmp    8017d2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c1:	8a 00                	mov    (%eax),%al
  8017c3:	0f b6 d0             	movzbl %al,%edx
  8017c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	0f b6 c0             	movzbl %al,%eax
  8017ce:	29 c2                	sub    %eax,%edx
  8017d0:	89 d0                	mov    %edx,%eax
}
  8017d2:	5d                   	pop    %ebp
  8017d3:	c3                   	ret    

008017d4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
  8017d7:	83 ec 04             	sub    $0x4,%esp
  8017da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017e0:	eb 12                	jmp    8017f4 <strchr+0x20>
		if (*s == c)
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	8a 00                	mov    (%eax),%al
  8017e7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017ea:	75 05                	jne    8017f1 <strchr+0x1d>
			return (char *) s;
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	eb 11                	jmp    801802 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017f1:	ff 45 08             	incl   0x8(%ebp)
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f7:	8a 00                	mov    (%eax),%al
  8017f9:	84 c0                	test   %al,%al
  8017fb:	75 e5                	jne    8017e2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017fd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
  801807:	83 ec 04             	sub    $0x4,%esp
  80180a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80180d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801810:	eb 0d                	jmp    80181f <strfind+0x1b>
		if (*s == c)
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	8a 00                	mov    (%eax),%al
  801817:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80181a:	74 0e                	je     80182a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80181c:	ff 45 08             	incl   0x8(%ebp)
  80181f:	8b 45 08             	mov    0x8(%ebp),%eax
  801822:	8a 00                	mov    (%eax),%al
  801824:	84 c0                	test   %al,%al
  801826:	75 ea                	jne    801812 <strfind+0xe>
  801828:	eb 01                	jmp    80182b <strfind+0x27>
		if (*s == c)
			break;
  80182a:	90                   	nop
	return (char *) s;
  80182b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
  801833:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801836:	8b 45 08             	mov    0x8(%ebp),%eax
  801839:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80183c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801840:	76 63                	jbe    8018a5 <memset+0x75>
		uint64 data_block = c;
  801842:	8b 45 0c             	mov    0xc(%ebp),%eax
  801845:	99                   	cltd   
  801846:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801849:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80184c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801852:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801856:	c1 e0 08             	shl    $0x8,%eax
  801859:	09 45 f0             	or     %eax,-0x10(%ebp)
  80185c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80185f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801862:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801865:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801869:	c1 e0 10             	shl    $0x10,%eax
  80186c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80186f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801872:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801875:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801878:	89 c2                	mov    %eax,%edx
  80187a:	b8 00 00 00 00       	mov    $0x0,%eax
  80187f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801882:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801885:	eb 18                	jmp    80189f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801887:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80188a:	8d 41 08             	lea    0x8(%ecx),%eax
  80188d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801890:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801893:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801896:	89 01                	mov    %eax,(%ecx)
  801898:	89 51 04             	mov    %edx,0x4(%ecx)
  80189b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80189f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018a3:	77 e2                	ja     801887 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018a5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018a9:	74 23                	je     8018ce <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018ae:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018b1:	eb 0e                	jmp    8018c1 <memset+0x91>
			*p8++ = (uint8)c;
  8018b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b6:	8d 50 01             	lea    0x1(%eax),%edx
  8018b9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018bf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8018ca:	85 c0                	test   %eax,%eax
  8018cc:	75 e5                	jne    8018b3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018ce:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
  8018d6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018e5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018e9:	76 24                	jbe    80190f <memcpy+0x3c>
		while(n >= 8){
  8018eb:	eb 1c                	jmp    801909 <memcpy+0x36>
			*d64 = *s64;
  8018ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018f0:	8b 50 04             	mov    0x4(%eax),%edx
  8018f3:	8b 00                	mov    (%eax),%eax
  8018f5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018f8:	89 01                	mov    %eax,(%ecx)
  8018fa:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018fd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801901:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801905:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801909:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80190d:	77 de                	ja     8018ed <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80190f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801913:	74 31                	je     801946 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801915:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801918:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80191b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801921:	eb 16                	jmp    801939 <memcpy+0x66>
			*d8++ = *s8++;
  801923:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801926:	8d 50 01             	lea    0x1(%eax),%edx
  801929:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80192c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80192f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801932:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801935:	8a 12                	mov    (%edx),%dl
  801937:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801939:	8b 45 10             	mov    0x10(%ebp),%eax
  80193c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80193f:	89 55 10             	mov    %edx,0x10(%ebp)
  801942:	85 c0                	test   %eax,%eax
  801944:	75 dd                	jne    801923 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801946:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
  80194e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801951:	8b 45 0c             	mov    0xc(%ebp),%eax
  801954:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
  80195a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80195d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801960:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801963:	73 50                	jae    8019b5 <memmove+0x6a>
  801965:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801968:	8b 45 10             	mov    0x10(%ebp),%eax
  80196b:	01 d0                	add    %edx,%eax
  80196d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801970:	76 43                	jbe    8019b5 <memmove+0x6a>
		s += n;
  801972:	8b 45 10             	mov    0x10(%ebp),%eax
  801975:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801978:	8b 45 10             	mov    0x10(%ebp),%eax
  80197b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80197e:	eb 10                	jmp    801990 <memmove+0x45>
			*--d = *--s;
  801980:	ff 4d f8             	decl   -0x8(%ebp)
  801983:	ff 4d fc             	decl   -0x4(%ebp)
  801986:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801989:	8a 10                	mov    (%eax),%dl
  80198b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80198e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801990:	8b 45 10             	mov    0x10(%ebp),%eax
  801993:	8d 50 ff             	lea    -0x1(%eax),%edx
  801996:	89 55 10             	mov    %edx,0x10(%ebp)
  801999:	85 c0                	test   %eax,%eax
  80199b:	75 e3                	jne    801980 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80199d:	eb 23                	jmp    8019c2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80199f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a2:	8d 50 01             	lea    0x1(%eax),%edx
  8019a5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ab:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019ae:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019b1:	8a 12                	mov    (%edx),%dl
  8019b3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8019be:	85 c0                	test   %eax,%eax
  8019c0:	75 dd                	jne    80199f <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019c2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019c5:	c9                   	leave  
  8019c6:	c3                   	ret    

008019c7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019c7:	55                   	push   %ebp
  8019c8:	89 e5                	mov    %esp,%ebp
  8019ca:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019d9:	eb 2a                	jmp    801a05 <memcmp+0x3e>
		if (*s1 != *s2)
  8019db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019de:	8a 10                	mov    (%eax),%dl
  8019e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e3:	8a 00                	mov    (%eax),%al
  8019e5:	38 c2                	cmp    %al,%dl
  8019e7:	74 16                	je     8019ff <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ec:	8a 00                	mov    (%eax),%al
  8019ee:	0f b6 d0             	movzbl %al,%edx
  8019f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f4:	8a 00                	mov    (%eax),%al
  8019f6:	0f b6 c0             	movzbl %al,%eax
  8019f9:	29 c2                	sub    %eax,%edx
  8019fb:	89 d0                	mov    %edx,%eax
  8019fd:	eb 18                	jmp    801a17 <memcmp+0x50>
		s1++, s2++;
  8019ff:	ff 45 fc             	incl   -0x4(%ebp)
  801a02:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a05:	8b 45 10             	mov    0x10(%ebp),%eax
  801a08:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a0b:	89 55 10             	mov    %edx,0x10(%ebp)
  801a0e:	85 c0                	test   %eax,%eax
  801a10:	75 c9                	jne    8019db <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a12:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a17:	c9                   	leave  
  801a18:	c3                   	ret    

00801a19 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a19:	55                   	push   %ebp
  801a1a:	89 e5                	mov    %esp,%ebp
  801a1c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a1f:	8b 55 08             	mov    0x8(%ebp),%edx
  801a22:	8b 45 10             	mov    0x10(%ebp),%eax
  801a25:	01 d0                	add    %edx,%eax
  801a27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a2a:	eb 15                	jmp    801a41 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2f:	8a 00                	mov    (%eax),%al
  801a31:	0f b6 d0             	movzbl %al,%edx
  801a34:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a37:	0f b6 c0             	movzbl %al,%eax
  801a3a:	39 c2                	cmp    %eax,%edx
  801a3c:	74 0d                	je     801a4b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a3e:	ff 45 08             	incl   0x8(%ebp)
  801a41:	8b 45 08             	mov    0x8(%ebp),%eax
  801a44:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a47:	72 e3                	jb     801a2c <memfind+0x13>
  801a49:	eb 01                	jmp    801a4c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a4b:	90                   	nop
	return (void *) s;
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a4f:	c9                   	leave  
  801a50:	c3                   	ret    

00801a51 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a51:	55                   	push   %ebp
  801a52:	89 e5                	mov    %esp,%ebp
  801a54:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a5e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a65:	eb 03                	jmp    801a6a <strtol+0x19>
		s++;
  801a67:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6d:	8a 00                	mov    (%eax),%al
  801a6f:	3c 20                	cmp    $0x20,%al
  801a71:	74 f4                	je     801a67 <strtol+0x16>
  801a73:	8b 45 08             	mov    0x8(%ebp),%eax
  801a76:	8a 00                	mov    (%eax),%al
  801a78:	3c 09                	cmp    $0x9,%al
  801a7a:	74 eb                	je     801a67 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7f:	8a 00                	mov    (%eax),%al
  801a81:	3c 2b                	cmp    $0x2b,%al
  801a83:	75 05                	jne    801a8a <strtol+0x39>
		s++;
  801a85:	ff 45 08             	incl   0x8(%ebp)
  801a88:	eb 13                	jmp    801a9d <strtol+0x4c>
	else if (*s == '-')
  801a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8d:	8a 00                	mov    (%eax),%al
  801a8f:	3c 2d                	cmp    $0x2d,%al
  801a91:	75 0a                	jne    801a9d <strtol+0x4c>
		s++, neg = 1;
  801a93:	ff 45 08             	incl   0x8(%ebp)
  801a96:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a9d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801aa1:	74 06                	je     801aa9 <strtol+0x58>
  801aa3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801aa7:	75 20                	jne    801ac9 <strtol+0x78>
  801aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aac:	8a 00                	mov    (%eax),%al
  801aae:	3c 30                	cmp    $0x30,%al
  801ab0:	75 17                	jne    801ac9 <strtol+0x78>
  801ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab5:	40                   	inc    %eax
  801ab6:	8a 00                	mov    (%eax),%al
  801ab8:	3c 78                	cmp    $0x78,%al
  801aba:	75 0d                	jne    801ac9 <strtol+0x78>
		s += 2, base = 16;
  801abc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ac0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ac7:	eb 28                	jmp    801af1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ac9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801acd:	75 15                	jne    801ae4 <strtol+0x93>
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	8a 00                	mov    (%eax),%al
  801ad4:	3c 30                	cmp    $0x30,%al
  801ad6:	75 0c                	jne    801ae4 <strtol+0x93>
		s++, base = 8;
  801ad8:	ff 45 08             	incl   0x8(%ebp)
  801adb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801ae2:	eb 0d                	jmp    801af1 <strtol+0xa0>
	else if (base == 0)
  801ae4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae8:	75 07                	jne    801af1 <strtol+0xa0>
		base = 10;
  801aea:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801af1:	8b 45 08             	mov    0x8(%ebp),%eax
  801af4:	8a 00                	mov    (%eax),%al
  801af6:	3c 2f                	cmp    $0x2f,%al
  801af8:	7e 19                	jle    801b13 <strtol+0xc2>
  801afa:	8b 45 08             	mov    0x8(%ebp),%eax
  801afd:	8a 00                	mov    (%eax),%al
  801aff:	3c 39                	cmp    $0x39,%al
  801b01:	7f 10                	jg     801b13 <strtol+0xc2>
			dig = *s - '0';
  801b03:	8b 45 08             	mov    0x8(%ebp),%eax
  801b06:	8a 00                	mov    (%eax),%al
  801b08:	0f be c0             	movsbl %al,%eax
  801b0b:	83 e8 30             	sub    $0x30,%eax
  801b0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b11:	eb 42                	jmp    801b55 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b13:	8b 45 08             	mov    0x8(%ebp),%eax
  801b16:	8a 00                	mov    (%eax),%al
  801b18:	3c 60                	cmp    $0x60,%al
  801b1a:	7e 19                	jle    801b35 <strtol+0xe4>
  801b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1f:	8a 00                	mov    (%eax),%al
  801b21:	3c 7a                	cmp    $0x7a,%al
  801b23:	7f 10                	jg     801b35 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b25:	8b 45 08             	mov    0x8(%ebp),%eax
  801b28:	8a 00                	mov    (%eax),%al
  801b2a:	0f be c0             	movsbl %al,%eax
  801b2d:	83 e8 57             	sub    $0x57,%eax
  801b30:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b33:	eb 20                	jmp    801b55 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b35:	8b 45 08             	mov    0x8(%ebp),%eax
  801b38:	8a 00                	mov    (%eax),%al
  801b3a:	3c 40                	cmp    $0x40,%al
  801b3c:	7e 39                	jle    801b77 <strtol+0x126>
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	8a 00                	mov    (%eax),%al
  801b43:	3c 5a                	cmp    $0x5a,%al
  801b45:	7f 30                	jg     801b77 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b47:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4a:	8a 00                	mov    (%eax),%al
  801b4c:	0f be c0             	movsbl %al,%eax
  801b4f:	83 e8 37             	sub    $0x37,%eax
  801b52:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b58:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b5b:	7d 19                	jge    801b76 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b5d:	ff 45 08             	incl   0x8(%ebp)
  801b60:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b63:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b67:	89 c2                	mov    %eax,%edx
  801b69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6c:	01 d0                	add    %edx,%eax
  801b6e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b71:	e9 7b ff ff ff       	jmp    801af1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b76:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b77:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b7b:	74 08                	je     801b85 <strtol+0x134>
		*endptr = (char *) s;
  801b7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b80:	8b 55 08             	mov    0x8(%ebp),%edx
  801b83:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b85:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b89:	74 07                	je     801b92 <strtol+0x141>
  801b8b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b8e:	f7 d8                	neg    %eax
  801b90:	eb 03                	jmp    801b95 <strtol+0x144>
  801b92:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b95:	c9                   	leave  
  801b96:	c3                   	ret    

00801b97 <ltostr>:

void
ltostr(long value, char *str)
{
  801b97:	55                   	push   %ebp
  801b98:	89 e5                	mov    %esp,%ebp
  801b9a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b9d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801ba4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801baf:	79 13                	jns    801bc4 <ltostr+0x2d>
	{
		neg = 1;
  801bb1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bbb:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bbe:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bc1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801bcc:	99                   	cltd   
  801bcd:	f7 f9                	idiv   %ecx
  801bcf:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bd5:	8d 50 01             	lea    0x1(%eax),%edx
  801bd8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bdb:	89 c2                	mov    %eax,%edx
  801bdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be0:	01 d0                	add    %edx,%eax
  801be2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801be5:	83 c2 30             	add    $0x30,%edx
  801be8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801bea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801bed:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801bf2:	f7 e9                	imul   %ecx
  801bf4:	c1 fa 02             	sar    $0x2,%edx
  801bf7:	89 c8                	mov    %ecx,%eax
  801bf9:	c1 f8 1f             	sar    $0x1f,%eax
  801bfc:	29 c2                	sub    %eax,%edx
  801bfe:	89 d0                	mov    %edx,%eax
  801c00:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c03:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c07:	75 bb                	jne    801bc4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c09:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c10:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c13:	48                   	dec    %eax
  801c14:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c17:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c1b:	74 3d                	je     801c5a <ltostr+0xc3>
		start = 1 ;
  801c1d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c24:	eb 34                	jmp    801c5a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2c:	01 d0                	add    %edx,%eax
  801c2e:	8a 00                	mov    (%eax),%al
  801c30:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c33:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c39:	01 c2                	add    %eax,%edx
  801c3b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c41:	01 c8                	add    %ecx,%eax
  801c43:	8a 00                	mov    (%eax),%al
  801c45:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c47:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4d:	01 c2                	add    %eax,%edx
  801c4f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c52:	88 02                	mov    %al,(%edx)
		start++ ;
  801c54:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c57:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c5d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c60:	7c c4                	jl     801c26 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c62:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c68:	01 d0                	add    %edx,%eax
  801c6a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c6d:	90                   	nop
  801c6e:	c9                   	leave  
  801c6f:	c3                   	ret    

00801c70 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c70:	55                   	push   %ebp
  801c71:	89 e5                	mov    %esp,%ebp
  801c73:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c76:	ff 75 08             	pushl  0x8(%ebp)
  801c79:	e8 c4 f9 ff ff       	call   801642 <strlen>
  801c7e:	83 c4 04             	add    $0x4,%esp
  801c81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c84:	ff 75 0c             	pushl  0xc(%ebp)
  801c87:	e8 b6 f9 ff ff       	call   801642 <strlen>
  801c8c:	83 c4 04             	add    $0x4,%esp
  801c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ca0:	eb 17                	jmp    801cb9 <strcconcat+0x49>
		final[s] = str1[s] ;
  801ca2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ca5:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca8:	01 c2                	add    %eax,%edx
  801caa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cad:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb0:	01 c8                	add    %ecx,%eax
  801cb2:	8a 00                	mov    (%eax),%al
  801cb4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801cb6:	ff 45 fc             	incl   -0x4(%ebp)
  801cb9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cbc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cbf:	7c e1                	jl     801ca2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cc1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cc8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ccf:	eb 1f                	jmp    801cf0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801cd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd4:	8d 50 01             	lea    0x1(%eax),%edx
  801cd7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cda:	89 c2                	mov    %eax,%edx
  801cdc:	8b 45 10             	mov    0x10(%ebp),%eax
  801cdf:	01 c2                	add    %eax,%edx
  801ce1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ce4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce7:	01 c8                	add    %ecx,%eax
  801ce9:	8a 00                	mov    (%eax),%al
  801ceb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ced:	ff 45 f8             	incl   -0x8(%ebp)
  801cf0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cf3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cf6:	7c d9                	jl     801cd1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cf8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cfb:	8b 45 10             	mov    0x10(%ebp),%eax
  801cfe:	01 d0                	add    %edx,%eax
  801d00:	c6 00 00             	movb   $0x0,(%eax)
}
  801d03:	90                   	nop
  801d04:	c9                   	leave  
  801d05:	c3                   	ret    

00801d06 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d06:	55                   	push   %ebp
  801d07:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d09:	8b 45 14             	mov    0x14(%ebp),%eax
  801d0c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d12:	8b 45 14             	mov    0x14(%ebp),%eax
  801d15:	8b 00                	mov    (%eax),%eax
  801d17:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d1e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d21:	01 d0                	add    %edx,%eax
  801d23:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d29:	eb 0c                	jmp    801d37 <strsplit+0x31>
			*string++ = 0;
  801d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2e:	8d 50 01             	lea    0x1(%eax),%edx
  801d31:	89 55 08             	mov    %edx,0x8(%ebp)
  801d34:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d37:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3a:	8a 00                	mov    (%eax),%al
  801d3c:	84 c0                	test   %al,%al
  801d3e:	74 18                	je     801d58 <strsplit+0x52>
  801d40:	8b 45 08             	mov    0x8(%ebp),%eax
  801d43:	8a 00                	mov    (%eax),%al
  801d45:	0f be c0             	movsbl %al,%eax
  801d48:	50                   	push   %eax
  801d49:	ff 75 0c             	pushl  0xc(%ebp)
  801d4c:	e8 83 fa ff ff       	call   8017d4 <strchr>
  801d51:	83 c4 08             	add    $0x8,%esp
  801d54:	85 c0                	test   %eax,%eax
  801d56:	75 d3                	jne    801d2b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d58:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5b:	8a 00                	mov    (%eax),%al
  801d5d:	84 c0                	test   %al,%al
  801d5f:	74 5a                	je     801dbb <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d61:	8b 45 14             	mov    0x14(%ebp),%eax
  801d64:	8b 00                	mov    (%eax),%eax
  801d66:	83 f8 0f             	cmp    $0xf,%eax
  801d69:	75 07                	jne    801d72 <strsplit+0x6c>
		{
			return 0;
  801d6b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d70:	eb 66                	jmp    801dd8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d72:	8b 45 14             	mov    0x14(%ebp),%eax
  801d75:	8b 00                	mov    (%eax),%eax
  801d77:	8d 48 01             	lea    0x1(%eax),%ecx
  801d7a:	8b 55 14             	mov    0x14(%ebp),%edx
  801d7d:	89 0a                	mov    %ecx,(%edx)
  801d7f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d86:	8b 45 10             	mov    0x10(%ebp),%eax
  801d89:	01 c2                	add    %eax,%edx
  801d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d90:	eb 03                	jmp    801d95 <strsplit+0x8f>
			string++;
  801d92:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d95:	8b 45 08             	mov    0x8(%ebp),%eax
  801d98:	8a 00                	mov    (%eax),%al
  801d9a:	84 c0                	test   %al,%al
  801d9c:	74 8b                	je     801d29 <strsplit+0x23>
  801d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801da1:	8a 00                	mov    (%eax),%al
  801da3:	0f be c0             	movsbl %al,%eax
  801da6:	50                   	push   %eax
  801da7:	ff 75 0c             	pushl  0xc(%ebp)
  801daa:	e8 25 fa ff ff       	call   8017d4 <strchr>
  801daf:	83 c4 08             	add    $0x8,%esp
  801db2:	85 c0                	test   %eax,%eax
  801db4:	74 dc                	je     801d92 <strsplit+0x8c>
			string++;
	}
  801db6:	e9 6e ff ff ff       	jmp    801d29 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dbb:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dbc:	8b 45 14             	mov    0x14(%ebp),%eax
  801dbf:	8b 00                	mov    (%eax),%eax
  801dc1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dc8:	8b 45 10             	mov    0x10(%ebp),%eax
  801dcb:	01 d0                	add    %edx,%eax
  801dcd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801dd3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801dd8:	c9                   	leave  
  801dd9:	c3                   	ret    

00801dda <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801dda:	55                   	push   %ebp
  801ddb:	89 e5                	mov    %esp,%ebp
  801ddd:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801de0:	8b 45 08             	mov    0x8(%ebp),%eax
  801de3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801de6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ded:	eb 4a                	jmp    801e39 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801def:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801df2:	8b 45 08             	mov    0x8(%ebp),%eax
  801df5:	01 c2                	add    %eax,%edx
  801df7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dfd:	01 c8                	add    %ecx,%eax
  801dff:	8a 00                	mov    (%eax),%al
  801e01:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e03:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e09:	01 d0                	add    %edx,%eax
  801e0b:	8a 00                	mov    (%eax),%al
  801e0d:	3c 40                	cmp    $0x40,%al
  801e0f:	7e 25                	jle    801e36 <str2lower+0x5c>
  801e11:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e14:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e17:	01 d0                	add    %edx,%eax
  801e19:	8a 00                	mov    (%eax),%al
  801e1b:	3c 5a                	cmp    $0x5a,%al
  801e1d:	7f 17                	jg     801e36 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e22:	8b 45 08             	mov    0x8(%ebp),%eax
  801e25:	01 d0                	add    %edx,%eax
  801e27:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801e2d:	01 ca                	add    %ecx,%edx
  801e2f:	8a 12                	mov    (%edx),%dl
  801e31:	83 c2 20             	add    $0x20,%edx
  801e34:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e36:	ff 45 fc             	incl   -0x4(%ebp)
  801e39:	ff 75 0c             	pushl  0xc(%ebp)
  801e3c:	e8 01 f8 ff ff       	call   801642 <strlen>
  801e41:	83 c4 04             	add    $0x4,%esp
  801e44:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e47:	7f a6                	jg     801def <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e49:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e4c:	c9                   	leave  
  801e4d:	c3                   	ret    

00801e4e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e4e:	55                   	push   %ebp
  801e4f:	89 e5                	mov    %esp,%ebp
  801e51:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e54:	a1 10 40 80 00       	mov    0x804010,%eax
  801e59:	85 c0                	test   %eax,%eax
  801e5b:	74 2d                	je     801e8a <uheap_init+0x3c>
	{
		buddy_init();
  801e5d:	e8 42 0c 00 00       	call   802aa4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e62:	e8 ec 0a 00 00       	call   802953 <sys_get_uheap_strategy>
  801e67:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801e6c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801e73:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e76:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801e7d:	00 00 80 
		__firstTimeFlag = 0;
  801e80:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801e87:	00 00 00 
	}
}
  801e8a:	90                   	nop
  801e8b:	c9                   	leave  
  801e8c:	c3                   	ret    

00801e8d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e8d:	55                   	push   %ebp
  801e8e:	89 e5                	mov    %esp,%ebp
  801e90:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e93:	8b 45 08             	mov    0x8(%ebp),%eax
  801e96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e9c:	05 00 00 00 80       	add    $0x80000000,%eax
  801ea1:	c1 e8 0c             	shr    $0xc,%eax
  801ea4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ea7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801eaa:	c9                   	leave  
  801eab:	c3                   	ret    

00801eac <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801eac:	55                   	push   %ebp
  801ead:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb2:	05 00 00 08 00       	add    $0x80000,%eax
  801eb7:	c1 e0 0c             	shl    $0xc,%eax
}
  801eba:	5d                   	pop    %ebp
  801ebb:	c3                   	ret    

00801ebc <uremgap>:

void uremgap(uint32 curgap)
{
  801ebc:	55                   	push   %ebp
  801ebd:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ec9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ece:	74 1d                	je     801eed <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801eda:	8b 55 08             	mov    0x8(%ebp),%edx
  801edd:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801ee4:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801eeb:	eb 0f                	jmp    801efc <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801eed:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ef7:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801efc:	8b 45 08             	mov    0x8(%ebp),%eax
  801eff:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f06:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f0b:	74 1d                	je     801f2a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f10:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f17:	8b 55 08             	mov    0x8(%ebp),%edx
  801f1a:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801f21:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801f28:	eb 0f                	jmp    801f39 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f34:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801f39:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3c:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801f43:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f47:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4a:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801f51:	00 00 00 a0 
}
  801f55:	90                   	nop
  801f56:	5d                   	pop    %ebp
  801f57:	c3                   	ret    

00801f58 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f58:	55                   	push   %ebp
  801f59:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f5e:	8b 55 08             	mov    0x8(%ebp),%edx
  801f61:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f68:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f6f:	75 1a                	jne    801f8b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f71:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801f81:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f84:	a3 08 40 80 00       	mov    %eax,0x804008
  801f89:	eb 21                	jmp    801fac <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8e:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801f95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f98:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fac:	8b 45 0c             	mov    0xc(%ebp),%eax
  801faf:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801fb6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fbb:	74 16                	je     801fd3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801fc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fca:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801fd1:	eb 08                	jmp    801fdb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd6:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801fdb:	90                   	nop
  801fdc:	5d                   	pop    %ebp
  801fdd:	c3                   	ret    

00801fde <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801fde:	55                   	push   %ebp
  801fdf:	89 e5                	mov    %esp,%ebp
  801fe1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801fe4:	83 ec 0c             	sub    $0xc,%esp
  801fe7:	68 00 10 00 00       	push   $0x1000
  801fec:	e8 6a 00 00 00       	call   80205b <malloc>
  801ff1:	83 c4 10             	add    $0x10,%esp
  801ff4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ff7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ffb:	75 07                	jne    802004 <create_buddy_space+0x26>
  801ffd:	b8 00 00 00 00       	mov    $0x0,%eax
  802002:	eb 22                	jmp    802026 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802004:	83 ec 0c             	sub    $0xc,%esp
  802007:	ff 75 f4             	pushl  -0xc(%ebp)
  80200a:	e8 7e fe ff ff       	call   801e8d <ugetindex>
  80200f:	83 c4 10             	add    $0x10,%esp
  802012:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802015:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802018:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80201f:	01 00 00 00 
	return va;
  802023:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802026:	c9                   	leave  
  802027:	c3                   	ret    

00802028 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802028:	55                   	push   %ebp
  802029:	89 e5                	mov    %esp,%ebp
  80202b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80202e:	ff 75 08             	pushl  0x8(%ebp)
  802031:	e8 57 fe ff ff       	call   801e8d <ugetindex>
  802036:	83 c4 04             	add    $0x4,%esp
  802039:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80203c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203f:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  802046:	00 00 00 00 
	free(va);
  80204a:	83 ec 0c             	sub    $0xc,%esp
  80204d:	ff 75 08             	pushl  0x8(%ebp)
  802050:	e8 4c 02 00 00       	call   8022a1 <free>
  802055:	83 c4 10             	add    $0x10,%esp
}
  802058:	90                   	nop
  802059:	c9                   	leave  
  80205a:	c3                   	ret    

0080205b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80205b:	55                   	push   %ebp
  80205c:	89 e5                	mov    %esp,%ebp
  80205e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802061:	e8 e8 fd ff ff       	call   801e4e <uheap_init>
	if (size == 0) return NULL ;
  802066:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80206a:	75 0a                	jne    802076 <malloc+0x1b>
  80206c:	b8 00 00 00 00       	mov    $0x0,%eax
  802071:	e9 29 02 00 00       	jmp    80229f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802076:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80207d:	77 13                	ja     802092 <malloc+0x37>
  80207f:	83 ec 0c             	sub    $0xc,%esp
  802082:	ff 75 08             	pushl  0x8(%ebp)
  802085:	e8 d4 0a 00 00       	call   802b5e <alloc_block>
  80208a:	83 c4 10             	add    $0x10,%esp
  80208d:	e9 0d 02 00 00       	jmp    80229f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802092:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802099:	76 0a                	jbe    8020a5 <malloc+0x4a>
  80209b:	b8 00 00 00 00       	mov    $0x0,%eax
  8020a0:	e9 fa 01 00 00       	jmp    80229f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8020a5:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8020af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b2:	01 d0                	add    %edx,%eax
  8020b4:	48                   	dec    %eax
  8020b5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bb:	ba 00 00 00 00       	mov    $0x0,%edx
  8020c0:	f7 75 ec             	divl   -0x14(%ebp)
  8020c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c6:	29 d0                	sub    %edx,%eax
  8020c8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8020cb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020d2:	a1 08 40 80 00       	mov    0x804008,%eax
  8020d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020da:	eb 4b                	jmp    802127 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8020dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020df:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020e6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020e9:	75 08                	jne    8020f3 <malloc+0x98>
			mx = cur;
  8020eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020f1:	eb 3d                	jmp    802130 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020f3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020fa:	74 18                	je     802114 <malloc+0xb9>
  8020fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ff:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802109:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802110:	39 c2                	cmp    %eax,%edx
  802112:	73 06                	jae    80211a <malloc+0xbf>
  802114:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802117:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80211a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802124:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802127:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80212e:	75 ac                	jne    8020dc <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802130:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802137:	0f 84 a3 00 00 00    	je     8021e0 <malloc+0x185>
  80213d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802140:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802147:	3b 45 08             	cmp    0x8(%ebp),%eax
  80214a:	0f 86 90 00 00 00    	jbe    8021e0 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802150:	83 ec 0c             	sub    $0xc,%esp
  802153:	ff 75 f0             	pushl  -0x10(%ebp)
  802156:	e8 51 fd ff ff       	call   801eac <ugetaddr>
  80215b:	83 c4 10             	add    $0x10,%esp
  80215e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802161:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802164:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80216b:	2b 45 08             	sub    0x8(%ebp),%eax
  80216e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802171:	8b 45 08             	mov    0x8(%ebp),%eax
  802174:	c1 e8 0c             	shr    $0xc,%eax
  802177:	89 c2                	mov    %eax,%edx
  802179:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217c:	01 d0                	add    %edx,%eax
  80217e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802181:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802184:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80218b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80218e:	83 ec 0c             	sub    $0xc,%esp
  802191:	ff 75 f0             	pushl  -0x10(%ebp)
  802194:	e8 23 fd ff ff       	call   801ebc <uremgap>
  802199:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80219c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80219f:	8b 55 08             	mov    0x8(%ebp),%edx
  8021a2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8021a9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021ac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021af:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8021b6:	83 ec 08             	sub    $0x8,%esp
  8021b9:	ff 75 dc             	pushl  -0x24(%ebp)
  8021bc:	ff 75 d8             	pushl  -0x28(%ebp)
  8021bf:	e8 94 fd ff ff       	call   801f58 <uaddgap>
  8021c4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021c7:	83 ec 08             	sub    $0x8,%esp
  8021ca:	ff 75 08             	pushl  0x8(%ebp)
  8021cd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021d0:	e8 b3 08 00 00       	call   802a88 <sys_allocate_user_mem>
  8021d5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021db:	e9 bf 00 00 00       	jmp    80229f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021e0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021e7:	74 51                	je     80223a <malloc+0x1df>
  8021e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ec:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021f3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021f6:	75 42                	jne    80223a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021f8:	83 ec 0c             	sub    $0xc,%esp
  8021fb:	ff 75 f0             	pushl  -0x10(%ebp)
  8021fe:	e8 a9 fc ff ff       	call   801eac <ugetaddr>
  802203:	83 c4 10             	add    $0x10,%esp
  802206:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802209:	83 ec 0c             	sub    $0xc,%esp
  80220c:	ff 75 f0             	pushl  -0x10(%ebp)
  80220f:	e8 a8 fc ff ff       	call   801ebc <uremgap>
  802214:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802217:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221a:	8b 55 08             	mov    0x8(%ebp),%edx
  80221d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802224:	83 ec 08             	sub    $0x8,%esp
  802227:	ff 75 08             	pushl  0x8(%ebp)
  80222a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80222d:	e8 56 08 00 00       	call   802a88 <sys_allocate_user_mem>
  802232:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802235:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802238:	eb 65                	jmp    80229f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80223a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80223f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802244:	29 c2                	sub    %eax,%edx
  802246:	89 d0                	mov    %edx,%eax
  802248:	3b 45 08             	cmp    0x8(%ebp),%eax
  80224b:	73 07                	jae    802254 <malloc+0x1f9>
  80224d:	b8 00 00 00 00       	mov    $0x0,%eax
  802252:	eb 4b                	jmp    80229f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802254:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802259:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80225c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80225f:	83 ec 0c             	sub    $0xc,%esp
  802262:	50                   	push   %eax
  802263:	e8 25 fc ff ff       	call   801e8d <ugetindex>
  802268:	83 c4 10             	add    $0x10,%esp
  80226b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80226e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802271:	8b 55 08             	mov    0x8(%ebp),%edx
  802274:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80227b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802281:	8b 45 08             	mov    0x8(%ebp),%eax
  802284:	01 d0                	add    %edx,%eax
  802286:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80228b:	83 ec 08             	sub    $0x8,%esp
  80228e:	ff 75 08             	pushl  0x8(%ebp)
  802291:	ff 75 d0             	pushl  -0x30(%ebp)
  802294:	e8 ef 07 00 00       	call   802a88 <sys_allocate_user_mem>
  802299:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80229c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80229f:	c9                   	leave  
  8022a0:	c3                   	ret    

008022a1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8022a1:	55                   	push   %ebp
  8022a2:	89 e5                	mov    %esp,%ebp
  8022a4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b0:	85 c0                	test   %eax,%eax
  8022b2:	0f 89 fd 01 00 00    	jns    8024b5 <free+0x214>
  8022b8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8022bd:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022c0:	0f 83 ef 01 00 00    	jae    8024b5 <free+0x214>
  8022c6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022ca:	0f 84 e5 01 00 00    	je     8024b5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022d3:	50                   	push   %eax
  8022d4:	e8 b4 fb ff ff       	call   801e8d <ugetindex>
  8022d9:	83 c4 04             	add    $0x4,%esp
  8022dc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022e2:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8022e9:	85 c0                	test   %eax,%eax
  8022eb:	74 13                	je     802300 <free+0x5f>
		free_block(virtual_address);
  8022ed:	83 ec 0c             	sub    $0xc,%esp
  8022f0:	ff 75 08             	pushl  0x8(%ebp)
  8022f3:	e8 1c 0d 00 00       	call   803014 <free_block>
  8022f8:	83 c4 10             	add    $0x10,%esp
		return;
  8022fb:	e9 b9 01 00 00       	jmp    8024b9 <free+0x218>
	}
	uint32 size = usz[index];
  802300:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802303:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80230a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80230d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802310:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802313:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80231a:	a1 08 40 80 00       	mov    0x804008,%eax
  80231f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802322:	eb 1b                	jmp    80233f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802324:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802327:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80232a:	73 1e                	jae    80234a <free+0xa9>
  80232c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802332:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802335:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80233c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80233f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802346:	75 dc                	jne    802324 <free+0x83>
  802348:	eb 01                	jmp    80234b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80234a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80234b:	83 ec 08             	sub    $0x8,%esp
  80234e:	ff 75 e0             	pushl  -0x20(%ebp)
  802351:	ff 75 f0             	pushl  -0x10(%ebp)
  802354:	e8 ff fb ff ff       	call   801f58 <uaddgap>
  802359:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80235c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802366:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802369:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80236c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802373:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802376:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80237d:	74 55                	je     8023d4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80237f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802382:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802389:	c1 e8 0c             	shr    $0xc,%eax
  80238c:	89 c2                	mov    %eax,%edx
  80238e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802391:	01 d0                	add    %edx,%eax
  802393:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802396:	75 3c                	jne    8023d4 <free+0x133>
			usz[cur] += usz[nxt];
  802398:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8023a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023a5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023ac:	01 c2                	add    %eax,%edx
  8023ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8023b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023bb:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8023c2:	00 00 00 00 
			uremgap(nxt);
  8023c6:	83 ec 0c             	sub    $0xc,%esp
  8023c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8023cc:	e8 eb fa ff ff       	call   801ebc <uremgap>
  8023d1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023d4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023db:	74 5b                	je     802438 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023e7:	c1 e8 0c             	shr    $0xc,%eax
  8023ea:	89 c2                	mov    %eax,%edx
  8023ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023ef:	01 d0                	add    %edx,%eax
  8023f1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023f4:	75 42                	jne    802438 <free+0x197>
			usz[prv] += usz[cur];
  8023f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f9:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802400:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802403:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80240a:	01 c2                	add    %eax,%edx
  80240c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80240f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802416:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802419:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802420:	00 00 00 00 
			uremgap(cur);
  802424:	83 ec 0c             	sub    $0xc,%esp
  802427:	ff 75 e0             	pushl  -0x20(%ebp)
  80242a:	e8 8d fa ff ff       	call   801ebc <uremgap>
  80242f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802432:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802435:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802438:	83 ec 08             	sub    $0x8,%esp
  80243b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80243e:	ff 75 ec             	pushl  -0x14(%ebp)
  802441:	e8 26 06 00 00       	call   802a6c <sys_free_user_mem>
  802446:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802449:	eb 5c                	jmp    8024a7 <free+0x206>
		uint32 tmp = ULastGap;
  80244b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802450:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802453:	83 ec 0c             	sub    $0xc,%esp
  802456:	ff 75 d4             	pushl  -0x2c(%ebp)
  802459:	e8 4e fa ff ff       	call   801eac <ugetaddr>
  80245e:	83 c4 10             	add    $0x10,%esp
  802461:	89 c2                	mov    %eax,%edx
  802463:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802466:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80246d:	01 c2                	add    %eax,%edx
  80246f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802474:	39 c2                	cmp    %eax,%edx
  802476:	75 40                	jne    8024b8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802478:	83 ec 0c             	sub    $0xc,%esp
  80247b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80247e:	e8 29 fa ff ff       	call   801eac <ugetaddr>
  802483:	83 c4 10             	add    $0x10,%esp
  802486:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80248b:	83 ec 0c             	sub    $0xc,%esp
  80248e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802491:	e8 26 fa ff ff       	call   801ebc <uremgap>
  802496:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802499:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80249c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8024a3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024a7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8024ac:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024b1:	75 98                	jne    80244b <free+0x1aa>
  8024b3:	eb 04                	jmp    8024b9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024b5:	90                   	nop
  8024b6:	eb 01                	jmp    8024b9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024b8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024b9:	c9                   	leave  
  8024ba:	c3                   	ret    

008024bb <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024bb:	55                   	push   %ebp
  8024bc:	89 e5                	mov    %esp,%ebp
  8024be:	83 ec 18             	sub    $0x18,%esp
  8024c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8024c4:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c7:	e8 82 f9 ff ff       	call   801e4e <uheap_init>
	if (size == 0) return NULL ;
  8024cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024d0:	75 07                	jne    8024d9 <smalloc+0x1e>
  8024d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8024d7:	eb 17                	jmp    8024f0 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8024d9:	83 ec 04             	sub    $0x4,%esp
  8024dc:	68 e8 3c 80 00       	push   $0x803ce8
  8024e1:	68 e4 00 00 00       	push   $0xe4
  8024e6:	68 0e 3d 80 00       	push   $0x803d0e
  8024eb:	e8 ab e7 ff ff       	call   800c9b <_panic>
}
  8024f0:	c9                   	leave  
  8024f1:	c3                   	ret    

008024f2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8024f2:	55                   	push   %ebp
  8024f3:	89 e5                	mov    %esp,%ebp
  8024f5:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024f8:	e8 51 f9 ff ff       	call   801e4e <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8024fd:	83 ec 04             	sub    $0x4,%esp
  802500:	68 1c 3d 80 00       	push   $0x803d1c
  802505:	68 f4 00 00 00       	push   $0xf4
  80250a:	68 0e 3d 80 00       	push   $0x803d0e
  80250f:	e8 87 e7 ff ff       	call   800c9b <_panic>

00802514 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
  802517:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80251a:	83 ec 04             	sub    $0x4,%esp
  80251d:	68 40 3d 80 00       	push   $0x803d40
  802522:	68 03 01 00 00       	push   $0x103
  802527:	68 0e 3d 80 00       	push   $0x803d0e
  80252c:	e8 6a e7 ff ff       	call   800c9b <_panic>

00802531 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802531:	55                   	push   %ebp
  802532:	89 e5                	mov    %esp,%ebp
  802534:	57                   	push   %edi
  802535:	56                   	push   %esi
  802536:	53                   	push   %ebx
  802537:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80253a:	8b 45 08             	mov    0x8(%ebp),%eax
  80253d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802540:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802543:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802546:	8b 7d 18             	mov    0x18(%ebp),%edi
  802549:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80254c:	cd 30                	int    $0x30
  80254e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802551:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802554:	83 c4 10             	add    $0x10,%esp
  802557:	5b                   	pop    %ebx
  802558:	5e                   	pop    %esi
  802559:	5f                   	pop    %edi
  80255a:	5d                   	pop    %ebp
  80255b:	c3                   	ret    

0080255c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80255c:	55                   	push   %ebp
  80255d:	89 e5                	mov    %esp,%ebp
  80255f:	83 ec 04             	sub    $0x4,%esp
  802562:	8b 45 10             	mov    0x10(%ebp),%eax
  802565:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802568:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80256b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	6a 00                	push   $0x0
  802574:	51                   	push   %ecx
  802575:	52                   	push   %edx
  802576:	ff 75 0c             	pushl  0xc(%ebp)
  802579:	50                   	push   %eax
  80257a:	6a 00                	push   $0x0
  80257c:	e8 b0 ff ff ff       	call   802531 <syscall>
  802581:	83 c4 18             	add    $0x18,%esp
}
  802584:	90                   	nop
  802585:	c9                   	leave  
  802586:	c3                   	ret    

00802587 <sys_cgetc>:

int
sys_cgetc(void)
{
  802587:	55                   	push   %ebp
  802588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 02                	push   $0x2
  802596:	e8 96 ff ff ff       	call   802531 <syscall>
  80259b:	83 c4 18             	add    $0x18,%esp
}
  80259e:	c9                   	leave  
  80259f:	c3                   	ret    

008025a0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8025a0:	55                   	push   %ebp
  8025a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8025a3:	6a 00                	push   $0x0
  8025a5:	6a 00                	push   $0x0
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 03                	push   $0x3
  8025af:	e8 7d ff ff ff       	call   802531 <syscall>
  8025b4:	83 c4 18             	add    $0x18,%esp
}
  8025b7:	90                   	nop
  8025b8:	c9                   	leave  
  8025b9:	c3                   	ret    

008025ba <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8025ba:	55                   	push   %ebp
  8025bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	6a 00                	push   $0x0
  8025c5:	6a 00                	push   $0x0
  8025c7:	6a 04                	push   $0x4
  8025c9:	e8 63 ff ff ff       	call   802531 <syscall>
  8025ce:	83 c4 18             	add    $0x18,%esp
}
  8025d1:	90                   	nop
  8025d2:	c9                   	leave  
  8025d3:	c3                   	ret    

008025d4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8025d4:	55                   	push   %ebp
  8025d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8025d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025da:	8b 45 08             	mov    0x8(%ebp),%eax
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	52                   	push   %edx
  8025e4:	50                   	push   %eax
  8025e5:	6a 08                	push   $0x8
  8025e7:	e8 45 ff ff ff       	call   802531 <syscall>
  8025ec:	83 c4 18             	add    $0x18,%esp
}
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
  8025f4:	56                   	push   %esi
  8025f5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025f6:	8b 75 18             	mov    0x18(%ebp),%esi
  8025f9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025fc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802602:	8b 45 08             	mov    0x8(%ebp),%eax
  802605:	56                   	push   %esi
  802606:	53                   	push   %ebx
  802607:	51                   	push   %ecx
  802608:	52                   	push   %edx
  802609:	50                   	push   %eax
  80260a:	6a 09                	push   $0x9
  80260c:	e8 20 ff ff ff       	call   802531 <syscall>
  802611:	83 c4 18             	add    $0x18,%esp
}
  802614:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802617:	5b                   	pop    %ebx
  802618:	5e                   	pop    %esi
  802619:	5d                   	pop    %ebp
  80261a:	c3                   	ret    

0080261b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80261b:	55                   	push   %ebp
  80261c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	ff 75 08             	pushl  0x8(%ebp)
  802629:	6a 0a                	push   $0xa
  80262b:	e8 01 ff ff ff       	call   802531 <syscall>
  802630:	83 c4 18             	add    $0x18,%esp
}
  802633:	c9                   	leave  
  802634:	c3                   	ret    

00802635 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802635:	55                   	push   %ebp
  802636:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802638:	6a 00                	push   $0x0
  80263a:	6a 00                	push   $0x0
  80263c:	6a 00                	push   $0x0
  80263e:	ff 75 0c             	pushl  0xc(%ebp)
  802641:	ff 75 08             	pushl  0x8(%ebp)
  802644:	6a 0b                	push   $0xb
  802646:	e8 e6 fe ff ff       	call   802531 <syscall>
  80264b:	83 c4 18             	add    $0x18,%esp
}
  80264e:	c9                   	leave  
  80264f:	c3                   	ret    

00802650 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802650:	55                   	push   %ebp
  802651:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802653:	6a 00                	push   $0x0
  802655:	6a 00                	push   $0x0
  802657:	6a 00                	push   $0x0
  802659:	6a 00                	push   $0x0
  80265b:	6a 00                	push   $0x0
  80265d:	6a 0c                	push   $0xc
  80265f:	e8 cd fe ff ff       	call   802531 <syscall>
  802664:	83 c4 18             	add    $0x18,%esp
}
  802667:	c9                   	leave  
  802668:	c3                   	ret    

00802669 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802669:	55                   	push   %ebp
  80266a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	6a 0d                	push   $0xd
  802678:	e8 b4 fe ff ff       	call   802531 <syscall>
  80267d:	83 c4 18             	add    $0x18,%esp
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 0e                	push   $0xe
  802691:	e8 9b fe ff ff       	call   802531 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
}
  802699:	c9                   	leave  
  80269a:	c3                   	ret    

0080269b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80269b:	55                   	push   %ebp
  80269c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80269e:	6a 00                	push   $0x0
  8026a0:	6a 00                	push   $0x0
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 0f                	push   $0xf
  8026aa:	e8 82 fe ff ff       	call   802531 <syscall>
  8026af:	83 c4 18             	add    $0x18,%esp
}
  8026b2:	c9                   	leave  
  8026b3:	c3                   	ret    

008026b4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8026b4:	55                   	push   %ebp
  8026b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 00                	push   $0x0
  8026bb:	6a 00                	push   $0x0
  8026bd:	6a 00                	push   $0x0
  8026bf:	ff 75 08             	pushl  0x8(%ebp)
  8026c2:	6a 10                	push   $0x10
  8026c4:	e8 68 fe ff ff       	call   802531 <syscall>
  8026c9:	83 c4 18             	add    $0x18,%esp
}
  8026cc:	c9                   	leave  
  8026cd:	c3                   	ret    

008026ce <sys_scarce_memory>:

void sys_scarce_memory()
{
  8026ce:	55                   	push   %ebp
  8026cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 00                	push   $0x0
  8026d5:	6a 00                	push   $0x0
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 11                	push   $0x11
  8026dd:	e8 4f fe ff ff       	call   802531 <syscall>
  8026e2:	83 c4 18             	add    $0x18,%esp
}
  8026e5:	90                   	nop
  8026e6:	c9                   	leave  
  8026e7:	c3                   	ret    

008026e8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8026e8:	55                   	push   %ebp
  8026e9:	89 e5                	mov    %esp,%ebp
  8026eb:	83 ec 04             	sub    $0x4,%esp
  8026ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026f4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	50                   	push   %eax
  802701:	6a 01                	push   $0x1
  802703:	e8 29 fe ff ff       	call   802531 <syscall>
  802708:	83 c4 18             	add    $0x18,%esp
}
  80270b:	90                   	nop
  80270c:	c9                   	leave  
  80270d:	c3                   	ret    

0080270e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80270e:	55                   	push   %ebp
  80270f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 14                	push   $0x14
  80271d:	e8 0f fe ff ff       	call   802531 <syscall>
  802722:	83 c4 18             	add    $0x18,%esp
}
  802725:	90                   	nop
  802726:	c9                   	leave  
  802727:	c3                   	ret    

00802728 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802728:	55                   	push   %ebp
  802729:	89 e5                	mov    %esp,%ebp
  80272b:	83 ec 04             	sub    $0x4,%esp
  80272e:	8b 45 10             	mov    0x10(%ebp),%eax
  802731:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802734:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802737:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80273b:	8b 45 08             	mov    0x8(%ebp),%eax
  80273e:	6a 00                	push   $0x0
  802740:	51                   	push   %ecx
  802741:	52                   	push   %edx
  802742:	ff 75 0c             	pushl  0xc(%ebp)
  802745:	50                   	push   %eax
  802746:	6a 15                	push   $0x15
  802748:	e8 e4 fd ff ff       	call   802531 <syscall>
  80274d:	83 c4 18             	add    $0x18,%esp
}
  802750:	c9                   	leave  
  802751:	c3                   	ret    

00802752 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802752:	55                   	push   %ebp
  802753:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802755:	8b 55 10             	mov    0x10(%ebp),%edx
  802758:	8b 45 0c             	mov    0xc(%ebp),%eax
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	52                   	push   %edx
  802760:	50                   	push   %eax
  802761:	ff 75 08             	pushl  0x8(%ebp)
  802764:	6a 16                	push   $0x16
  802766:	e8 c6 fd ff ff       	call   802531 <syscall>
  80276b:	83 c4 18             	add    $0x18,%esp
}
  80276e:	c9                   	leave  
  80276f:	c3                   	ret    

00802770 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802770:	55                   	push   %ebp
  802771:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802773:	8b 55 0c             	mov    0xc(%ebp),%edx
  802776:	8b 45 08             	mov    0x8(%ebp),%eax
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	52                   	push   %edx
  802780:	50                   	push   %eax
  802781:	6a 17                	push   $0x17
  802783:	e8 a9 fd ff ff       	call   802531 <syscall>
  802788:	83 c4 18             	add    $0x18,%esp
}
  80278b:	c9                   	leave  
  80278c:	c3                   	ret    

0080278d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80278d:	55                   	push   %ebp
  80278e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802790:	8b 55 0c             	mov    0xc(%ebp),%edx
  802793:	8b 45 08             	mov    0x8(%ebp),%eax
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	52                   	push   %edx
  80279d:	50                   	push   %eax
  80279e:	6a 18                	push   $0x18
  8027a0:	e8 8c fd ff ff       	call   802531 <syscall>
  8027a5:	83 c4 18             	add    $0x18,%esp
}
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8027ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b0:	6a 00                	push   $0x0
  8027b2:	ff 75 14             	pushl  0x14(%ebp)
  8027b5:	ff 75 10             	pushl  0x10(%ebp)
  8027b8:	ff 75 0c             	pushl  0xc(%ebp)
  8027bb:	50                   	push   %eax
  8027bc:	6a 19                	push   $0x19
  8027be:	e8 6e fd ff ff       	call   802531 <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
}
  8027c6:	c9                   	leave  
  8027c7:	c3                   	ret    

008027c8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8027c8:	55                   	push   %ebp
  8027c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8027cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	50                   	push   %eax
  8027d7:	6a 1a                	push   $0x1a
  8027d9:	e8 53 fd ff ff       	call   802531 <syscall>
  8027de:	83 c4 18             	add    $0x18,%esp
}
  8027e1:	90                   	nop
  8027e2:	c9                   	leave  
  8027e3:	c3                   	ret    

008027e4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8027e4:	55                   	push   %ebp
  8027e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8027e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	50                   	push   %eax
  8027f3:	6a 1b                	push   $0x1b
  8027f5:	e8 37 fd ff ff       	call   802531 <syscall>
  8027fa:	83 c4 18             	add    $0x18,%esp
}
  8027fd:	c9                   	leave  
  8027fe:	c3                   	ret    

008027ff <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027ff:	55                   	push   %ebp
  802800:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802802:	6a 00                	push   $0x0
  802804:	6a 00                	push   $0x0
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	6a 05                	push   $0x5
  80280e:	e8 1e fd ff ff       	call   802531 <syscall>
  802813:	83 c4 18             	add    $0x18,%esp
}
  802816:	c9                   	leave  
  802817:	c3                   	ret    

00802818 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802818:	55                   	push   %ebp
  802819:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 06                	push   $0x6
  802827:	e8 05 fd ff ff       	call   802531 <syscall>
  80282c:	83 c4 18             	add    $0x18,%esp
}
  80282f:	c9                   	leave  
  802830:	c3                   	ret    

00802831 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802831:	55                   	push   %ebp
  802832:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 07                	push   $0x7
  802840:	e8 ec fc ff ff       	call   802531 <syscall>
  802845:	83 c4 18             	add    $0x18,%esp
}
  802848:	c9                   	leave  
  802849:	c3                   	ret    

0080284a <sys_exit_env>:


void sys_exit_env(void)
{
  80284a:	55                   	push   %ebp
  80284b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 1c                	push   $0x1c
  802859:	e8 d3 fc ff ff       	call   802531 <syscall>
  80285e:	83 c4 18             	add    $0x18,%esp
}
  802861:	90                   	nop
  802862:	c9                   	leave  
  802863:	c3                   	ret    

00802864 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802864:	55                   	push   %ebp
  802865:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	ff 75 10             	pushl  0x10(%ebp)
  80286e:	ff 75 0c             	pushl  0xc(%ebp)
  802871:	ff 75 08             	pushl  0x8(%ebp)
  802874:	6a 13                	push   $0x13
  802876:	e8 b6 fc ff ff       	call   802531 <syscall>
  80287b:	83 c4 18             	add    $0x18,%esp
	return ;
  80287e:	90                   	nop
}
  80287f:	c9                   	leave  
  802880:	c3                   	ret    

00802881 <sys_rcr2>:
uint32 sys_rcr2()
{
  802881:	55                   	push   %ebp
  802882:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	6a 00                	push   $0x0
  80288a:	6a 00                	push   $0x0
  80288c:	6a 00                	push   $0x0
  80288e:	6a 1e                	push   $0x1e
  802890:	e8 9c fc ff ff       	call   802531 <syscall>
  802895:	83 c4 18             	add    $0x18,%esp
}
  802898:	c9                   	leave  
  802899:	c3                   	ret    

0080289a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80289a:	55                   	push   %ebp
  80289b:	89 e5                	mov    %esp,%ebp
  80289d:	83 ec 04             	sub    $0x4,%esp
  8028a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8028a6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8028aa:	6a 00                	push   $0x0
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 00                	push   $0x0
  8028b2:	50                   	push   %eax
  8028b3:	6a 1f                	push   $0x1f
  8028b5:	e8 77 fc ff ff       	call   802531 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8028bd:	90                   	nop
}
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <rsttst>:
void rsttst()
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	6a 00                	push   $0x0
  8028cb:	6a 00                	push   $0x0
  8028cd:	6a 21                	push   $0x21
  8028cf:	e8 5d fc ff ff       	call   802531 <syscall>
  8028d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8028d7:	90                   	nop
}
  8028d8:	c9                   	leave  
  8028d9:	c3                   	ret    

008028da <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8028da:	55                   	push   %ebp
  8028db:	89 e5                	mov    %esp,%ebp
  8028dd:	83 ec 04             	sub    $0x4,%esp
  8028e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8028e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8028e6:	8b 55 18             	mov    0x18(%ebp),%edx
  8028e9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028ed:	52                   	push   %edx
  8028ee:	50                   	push   %eax
  8028ef:	ff 75 10             	pushl  0x10(%ebp)
  8028f2:	ff 75 0c             	pushl  0xc(%ebp)
  8028f5:	ff 75 08             	pushl  0x8(%ebp)
  8028f8:	6a 20                	push   $0x20
  8028fa:	e8 32 fc ff ff       	call   802531 <syscall>
  8028ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802902:	90                   	nop
}
  802903:	c9                   	leave  
  802904:	c3                   	ret    

00802905 <chktst>:
void chktst(uint32 n)
{
  802905:	55                   	push   %ebp
  802906:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802908:	6a 00                	push   $0x0
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	ff 75 08             	pushl  0x8(%ebp)
  802913:	6a 22                	push   $0x22
  802915:	e8 17 fc ff ff       	call   802531 <syscall>
  80291a:	83 c4 18             	add    $0x18,%esp
	return ;
  80291d:	90                   	nop
}
  80291e:	c9                   	leave  
  80291f:	c3                   	ret    

00802920 <inctst>:

void inctst()
{
  802920:	55                   	push   %ebp
  802921:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802923:	6a 00                	push   $0x0
  802925:	6a 00                	push   $0x0
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	6a 23                	push   $0x23
  80292f:	e8 fd fb ff ff       	call   802531 <syscall>
  802934:	83 c4 18             	add    $0x18,%esp
	return ;
  802937:	90                   	nop
}
  802938:	c9                   	leave  
  802939:	c3                   	ret    

0080293a <gettst>:
uint32 gettst()
{
  80293a:	55                   	push   %ebp
  80293b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80293d:	6a 00                	push   $0x0
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 24                	push   $0x24
  802949:	e8 e3 fb ff ff       	call   802531 <syscall>
  80294e:	83 c4 18             	add    $0x18,%esp
}
  802951:	c9                   	leave  
  802952:	c3                   	ret    

00802953 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802953:	55                   	push   %ebp
  802954:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802956:	6a 00                	push   $0x0
  802958:	6a 00                	push   $0x0
  80295a:	6a 00                	push   $0x0
  80295c:	6a 00                	push   $0x0
  80295e:	6a 00                	push   $0x0
  802960:	6a 25                	push   $0x25
  802962:	e8 ca fb ff ff       	call   802531 <syscall>
  802967:	83 c4 18             	add    $0x18,%esp
  80296a:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80296f:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802974:	c9                   	leave  
  802975:	c3                   	ret    

00802976 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802976:	55                   	push   %ebp
  802977:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802979:	8b 45 08             	mov    0x8(%ebp),%eax
  80297c:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	6a 00                	push   $0x0
  802987:	6a 00                	push   $0x0
  802989:	ff 75 08             	pushl  0x8(%ebp)
  80298c:	6a 26                	push   $0x26
  80298e:	e8 9e fb ff ff       	call   802531 <syscall>
  802993:	83 c4 18             	add    $0x18,%esp
	return ;
  802996:	90                   	nop
}
  802997:	c9                   	leave  
  802998:	c3                   	ret    

00802999 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802999:	55                   	push   %ebp
  80299a:	89 e5                	mov    %esp,%ebp
  80299c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80299d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8029a0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8029a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	6a 00                	push   $0x0
  8029ab:	53                   	push   %ebx
  8029ac:	51                   	push   %ecx
  8029ad:	52                   	push   %edx
  8029ae:	50                   	push   %eax
  8029af:	6a 27                	push   $0x27
  8029b1:	e8 7b fb ff ff       	call   802531 <syscall>
  8029b6:	83 c4 18             	add    $0x18,%esp
}
  8029b9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8029bc:	c9                   	leave  
  8029bd:	c3                   	ret    

008029be <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8029be:	55                   	push   %ebp
  8029bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8029c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	6a 00                	push   $0x0
  8029cd:	52                   	push   %edx
  8029ce:	50                   	push   %eax
  8029cf:	6a 28                	push   $0x28
  8029d1:	e8 5b fb ff ff       	call   802531 <syscall>
  8029d6:	83 c4 18             	add    $0x18,%esp
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8029de:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e7:	6a 00                	push   $0x0
  8029e9:	51                   	push   %ecx
  8029ea:	ff 75 10             	pushl  0x10(%ebp)
  8029ed:	52                   	push   %edx
  8029ee:	50                   	push   %eax
  8029ef:	6a 29                	push   $0x29
  8029f1:	e8 3b fb ff ff       	call   802531 <syscall>
  8029f6:	83 c4 18             	add    $0x18,%esp
}
  8029f9:	c9                   	leave  
  8029fa:	c3                   	ret    

008029fb <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029fb:	55                   	push   %ebp
  8029fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	ff 75 10             	pushl  0x10(%ebp)
  802a05:	ff 75 0c             	pushl  0xc(%ebp)
  802a08:	ff 75 08             	pushl  0x8(%ebp)
  802a0b:	6a 12                	push   $0x12
  802a0d:	e8 1f fb ff ff       	call   802531 <syscall>
  802a12:	83 c4 18             	add    $0x18,%esp
	return ;
  802a15:	90                   	nop
}
  802a16:	c9                   	leave  
  802a17:	c3                   	ret    

00802a18 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802a18:	55                   	push   %ebp
  802a19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802a1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a21:	6a 00                	push   $0x0
  802a23:	6a 00                	push   $0x0
  802a25:	6a 00                	push   $0x0
  802a27:	52                   	push   %edx
  802a28:	50                   	push   %eax
  802a29:	6a 2a                	push   $0x2a
  802a2b:	e8 01 fb ff ff       	call   802531 <syscall>
  802a30:	83 c4 18             	add    $0x18,%esp
	return;
  802a33:	90                   	nop
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802a39:	6a 00                	push   $0x0
  802a3b:	6a 00                	push   $0x0
  802a3d:	6a 00                	push   $0x0
  802a3f:	6a 00                	push   $0x0
  802a41:	6a 00                	push   $0x0
  802a43:	6a 2b                	push   $0x2b
  802a45:	e8 e7 fa ff ff       	call   802531 <syscall>
  802a4a:	83 c4 18             	add    $0x18,%esp
}
  802a4d:	c9                   	leave  
  802a4e:	c3                   	ret    

00802a4f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a4f:	55                   	push   %ebp
  802a50:	89 e5                	mov    %esp,%ebp
  802a52:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a55:	83 ec 04             	sub    $0x4,%esp
  802a58:	68 64 3d 80 00       	push   $0x803d64
  802a5d:	68 0a 01 00 00       	push   $0x10a
  802a62:	68 74 3d 80 00       	push   $0x803d74
  802a67:	e8 2f e2 ff ff       	call   800c9b <_panic>

00802a6c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a6c:	55                   	push   %ebp
  802a6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a6f:	6a 00                	push   $0x0
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	ff 75 0c             	pushl  0xc(%ebp)
  802a78:	ff 75 08             	pushl  0x8(%ebp)
  802a7b:	6a 33                	push   $0x33
  802a7d:	e8 af fa ff ff       	call   802531 <syscall>
  802a82:	83 c4 18             	add    $0x18,%esp
	return;
  802a85:	90                   	nop
}
  802a86:	c9                   	leave  
  802a87:	c3                   	ret    

00802a88 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a88:	55                   	push   %ebp
  802a89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a8b:	6a 00                	push   $0x0
  802a8d:	6a 00                	push   $0x0
  802a8f:	6a 00                	push   $0x0
  802a91:	ff 75 0c             	pushl  0xc(%ebp)
  802a94:	ff 75 08             	pushl  0x8(%ebp)
  802a97:	6a 34                	push   $0x34
  802a99:	e8 93 fa ff ff       	call   802531 <syscall>
  802a9e:	83 c4 18             	add    $0x18,%esp
	return ;
  802aa1:	90                   	nop
}
  802aa2:	c9                   	leave  
  802aa3:	c3                   	ret    

00802aa4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802aa4:	55                   	push   %ebp
  802aa5:	89 e5                	mov    %esp,%ebp
  802aa7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802aaa:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ab1:	eb 36                	jmp    802ae9 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ab3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ab6:	c1 e0 04             	shl    $0x4,%eax
  802ab9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802abe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ac4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ac7:	c1 e0 04             	shl    $0x4,%eax
  802aca:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802acf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ad5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad8:	c1 e0 04             	shl    $0x4,%eax
  802adb:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ae0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ae6:	ff 45 fc             	incl   -0x4(%ebp)
  802ae9:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802aed:	7e c4                	jle    802ab3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802aef:	90                   	nop
  802af0:	c9                   	leave  
  802af1:	c3                   	ret    

00802af2 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802af2:	55                   	push   %ebp
  802af3:	89 e5                	mov    %esp,%ebp
  802af5:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802af8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802aff:	eb 24                	jmp    802b25 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802b01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b04:	c1 e0 04             	shl    $0x4,%eax
  802b07:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b0c:	8b 00                	mov    (%eax),%eax
  802b0e:	83 ec 04             	sub    $0x4,%esp
  802b11:	50                   	push   %eax
  802b12:	ff 75 f4             	pushl  -0xc(%ebp)
  802b15:	68 84 3d 80 00       	push   $0x803d84
  802b1a:	e8 4a e4 ff ff       	call   800f69 <cprintf>
  802b1f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b22:	ff 45 f4             	incl   -0xc(%ebp)
  802b25:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b29:	7e d6                	jle    802b01 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802b2b:	90                   	nop
  802b2c:	c9                   	leave  
  802b2d:	c3                   	ret    

00802b2e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802b2e:	55                   	push   %ebp
  802b2f:	89 e5                	mov    %esp,%ebp
  802b31:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802b34:	8b 45 08             	mov    0x8(%ebp),%eax
  802b37:	83 e8 0a             	sub    $0xa,%eax
  802b3a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802b3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b40:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802b43:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b46:	8a 00                	mov    (%eax),%al
  802b48:	0f b6 c0             	movzbl %al,%eax
  802b4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802b4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b51:	ba 01 00 00 00       	mov    $0x1,%edx
  802b56:	88 c1                	mov    %al,%cl
  802b58:	d3 e2                	shl    %cl,%edx
  802b5a:	89 d0                	mov    %edx,%eax

}
  802b5c:	c9                   	leave  
  802b5d:	c3                   	ret    

00802b5e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b5e:	55                   	push   %ebp
  802b5f:	89 e5                	mov    %esp,%ebp
  802b61:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b64:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b68:	75 0a                	jne    802b74 <alloc_block+0x16>
  802b6a:	b8 00 00 00 00       	mov    $0x0,%eax
  802b6f:	e9 9e 04 00 00       	jmp    803012 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b74:	8b 45 08             	mov    0x8(%ebp),%eax
  802b77:	83 c0 0a             	add    $0xa,%eax
  802b7a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b7d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b84:	eb 1e                	jmp    802ba4 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b89:	ba 01 00 00 00       	mov    $0x1,%edx
  802b8e:	88 c1                	mov    %al,%cl
  802b90:	d3 e2                	shl    %cl,%edx
  802b92:	89 d0                	mov    %edx,%eax
  802b94:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b97:	72 08                	jb     802ba1 <alloc_block+0x43>
			level=i;
  802b99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b9f:	eb 09                	jmp    802baa <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802ba1:	ff 45 f0             	incl   -0x10(%ebp)
  802ba4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ba8:	7e dc                	jle    802b86 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802baa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bb1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bb4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802bb7:	eb 23                	jmp    802bdc <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802bb9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bbc:	c1 e0 04             	shl    $0x4,%eax
  802bbf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bc4:	8b 00                	mov    (%eax),%eax
  802bc6:	85 c0                	test   %eax,%eax
  802bc8:	74 0f                	je     802bd9 <alloc_block+0x7b>
			found = 1;
  802bca:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802bd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bd4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802bd7:	eb 09                	jmp    802be2 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bd9:	ff 45 e4             	incl   -0x1c(%ebp)
  802bdc:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802be0:	7e d7                	jle    802bb9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802be2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802be6:	0f 85 4e 03 00 00    	jne    802f3a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802bec:	e8 ed f3 ff ff       	call   801fde <create_buddy_space>
  802bf1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802bf4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802bf8:	75 0a                	jne    802c04 <alloc_block+0xa6>
  802bfa:	b8 00 00 00 00       	mov    $0x0,%eax
  802bff:	e9 0e 04 00 00       	jmp    803012 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802c04:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c07:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802c0a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c0d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802c10:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c13:	05 00 08 00 00       	add    $0x800,%eax
  802c18:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802c1b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c1e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802c21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c24:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802c28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c2b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802c2e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c31:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802c35:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c38:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802c3b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802c3f:	75 14                	jne    802c55 <alloc_block+0xf7>
  802c41:	83 ec 04             	sub    $0x4,%esp
  802c44:	68 94 3d 80 00       	push   $0x803d94
  802c49:	6a 5a                	push   $0x5a
  802c4b:	68 b7 3d 80 00       	push   $0x803db7
  802c50:	e8 46 e0 ff ff       	call   800c9b <_panic>
  802c55:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802c5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c5e:	89 50 02             	mov    %edx,0x2(%eax)
  802c61:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c64:	8b 40 02             	mov    0x2(%eax),%eax
  802c67:	85 c0                	test   %eax,%eax
  802c69:	74 0d                	je     802c78 <alloc_block+0x11a>
  802c6b:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802c70:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c73:	89 50 06             	mov    %edx,0x6(%eax)
  802c76:	eb 08                	jmp    802c80 <alloc_block+0x122>
  802c78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c7b:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802c80:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c83:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802c88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c8b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c92:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802c97:	40                   	inc    %eax
  802c98:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c9d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ca1:	75 14                	jne    802cb7 <alloc_block+0x159>
  802ca3:	83 ec 04             	sub    $0x4,%esp
  802ca6:	68 94 3d 80 00       	push   $0x803d94
  802cab:	6a 5b                	push   $0x5b
  802cad:	68 b7 3d 80 00       	push   $0x803db7
  802cb2:	e8 e4 df ff ff       	call   800c9b <_panic>
  802cb7:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802cbd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc0:	89 50 02             	mov    %edx,0x2(%eax)
  802cc3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc6:	8b 40 02             	mov    0x2(%eax),%eax
  802cc9:	85 c0                	test   %eax,%eax
  802ccb:	74 0d                	je     802cda <alloc_block+0x17c>
  802ccd:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802cd2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cd5:	89 50 06             	mov    %edx,0x6(%eax)
  802cd8:	eb 08                	jmp    802ce2 <alloc_block+0x184>
  802cda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cdd:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ce2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce5:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802cea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ced:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cf4:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802cf9:	40                   	inc    %eax
  802cfa:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802cff:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802d06:	e9 2f 02 00 00       	jmp    802f3a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802d0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0e:	c1 e0 04             	shl    $0x4,%eax
  802d11:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d16:	8b 00                	mov    (%eax),%eax
  802d18:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802d1b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d1f:	75 14                	jne    802d35 <alloc_block+0x1d7>
  802d21:	83 ec 04             	sub    $0x4,%esp
  802d24:	68 cf 3d 80 00       	push   $0x803dcf
  802d29:	6a 62                	push   $0x62
  802d2b:	68 b7 3d 80 00       	push   $0x803db7
  802d30:	e8 66 df ff ff       	call   800c9b <_panic>
  802d35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d38:	8b 40 02             	mov    0x2(%eax),%eax
  802d3b:	85 c0                	test   %eax,%eax
  802d3d:	74 11                	je     802d50 <alloc_block+0x1f2>
  802d3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d42:	8b 40 02             	mov    0x2(%eax),%eax
  802d45:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d48:	8b 52 06             	mov    0x6(%edx),%edx
  802d4b:	89 50 06             	mov    %edx,0x6(%eax)
  802d4e:	eb 14                	jmp    802d64 <alloc_block+0x206>
  802d50:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d53:	8b 40 06             	mov    0x6(%eax),%eax
  802d56:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d59:	c1 e2 04             	shl    $0x4,%edx
  802d5c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d62:	89 02                	mov    %eax,(%edx)
  802d64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d67:	8b 40 06             	mov    0x6(%eax),%eax
  802d6a:	85 c0                	test   %eax,%eax
  802d6c:	74 11                	je     802d7f <alloc_block+0x221>
  802d6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d71:	8b 40 06             	mov    0x6(%eax),%eax
  802d74:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d77:	8b 52 02             	mov    0x2(%edx),%edx
  802d7a:	89 50 02             	mov    %edx,0x2(%eax)
  802d7d:	eb 14                	jmp    802d93 <alloc_block+0x235>
  802d7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d82:	8b 40 02             	mov    0x2(%eax),%eax
  802d85:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d88:	c1 e2 04             	shl    $0x4,%edx
  802d8b:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802d91:	89 02                	mov    %eax,(%edx)
  802d93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d96:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802da7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802daa:	c1 e0 04             	shl    $0x4,%eax
  802dad:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802db2:	8b 00                	mov    (%eax),%eax
  802db4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802db7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dba:	c1 e0 04             	shl    $0x4,%eax
  802dbd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dc2:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc7:	48                   	dec    %eax
  802dc8:	ba 01 00 00 00       	mov    $0x1,%edx
  802dcd:	88 c1                	mov    %al,%cl
  802dcf:	d3 e2                	shl    %cl,%edx
  802dd1:	89 d0                	mov    %edx,%eax
  802dd3:	89 c2                	mov    %eax,%edx
  802dd5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd8:	31 d0                	xor    %edx,%eax
  802dda:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ddd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802de3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802de9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dec:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802dee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802df1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802df5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802dfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dff:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e02:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e05:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802e07:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802e0b:	75 14                	jne    802e21 <alloc_block+0x2c3>
  802e0d:	83 ec 04             	sub    $0x4,%esp
  802e10:	68 94 3d 80 00       	push   $0x803d94
  802e15:	6a 69                	push   $0x69
  802e17:	68 b7 3d 80 00       	push   $0x803db7
  802e1c:	e8 7a de ff ff       	call   800c9b <_panic>
  802e21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e24:	48                   	dec    %eax
  802e25:	c1 e0 04             	shl    $0x4,%eax
  802e28:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e2d:	8b 10                	mov    (%eax),%edx
  802e2f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e32:	89 50 02             	mov    %edx,0x2(%eax)
  802e35:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e38:	8b 40 02             	mov    0x2(%eax),%eax
  802e3b:	85 c0                	test   %eax,%eax
  802e3d:	74 16                	je     802e55 <alloc_block+0x2f7>
  802e3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e42:	48                   	dec    %eax
  802e43:	c1 e0 04             	shl    $0x4,%eax
  802e46:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e4b:	8b 00                	mov    (%eax),%eax
  802e4d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e50:	89 50 06             	mov    %edx,0x6(%eax)
  802e53:	eb 12                	jmp    802e67 <alloc_block+0x309>
  802e55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e58:	48                   	dec    %eax
  802e59:	c1 e0 04             	shl    $0x4,%eax
  802e5c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802e62:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e65:	89 02                	mov    %eax,(%edx)
  802e67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6a:	48                   	dec    %eax
  802e6b:	c1 e0 04             	shl    $0x4,%eax
  802e6e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802e74:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e77:	89 02                	mov    %eax,(%edx)
  802e79:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e7c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e86:	48                   	dec    %eax
  802e87:	89 c2                	mov    %eax,%edx
  802e89:	c1 e2 04             	shl    $0x4,%edx
  802e8c:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e92:	8b 12                	mov    (%edx),%edx
  802e94:	42                   	inc    %edx
  802e95:	c1 e0 04             	shl    $0x4,%eax
  802e98:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e9d:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e9f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ea3:	75 14                	jne    802eb9 <alloc_block+0x35b>
  802ea5:	83 ec 04             	sub    $0x4,%esp
  802ea8:	68 94 3d 80 00       	push   $0x803d94
  802ead:	6a 6a                	push   $0x6a
  802eaf:	68 b7 3d 80 00       	push   $0x803db7
  802eb4:	e8 e2 dd ff ff       	call   800c9b <_panic>
  802eb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ebc:	48                   	dec    %eax
  802ebd:	c1 e0 04             	shl    $0x4,%eax
  802ec0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ec5:	8b 10                	mov    (%eax),%edx
  802ec7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eca:	89 50 02             	mov    %edx,0x2(%eax)
  802ecd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ed0:	8b 40 02             	mov    0x2(%eax),%eax
  802ed3:	85 c0                	test   %eax,%eax
  802ed5:	74 16                	je     802eed <alloc_block+0x38f>
  802ed7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eda:	48                   	dec    %eax
  802edb:	c1 e0 04             	shl    $0x4,%eax
  802ede:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ee3:	8b 00                	mov    (%eax),%eax
  802ee5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ee8:	89 50 06             	mov    %edx,0x6(%eax)
  802eeb:	eb 12                	jmp    802eff <alloc_block+0x3a1>
  802eed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef0:	48                   	dec    %eax
  802ef1:	c1 e0 04             	shl    $0x4,%eax
  802ef4:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802efa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802efd:	89 02                	mov    %eax,(%edx)
  802eff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f02:	48                   	dec    %eax
  802f03:	c1 e0 04             	shl    $0x4,%eax
  802f06:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f0c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f0f:	89 02                	mov    %eax,(%edx)
  802f11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1e:	48                   	dec    %eax
  802f1f:	89 c2                	mov    %eax,%edx
  802f21:	c1 e2 04             	shl    $0x4,%edx
  802f24:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f2a:	8b 12                	mov    (%edx),%edx
  802f2c:	42                   	inc    %edx
  802f2d:	c1 e0 04             	shl    $0x4,%eax
  802f30:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f35:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802f37:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802f3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f3d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f40:	0f 87 c5 fd ff ff    	ja     802d0b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802f46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f49:	c1 e0 04             	shl    $0x4,%eax
  802f4c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f51:	8b 00                	mov    (%eax),%eax
  802f53:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f56:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f5a:	75 14                	jne    802f70 <alloc_block+0x412>
  802f5c:	83 ec 04             	sub    $0x4,%esp
  802f5f:	68 cf 3d 80 00       	push   $0x803dcf
  802f64:	6a 6e                	push   $0x6e
  802f66:	68 b7 3d 80 00       	push   $0x803db7
  802f6b:	e8 2b dd ff ff       	call   800c9b <_panic>
  802f70:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f73:	8b 40 02             	mov    0x2(%eax),%eax
  802f76:	85 c0                	test   %eax,%eax
  802f78:	74 11                	je     802f8b <alloc_block+0x42d>
  802f7a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f7d:	8b 40 02             	mov    0x2(%eax),%eax
  802f80:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f83:	8b 52 06             	mov    0x6(%edx),%edx
  802f86:	89 50 06             	mov    %edx,0x6(%eax)
  802f89:	eb 14                	jmp    802f9f <alloc_block+0x441>
  802f8b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f8e:	8b 40 06             	mov    0x6(%eax),%eax
  802f91:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f94:	c1 e2 04             	shl    $0x4,%edx
  802f97:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f9d:	89 02                	mov    %eax,(%edx)
  802f9f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fa2:	8b 40 06             	mov    0x6(%eax),%eax
  802fa5:	85 c0                	test   %eax,%eax
  802fa7:	74 11                	je     802fba <alloc_block+0x45c>
  802fa9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fac:	8b 40 06             	mov    0x6(%eax),%eax
  802faf:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802fb2:	8b 52 02             	mov    0x2(%edx),%edx
  802fb5:	89 50 02             	mov    %edx,0x2(%eax)
  802fb8:	eb 14                	jmp    802fce <alloc_block+0x470>
  802fba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fbd:	8b 40 02             	mov    0x2(%eax),%eax
  802fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802fc3:	c1 e2 04             	shl    $0x4,%edx
  802fc6:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802fcc:	89 02                	mov    %eax,(%edx)
  802fce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fd1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fdb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe5:	c1 e0 04             	shl    $0x4,%eax
  802fe8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802fed:	8b 00                	mov    (%eax),%eax
  802fef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ff2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff5:	c1 e0 04             	shl    $0x4,%eax
  802ff8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ffd:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802fff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803002:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803006:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803009:	83 c0 0a             	add    $0xa,%eax
  80300c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80300f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803012:	c9                   	leave  
  803013:	c3                   	ret    

00803014 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803014:	55                   	push   %ebp
  803015:	89 e5                	mov    %esp,%ebp
  803017:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80301a:	8b 45 08             	mov    0x8(%ebp),%eax
  80301d:	83 e8 0a             	sub    $0xa,%eax
  803020:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803023:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803026:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803029:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803030:	e9 1a 01 00 00       	jmp    80314f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803035:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803038:	83 c0 0a             	add    $0xa,%eax
  80303b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80303e:	ff 75 ec             	pushl  -0x14(%ebp)
  803041:	e8 e8 fa ff ff       	call   802b2e <get_block_size>
  803046:	83 c4 04             	add    $0x4,%esp
  803049:	33 45 f4             	xor    -0xc(%ebp),%eax
  80304c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80304f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803052:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803055:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803058:	8a 40 01             	mov    0x1(%eax),%al
  80305b:	3c 01                	cmp    $0x1,%al
  80305d:	0f 85 f9 00 00 00    	jne    80315c <free_block+0x148>
  803063:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803066:	8a 10                	mov    (%eax),%dl
  803068:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306b:	8a 00                	mov    (%eax),%al
  80306d:	38 c2                	cmp    %al,%dl
  80306f:	0f 85 e7 00 00 00    	jne    80315c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803075:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803078:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80307b:	73 06                	jae    803083 <free_block+0x6f>
  80307d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803080:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803083:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803087:	75 17                	jne    8030a0 <free_block+0x8c>
  803089:	83 ec 04             	sub    $0x4,%esp
  80308c:	68 cf 3d 80 00       	push   $0x803dcf
  803091:	68 83 00 00 00       	push   $0x83
  803096:	68 b7 3d 80 00       	push   $0x803db7
  80309b:	e8 fb db ff ff       	call   800c9b <_panic>
  8030a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a3:	8b 40 02             	mov    0x2(%eax),%eax
  8030a6:	85 c0                	test   %eax,%eax
  8030a8:	74 11                	je     8030bb <free_block+0xa7>
  8030aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ad:	8b 40 02             	mov    0x2(%eax),%eax
  8030b0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030b3:	8b 52 06             	mov    0x6(%edx),%edx
  8030b6:	89 50 06             	mov    %edx,0x6(%eax)
  8030b9:	eb 19                	jmp    8030d4 <free_block+0xc0>
  8030bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030be:	8a 00                	mov    (%eax),%al
  8030c0:	0f b6 d0             	movzbl %al,%edx
  8030c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c6:	8b 40 06             	mov    0x6(%eax),%eax
  8030c9:	c1 e2 04             	shl    $0x4,%edx
  8030cc:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8030d2:	89 02                	mov    %eax,(%edx)
  8030d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030d7:	8b 40 06             	mov    0x6(%eax),%eax
  8030da:	85 c0                	test   %eax,%eax
  8030dc:	74 11                	je     8030ef <free_block+0xdb>
  8030de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030e1:	8b 40 06             	mov    0x6(%eax),%eax
  8030e4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030e7:	8b 52 02             	mov    0x2(%edx),%edx
  8030ea:	89 50 02             	mov    %edx,0x2(%eax)
  8030ed:	eb 19                	jmp    803108 <free_block+0xf4>
  8030ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f2:	8a 00                	mov    (%eax),%al
  8030f4:	0f b6 d0             	movzbl %al,%edx
  8030f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030fa:	8b 40 02             	mov    0x2(%eax),%eax
  8030fd:	c1 e2 04             	shl    $0x4,%edx
  803100:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  803106:	89 02                	mov    %eax,(%edx)
  803108:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80310b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803112:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803115:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80311c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80311f:	8a 00                	mov    (%eax),%al
  803121:	0f b6 c0             	movzbl %al,%eax
  803124:	89 c2                	mov    %eax,%edx
  803126:	c1 e2 04             	shl    $0x4,%edx
  803129:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80312f:	8b 12                	mov    (%edx),%edx
  803131:	4a                   	dec    %edx
  803132:	c1 e0 04             	shl    $0x4,%eax
  803135:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80313a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80313c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80313f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803142:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803145:	8a 00                	mov    (%eax),%al
  803147:	8d 50 01             	lea    0x1(%eax),%edx
  80314a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80314f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803152:	8a 00                	mov    (%eax),%al
  803154:	3c 0b                	cmp    $0xb,%al
  803156:	0f 86 d9 fe ff ff    	jbe    803035 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80315c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315f:	8a 00                	mov    (%eax),%al
  803161:	3c 0b                	cmp    $0xb,%al
  803163:	76 1c                	jbe    803181 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803165:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803168:	83 c0 0a             	add    $0xa,%eax
  80316b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80316e:	83 ec 0c             	sub    $0xc,%esp
  803171:	ff 75 e0             	pushl  -0x20(%ebp)
  803174:	e8 af ee ff ff       	call   802028 <delete_buddy_space>
  803179:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80317c:	e9 af 00 00 00       	jmp    803230 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803181:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803185:	75 17                	jne    80319e <free_block+0x18a>
  803187:	83 ec 04             	sub    $0x4,%esp
  80318a:	68 94 3d 80 00       	push   $0x803d94
  80318f:	68 8d 00 00 00       	push   $0x8d
  803194:	68 b7 3d 80 00       	push   $0x803db7
  803199:	e8 fd da ff ff       	call   800c9b <_panic>
  80319e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a1:	8a 00                	mov    (%eax),%al
  8031a3:	0f b6 c0             	movzbl %al,%eax
  8031a6:	c1 e0 04             	shl    $0x4,%eax
  8031a9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8031ae:	8b 10                	mov    (%eax),%edx
  8031b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b3:	89 50 02             	mov    %edx,0x2(%eax)
  8031b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b9:	8b 40 02             	mov    0x2(%eax),%eax
  8031bc:	85 c0                	test   %eax,%eax
  8031be:	74 1a                	je     8031da <free_block+0x1c6>
  8031c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c3:	8a 00                	mov    (%eax),%al
  8031c5:	0f b6 c0             	movzbl %al,%eax
  8031c8:	c1 e0 04             	shl    $0x4,%eax
  8031cb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8031d0:	8b 00                	mov    (%eax),%eax
  8031d2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8031d5:	89 50 06             	mov    %edx,0x6(%eax)
  8031d8:	eb 16                	jmp    8031f0 <free_block+0x1dc>
  8031da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031dd:	8a 00                	mov    (%eax),%al
  8031df:	0f b6 c0             	movzbl %al,%eax
  8031e2:	c1 e0 04             	shl    $0x4,%eax
  8031e5:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8031eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ee:	89 02                	mov    %eax,(%edx)
  8031f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f3:	8a 00                	mov    (%eax),%al
  8031f5:	0f b6 c0             	movzbl %al,%eax
  8031f8:	c1 e0 04             	shl    $0x4,%eax
  8031fb:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803201:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803204:	89 02                	mov    %eax,(%edx)
  803206:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803209:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803210:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803213:	8a 00                	mov    (%eax),%al
  803215:	0f b6 c0             	movzbl %al,%eax
  803218:	89 c2                	mov    %eax,%edx
  80321a:	c1 e2 04             	shl    $0x4,%edx
  80321d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803223:	8b 12                	mov    (%edx),%edx
  803225:	42                   	inc    %edx
  803226:	c1 e0 04             	shl    $0x4,%eax
  803229:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80322e:	89 10                	mov    %edx,(%eax)
}
  803230:	90                   	nop
  803231:	c9                   	leave  
  803232:	c3                   	ret    

00803233 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803233:	55                   	push   %ebp
  803234:	89 e5                	mov    %esp,%ebp
  803236:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803239:	83 ec 04             	sub    $0x4,%esp
  80323c:	68 f0 3d 80 00       	push   $0x803df0
  803241:	68 9c 00 00 00       	push   $0x9c
  803246:	68 b7 3d 80 00       	push   $0x803db7
  80324b:	e8 4b da ff ff       	call   800c9b <_panic>

00803250 <__udivdi3>:
  803250:	55                   	push   %ebp
  803251:	57                   	push   %edi
  803252:	56                   	push   %esi
  803253:	53                   	push   %ebx
  803254:	83 ec 1c             	sub    $0x1c,%esp
  803257:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80325b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80325f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803263:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803267:	89 ca                	mov    %ecx,%edx
  803269:	89 f8                	mov    %edi,%eax
  80326b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80326f:	85 f6                	test   %esi,%esi
  803271:	75 2d                	jne    8032a0 <__udivdi3+0x50>
  803273:	39 cf                	cmp    %ecx,%edi
  803275:	77 65                	ja     8032dc <__udivdi3+0x8c>
  803277:	89 fd                	mov    %edi,%ebp
  803279:	85 ff                	test   %edi,%edi
  80327b:	75 0b                	jne    803288 <__udivdi3+0x38>
  80327d:	b8 01 00 00 00       	mov    $0x1,%eax
  803282:	31 d2                	xor    %edx,%edx
  803284:	f7 f7                	div    %edi
  803286:	89 c5                	mov    %eax,%ebp
  803288:	31 d2                	xor    %edx,%edx
  80328a:	89 c8                	mov    %ecx,%eax
  80328c:	f7 f5                	div    %ebp
  80328e:	89 c1                	mov    %eax,%ecx
  803290:	89 d8                	mov    %ebx,%eax
  803292:	f7 f5                	div    %ebp
  803294:	89 cf                	mov    %ecx,%edi
  803296:	89 fa                	mov    %edi,%edx
  803298:	83 c4 1c             	add    $0x1c,%esp
  80329b:	5b                   	pop    %ebx
  80329c:	5e                   	pop    %esi
  80329d:	5f                   	pop    %edi
  80329e:	5d                   	pop    %ebp
  80329f:	c3                   	ret    
  8032a0:	39 ce                	cmp    %ecx,%esi
  8032a2:	77 28                	ja     8032cc <__udivdi3+0x7c>
  8032a4:	0f bd fe             	bsr    %esi,%edi
  8032a7:	83 f7 1f             	xor    $0x1f,%edi
  8032aa:	75 40                	jne    8032ec <__udivdi3+0x9c>
  8032ac:	39 ce                	cmp    %ecx,%esi
  8032ae:	72 0a                	jb     8032ba <__udivdi3+0x6a>
  8032b0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032b4:	0f 87 9e 00 00 00    	ja     803358 <__udivdi3+0x108>
  8032ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8032bf:	89 fa                	mov    %edi,%edx
  8032c1:	83 c4 1c             	add    $0x1c,%esp
  8032c4:	5b                   	pop    %ebx
  8032c5:	5e                   	pop    %esi
  8032c6:	5f                   	pop    %edi
  8032c7:	5d                   	pop    %ebp
  8032c8:	c3                   	ret    
  8032c9:	8d 76 00             	lea    0x0(%esi),%esi
  8032cc:	31 ff                	xor    %edi,%edi
  8032ce:	31 c0                	xor    %eax,%eax
  8032d0:	89 fa                	mov    %edi,%edx
  8032d2:	83 c4 1c             	add    $0x1c,%esp
  8032d5:	5b                   	pop    %ebx
  8032d6:	5e                   	pop    %esi
  8032d7:	5f                   	pop    %edi
  8032d8:	5d                   	pop    %ebp
  8032d9:	c3                   	ret    
  8032da:	66 90                	xchg   %ax,%ax
  8032dc:	89 d8                	mov    %ebx,%eax
  8032de:	f7 f7                	div    %edi
  8032e0:	31 ff                	xor    %edi,%edi
  8032e2:	89 fa                	mov    %edi,%edx
  8032e4:	83 c4 1c             	add    $0x1c,%esp
  8032e7:	5b                   	pop    %ebx
  8032e8:	5e                   	pop    %esi
  8032e9:	5f                   	pop    %edi
  8032ea:	5d                   	pop    %ebp
  8032eb:	c3                   	ret    
  8032ec:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032f1:	89 eb                	mov    %ebp,%ebx
  8032f3:	29 fb                	sub    %edi,%ebx
  8032f5:	89 f9                	mov    %edi,%ecx
  8032f7:	d3 e6                	shl    %cl,%esi
  8032f9:	89 c5                	mov    %eax,%ebp
  8032fb:	88 d9                	mov    %bl,%cl
  8032fd:	d3 ed                	shr    %cl,%ebp
  8032ff:	89 e9                	mov    %ebp,%ecx
  803301:	09 f1                	or     %esi,%ecx
  803303:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803307:	89 f9                	mov    %edi,%ecx
  803309:	d3 e0                	shl    %cl,%eax
  80330b:	89 c5                	mov    %eax,%ebp
  80330d:	89 d6                	mov    %edx,%esi
  80330f:	88 d9                	mov    %bl,%cl
  803311:	d3 ee                	shr    %cl,%esi
  803313:	89 f9                	mov    %edi,%ecx
  803315:	d3 e2                	shl    %cl,%edx
  803317:	8b 44 24 08          	mov    0x8(%esp),%eax
  80331b:	88 d9                	mov    %bl,%cl
  80331d:	d3 e8                	shr    %cl,%eax
  80331f:	09 c2                	or     %eax,%edx
  803321:	89 d0                	mov    %edx,%eax
  803323:	89 f2                	mov    %esi,%edx
  803325:	f7 74 24 0c          	divl   0xc(%esp)
  803329:	89 d6                	mov    %edx,%esi
  80332b:	89 c3                	mov    %eax,%ebx
  80332d:	f7 e5                	mul    %ebp
  80332f:	39 d6                	cmp    %edx,%esi
  803331:	72 19                	jb     80334c <__udivdi3+0xfc>
  803333:	74 0b                	je     803340 <__udivdi3+0xf0>
  803335:	89 d8                	mov    %ebx,%eax
  803337:	31 ff                	xor    %edi,%edi
  803339:	e9 58 ff ff ff       	jmp    803296 <__udivdi3+0x46>
  80333e:	66 90                	xchg   %ax,%ax
  803340:	8b 54 24 08          	mov    0x8(%esp),%edx
  803344:	89 f9                	mov    %edi,%ecx
  803346:	d3 e2                	shl    %cl,%edx
  803348:	39 c2                	cmp    %eax,%edx
  80334a:	73 e9                	jae    803335 <__udivdi3+0xe5>
  80334c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80334f:	31 ff                	xor    %edi,%edi
  803351:	e9 40 ff ff ff       	jmp    803296 <__udivdi3+0x46>
  803356:	66 90                	xchg   %ax,%ax
  803358:	31 c0                	xor    %eax,%eax
  80335a:	e9 37 ff ff ff       	jmp    803296 <__udivdi3+0x46>
  80335f:	90                   	nop

00803360 <__umoddi3>:
  803360:	55                   	push   %ebp
  803361:	57                   	push   %edi
  803362:	56                   	push   %esi
  803363:	53                   	push   %ebx
  803364:	83 ec 1c             	sub    $0x1c,%esp
  803367:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80336b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80336f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803373:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803377:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80337b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80337f:	89 f3                	mov    %esi,%ebx
  803381:	89 fa                	mov    %edi,%edx
  803383:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803387:	89 34 24             	mov    %esi,(%esp)
  80338a:	85 c0                	test   %eax,%eax
  80338c:	75 1a                	jne    8033a8 <__umoddi3+0x48>
  80338e:	39 f7                	cmp    %esi,%edi
  803390:	0f 86 a2 00 00 00    	jbe    803438 <__umoddi3+0xd8>
  803396:	89 c8                	mov    %ecx,%eax
  803398:	89 f2                	mov    %esi,%edx
  80339a:	f7 f7                	div    %edi
  80339c:	89 d0                	mov    %edx,%eax
  80339e:	31 d2                	xor    %edx,%edx
  8033a0:	83 c4 1c             	add    $0x1c,%esp
  8033a3:	5b                   	pop    %ebx
  8033a4:	5e                   	pop    %esi
  8033a5:	5f                   	pop    %edi
  8033a6:	5d                   	pop    %ebp
  8033a7:	c3                   	ret    
  8033a8:	39 f0                	cmp    %esi,%eax
  8033aa:	0f 87 ac 00 00 00    	ja     80345c <__umoddi3+0xfc>
  8033b0:	0f bd e8             	bsr    %eax,%ebp
  8033b3:	83 f5 1f             	xor    $0x1f,%ebp
  8033b6:	0f 84 ac 00 00 00    	je     803468 <__umoddi3+0x108>
  8033bc:	bf 20 00 00 00       	mov    $0x20,%edi
  8033c1:	29 ef                	sub    %ebp,%edi
  8033c3:	89 fe                	mov    %edi,%esi
  8033c5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033c9:	89 e9                	mov    %ebp,%ecx
  8033cb:	d3 e0                	shl    %cl,%eax
  8033cd:	89 d7                	mov    %edx,%edi
  8033cf:	89 f1                	mov    %esi,%ecx
  8033d1:	d3 ef                	shr    %cl,%edi
  8033d3:	09 c7                	or     %eax,%edi
  8033d5:	89 e9                	mov    %ebp,%ecx
  8033d7:	d3 e2                	shl    %cl,%edx
  8033d9:	89 14 24             	mov    %edx,(%esp)
  8033dc:	89 d8                	mov    %ebx,%eax
  8033de:	d3 e0                	shl    %cl,%eax
  8033e0:	89 c2                	mov    %eax,%edx
  8033e2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033e6:	d3 e0                	shl    %cl,%eax
  8033e8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033ec:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033f0:	89 f1                	mov    %esi,%ecx
  8033f2:	d3 e8                	shr    %cl,%eax
  8033f4:	09 d0                	or     %edx,%eax
  8033f6:	d3 eb                	shr    %cl,%ebx
  8033f8:	89 da                	mov    %ebx,%edx
  8033fa:	f7 f7                	div    %edi
  8033fc:	89 d3                	mov    %edx,%ebx
  8033fe:	f7 24 24             	mull   (%esp)
  803401:	89 c6                	mov    %eax,%esi
  803403:	89 d1                	mov    %edx,%ecx
  803405:	39 d3                	cmp    %edx,%ebx
  803407:	0f 82 87 00 00 00    	jb     803494 <__umoddi3+0x134>
  80340d:	0f 84 91 00 00 00    	je     8034a4 <__umoddi3+0x144>
  803413:	8b 54 24 04          	mov    0x4(%esp),%edx
  803417:	29 f2                	sub    %esi,%edx
  803419:	19 cb                	sbb    %ecx,%ebx
  80341b:	89 d8                	mov    %ebx,%eax
  80341d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803421:	d3 e0                	shl    %cl,%eax
  803423:	89 e9                	mov    %ebp,%ecx
  803425:	d3 ea                	shr    %cl,%edx
  803427:	09 d0                	or     %edx,%eax
  803429:	89 e9                	mov    %ebp,%ecx
  80342b:	d3 eb                	shr    %cl,%ebx
  80342d:	89 da                	mov    %ebx,%edx
  80342f:	83 c4 1c             	add    $0x1c,%esp
  803432:	5b                   	pop    %ebx
  803433:	5e                   	pop    %esi
  803434:	5f                   	pop    %edi
  803435:	5d                   	pop    %ebp
  803436:	c3                   	ret    
  803437:	90                   	nop
  803438:	89 fd                	mov    %edi,%ebp
  80343a:	85 ff                	test   %edi,%edi
  80343c:	75 0b                	jne    803449 <__umoddi3+0xe9>
  80343e:	b8 01 00 00 00       	mov    $0x1,%eax
  803443:	31 d2                	xor    %edx,%edx
  803445:	f7 f7                	div    %edi
  803447:	89 c5                	mov    %eax,%ebp
  803449:	89 f0                	mov    %esi,%eax
  80344b:	31 d2                	xor    %edx,%edx
  80344d:	f7 f5                	div    %ebp
  80344f:	89 c8                	mov    %ecx,%eax
  803451:	f7 f5                	div    %ebp
  803453:	89 d0                	mov    %edx,%eax
  803455:	e9 44 ff ff ff       	jmp    80339e <__umoddi3+0x3e>
  80345a:	66 90                	xchg   %ax,%ax
  80345c:	89 c8                	mov    %ecx,%eax
  80345e:	89 f2                	mov    %esi,%edx
  803460:	83 c4 1c             	add    $0x1c,%esp
  803463:	5b                   	pop    %ebx
  803464:	5e                   	pop    %esi
  803465:	5f                   	pop    %edi
  803466:	5d                   	pop    %ebp
  803467:	c3                   	ret    
  803468:	3b 04 24             	cmp    (%esp),%eax
  80346b:	72 06                	jb     803473 <__umoddi3+0x113>
  80346d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803471:	77 0f                	ja     803482 <__umoddi3+0x122>
  803473:	89 f2                	mov    %esi,%edx
  803475:	29 f9                	sub    %edi,%ecx
  803477:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80347b:	89 14 24             	mov    %edx,(%esp)
  80347e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803482:	8b 44 24 04          	mov    0x4(%esp),%eax
  803486:	8b 14 24             	mov    (%esp),%edx
  803489:	83 c4 1c             	add    $0x1c,%esp
  80348c:	5b                   	pop    %ebx
  80348d:	5e                   	pop    %esi
  80348e:	5f                   	pop    %edi
  80348f:	5d                   	pop    %ebp
  803490:	c3                   	ret    
  803491:	8d 76 00             	lea    0x0(%esi),%esi
  803494:	2b 04 24             	sub    (%esp),%eax
  803497:	19 fa                	sbb    %edi,%edx
  803499:	89 d1                	mov    %edx,%ecx
  80349b:	89 c6                	mov    %eax,%esi
  80349d:	e9 71 ff ff ff       	jmp    803413 <__umoddi3+0xb3>
  8034a2:	66 90                	xchg   %ax,%ax
  8034a4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034a8:	72 ea                	jb     803494 <__umoddi3+0x134>
  8034aa:	89 d9                	mov    %ebx,%ecx
  8034ac:	e9 62 ff ff ff       	jmp    803413 <__umoddi3+0xb3>
