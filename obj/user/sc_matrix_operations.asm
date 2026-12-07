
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
  80005e:	e8 01 27 00 00       	call   802764 <sys_lock_cons>
		{
			cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 40 3a 80 00       	push   $0x803a40
  80006b:	e8 16 0f 00 00       	call   800f86 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 44 3a 80 00       	push   $0x803a44
  80007b:	e8 06 0f 00 00       	call   800f86 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 68 3a 80 00       	push   $0x803a68
  80008b:	e8 f6 0e 00 00       	call   800f86 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 44 3a 80 00       	push   $0x803a44
  80009b:	e8 e6 0e 00 00       	call   800f86 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 40 3a 80 00       	push   $0x803a40
  8000ab:	e8 d6 0e 00 00       	call   800f86 <cprintf>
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
  8000d9:	68 8c 3a 80 00       	push   $0x803a8c
  8000de:	e8 a3 0e 00 00       	call   800f86 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 ae 3a 80 00       	push   $0x803aae
  8000ee:	e8 93 0e 00 00       	call   800f86 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000f9:	83 c0 02             	add    $0x2,%eax
  8000fc:	83 f8 04             	cmp    $0x4,%eax
  8000ff:	77 16                	ja     800117 <_main+0xdf>
  800101:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 b7 3a 80 00       	push   $0x803ab7
  80010d:	e8 74 0e 00 00       	call   800f86 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
  800115:	eb 40                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  800117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80011a:	83 e8 03             	sub    $0x3,%eax
  80011d:	83 f8 02             	cmp    $0x2,%eax
  800120:	77 16                	ja     800138 <_main+0x100>
  800122:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800126:	83 ec 0c             	sub    $0xc,%esp
  800129:	68 c5 3a 80 00       	push   $0x803ac5
  80012e:	e8 53 0e 00 00       	call   800f86 <cprintf>
  800133:	83 c4 10             	add    $0x10,%esp
  800136:	eb 1f                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  800138:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80013b:	83 e8 06             	sub    $0x6,%eax
  80013e:	83 f8 02             	cmp    $0x2,%eax
  800141:	77 14                	ja     800157 <_main+0x11f>
  800143:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800147:	83 ec 0c             	sub    $0xc,%esp
  80014a:	68 d3 3a 80 00       	push   $0x803ad3
  80014f:	e8 32 0e 00 00       	call   800f86 <cprintf>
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
  80017a:	e8 ff 25 00 00       	call   80277e <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  80017f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800182:	c1 e0 02             	shl    $0x2,%eax
  800185:	83 ec 0c             	sub    $0xc,%esp
  800188:	50                   	push   %eax
  800189:	e8 fb 1e 00 00       	call   802089 <malloc>
  80018e:	83 c4 10             	add    $0x10,%esp
  800191:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  800194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800197:	c1 e0 02             	shl    $0x2,%eax
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	50                   	push   %eax
  80019e:	e8 e6 1e 00 00       	call   802089 <malloc>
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
  8001cc:	e8 b8 1e 00 00       	call   802089 <malloc>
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
  8001f0:	e8 94 1e 00 00       	call   802089 <malloc>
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
  8002ac:	e8 b3 24 00 00       	call   802764 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	68 ae 3a 80 00       	push   $0x803aae
  8002b9:	e8 c8 0c 00 00       	call   800f86 <cprintf>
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
  8002d9:	68 e3 3a 80 00       	push   $0x803ae3
  8002de:	e8 a3 0c 00 00       	call   800f86 <cprintf>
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
  800301:	68 f0 3a 80 00       	push   $0x803af0
  800306:	e8 7b 0c 00 00       	call   800f86 <cprintf>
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
  800329:	68 fd 3a 80 00       	push   $0x803afd
  80032e:	e8 53 0c 00 00       	call   800f86 <cprintf>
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
  80034c:	e8 2d 24 00 00       	call   80277e <sys_unlock_cons>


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
  8003cd:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8003d2:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8003d7:	76 17                	jbe    8003f0 <_main+0x3b8>
			panic("page alloc is invoked!!");
  8003d9:	83 ec 04             	sub    $0x4,%esp
  8003dc:	68 0a 3b 80 00       	push   $0x803b0a
  8003e1:	68 87 00 00 00       	push   $0x87
  8003e6:	68 22 3b 80 00       	push   $0x803b22
  8003eb:	e8 c8 08 00 00       	call   800cb8 <_panic>

		sys_lock_cons();
  8003f0:	e8 6f 23 00 00       	call   802764 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 3e 3b 80 00       	push   $0x803b3e
  8003fd:	e8 84 0b 00 00       	call   800f86 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800405:	e8 74 23 00 00       	call   80277e <sys_unlock_cons>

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
  800428:	e8 a6 1e 00 00       	call   8022d3 <free>
  80042d:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	50                   	push   %eax
  800445:	e8 89 1e 00 00       	call   8022d3 <free>
  80044a:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80044d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800450:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80045a:	01 d0                	add    %edx,%eax
  80045c:	8b 00                	mov    (%eax),%eax
  80045e:	83 ec 0c             	sub    $0xc,%esp
  800461:	50                   	push   %eax
  800462:	e8 6c 1e 00 00       	call   8022d3 <free>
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
  80047b:	e8 53 1e 00 00       	call   8022d3 <free>
  800480:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800483:	83 ec 0c             	sub    $0xc,%esp
  800486:	ff 75 d4             	pushl  -0x2c(%ebp)
  800489:	e8 45 1e 00 00       	call   8022d3 <free>
  80048e:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	ff 75 e0             	pushl  -0x20(%ebp)
  800497:	e8 37 1e 00 00       	call   8022d3 <free>
  80049c:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  80049f:	ff 45 e8             	incl   -0x18(%ebp)

		sys_lock_cons();
  8004a2:	e8 bd 22 00 00       	call   802764 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 57 3b 80 00       	push   $0x803b57
  8004af:	e8 d2 0a 00 00       	call   800f86 <cprintf>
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
  8004e4:	e8 95 22 00 00       	call   80277e <sys_unlock_cons>

	} while (Chose == 'y');
  8004e9:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004ed:	0f 84 64 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004f3:	e8 ec 25 00 00       	call   802ae4 <inctst>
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
  800511:	e8 73 1b 00 00       	call   802089 <malloc>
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
  80053f:	e8 45 1b 00 00       	call   802089 <malloc>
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
  80065f:	e8 25 1a 00 00       	call   802089 <malloc>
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
  80068d:	e8 f7 19 00 00       	call   802089 <malloc>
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
  80073b:	e8 49 19 00 00       	call   802089 <malloc>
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
  800769:	e8 1b 19 00 00       	call   802089 <malloc>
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
  800952:	68 75 3b 80 00       	push   $0x803b75
  800957:	e8 2a 06 00 00       	call   800f86 <cprintf>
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
  80096d:	68 7c 3b 80 00       	push   $0x803b7c
  800972:	e8 0f 06 00 00       	call   800f86 <cprintf>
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
  8009c3:	68 80 3b 80 00       	push   $0x803b80
  8009c8:	e8 b9 05 00 00       	call   800f86 <cprintf>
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
  8009de:	68 7c 3b 80 00       	push   $0x803b7c
  8009e3:	e8 9e 05 00 00       	call   800f86 <cprintf>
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
  800a0d:	e8 9a 1e 00 00       	call   8028ac <sys_cputc>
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
  800a1e:	e8 28 1d 00 00       	call   80274b <sys_cgetc>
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
  800a47:	e8 90 1f 00 00       	call   8029dc <sys_getenvindex>
  800a4c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a52:	89 d0                	mov    %edx,%eax
  800a54:	c1 e0 03             	shl    $0x3,%eax
  800a57:	01 d0                	add    %edx,%eax
  800a59:	c1 e0 07             	shl    $0x7,%eax
  800a5c:	01 d0                	add    %edx,%eax
  800a5e:	c1 e0 02             	shl    $0x2,%eax
  800a61:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a66:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a6b:	a1 20 50 80 00       	mov    0x805020,%eax
  800a70:	8a 40 18             	mov    0x18(%eax),%al
  800a73:	84 c0                	test   %al,%al
  800a75:	74 0d                	je     800a84 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a77:	a1 20 50 80 00       	mov    0x805020,%eax
  800a7c:	83 c0 18             	add    $0x18,%eax
  800a7f:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a84:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a88:	7e 0a                	jle    800a94 <libmain+0x59>
		binaryname = argv[0];
  800a8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8d:	8b 00                	mov    (%eax),%eax
  800a8f:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a94:	83 ec 08             	sub    $0x8,%esp
  800a97:	ff 75 0c             	pushl  0xc(%ebp)
  800a9a:	ff 75 08             	pushl  0x8(%ebp)
  800a9d:	e8 96 f5 ff ff       	call   800038 <_main>
  800aa2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800aa5:	a1 00 50 80 00       	mov    0x805000,%eax
  800aaa:	85 c0                	test   %eax,%eax
  800aac:	0f 84 d4 01 00 00    	je     800c86 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800ab2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ab8:	bb 07 3d 80 00       	mov    $0x803d07,%ebx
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
  800af0:	e8 e7 20 00 00       	call   802bdc <sys_utilities>
  800af5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800af8:	e8 67 1c 00 00       	call   802764 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800afd:	83 ec 0c             	sub    $0xc,%esp
  800b00:	68 a4 3b 80 00       	push   $0x803ba4
  800b05:	e8 7c 04 00 00       	call   800f86 <cprintf>
  800b0a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b10:	85 c0                	test   %eax,%eax
  800b12:	74 58                	je     800b6c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b14:	e8 e1 20 00 00       	call   802bfa <sys_get_optimal_num_faults>
  800b19:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b1c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b22:	bb 6b 3d 80 00       	mov    $0x803d6b,%ebx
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
  800b4f:	e8 88 20 00 00       	call   802bdc <sys_utilities>
  800b54:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800b5d:	68 cc 3b 80 00       	push   $0x803bcc
  800b62:	e8 1f 04 00 00       	call   800f86 <cprintf>
  800b67:	83 c4 10             	add    $0x10,%esp
  800b6a:	eb 59                	jmp    800bc5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b6c:	a1 20 50 80 00       	mov    0x805020,%eax
  800b71:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b77:	a1 20 50 80 00       	mov    0x805020,%eax
  800b7c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b82:	83 ec 04             	sub    $0x4,%esp
  800b85:	52                   	push   %edx
  800b86:	50                   	push   %eax
  800b87:	68 f0 3b 80 00       	push   $0x803bf0
  800b8c:	e8 f5 03 00 00       	call   800f86 <cprintf>
  800b91:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b94:	a1 20 50 80 00       	mov    0x805020,%eax
  800b99:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b9f:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800baa:	a1 20 50 80 00       	mov    0x805020,%eax
  800baf:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800bb5:	51                   	push   %ecx
  800bb6:	52                   	push   %edx
  800bb7:	50                   	push   %eax
  800bb8:	68 1c 3c 80 00       	push   $0x803c1c
  800bbd:	e8 c4 03 00 00       	call   800f86 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800bc5:	a1 20 50 80 00       	mov    0x805020,%eax
  800bca:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 79 3c 80 00       	push   $0x803c79
  800bd9:	e8 a8 03 00 00       	call   800f86 <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800be1:	83 ec 0c             	sub    $0xc,%esp
  800be4:	68 92 3c 80 00       	push   $0x803c92
  800be9:	e8 98 03 00 00       	call   800f86 <cprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bf1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bf8:	eb 29                	jmp    800c23 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bfa:	a1 20 50 80 00       	mov    0x805020,%eax
  800bff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800c02:	81 c2 74 04 00 00    	add    $0x474,%edx
  800c08:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800c0c:	83 ec 04             	sub    $0x4,%esp
  800c0f:	50                   	push   %eax
  800c10:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c13:	68 ae 3c 80 00       	push   $0x803cae
  800c18:	e8 69 03 00 00       	call   800f86 <cprintf>
  800c1d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c20:	ff 45 e4             	incl   -0x1c(%ebp)
  800c23:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c27:	7e d1                	jle    800bfa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c29:	83 ec 0c             	sub    $0xc,%esp
  800c2c:	68 bd 3c 80 00       	push   $0x803cbd
  800c31:	e8 50 03 00 00       	call   800f86 <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c39:	a1 20 50 80 00       	mov    0x805020,%eax
  800c3e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	50                   	push   %eax
  800c48:	68 c4 3c 80 00       	push   $0x803cc4
  800c4d:	e8 34 03 00 00       	call   800f86 <cprintf>
  800c52:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c55:	a1 20 50 80 00       	mov    0x805020,%eax
  800c5a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c60:	83 ec 08             	sub    $0x8,%esp
  800c63:	50                   	push   %eax
  800c64:	68 e4 3c 80 00       	push   $0x803ce4
  800c69:	e8 18 03 00 00       	call   800f86 <cprintf>
  800c6e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c71:	83 ec 0c             	sub    $0xc,%esp
  800c74:	68 a4 3b 80 00       	push   $0x803ba4
  800c79:	e8 08 03 00 00       	call   800f86 <cprintf>
  800c7e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c81:	e8 f8 1a 00 00       	call   80277e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c86:	e8 1f 00 00 00       	call   800caa <exit>
}
  800c8b:	90                   	nop
  800c8c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c8f:	5b                   	pop    %ebx
  800c90:	5e                   	pop    %esi
  800c91:	5f                   	pop    %edi
  800c92:	5d                   	pop    %ebp
  800c93:	c3                   	ret    

00800c94 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c94:	55                   	push   %ebp
  800c95:	89 e5                	mov    %esp,%ebp
  800c97:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c9a:	83 ec 0c             	sub    $0xc,%esp
  800c9d:	6a 00                	push   $0x0
  800c9f:	e8 04 1d 00 00       	call   8029a8 <sys_destroy_env>
  800ca4:	83 c4 10             	add    $0x10,%esp
}
  800ca7:	90                   	nop
  800ca8:	c9                   	leave  
  800ca9:	c3                   	ret    

00800caa <exit>:

void
exit(void)
{
  800caa:	55                   	push   %ebp
  800cab:	89 e5                	mov    %esp,%ebp
  800cad:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800cb0:	e8 59 1d 00 00       	call   802a0e <sys_exit_env>
}
  800cb5:	90                   	nop
  800cb6:	c9                   	leave  
  800cb7:	c3                   	ret    

00800cb8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800cb8:	55                   	push   %ebp
  800cb9:	89 e5                	mov    %esp,%ebp
  800cbb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800cbe:	8d 45 10             	lea    0x10(%ebp),%eax
  800cc1:	83 c0 04             	add    $0x4,%eax
  800cc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800cc7:	a1 28 51 80 00       	mov    0x805128,%eax
  800ccc:	85 c0                	test   %eax,%eax
  800cce:	74 16                	je     800ce6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800cd0:	a1 28 51 80 00       	mov    0x805128,%eax
  800cd5:	83 ec 08             	sub    $0x8,%esp
  800cd8:	50                   	push   %eax
  800cd9:	68 d0 3d 80 00       	push   $0x803dd0
  800cde:	e8 a3 02 00 00       	call   800f86 <cprintf>
  800ce3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800ce6:	a1 04 50 80 00       	mov    0x805004,%eax
  800ceb:	83 ec 0c             	sub    $0xc,%esp
  800cee:	ff 75 0c             	pushl  0xc(%ebp)
  800cf1:	ff 75 08             	pushl  0x8(%ebp)
  800cf4:	50                   	push   %eax
  800cf5:	68 d8 3d 80 00       	push   $0x803dd8
  800cfa:	6a 74                	push   $0x74
  800cfc:	e8 b2 02 00 00       	call   800fb3 <cprintf_colored>
  800d01:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800d04:	8b 45 10             	mov    0x10(%ebp),%eax
  800d07:	83 ec 08             	sub    $0x8,%esp
  800d0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0d:	50                   	push   %eax
  800d0e:	e8 04 02 00 00       	call   800f17 <vcprintf>
  800d13:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800d16:	83 ec 08             	sub    $0x8,%esp
  800d19:	6a 00                	push   $0x0
  800d1b:	68 00 3e 80 00       	push   $0x803e00
  800d20:	e8 f2 01 00 00       	call   800f17 <vcprintf>
  800d25:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800d28:	e8 7d ff ff ff       	call   800caa <exit>

	// should not return here
	while (1) ;
  800d2d:	eb fe                	jmp    800d2d <_panic+0x75>

00800d2f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800d2f:	55                   	push   %ebp
  800d30:	89 e5                	mov    %esp,%ebp
  800d32:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800d35:	a1 20 50 80 00       	mov    0x805020,%eax
  800d3a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800d40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d43:	39 c2                	cmp    %eax,%edx
  800d45:	74 14                	je     800d5b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800d47:	83 ec 04             	sub    $0x4,%esp
  800d4a:	68 04 3e 80 00       	push   $0x803e04
  800d4f:	6a 26                	push   $0x26
  800d51:	68 50 3e 80 00       	push   $0x803e50
  800d56:	e8 5d ff ff ff       	call   800cb8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800d5b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800d62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d69:	e9 c5 00 00 00       	jmp    800e33 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800d6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d71:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d78:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7b:	01 d0                	add    %edx,%eax
  800d7d:	8b 00                	mov    (%eax),%eax
  800d7f:	85 c0                	test   %eax,%eax
  800d81:	75 08                	jne    800d8b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d83:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d86:	e9 a5 00 00 00       	jmp    800e30 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d8b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d92:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d99:	eb 69                	jmp    800e04 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d9b:	a1 20 50 80 00       	mov    0x805020,%eax
  800da0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800da6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800da9:	89 d0                	mov    %edx,%eax
  800dab:	01 c0                	add    %eax,%eax
  800dad:	01 d0                	add    %edx,%eax
  800daf:	c1 e0 03             	shl    $0x3,%eax
  800db2:	01 c8                	add    %ecx,%eax
  800db4:	8a 40 04             	mov    0x4(%eax),%al
  800db7:	84 c0                	test   %al,%al
  800db9:	75 46                	jne    800e01 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800dbb:	a1 20 50 80 00       	mov    0x805020,%eax
  800dc0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800dc6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800dc9:	89 d0                	mov    %edx,%eax
  800dcb:	01 c0                	add    %eax,%eax
  800dcd:	01 d0                	add    %edx,%eax
  800dcf:	c1 e0 03             	shl    $0x3,%eax
  800dd2:	01 c8                	add    %ecx,%eax
  800dd4:	8b 00                	mov    (%eax),%eax
  800dd6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800dd9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ddc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800de1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	01 c8                	add    %ecx,%eax
  800df2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800df4:	39 c2                	cmp    %eax,%edx
  800df6:	75 09                	jne    800e01 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800df8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800dff:	eb 15                	jmp    800e16 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e01:	ff 45 e8             	incl   -0x18(%ebp)
  800e04:	a1 20 50 80 00       	mov    0x805020,%eax
  800e09:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800e0f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800e12:	39 c2                	cmp    %eax,%edx
  800e14:	77 85                	ja     800d9b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800e16:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800e1a:	75 14                	jne    800e30 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800e1c:	83 ec 04             	sub    $0x4,%esp
  800e1f:	68 5c 3e 80 00       	push   $0x803e5c
  800e24:	6a 3a                	push   $0x3a
  800e26:	68 50 3e 80 00       	push   $0x803e50
  800e2b:	e8 88 fe ff ff       	call   800cb8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800e30:	ff 45 f0             	incl   -0x10(%ebp)
  800e33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e36:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800e39:	0f 8c 2f ff ff ff    	jl     800d6e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800e3f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e46:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800e4d:	eb 26                	jmp    800e75 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800e4f:	a1 20 50 80 00       	mov    0x805020,%eax
  800e54:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800e5a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e5d:	89 d0                	mov    %edx,%eax
  800e5f:	01 c0                	add    %eax,%eax
  800e61:	01 d0                	add    %edx,%eax
  800e63:	c1 e0 03             	shl    $0x3,%eax
  800e66:	01 c8                	add    %ecx,%eax
  800e68:	8a 40 04             	mov    0x4(%eax),%al
  800e6b:	3c 01                	cmp    $0x1,%al
  800e6d:	75 03                	jne    800e72 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800e6f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e72:	ff 45 e0             	incl   -0x20(%ebp)
  800e75:	a1 20 50 80 00       	mov    0x805020,%eax
  800e7a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800e80:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e83:	39 c2                	cmp    %eax,%edx
  800e85:	77 c8                	ja     800e4f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e8a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e8d:	74 14                	je     800ea3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e8f:	83 ec 04             	sub    $0x4,%esp
  800e92:	68 b0 3e 80 00       	push   $0x803eb0
  800e97:	6a 44                	push   $0x44
  800e99:	68 50 3e 80 00       	push   $0x803e50
  800e9e:	e8 15 fe ff ff       	call   800cb8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ea3:	90                   	nop
  800ea4:	c9                   	leave  
  800ea5:	c3                   	ret    

00800ea6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
  800ea9:	53                   	push   %ebx
  800eaa:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ead:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb0:	8b 00                	mov    (%eax),%eax
  800eb2:	8d 48 01             	lea    0x1(%eax),%ecx
  800eb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb8:	89 0a                	mov    %ecx,(%edx)
  800eba:	8b 55 08             	mov    0x8(%ebp),%edx
  800ebd:	88 d1                	mov    %dl,%cl
  800ebf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ec2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ec6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec9:	8b 00                	mov    (%eax),%eax
  800ecb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ed0:	75 30                	jne    800f02 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ed2:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800ed8:	a0 40 50 80 00       	mov    0x805040,%al
  800edd:	0f b6 c0             	movzbl %al,%eax
  800ee0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ee3:	8b 09                	mov    (%ecx),%ecx
  800ee5:	89 cb                	mov    %ecx,%ebx
  800ee7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800eea:	83 c1 08             	add    $0x8,%ecx
  800eed:	52                   	push   %edx
  800eee:	50                   	push   %eax
  800eef:	53                   	push   %ebx
  800ef0:	51                   	push   %ecx
  800ef1:	e8 2a 18 00 00       	call   802720 <sys_cputs>
  800ef6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ef9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f05:	8b 40 04             	mov    0x4(%eax),%eax
  800f08:	8d 50 01             	lea    0x1(%eax),%edx
  800f0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800f11:	90                   	nop
  800f12:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f15:	c9                   	leave  
  800f16:	c3                   	ret    

00800f17 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800f17:	55                   	push   %ebp
  800f18:	89 e5                	mov    %esp,%ebp
  800f1a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800f20:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800f27:	00 00 00 
	b.cnt = 0;
  800f2a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800f31:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800f34:	ff 75 0c             	pushl  0xc(%ebp)
  800f37:	ff 75 08             	pushl  0x8(%ebp)
  800f3a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f40:	50                   	push   %eax
  800f41:	68 a6 0e 80 00       	push   $0x800ea6
  800f46:	e8 5a 02 00 00       	call   8011a5 <vprintfmt>
  800f4b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800f4e:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800f54:	a0 40 50 80 00       	mov    0x805040,%al
  800f59:	0f b6 c0             	movzbl %al,%eax
  800f5c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800f62:	52                   	push   %edx
  800f63:	50                   	push   %eax
  800f64:	51                   	push   %ecx
  800f65:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f6b:	83 c0 08             	add    $0x8,%eax
  800f6e:	50                   	push   %eax
  800f6f:	e8 ac 17 00 00       	call   802720 <sys_cputs>
  800f74:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f77:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800f7e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f84:	c9                   	leave  
  800f85:	c3                   	ret    

00800f86 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f86:	55                   	push   %ebp
  800f87:	89 e5                	mov    %esp,%ebp
  800f89:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f8c:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800f93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f96:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f99:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9c:	83 ec 08             	sub    $0x8,%esp
  800f9f:	ff 75 f4             	pushl  -0xc(%ebp)
  800fa2:	50                   	push   %eax
  800fa3:	e8 6f ff ff ff       	call   800f17 <vcprintf>
  800fa8:	83 c4 10             	add    $0x10,%esp
  800fab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800fae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fb1:	c9                   	leave  
  800fb2:	c3                   	ret    

00800fb3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800fb3:	55                   	push   %ebp
  800fb4:	89 e5                	mov    %esp,%ebp
  800fb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800fb9:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	c1 e0 08             	shl    $0x8,%eax
  800fc6:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800fcb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fce:	83 c0 04             	add    $0x4,%eax
  800fd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800fd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd7:	83 ec 08             	sub    $0x8,%esp
  800fda:	ff 75 f4             	pushl  -0xc(%ebp)
  800fdd:	50                   	push   %eax
  800fde:	e8 34 ff ff ff       	call   800f17 <vcprintf>
  800fe3:	83 c4 10             	add    $0x10,%esp
  800fe6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800fe9:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800ff0:	07 00 00 

	return cnt;
  800ff3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ff6:	c9                   	leave  
  800ff7:	c3                   	ret    

00800ff8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ff8:	55                   	push   %ebp
  800ff9:	89 e5                	mov    %esp,%ebp
  800ffb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ffe:	e8 61 17 00 00       	call   802764 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801003:	8d 45 0c             	lea    0xc(%ebp),%eax
  801006:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	83 ec 08             	sub    $0x8,%esp
  80100f:	ff 75 f4             	pushl  -0xc(%ebp)
  801012:	50                   	push   %eax
  801013:	e8 ff fe ff ff       	call   800f17 <vcprintf>
  801018:	83 c4 10             	add    $0x10,%esp
  80101b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80101e:	e8 5b 17 00 00       	call   80277e <sys_unlock_cons>
	return cnt;
  801023:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801026:	c9                   	leave  
  801027:	c3                   	ret    

00801028 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801028:	55                   	push   %ebp
  801029:	89 e5                	mov    %esp,%ebp
  80102b:	53                   	push   %ebx
  80102c:	83 ec 14             	sub    $0x14,%esp
  80102f:	8b 45 10             	mov    0x10(%ebp),%eax
  801032:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801035:	8b 45 14             	mov    0x14(%ebp),%eax
  801038:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80103b:	8b 45 18             	mov    0x18(%ebp),%eax
  80103e:	ba 00 00 00 00       	mov    $0x0,%edx
  801043:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801046:	77 55                	ja     80109d <printnum+0x75>
  801048:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80104b:	72 05                	jb     801052 <printnum+0x2a>
  80104d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801050:	77 4b                	ja     80109d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801052:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801055:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801058:	8b 45 18             	mov    0x18(%ebp),%eax
  80105b:	ba 00 00 00 00       	mov    $0x0,%edx
  801060:	52                   	push   %edx
  801061:	50                   	push   %eax
  801062:	ff 75 f4             	pushl  -0xc(%ebp)
  801065:	ff 75 f0             	pushl  -0x10(%ebp)
  801068:	e8 53 27 00 00       	call   8037c0 <__udivdi3>
  80106d:	83 c4 10             	add    $0x10,%esp
  801070:	83 ec 04             	sub    $0x4,%esp
  801073:	ff 75 20             	pushl  0x20(%ebp)
  801076:	53                   	push   %ebx
  801077:	ff 75 18             	pushl  0x18(%ebp)
  80107a:	52                   	push   %edx
  80107b:	50                   	push   %eax
  80107c:	ff 75 0c             	pushl  0xc(%ebp)
  80107f:	ff 75 08             	pushl  0x8(%ebp)
  801082:	e8 a1 ff ff ff       	call   801028 <printnum>
  801087:	83 c4 20             	add    $0x20,%esp
  80108a:	eb 1a                	jmp    8010a6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80108c:	83 ec 08             	sub    $0x8,%esp
  80108f:	ff 75 0c             	pushl  0xc(%ebp)
  801092:	ff 75 20             	pushl  0x20(%ebp)
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	ff d0                	call   *%eax
  80109a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80109d:	ff 4d 1c             	decl   0x1c(%ebp)
  8010a0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8010a4:	7f e6                	jg     80108c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8010a6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8010a9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8010ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b4:	53                   	push   %ebx
  8010b5:	51                   	push   %ecx
  8010b6:	52                   	push   %edx
  8010b7:	50                   	push   %eax
  8010b8:	e8 13 28 00 00       	call   8038d0 <__umoddi3>
  8010bd:	83 c4 10             	add    $0x10,%esp
  8010c0:	05 14 41 80 00       	add    $0x804114,%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	0f be c0             	movsbl %al,%eax
  8010ca:	83 ec 08             	sub    $0x8,%esp
  8010cd:	ff 75 0c             	pushl  0xc(%ebp)
  8010d0:	50                   	push   %eax
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d4:	ff d0                	call   *%eax
  8010d6:	83 c4 10             	add    $0x10,%esp
}
  8010d9:	90                   	nop
  8010da:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8010dd:	c9                   	leave  
  8010de:	c3                   	ret    

008010df <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8010df:	55                   	push   %ebp
  8010e0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010e2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010e6:	7e 1c                	jle    801104 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	8b 00                	mov    (%eax),%eax
  8010ed:	8d 50 08             	lea    0x8(%eax),%edx
  8010f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f3:	89 10                	mov    %edx,(%eax)
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	8b 00                	mov    (%eax),%eax
  8010fa:	83 e8 08             	sub    $0x8,%eax
  8010fd:	8b 50 04             	mov    0x4(%eax),%edx
  801100:	8b 00                	mov    (%eax),%eax
  801102:	eb 40                	jmp    801144 <getuint+0x65>
	else if (lflag)
  801104:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801108:	74 1e                	je     801128 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	8b 00                	mov    (%eax),%eax
  80110f:	8d 50 04             	lea    0x4(%eax),%edx
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	89 10                	mov    %edx,(%eax)
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	8b 00                	mov    (%eax),%eax
  80111c:	83 e8 04             	sub    $0x4,%eax
  80111f:	8b 00                	mov    (%eax),%eax
  801121:	ba 00 00 00 00       	mov    $0x0,%edx
  801126:	eb 1c                	jmp    801144 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801128:	8b 45 08             	mov    0x8(%ebp),%eax
  80112b:	8b 00                	mov    (%eax),%eax
  80112d:	8d 50 04             	lea    0x4(%eax),%edx
  801130:	8b 45 08             	mov    0x8(%ebp),%eax
  801133:	89 10                	mov    %edx,(%eax)
  801135:	8b 45 08             	mov    0x8(%ebp),%eax
  801138:	8b 00                	mov    (%eax),%eax
  80113a:	83 e8 04             	sub    $0x4,%eax
  80113d:	8b 00                	mov    (%eax),%eax
  80113f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801144:	5d                   	pop    %ebp
  801145:	c3                   	ret    

00801146 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801146:	55                   	push   %ebp
  801147:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801149:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80114d:	7e 1c                	jle    80116b <getint+0x25>
		return va_arg(*ap, long long);
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	8b 00                	mov    (%eax),%eax
  801154:	8d 50 08             	lea    0x8(%eax),%edx
  801157:	8b 45 08             	mov    0x8(%ebp),%eax
  80115a:	89 10                	mov    %edx,(%eax)
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	8b 00                	mov    (%eax),%eax
  801161:	83 e8 08             	sub    $0x8,%eax
  801164:	8b 50 04             	mov    0x4(%eax),%edx
  801167:	8b 00                	mov    (%eax),%eax
  801169:	eb 38                	jmp    8011a3 <getint+0x5d>
	else if (lflag)
  80116b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80116f:	74 1a                	je     80118b <getint+0x45>
		return va_arg(*ap, long);
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8b 00                	mov    (%eax),%eax
  801176:	8d 50 04             	lea    0x4(%eax),%edx
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	89 10                	mov    %edx,(%eax)
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8b 00                	mov    (%eax),%eax
  801183:	83 e8 04             	sub    $0x4,%eax
  801186:	8b 00                	mov    (%eax),%eax
  801188:	99                   	cltd   
  801189:	eb 18                	jmp    8011a3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	8b 00                	mov    (%eax),%eax
  801190:	8d 50 04             	lea    0x4(%eax),%edx
  801193:	8b 45 08             	mov    0x8(%ebp),%eax
  801196:	89 10                	mov    %edx,(%eax)
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8b 00                	mov    (%eax),%eax
  80119d:	83 e8 04             	sub    $0x4,%eax
  8011a0:	8b 00                	mov    (%eax),%eax
  8011a2:	99                   	cltd   
}
  8011a3:	5d                   	pop    %ebp
  8011a4:	c3                   	ret    

008011a5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8011a5:	55                   	push   %ebp
  8011a6:	89 e5                	mov    %esp,%ebp
  8011a8:	56                   	push   %esi
  8011a9:	53                   	push   %ebx
  8011aa:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011ad:	eb 17                	jmp    8011c6 <vprintfmt+0x21>
			if (ch == '\0')
  8011af:	85 db                	test   %ebx,%ebx
  8011b1:	0f 84 c1 03 00 00    	je     801578 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8011b7:	83 ec 08             	sub    $0x8,%esp
  8011ba:	ff 75 0c             	pushl  0xc(%ebp)
  8011bd:	53                   	push   %ebx
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	ff d0                	call   *%eax
  8011c3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c9:	8d 50 01             	lea    0x1(%eax),%edx
  8011cc:	89 55 10             	mov    %edx,0x10(%ebp)
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	0f b6 d8             	movzbl %al,%ebx
  8011d4:	83 fb 25             	cmp    $0x25,%ebx
  8011d7:	75 d6                	jne    8011af <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8011d9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8011dd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8011e4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8011eb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8011f2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8011f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fc:	8d 50 01             	lea    0x1(%eax),%edx
  8011ff:	89 55 10             	mov    %edx,0x10(%ebp)
  801202:	8a 00                	mov    (%eax),%al
  801204:	0f b6 d8             	movzbl %al,%ebx
  801207:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80120a:	83 f8 5b             	cmp    $0x5b,%eax
  80120d:	0f 87 3d 03 00 00    	ja     801550 <vprintfmt+0x3ab>
  801213:	8b 04 85 38 41 80 00 	mov    0x804138(,%eax,4),%eax
  80121a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80121c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801220:	eb d7                	jmp    8011f9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801222:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801226:	eb d1                	jmp    8011f9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801228:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80122f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801232:	89 d0                	mov    %edx,%eax
  801234:	c1 e0 02             	shl    $0x2,%eax
  801237:	01 d0                	add    %edx,%eax
  801239:	01 c0                	add    %eax,%eax
  80123b:	01 d8                	add    %ebx,%eax
  80123d:	83 e8 30             	sub    $0x30,%eax
  801240:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801243:	8b 45 10             	mov    0x10(%ebp),%eax
  801246:	8a 00                	mov    (%eax),%al
  801248:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80124b:	83 fb 2f             	cmp    $0x2f,%ebx
  80124e:	7e 3e                	jle    80128e <vprintfmt+0xe9>
  801250:	83 fb 39             	cmp    $0x39,%ebx
  801253:	7f 39                	jg     80128e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801255:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801258:	eb d5                	jmp    80122f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80125a:	8b 45 14             	mov    0x14(%ebp),%eax
  80125d:	83 c0 04             	add    $0x4,%eax
  801260:	89 45 14             	mov    %eax,0x14(%ebp)
  801263:	8b 45 14             	mov    0x14(%ebp),%eax
  801266:	83 e8 04             	sub    $0x4,%eax
  801269:	8b 00                	mov    (%eax),%eax
  80126b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80126e:	eb 1f                	jmp    80128f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801270:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801274:	79 83                	jns    8011f9 <vprintfmt+0x54>
				width = 0;
  801276:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80127d:	e9 77 ff ff ff       	jmp    8011f9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801282:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801289:	e9 6b ff ff ff       	jmp    8011f9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80128e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80128f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801293:	0f 89 60 ff ff ff    	jns    8011f9 <vprintfmt+0x54>
				width = precision, precision = -1;
  801299:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80129c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80129f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8012a6:	e9 4e ff ff ff       	jmp    8011f9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8012ab:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8012ae:	e9 46 ff ff ff       	jmp    8011f9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8012b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b6:	83 c0 04             	add    $0x4,%eax
  8012b9:	89 45 14             	mov    %eax,0x14(%ebp)
  8012bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bf:	83 e8 04             	sub    $0x4,%eax
  8012c2:	8b 00                	mov    (%eax),%eax
  8012c4:	83 ec 08             	sub    $0x8,%esp
  8012c7:	ff 75 0c             	pushl  0xc(%ebp)
  8012ca:	50                   	push   %eax
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	ff d0                	call   *%eax
  8012d0:	83 c4 10             	add    $0x10,%esp
			break;
  8012d3:	e9 9b 02 00 00       	jmp    801573 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8012d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8012db:	83 c0 04             	add    $0x4,%eax
  8012de:	89 45 14             	mov    %eax,0x14(%ebp)
  8012e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8012e4:	83 e8 04             	sub    $0x4,%eax
  8012e7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8012e9:	85 db                	test   %ebx,%ebx
  8012eb:	79 02                	jns    8012ef <vprintfmt+0x14a>
				err = -err;
  8012ed:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8012ef:	83 fb 64             	cmp    $0x64,%ebx
  8012f2:	7f 0b                	jg     8012ff <vprintfmt+0x15a>
  8012f4:	8b 34 9d 80 3f 80 00 	mov    0x803f80(,%ebx,4),%esi
  8012fb:	85 f6                	test   %esi,%esi
  8012fd:	75 19                	jne    801318 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8012ff:	53                   	push   %ebx
  801300:	68 25 41 80 00       	push   $0x804125
  801305:	ff 75 0c             	pushl  0xc(%ebp)
  801308:	ff 75 08             	pushl  0x8(%ebp)
  80130b:	e8 70 02 00 00       	call   801580 <printfmt>
  801310:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801313:	e9 5b 02 00 00       	jmp    801573 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801318:	56                   	push   %esi
  801319:	68 2e 41 80 00       	push   $0x80412e
  80131e:	ff 75 0c             	pushl  0xc(%ebp)
  801321:	ff 75 08             	pushl  0x8(%ebp)
  801324:	e8 57 02 00 00       	call   801580 <printfmt>
  801329:	83 c4 10             	add    $0x10,%esp
			break;
  80132c:	e9 42 02 00 00       	jmp    801573 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801331:	8b 45 14             	mov    0x14(%ebp),%eax
  801334:	83 c0 04             	add    $0x4,%eax
  801337:	89 45 14             	mov    %eax,0x14(%ebp)
  80133a:	8b 45 14             	mov    0x14(%ebp),%eax
  80133d:	83 e8 04             	sub    $0x4,%eax
  801340:	8b 30                	mov    (%eax),%esi
  801342:	85 f6                	test   %esi,%esi
  801344:	75 05                	jne    80134b <vprintfmt+0x1a6>
				p = "(null)";
  801346:	be 31 41 80 00       	mov    $0x804131,%esi
			if (width > 0 && padc != '-')
  80134b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80134f:	7e 6d                	jle    8013be <vprintfmt+0x219>
  801351:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801355:	74 67                	je     8013be <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801357:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80135a:	83 ec 08             	sub    $0x8,%esp
  80135d:	50                   	push   %eax
  80135e:	56                   	push   %esi
  80135f:	e8 1e 03 00 00       	call   801682 <strnlen>
  801364:	83 c4 10             	add    $0x10,%esp
  801367:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80136a:	eb 16                	jmp    801382 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80136c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801370:	83 ec 08             	sub    $0x8,%esp
  801373:	ff 75 0c             	pushl  0xc(%ebp)
  801376:	50                   	push   %eax
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	ff d0                	call   *%eax
  80137c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80137f:	ff 4d e4             	decl   -0x1c(%ebp)
  801382:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801386:	7f e4                	jg     80136c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801388:	eb 34                	jmp    8013be <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80138a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80138e:	74 1c                	je     8013ac <vprintfmt+0x207>
  801390:	83 fb 1f             	cmp    $0x1f,%ebx
  801393:	7e 05                	jle    80139a <vprintfmt+0x1f5>
  801395:	83 fb 7e             	cmp    $0x7e,%ebx
  801398:	7e 12                	jle    8013ac <vprintfmt+0x207>
					putch('?', putdat);
  80139a:	83 ec 08             	sub    $0x8,%esp
  80139d:	ff 75 0c             	pushl  0xc(%ebp)
  8013a0:	6a 3f                	push   $0x3f
  8013a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a5:	ff d0                	call   *%eax
  8013a7:	83 c4 10             	add    $0x10,%esp
  8013aa:	eb 0f                	jmp    8013bb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8013ac:	83 ec 08             	sub    $0x8,%esp
  8013af:	ff 75 0c             	pushl  0xc(%ebp)
  8013b2:	53                   	push   %ebx
  8013b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b6:	ff d0                	call   *%eax
  8013b8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8013bb:	ff 4d e4             	decl   -0x1c(%ebp)
  8013be:	89 f0                	mov    %esi,%eax
  8013c0:	8d 70 01             	lea    0x1(%eax),%esi
  8013c3:	8a 00                	mov    (%eax),%al
  8013c5:	0f be d8             	movsbl %al,%ebx
  8013c8:	85 db                	test   %ebx,%ebx
  8013ca:	74 24                	je     8013f0 <vprintfmt+0x24b>
  8013cc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013d0:	78 b8                	js     80138a <vprintfmt+0x1e5>
  8013d2:	ff 4d e0             	decl   -0x20(%ebp)
  8013d5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013d9:	79 af                	jns    80138a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013db:	eb 13                	jmp    8013f0 <vprintfmt+0x24b>
				putch(' ', putdat);
  8013dd:	83 ec 08             	sub    $0x8,%esp
  8013e0:	ff 75 0c             	pushl  0xc(%ebp)
  8013e3:	6a 20                	push   $0x20
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	ff d0                	call   *%eax
  8013ea:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013ed:	ff 4d e4             	decl   -0x1c(%ebp)
  8013f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013f4:	7f e7                	jg     8013dd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8013f6:	e9 78 01 00 00       	jmp    801573 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8013fb:	83 ec 08             	sub    $0x8,%esp
  8013fe:	ff 75 e8             	pushl  -0x18(%ebp)
  801401:	8d 45 14             	lea    0x14(%ebp),%eax
  801404:	50                   	push   %eax
  801405:	e8 3c fd ff ff       	call   801146 <getint>
  80140a:	83 c4 10             	add    $0x10,%esp
  80140d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801410:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801413:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801416:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801419:	85 d2                	test   %edx,%edx
  80141b:	79 23                	jns    801440 <vprintfmt+0x29b>
				putch('-', putdat);
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	ff 75 0c             	pushl  0xc(%ebp)
  801423:	6a 2d                	push   $0x2d
  801425:	8b 45 08             	mov    0x8(%ebp),%eax
  801428:	ff d0                	call   *%eax
  80142a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80142d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801430:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801433:	f7 d8                	neg    %eax
  801435:	83 d2 00             	adc    $0x0,%edx
  801438:	f7 da                	neg    %edx
  80143a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80143d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801440:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801447:	e9 bc 00 00 00       	jmp    801508 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80144c:	83 ec 08             	sub    $0x8,%esp
  80144f:	ff 75 e8             	pushl  -0x18(%ebp)
  801452:	8d 45 14             	lea    0x14(%ebp),%eax
  801455:	50                   	push   %eax
  801456:	e8 84 fc ff ff       	call   8010df <getuint>
  80145b:	83 c4 10             	add    $0x10,%esp
  80145e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801461:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801464:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80146b:	e9 98 00 00 00       	jmp    801508 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801470:	83 ec 08             	sub    $0x8,%esp
  801473:	ff 75 0c             	pushl  0xc(%ebp)
  801476:	6a 58                	push   $0x58
  801478:	8b 45 08             	mov    0x8(%ebp),%eax
  80147b:	ff d0                	call   *%eax
  80147d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801480:	83 ec 08             	sub    $0x8,%esp
  801483:	ff 75 0c             	pushl  0xc(%ebp)
  801486:	6a 58                	push   $0x58
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	ff d0                	call   *%eax
  80148d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801490:	83 ec 08             	sub    $0x8,%esp
  801493:	ff 75 0c             	pushl  0xc(%ebp)
  801496:	6a 58                	push   $0x58
  801498:	8b 45 08             	mov    0x8(%ebp),%eax
  80149b:	ff d0                	call   *%eax
  80149d:	83 c4 10             	add    $0x10,%esp
			break;
  8014a0:	e9 ce 00 00 00       	jmp    801573 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8014a5:	83 ec 08             	sub    $0x8,%esp
  8014a8:	ff 75 0c             	pushl  0xc(%ebp)
  8014ab:	6a 30                	push   $0x30
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	ff d0                	call   *%eax
  8014b2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8014b5:	83 ec 08             	sub    $0x8,%esp
  8014b8:	ff 75 0c             	pushl  0xc(%ebp)
  8014bb:	6a 78                	push   $0x78
  8014bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c0:	ff d0                	call   *%eax
  8014c2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8014c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c8:	83 c0 04             	add    $0x4,%eax
  8014cb:	89 45 14             	mov    %eax,0x14(%ebp)
  8014ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d1:	83 e8 04             	sub    $0x4,%eax
  8014d4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8014d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8014e0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8014e7:	eb 1f                	jmp    801508 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8014e9:	83 ec 08             	sub    $0x8,%esp
  8014ec:	ff 75 e8             	pushl  -0x18(%ebp)
  8014ef:	8d 45 14             	lea    0x14(%ebp),%eax
  8014f2:	50                   	push   %eax
  8014f3:	e8 e7 fb ff ff       	call   8010df <getuint>
  8014f8:	83 c4 10             	add    $0x10,%esp
  8014fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014fe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801501:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801508:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80150c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80150f:	83 ec 04             	sub    $0x4,%esp
  801512:	52                   	push   %edx
  801513:	ff 75 e4             	pushl  -0x1c(%ebp)
  801516:	50                   	push   %eax
  801517:	ff 75 f4             	pushl  -0xc(%ebp)
  80151a:	ff 75 f0             	pushl  -0x10(%ebp)
  80151d:	ff 75 0c             	pushl  0xc(%ebp)
  801520:	ff 75 08             	pushl  0x8(%ebp)
  801523:	e8 00 fb ff ff       	call   801028 <printnum>
  801528:	83 c4 20             	add    $0x20,%esp
			break;
  80152b:	eb 46                	jmp    801573 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80152d:	83 ec 08             	sub    $0x8,%esp
  801530:	ff 75 0c             	pushl  0xc(%ebp)
  801533:	53                   	push   %ebx
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	ff d0                	call   *%eax
  801539:	83 c4 10             	add    $0x10,%esp
			break;
  80153c:	eb 35                	jmp    801573 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80153e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801545:	eb 2c                	jmp    801573 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801547:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80154e:	eb 23                	jmp    801573 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801550:	83 ec 08             	sub    $0x8,%esp
  801553:	ff 75 0c             	pushl  0xc(%ebp)
  801556:	6a 25                	push   $0x25
  801558:	8b 45 08             	mov    0x8(%ebp),%eax
  80155b:	ff d0                	call   *%eax
  80155d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801560:	ff 4d 10             	decl   0x10(%ebp)
  801563:	eb 03                	jmp    801568 <vprintfmt+0x3c3>
  801565:	ff 4d 10             	decl   0x10(%ebp)
  801568:	8b 45 10             	mov    0x10(%ebp),%eax
  80156b:	48                   	dec    %eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	3c 25                	cmp    $0x25,%al
  801570:	75 f3                	jne    801565 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801572:	90                   	nop
		}
	}
  801573:	e9 35 fc ff ff       	jmp    8011ad <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801578:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801579:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80157c:	5b                   	pop    %ebx
  80157d:	5e                   	pop    %esi
  80157e:	5d                   	pop    %ebp
  80157f:	c3                   	ret    

00801580 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801580:	55                   	push   %ebp
  801581:	89 e5                	mov    %esp,%ebp
  801583:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801586:	8d 45 10             	lea    0x10(%ebp),%eax
  801589:	83 c0 04             	add    $0x4,%eax
  80158c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80158f:	8b 45 10             	mov    0x10(%ebp),%eax
  801592:	ff 75 f4             	pushl  -0xc(%ebp)
  801595:	50                   	push   %eax
  801596:	ff 75 0c             	pushl  0xc(%ebp)
  801599:	ff 75 08             	pushl  0x8(%ebp)
  80159c:	e8 04 fc ff ff       	call   8011a5 <vprintfmt>
  8015a1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8015a4:	90                   	nop
  8015a5:	c9                   	leave  
  8015a6:	c3                   	ret    

008015a7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8015aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ad:	8b 40 08             	mov    0x8(%eax),%eax
  8015b0:	8d 50 01             	lea    0x1(%eax),%edx
  8015b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8015b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bc:	8b 10                	mov    (%eax),%edx
  8015be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c1:	8b 40 04             	mov    0x4(%eax),%eax
  8015c4:	39 c2                	cmp    %eax,%edx
  8015c6:	73 12                	jae    8015da <sprintputch+0x33>
		*b->buf++ = ch;
  8015c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cb:	8b 00                	mov    (%eax),%eax
  8015cd:	8d 48 01             	lea    0x1(%eax),%ecx
  8015d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d3:	89 0a                	mov    %ecx,(%edx)
  8015d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8015d8:	88 10                	mov    %dl,(%eax)
}
  8015da:	90                   	nop
  8015db:	5d                   	pop    %ebp
  8015dc:	c3                   	ret    

008015dd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
  8015e0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8015e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8015e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f2:	01 d0                	add    %edx,%eax
  8015f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015f7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8015fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801602:	74 06                	je     80160a <vsnprintf+0x2d>
  801604:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801608:	7f 07                	jg     801611 <vsnprintf+0x34>
		return -E_INVAL;
  80160a:	b8 03 00 00 00       	mov    $0x3,%eax
  80160f:	eb 20                	jmp    801631 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801611:	ff 75 14             	pushl  0x14(%ebp)
  801614:	ff 75 10             	pushl  0x10(%ebp)
  801617:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80161a:	50                   	push   %eax
  80161b:	68 a7 15 80 00       	push   $0x8015a7
  801620:	e8 80 fb ff ff       	call   8011a5 <vprintfmt>
  801625:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801628:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80162b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80162e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801631:	c9                   	leave  
  801632:	c3                   	ret    

00801633 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801633:	55                   	push   %ebp
  801634:	89 e5                	mov    %esp,%ebp
  801636:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801639:	8d 45 10             	lea    0x10(%ebp),%eax
  80163c:	83 c0 04             	add    $0x4,%eax
  80163f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801642:	8b 45 10             	mov    0x10(%ebp),%eax
  801645:	ff 75 f4             	pushl  -0xc(%ebp)
  801648:	50                   	push   %eax
  801649:	ff 75 0c             	pushl  0xc(%ebp)
  80164c:	ff 75 08             	pushl  0x8(%ebp)
  80164f:	e8 89 ff ff ff       	call   8015dd <vsnprintf>
  801654:	83 c4 10             	add    $0x10,%esp
  801657:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80165a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
  801662:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801665:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80166c:	eb 06                	jmp    801674 <strlen+0x15>
		n++;
  80166e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801671:	ff 45 08             	incl   0x8(%ebp)
  801674:	8b 45 08             	mov    0x8(%ebp),%eax
  801677:	8a 00                	mov    (%eax),%al
  801679:	84 c0                	test   %al,%al
  80167b:	75 f1                	jne    80166e <strlen+0xf>
		n++;
	return n;
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801680:	c9                   	leave  
  801681:	c3                   	ret    

00801682 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801682:	55                   	push   %ebp
  801683:	89 e5                	mov    %esp,%ebp
  801685:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801688:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80168f:	eb 09                	jmp    80169a <strnlen+0x18>
		n++;
  801691:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801694:	ff 45 08             	incl   0x8(%ebp)
  801697:	ff 4d 0c             	decl   0xc(%ebp)
  80169a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80169e:	74 09                	je     8016a9 <strnlen+0x27>
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a3:	8a 00                	mov    (%eax),%al
  8016a5:	84 c0                	test   %al,%al
  8016a7:	75 e8                	jne    801691 <strnlen+0xf>
		n++;
	return n;
  8016a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016ac:	c9                   	leave  
  8016ad:	c3                   	ret    

008016ae <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016ae:	55                   	push   %ebp
  8016af:	89 e5                	mov    %esp,%ebp
  8016b1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8016ba:	90                   	nop
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016be:	8d 50 01             	lea    0x1(%eax),%edx
  8016c1:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ca:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016cd:	8a 12                	mov    (%edx),%dl
  8016cf:	88 10                	mov    %dl,(%eax)
  8016d1:	8a 00                	mov    (%eax),%al
  8016d3:	84 c0                	test   %al,%al
  8016d5:	75 e4                	jne    8016bb <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
  8016df:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016ef:	eb 1f                	jmp    801710 <strncpy+0x34>
		*dst++ = *src;
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	8d 50 01             	lea    0x1(%eax),%edx
  8016f7:	89 55 08             	mov    %edx,0x8(%ebp)
  8016fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fd:	8a 12                	mov    (%edx),%dl
  8016ff:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801701:	8b 45 0c             	mov    0xc(%ebp),%eax
  801704:	8a 00                	mov    (%eax),%al
  801706:	84 c0                	test   %al,%al
  801708:	74 03                	je     80170d <strncpy+0x31>
			src++;
  80170a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80170d:	ff 45 fc             	incl   -0x4(%ebp)
  801710:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801713:	3b 45 10             	cmp    0x10(%ebp),%eax
  801716:	72 d9                	jb     8016f1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801718:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80171b:	c9                   	leave  
  80171c:	c3                   	ret    

0080171d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80171d:	55                   	push   %ebp
  80171e:	89 e5                	mov    %esp,%ebp
  801720:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801723:	8b 45 08             	mov    0x8(%ebp),%eax
  801726:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801729:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80172d:	74 30                	je     80175f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80172f:	eb 16                	jmp    801747 <strlcpy+0x2a>
			*dst++ = *src++;
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	8d 50 01             	lea    0x1(%eax),%edx
  801737:	89 55 08             	mov    %edx,0x8(%ebp)
  80173a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801740:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801743:	8a 12                	mov    (%edx),%dl
  801745:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801747:	ff 4d 10             	decl   0x10(%ebp)
  80174a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80174e:	74 09                	je     801759 <strlcpy+0x3c>
  801750:	8b 45 0c             	mov    0xc(%ebp),%eax
  801753:	8a 00                	mov    (%eax),%al
  801755:	84 c0                	test   %al,%al
  801757:	75 d8                	jne    801731 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801759:	8b 45 08             	mov    0x8(%ebp),%eax
  80175c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80175f:	8b 55 08             	mov    0x8(%ebp),%edx
  801762:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801765:	29 c2                	sub    %eax,%edx
  801767:	89 d0                	mov    %edx,%eax
}
  801769:	c9                   	leave  
  80176a:	c3                   	ret    

0080176b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80176b:	55                   	push   %ebp
  80176c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80176e:	eb 06                	jmp    801776 <strcmp+0xb>
		p++, q++;
  801770:	ff 45 08             	incl   0x8(%ebp)
  801773:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801776:	8b 45 08             	mov    0x8(%ebp),%eax
  801779:	8a 00                	mov    (%eax),%al
  80177b:	84 c0                	test   %al,%al
  80177d:	74 0e                	je     80178d <strcmp+0x22>
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	8a 10                	mov    (%eax),%dl
  801784:	8b 45 0c             	mov    0xc(%ebp),%eax
  801787:	8a 00                	mov    (%eax),%al
  801789:	38 c2                	cmp    %al,%dl
  80178b:	74 e3                	je     801770 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	8a 00                	mov    (%eax),%al
  801792:	0f b6 d0             	movzbl %al,%edx
  801795:	8b 45 0c             	mov    0xc(%ebp),%eax
  801798:	8a 00                	mov    (%eax),%al
  80179a:	0f b6 c0             	movzbl %al,%eax
  80179d:	29 c2                	sub    %eax,%edx
  80179f:	89 d0                	mov    %edx,%eax
}
  8017a1:	5d                   	pop    %ebp
  8017a2:	c3                   	ret    

008017a3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8017a3:	55                   	push   %ebp
  8017a4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8017a6:	eb 09                	jmp    8017b1 <strncmp+0xe>
		n--, p++, q++;
  8017a8:	ff 4d 10             	decl   0x10(%ebp)
  8017ab:	ff 45 08             	incl   0x8(%ebp)
  8017ae:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b5:	74 17                	je     8017ce <strncmp+0x2b>
  8017b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ba:	8a 00                	mov    (%eax),%al
  8017bc:	84 c0                	test   %al,%al
  8017be:	74 0e                	je     8017ce <strncmp+0x2b>
  8017c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c3:	8a 10                	mov    (%eax),%dl
  8017c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	38 c2                	cmp    %al,%dl
  8017cc:	74 da                	je     8017a8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017d2:	75 07                	jne    8017db <strncmp+0x38>
		return 0;
  8017d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d9:	eb 14                	jmp    8017ef <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017db:	8b 45 08             	mov    0x8(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	0f b6 d0             	movzbl %al,%edx
  8017e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e6:	8a 00                	mov    (%eax),%al
  8017e8:	0f b6 c0             	movzbl %al,%eax
  8017eb:	29 c2                	sub    %eax,%edx
  8017ed:	89 d0                	mov    %edx,%eax
}
  8017ef:	5d                   	pop    %ebp
  8017f0:	c3                   	ret    

008017f1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
  8017f4:	83 ec 04             	sub    $0x4,%esp
  8017f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017fd:	eb 12                	jmp    801811 <strchr+0x20>
		if (*s == c)
  8017ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801802:	8a 00                	mov    (%eax),%al
  801804:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801807:	75 05                	jne    80180e <strchr+0x1d>
			return (char *) s;
  801809:	8b 45 08             	mov    0x8(%ebp),%eax
  80180c:	eb 11                	jmp    80181f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80180e:	ff 45 08             	incl   0x8(%ebp)
  801811:	8b 45 08             	mov    0x8(%ebp),%eax
  801814:	8a 00                	mov    (%eax),%al
  801816:	84 c0                	test   %al,%al
  801818:	75 e5                	jne    8017ff <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80181a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80181f:	c9                   	leave  
  801820:	c3                   	ret    

00801821 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801821:	55                   	push   %ebp
  801822:	89 e5                	mov    %esp,%ebp
  801824:	83 ec 04             	sub    $0x4,%esp
  801827:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80182d:	eb 0d                	jmp    80183c <strfind+0x1b>
		if (*s == c)
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	8a 00                	mov    (%eax),%al
  801834:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801837:	74 0e                	je     801847 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801839:	ff 45 08             	incl   0x8(%ebp)
  80183c:	8b 45 08             	mov    0x8(%ebp),%eax
  80183f:	8a 00                	mov    (%eax),%al
  801841:	84 c0                	test   %al,%al
  801843:	75 ea                	jne    80182f <strfind+0xe>
  801845:	eb 01                	jmp    801848 <strfind+0x27>
		if (*s == c)
			break;
  801847:	90                   	nop
	return (char *) s;
  801848:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
  801850:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801853:	8b 45 08             	mov    0x8(%ebp),%eax
  801856:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801859:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80185d:	76 63                	jbe    8018c2 <memset+0x75>
		uint64 data_block = c;
  80185f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801862:	99                   	cltd   
  801863:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801866:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801869:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80186c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80186f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801873:	c1 e0 08             	shl    $0x8,%eax
  801876:	09 45 f0             	or     %eax,-0x10(%ebp)
  801879:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80187c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80187f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801882:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801886:	c1 e0 10             	shl    $0x10,%eax
  801889:	09 45 f0             	or     %eax,-0x10(%ebp)
  80188c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80188f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801892:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801895:	89 c2                	mov    %eax,%edx
  801897:	b8 00 00 00 00       	mov    $0x0,%eax
  80189c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80189f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8018a2:	eb 18                	jmp    8018bc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8018a4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018a7:	8d 41 08             	lea    0x8(%ecx),%eax
  8018aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018b3:	89 01                	mov    %eax,(%ecx)
  8018b5:	89 51 04             	mov    %edx,0x4(%ecx)
  8018b8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018bc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018c0:	77 e2                	ja     8018a4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018c2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c6:	74 23                	je     8018eb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018ce:	eb 0e                	jmp    8018de <memset+0x91>
			*p8++ = (uint8)c;
  8018d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d3:	8d 50 01             	lea    0x1(%eax),%edx
  8018d6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018dc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018de:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e4:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e7:	85 c0                	test   %eax,%eax
  8018e9:	75 e5                	jne    8018d0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018ee:	c9                   	leave  
  8018ef:	c3                   	ret    

008018f0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018f0:	55                   	push   %ebp
  8018f1:	89 e5                	mov    %esp,%ebp
  8018f3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801902:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801906:	76 24                	jbe    80192c <memcpy+0x3c>
		while(n >= 8){
  801908:	eb 1c                	jmp    801926 <memcpy+0x36>
			*d64 = *s64;
  80190a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80190d:	8b 50 04             	mov    0x4(%eax),%edx
  801910:	8b 00                	mov    (%eax),%eax
  801912:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801915:	89 01                	mov    %eax,(%ecx)
  801917:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80191a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80191e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801922:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801926:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80192a:	77 de                	ja     80190a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80192c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801930:	74 31                	je     801963 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801932:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801935:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801938:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80193e:	eb 16                	jmp    801956 <memcpy+0x66>
			*d8++ = *s8++;
  801940:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801943:	8d 50 01             	lea    0x1(%eax),%edx
  801946:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801949:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80194c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80194f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801952:	8a 12                	mov    (%edx),%dl
  801954:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801956:	8b 45 10             	mov    0x10(%ebp),%eax
  801959:	8d 50 ff             	lea    -0x1(%eax),%edx
  80195c:	89 55 10             	mov    %edx,0x10(%ebp)
  80195f:	85 c0                	test   %eax,%eax
  801961:	75 dd                	jne    801940 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801963:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
  80196b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80196e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801971:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801974:	8b 45 08             	mov    0x8(%ebp),%eax
  801977:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80197a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80197d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801980:	73 50                	jae    8019d2 <memmove+0x6a>
  801982:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801985:	8b 45 10             	mov    0x10(%ebp),%eax
  801988:	01 d0                	add    %edx,%eax
  80198a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80198d:	76 43                	jbe    8019d2 <memmove+0x6a>
		s += n;
  80198f:	8b 45 10             	mov    0x10(%ebp),%eax
  801992:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801995:	8b 45 10             	mov    0x10(%ebp),%eax
  801998:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80199b:	eb 10                	jmp    8019ad <memmove+0x45>
			*--d = *--s;
  80199d:	ff 4d f8             	decl   -0x8(%ebp)
  8019a0:	ff 4d fc             	decl   -0x4(%ebp)
  8019a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019a6:	8a 10                	mov    (%eax),%dl
  8019a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ab:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b3:	89 55 10             	mov    %edx,0x10(%ebp)
  8019b6:	85 c0                	test   %eax,%eax
  8019b8:	75 e3                	jne    80199d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8019ba:	eb 23                	jmp    8019df <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019bf:	8d 50 01             	lea    0x1(%eax),%edx
  8019c2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019cb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019ce:	8a 12                	mov    (%edx),%dl
  8019d0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8019db:	85 c0                	test   %eax,%eax
  8019dd:	75 dd                	jne    8019bc <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019df:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019e2:	c9                   	leave  
  8019e3:	c3                   	ret    

008019e4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019e4:	55                   	push   %ebp
  8019e5:	89 e5                	mov    %esp,%ebp
  8019e7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019f6:	eb 2a                	jmp    801a22 <memcmp+0x3e>
		if (*s1 != *s2)
  8019f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019fb:	8a 10                	mov    (%eax),%dl
  8019fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a00:	8a 00                	mov    (%eax),%al
  801a02:	38 c2                	cmp    %al,%dl
  801a04:	74 16                	je     801a1c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801a06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a09:	8a 00                	mov    (%eax),%al
  801a0b:	0f b6 d0             	movzbl %al,%edx
  801a0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a11:	8a 00                	mov    (%eax),%al
  801a13:	0f b6 c0             	movzbl %al,%eax
  801a16:	29 c2                	sub    %eax,%edx
  801a18:	89 d0                	mov    %edx,%eax
  801a1a:	eb 18                	jmp    801a34 <memcmp+0x50>
		s1++, s2++;
  801a1c:	ff 45 fc             	incl   -0x4(%ebp)
  801a1f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a22:	8b 45 10             	mov    0x10(%ebp),%eax
  801a25:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a28:	89 55 10             	mov    %edx,0x10(%ebp)
  801a2b:	85 c0                	test   %eax,%eax
  801a2d:	75 c9                	jne    8019f8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a2f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a34:	c9                   	leave  
  801a35:	c3                   	ret    

00801a36 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a36:	55                   	push   %ebp
  801a37:	89 e5                	mov    %esp,%ebp
  801a39:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a3c:	8b 55 08             	mov    0x8(%ebp),%edx
  801a3f:	8b 45 10             	mov    0x10(%ebp),%eax
  801a42:	01 d0                	add    %edx,%eax
  801a44:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a47:	eb 15                	jmp    801a5e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	8a 00                	mov    (%eax),%al
  801a4e:	0f b6 d0             	movzbl %al,%edx
  801a51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a54:	0f b6 c0             	movzbl %al,%eax
  801a57:	39 c2                	cmp    %eax,%edx
  801a59:	74 0d                	je     801a68 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a5b:	ff 45 08             	incl   0x8(%ebp)
  801a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a61:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a64:	72 e3                	jb     801a49 <memfind+0x13>
  801a66:	eb 01                	jmp    801a69 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a68:	90                   	nop
	return (void *) s;
  801a69:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a6c:	c9                   	leave  
  801a6d:	c3                   	ret    

00801a6e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a6e:	55                   	push   %ebp
  801a6f:	89 e5                	mov    %esp,%ebp
  801a71:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a74:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a7b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a82:	eb 03                	jmp    801a87 <strtol+0x19>
		s++;
  801a84:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a87:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8a:	8a 00                	mov    (%eax),%al
  801a8c:	3c 20                	cmp    $0x20,%al
  801a8e:	74 f4                	je     801a84 <strtol+0x16>
  801a90:	8b 45 08             	mov    0x8(%ebp),%eax
  801a93:	8a 00                	mov    (%eax),%al
  801a95:	3c 09                	cmp    $0x9,%al
  801a97:	74 eb                	je     801a84 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a99:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9c:	8a 00                	mov    (%eax),%al
  801a9e:	3c 2b                	cmp    $0x2b,%al
  801aa0:	75 05                	jne    801aa7 <strtol+0x39>
		s++;
  801aa2:	ff 45 08             	incl   0x8(%ebp)
  801aa5:	eb 13                	jmp    801aba <strtol+0x4c>
	else if (*s == '-')
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	8a 00                	mov    (%eax),%al
  801aac:	3c 2d                	cmp    $0x2d,%al
  801aae:	75 0a                	jne    801aba <strtol+0x4c>
		s++, neg = 1;
  801ab0:	ff 45 08             	incl   0x8(%ebp)
  801ab3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801aba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801abe:	74 06                	je     801ac6 <strtol+0x58>
  801ac0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801ac4:	75 20                	jne    801ae6 <strtol+0x78>
  801ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac9:	8a 00                	mov    (%eax),%al
  801acb:	3c 30                	cmp    $0x30,%al
  801acd:	75 17                	jne    801ae6 <strtol+0x78>
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	40                   	inc    %eax
  801ad3:	8a 00                	mov    (%eax),%al
  801ad5:	3c 78                	cmp    $0x78,%al
  801ad7:	75 0d                	jne    801ae6 <strtol+0x78>
		s += 2, base = 16;
  801ad9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801add:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ae4:	eb 28                	jmp    801b0e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ae6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801aea:	75 15                	jne    801b01 <strtol+0x93>
  801aec:	8b 45 08             	mov    0x8(%ebp),%eax
  801aef:	8a 00                	mov    (%eax),%al
  801af1:	3c 30                	cmp    $0x30,%al
  801af3:	75 0c                	jne    801b01 <strtol+0x93>
		s++, base = 8;
  801af5:	ff 45 08             	incl   0x8(%ebp)
  801af8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801aff:	eb 0d                	jmp    801b0e <strtol+0xa0>
	else if (base == 0)
  801b01:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b05:	75 07                	jne    801b0e <strtol+0xa0>
		base = 10;
  801b07:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b11:	8a 00                	mov    (%eax),%al
  801b13:	3c 2f                	cmp    $0x2f,%al
  801b15:	7e 19                	jle    801b30 <strtol+0xc2>
  801b17:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1a:	8a 00                	mov    (%eax),%al
  801b1c:	3c 39                	cmp    $0x39,%al
  801b1e:	7f 10                	jg     801b30 <strtol+0xc2>
			dig = *s - '0';
  801b20:	8b 45 08             	mov    0x8(%ebp),%eax
  801b23:	8a 00                	mov    (%eax),%al
  801b25:	0f be c0             	movsbl %al,%eax
  801b28:	83 e8 30             	sub    $0x30,%eax
  801b2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b2e:	eb 42                	jmp    801b72 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b30:	8b 45 08             	mov    0x8(%ebp),%eax
  801b33:	8a 00                	mov    (%eax),%al
  801b35:	3c 60                	cmp    $0x60,%al
  801b37:	7e 19                	jle    801b52 <strtol+0xe4>
  801b39:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3c:	8a 00                	mov    (%eax),%al
  801b3e:	3c 7a                	cmp    $0x7a,%al
  801b40:	7f 10                	jg     801b52 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b42:	8b 45 08             	mov    0x8(%ebp),%eax
  801b45:	8a 00                	mov    (%eax),%al
  801b47:	0f be c0             	movsbl %al,%eax
  801b4a:	83 e8 57             	sub    $0x57,%eax
  801b4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b50:	eb 20                	jmp    801b72 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b52:	8b 45 08             	mov    0x8(%ebp),%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	3c 40                	cmp    $0x40,%al
  801b59:	7e 39                	jle    801b94 <strtol+0x126>
  801b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5e:	8a 00                	mov    (%eax),%al
  801b60:	3c 5a                	cmp    $0x5a,%al
  801b62:	7f 30                	jg     801b94 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b64:	8b 45 08             	mov    0x8(%ebp),%eax
  801b67:	8a 00                	mov    (%eax),%al
  801b69:	0f be c0             	movsbl %al,%eax
  801b6c:	83 e8 37             	sub    $0x37,%eax
  801b6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b75:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b78:	7d 19                	jge    801b93 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b7a:	ff 45 08             	incl   0x8(%ebp)
  801b7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b80:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b84:	89 c2                	mov    %eax,%edx
  801b86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b89:	01 d0                	add    %edx,%eax
  801b8b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b8e:	e9 7b ff ff ff       	jmp    801b0e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b93:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b94:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b98:	74 08                	je     801ba2 <strtol+0x134>
		*endptr = (char *) s;
  801b9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b9d:	8b 55 08             	mov    0x8(%ebp),%edx
  801ba0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801ba2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801ba6:	74 07                	je     801baf <strtol+0x141>
  801ba8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bab:	f7 d8                	neg    %eax
  801bad:	eb 03                	jmp    801bb2 <strtol+0x144>
  801baf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bb2:	c9                   	leave  
  801bb3:	c3                   	ret    

00801bb4 <ltostr>:

void
ltostr(long value, char *str)
{
  801bb4:	55                   	push   %ebp
  801bb5:	89 e5                	mov    %esp,%ebp
  801bb7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801bba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801bc1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bc8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bcc:	79 13                	jns    801be1 <ltostr+0x2d>
	{
		neg = 1;
  801bce:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bdb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bde:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801be1:	8b 45 08             	mov    0x8(%ebp),%eax
  801be4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801be9:	99                   	cltd   
  801bea:	f7 f9                	idiv   %ecx
  801bec:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bf2:	8d 50 01             	lea    0x1(%eax),%edx
  801bf5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bf8:	89 c2                	mov    %eax,%edx
  801bfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bfd:	01 d0                	add    %edx,%eax
  801bff:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c02:	83 c2 30             	add    $0x30,%edx
  801c05:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801c07:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c0a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c0f:	f7 e9                	imul   %ecx
  801c11:	c1 fa 02             	sar    $0x2,%edx
  801c14:	89 c8                	mov    %ecx,%eax
  801c16:	c1 f8 1f             	sar    $0x1f,%eax
  801c19:	29 c2                	sub    %eax,%edx
  801c1b:	89 d0                	mov    %edx,%eax
  801c1d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c20:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c24:	75 bb                	jne    801be1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c26:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c30:	48                   	dec    %eax
  801c31:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c34:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c38:	74 3d                	je     801c77 <ltostr+0xc3>
		start = 1 ;
  801c3a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c41:	eb 34                	jmp    801c77 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c43:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c49:	01 d0                	add    %edx,%eax
  801c4b:	8a 00                	mov    (%eax),%al
  801c4d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c50:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c56:	01 c2                	add    %eax,%edx
  801c58:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5e:	01 c8                	add    %ecx,%eax
  801c60:	8a 00                	mov    (%eax),%al
  801c62:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c64:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c6a:	01 c2                	add    %eax,%edx
  801c6c:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c6f:	88 02                	mov    %al,(%edx)
		start++ ;
  801c71:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c74:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c7d:	7c c4                	jl     801c43 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c7f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c85:	01 d0                	add    %edx,%eax
  801c87:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c8a:	90                   	nop
  801c8b:	c9                   	leave  
  801c8c:	c3                   	ret    

00801c8d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c8d:	55                   	push   %ebp
  801c8e:	89 e5                	mov    %esp,%ebp
  801c90:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c93:	ff 75 08             	pushl  0x8(%ebp)
  801c96:	e8 c4 f9 ff ff       	call   80165f <strlen>
  801c9b:	83 c4 04             	add    $0x4,%esp
  801c9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801ca1:	ff 75 0c             	pushl  0xc(%ebp)
  801ca4:	e8 b6 f9 ff ff       	call   80165f <strlen>
  801ca9:	83 c4 04             	add    $0x4,%esp
  801cac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801caf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801cb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cbd:	eb 17                	jmp    801cd6 <strcconcat+0x49>
		final[s] = str1[s] ;
  801cbf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cc2:	8b 45 10             	mov    0x10(%ebp),%eax
  801cc5:	01 c2                	add    %eax,%edx
  801cc7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cca:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccd:	01 c8                	add    %ecx,%eax
  801ccf:	8a 00                	mov    (%eax),%al
  801cd1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801cd3:	ff 45 fc             	incl   -0x4(%ebp)
  801cd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cdc:	7c e1                	jl     801cbf <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cde:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ce5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801cec:	eb 1f                	jmp    801d0d <strcconcat+0x80>
		final[s++] = str2[i] ;
  801cee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cf1:	8d 50 01             	lea    0x1(%eax),%edx
  801cf4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cf7:	89 c2                	mov    %eax,%edx
  801cf9:	8b 45 10             	mov    0x10(%ebp),%eax
  801cfc:	01 c2                	add    %eax,%edx
  801cfe:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d04:	01 c8                	add    %ecx,%eax
  801d06:	8a 00                	mov    (%eax),%al
  801d08:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d0a:	ff 45 f8             	incl   -0x8(%ebp)
  801d0d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d10:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d13:	7c d9                	jl     801cee <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d18:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1b:	01 d0                	add    %edx,%eax
  801d1d:	c6 00 00             	movb   $0x0,(%eax)
}
  801d20:	90                   	nop
  801d21:	c9                   	leave  
  801d22:	c3                   	ret    

00801d23 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d23:	55                   	push   %ebp
  801d24:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d26:	8b 45 14             	mov    0x14(%ebp),%eax
  801d29:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d2f:	8b 45 14             	mov    0x14(%ebp),%eax
  801d32:	8b 00                	mov    (%eax),%eax
  801d34:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d3b:	8b 45 10             	mov    0x10(%ebp),%eax
  801d3e:	01 d0                	add    %edx,%eax
  801d40:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d46:	eb 0c                	jmp    801d54 <strsplit+0x31>
			*string++ = 0;
  801d48:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4b:	8d 50 01             	lea    0x1(%eax),%edx
  801d4e:	89 55 08             	mov    %edx,0x8(%ebp)
  801d51:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d54:	8b 45 08             	mov    0x8(%ebp),%eax
  801d57:	8a 00                	mov    (%eax),%al
  801d59:	84 c0                	test   %al,%al
  801d5b:	74 18                	je     801d75 <strsplit+0x52>
  801d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d60:	8a 00                	mov    (%eax),%al
  801d62:	0f be c0             	movsbl %al,%eax
  801d65:	50                   	push   %eax
  801d66:	ff 75 0c             	pushl  0xc(%ebp)
  801d69:	e8 83 fa ff ff       	call   8017f1 <strchr>
  801d6e:	83 c4 08             	add    $0x8,%esp
  801d71:	85 c0                	test   %eax,%eax
  801d73:	75 d3                	jne    801d48 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d75:	8b 45 08             	mov    0x8(%ebp),%eax
  801d78:	8a 00                	mov    (%eax),%al
  801d7a:	84 c0                	test   %al,%al
  801d7c:	74 5a                	je     801dd8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d7e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d81:	8b 00                	mov    (%eax),%eax
  801d83:	83 f8 0f             	cmp    $0xf,%eax
  801d86:	75 07                	jne    801d8f <strsplit+0x6c>
		{
			return 0;
  801d88:	b8 00 00 00 00       	mov    $0x0,%eax
  801d8d:	eb 66                	jmp    801df5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d8f:	8b 45 14             	mov    0x14(%ebp),%eax
  801d92:	8b 00                	mov    (%eax),%eax
  801d94:	8d 48 01             	lea    0x1(%eax),%ecx
  801d97:	8b 55 14             	mov    0x14(%ebp),%edx
  801d9a:	89 0a                	mov    %ecx,(%edx)
  801d9c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801da3:	8b 45 10             	mov    0x10(%ebp),%eax
  801da6:	01 c2                	add    %eax,%edx
  801da8:	8b 45 08             	mov    0x8(%ebp),%eax
  801dab:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801dad:	eb 03                	jmp    801db2 <strsplit+0x8f>
			string++;
  801daf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801db2:	8b 45 08             	mov    0x8(%ebp),%eax
  801db5:	8a 00                	mov    (%eax),%al
  801db7:	84 c0                	test   %al,%al
  801db9:	74 8b                	je     801d46 <strsplit+0x23>
  801dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbe:	8a 00                	mov    (%eax),%al
  801dc0:	0f be c0             	movsbl %al,%eax
  801dc3:	50                   	push   %eax
  801dc4:	ff 75 0c             	pushl  0xc(%ebp)
  801dc7:	e8 25 fa ff ff       	call   8017f1 <strchr>
  801dcc:	83 c4 08             	add    $0x8,%esp
  801dcf:	85 c0                	test   %eax,%eax
  801dd1:	74 dc                	je     801daf <strsplit+0x8c>
			string++;
	}
  801dd3:	e9 6e ff ff ff       	jmp    801d46 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dd8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dd9:	8b 45 14             	mov    0x14(%ebp),%eax
  801ddc:	8b 00                	mov    (%eax),%eax
  801dde:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801de5:	8b 45 10             	mov    0x10(%ebp),%eax
  801de8:	01 d0                	add    %edx,%eax
  801dea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801df0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801df5:	c9                   	leave  
  801df6:	c3                   	ret    

00801df7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801df7:	55                   	push   %ebp
  801df8:	89 e5                	mov    %esp,%ebp
  801dfa:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  801e00:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801e03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e0a:	eb 4a                	jmp    801e56 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e12:	01 c2                	add    %eax,%edx
  801e14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e17:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1a:	01 c8                	add    %ecx,%eax
  801e1c:	8a 00                	mov    (%eax),%al
  801e1e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e26:	01 d0                	add    %edx,%eax
  801e28:	8a 00                	mov    (%eax),%al
  801e2a:	3c 40                	cmp    $0x40,%al
  801e2c:	7e 25                	jle    801e53 <str2lower+0x5c>
  801e2e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e34:	01 d0                	add    %edx,%eax
  801e36:	8a 00                	mov    (%eax),%al
  801e38:	3c 5a                	cmp    $0x5a,%al
  801e3a:	7f 17                	jg     801e53 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e3c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e42:	01 d0                	add    %edx,%eax
  801e44:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e47:	8b 55 08             	mov    0x8(%ebp),%edx
  801e4a:	01 ca                	add    %ecx,%edx
  801e4c:	8a 12                	mov    (%edx),%dl
  801e4e:	83 c2 20             	add    $0x20,%edx
  801e51:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e53:	ff 45 fc             	incl   -0x4(%ebp)
  801e56:	ff 75 0c             	pushl  0xc(%ebp)
  801e59:	e8 01 f8 ff ff       	call   80165f <strlen>
  801e5e:	83 c4 04             	add    $0x4,%esp
  801e61:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e64:	7f a6                	jg     801e0c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e66:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e69:	c9                   	leave  
  801e6a:	c3                   	ret    

00801e6b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e6b:	55                   	push   %ebp
  801e6c:	89 e5                	mov    %esp,%ebp
  801e6e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e71:	a1 10 50 80 00       	mov    0x805010,%eax
  801e76:	85 c0                	test   %eax,%eax
  801e78:	74 2d                	je     801ea7 <uheap_init+0x3c>
	{
		buddy_init();
  801e7a:	e8 e9 0d 00 00       	call   802c68 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e7f:	e8 93 0c 00 00       	call   802b17 <sys_get_uheap_strategy>
  801e84:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801e89:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801e90:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e93:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801e9a:	00 00 80 
		__firstTimeFlag = 0;
  801e9d:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801ea4:	00 00 00 
	}
}
  801ea7:	90                   	nop
  801ea8:	c9                   	leave  
  801ea9:	c3                   	ret    

00801eaa <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801eaa:	55                   	push   %ebp
  801eab:	89 e5                	mov    %esp,%ebp
  801ead:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801eb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801eb9:	05 00 00 00 80       	add    $0x80000000,%eax
  801ebe:	c1 e8 0c             	shr    $0xc,%eax
  801ec1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ec4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecf:	05 00 00 08 00       	add    $0x80000,%eax
  801ed4:	c1 e0 0c             	shl    $0xc,%eax
}
  801ed7:	5d                   	pop    %ebp
  801ed8:	c3                   	ret    

00801ed9 <uremgap>:

void uremgap(uint32 curgap)
{
  801ed9:	55                   	push   %ebp
  801eda:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801edc:	8b 45 08             	mov    0x8(%ebp),%eax
  801edf:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ee6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801eeb:	74 1d                	je     801f0a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801eed:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ef7:	8b 55 08             	mov    0x8(%ebp),%edx
  801efa:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801f01:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801f08:	eb 0f                	jmp    801f19 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f14:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801f19:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f23:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f28:	74 1d                	je     801f47 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f34:	8b 55 08             	mov    0x8(%ebp),%edx
  801f37:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801f3e:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801f45:	eb 0f                	jmp    801f56 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f47:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f51:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f56:	8b 45 08             	mov    0x8(%ebp),%eax
  801f59:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801f60:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f64:	8b 45 08             	mov    0x8(%ebp),%eax
  801f67:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801f6e:	00 00 00 a0 
}
  801f72:	90                   	nop
  801f73:	5d                   	pop    %ebp
  801f74:	c3                   	ret    

00801f75 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f7e:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f85:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f8c:	75 1a                	jne    801fa8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f8e:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f97:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801f9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa1:	a3 08 50 80 00       	mov    %eax,0x805008
  801fa6:	eb 21                	jmp    801fc9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801fb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb5:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc2:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fcc:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fd3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fd8:	74 16                	je     801ff0 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fdd:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fe4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe7:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801fee:	eb 08                	jmp    801ff8 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801ff0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ff3:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801ff8:	90                   	nop
  801ff9:	5d                   	pop    %ebp
  801ffa:	c3                   	ret    

00801ffb <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
  801ffe:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802001:	83 ec 0c             	sub    $0xc,%esp
  802004:	68 00 10 00 00       	push   $0x1000
  802009:	e8 7b 00 00 00       	call   802089 <malloc>
  80200e:	83 c4 10             	add    $0x10,%esp
  802011:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802014:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802018:	75 07                	jne    802021 <create_buddy_space+0x26>
  80201a:	b8 00 00 00 00       	mov    $0x0,%eax
  80201f:	eb 22                	jmp    802043 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802021:	83 ec 0c             	sub    $0xc,%esp
  802024:	ff 75 f4             	pushl  -0xc(%ebp)
  802027:	e8 7e fe ff ff       	call   801eaa <ugetindex>
  80202c:	83 c4 10             	add    $0x10,%esp
  80202f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802035:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  80203c:	01 00 00 00 
	return va;
  802040:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802043:	c9                   	leave  
  802044:	c3                   	ret    

00802045 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802045:	55                   	push   %ebp
  802046:	89 e5                	mov    %esp,%ebp
  802048:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  80204b:	8b 45 08             	mov    0x8(%ebp),%eax
  80204e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802051:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802054:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802059:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80205c:	ff 75 08             	pushl  0x8(%ebp)
  80205f:	e8 46 fe ff ff       	call   801eaa <ugetindex>
  802064:	83 c4 04             	add    $0x4,%esp
  802067:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  80206a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80206d:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  802074:	00 00 00 00 
	free(va);
  802078:	83 ec 0c             	sub    $0xc,%esp
  80207b:	ff 75 08             	pushl  0x8(%ebp)
  80207e:	e8 50 02 00 00       	call   8022d3 <free>
  802083:	83 c4 10             	add    $0x10,%esp
}
  802086:	90                   	nop
  802087:	c9                   	leave  
  802088:	c3                   	ret    

00802089 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802089:	55                   	push   %ebp
  80208a:	89 e5                	mov    %esp,%ebp
  80208c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80208f:	e8 d7 fd ff ff       	call   801e6b <uheap_init>
	if (size == 0) return NULL ;
  802094:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802098:	75 0a                	jne    8020a4 <malloc+0x1b>
  80209a:	b8 00 00 00 00       	mov    $0x0,%eax
  80209f:	e9 2d 02 00 00       	jmp    8022d1 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8020a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a7:	83 c0 0a             	add    $0xa,%eax
  8020aa:	3d 00 08 00 00       	cmp    $0x800,%eax
  8020af:	77 13                	ja     8020c4 <malloc+0x3b>
  8020b1:	83 ec 0c             	sub    $0xc,%esp
  8020b4:	ff 75 08             	pushl  0x8(%ebp)
  8020b7:	e8 66 0c 00 00       	call   802d22 <alloc_block>
  8020bc:	83 c4 10             	add    $0x10,%esp
  8020bf:	e9 0d 02 00 00       	jmp    8022d1 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8020c4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8020ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020d1:	01 d0                	add    %edx,%eax
  8020d3:	48                   	dec    %eax
  8020d4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020da:	ba 00 00 00 00       	mov    $0x0,%edx
  8020df:	f7 75 ec             	divl   -0x14(%ebp)
  8020e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e5:	29 d0                	sub    %edx,%eax
  8020e7:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8020ea:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8020f1:	76 0a                	jbe    8020fd <malloc+0x74>
  8020f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8020f8:	e9 d4 01 00 00       	jmp    8022d1 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8020fd:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802104:	a1 08 50 80 00       	mov    0x805008,%eax
  802109:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80210c:	eb 4b                	jmp    802159 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80210e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802111:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802118:	3b 45 08             	cmp    0x8(%ebp),%eax
  80211b:	75 08                	jne    802125 <malloc+0x9c>
			mx = cur;
  80211d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802120:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802123:	eb 3d                	jmp    802162 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802125:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80212c:	74 18                	je     802146 <malloc+0xbd>
  80212e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802131:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802142:	39 c2                	cmp    %eax,%edx
  802144:	73 06                	jae    80214c <malloc+0xc3>
  802146:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802149:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80214c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802156:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802159:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802160:	75 ac                	jne    80210e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802162:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802169:	0f 84 a3 00 00 00    	je     802212 <malloc+0x189>
  80216f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802172:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802179:	3b 45 08             	cmp    0x8(%ebp),%eax
  80217c:	0f 86 90 00 00 00    	jbe    802212 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  802182:	83 ec 0c             	sub    $0xc,%esp
  802185:	ff 75 f0             	pushl  -0x10(%ebp)
  802188:	e8 3c fd ff ff       	call   801ec9 <ugetaddr>
  80218d:	83 c4 10             	add    $0x10,%esp
  802190:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802193:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802196:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80219d:	2b 45 08             	sub    0x8(%ebp),%eax
  8021a0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	c1 e8 0c             	shr    $0xc,%eax
  8021a9:	89 c2                	mov    %eax,%edx
  8021ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ae:	01 d0                	add    %edx,%eax
  8021b0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8021b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b6:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8021bd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8021c0:	83 ec 0c             	sub    $0xc,%esp
  8021c3:	ff 75 f0             	pushl  -0x10(%ebp)
  8021c6:	e8 0e fd ff ff       	call   801ed9 <uremgap>
  8021cb:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8021d4:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  8021db:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021e1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  8021e8:	83 ec 08             	sub    $0x8,%esp
  8021eb:	ff 75 dc             	pushl  -0x24(%ebp)
  8021ee:	ff 75 d8             	pushl  -0x28(%ebp)
  8021f1:	e8 7f fd ff ff       	call   801f75 <uaddgap>
  8021f6:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021f9:	83 ec 08             	sub    $0x8,%esp
  8021fc:	ff 75 08             	pushl  0x8(%ebp)
  8021ff:	ff 75 e4             	pushl  -0x1c(%ebp)
  802202:	e8 45 0a 00 00       	call   802c4c <sys_allocate_user_mem>
  802207:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80220a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80220d:	e9 bf 00 00 00       	jmp    8022d1 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802212:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802219:	74 51                	je     80226c <malloc+0x1e3>
  80221b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802225:	3b 45 08             	cmp    0x8(%ebp),%eax
  802228:	75 42                	jne    80226c <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80222a:	83 ec 0c             	sub    $0xc,%esp
  80222d:	ff 75 f0             	pushl  -0x10(%ebp)
  802230:	e8 94 fc ff ff       	call   801ec9 <ugetaddr>
  802235:	83 c4 10             	add    $0x10,%esp
  802238:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80223b:	83 ec 0c             	sub    $0xc,%esp
  80223e:	ff 75 f0             	pushl  -0x10(%ebp)
  802241:	e8 93 fc ff ff       	call   801ed9 <uremgap>
  802246:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802249:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224c:	8b 55 08             	mov    0x8(%ebp),%edx
  80224f:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802256:	83 ec 08             	sub    $0x8,%esp
  802259:	ff 75 08             	pushl  0x8(%ebp)
  80225c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80225f:	e8 e8 09 00 00       	call   802c4c <sys_allocate_user_mem>
  802264:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802267:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80226a:	eb 65                	jmp    8022d1 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80226c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802271:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802276:	29 c2                	sub    %eax,%edx
  802278:	89 d0                	mov    %edx,%eax
  80227a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80227d:	73 07                	jae    802286 <malloc+0x1fd>
  80227f:	b8 00 00 00 00       	mov    $0x0,%eax
  802284:	eb 4b                	jmp    8022d1 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802286:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80228b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80228e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802291:	83 ec 0c             	sub    $0xc,%esp
  802294:	50                   	push   %eax
  802295:	e8 10 fc ff ff       	call   801eaa <ugetindex>
  80229a:	83 c4 10             	add    $0x10,%esp
  80229d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8022a0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022a3:	8b 55 08             	mov    0x8(%ebp),%edx
  8022a6:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  8022ad:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8022b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b6:	01 d0                	add    %edx,%eax
  8022b8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8022bd:	83 ec 08             	sub    $0x8,%esp
  8022c0:	ff 75 08             	pushl  0x8(%ebp)
  8022c3:	ff 75 d0             	pushl  -0x30(%ebp)
  8022c6:	e8 81 09 00 00       	call   802c4c <sys_allocate_user_mem>
  8022cb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8022ce:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8022d1:	c9                   	leave  
  8022d2:	c3                   	ret    

008022d3 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8022d3:	55                   	push   %ebp
  8022d4:	89 e5                	mov    %esp,%ebp
  8022d6:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e2:	85 c0                	test   %eax,%eax
  8022e4:	0f 89 fd 01 00 00    	jns    8024e7 <free+0x214>
  8022ea:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022ef:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022f2:	0f 83 ef 01 00 00    	jae    8024e7 <free+0x214>
  8022f8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022fc:	0f 84 e5 01 00 00    	je     8024e7 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802302:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802305:	50                   	push   %eax
  802306:	e8 9f fb ff ff       	call   801eaa <ugetindex>
  80230b:	83 c4 04             	add    $0x4,%esp
  80230e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802311:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802314:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80231b:	85 c0                	test   %eax,%eax
  80231d:	74 13                	je     802332 <free+0x5f>
		free_block(virtual_address);
  80231f:	83 ec 0c             	sub    $0xc,%esp
  802322:	ff 75 08             	pushl  0x8(%ebp)
  802325:	e8 ae 0e 00 00       	call   8031d8 <free_block>
  80232a:	83 c4 10             	add    $0x10,%esp
		return;
  80232d:	e9 b9 01 00 00       	jmp    8024eb <free+0x218>
	}
	uint32 size = usz[index];
  802332:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802335:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80233c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80233f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802342:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802345:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80234c:	a1 08 50 80 00       	mov    0x805008,%eax
  802351:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802354:	eb 1b                	jmp    802371 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802356:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802359:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80235c:	73 1e                	jae    80237c <free+0xa9>
  80235e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802361:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802364:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802367:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80236e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802371:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802378:	75 dc                	jne    802356 <free+0x83>
  80237a:	eb 01                	jmp    80237d <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80237c:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80237d:	83 ec 08             	sub    $0x8,%esp
  802380:	ff 75 e0             	pushl  -0x20(%ebp)
  802383:	ff 75 f0             	pushl  -0x10(%ebp)
  802386:	e8 ea fb ff ff       	call   801f75 <uaddgap>
  80238b:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80238e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802391:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802398:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80239b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8023a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8023a8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8023af:	74 55                	je     802406 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8023b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b4:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023bb:	c1 e8 0c             	shr    $0xc,%eax
  8023be:	89 c2                	mov    %eax,%edx
  8023c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c3:	01 d0                	add    %edx,%eax
  8023c5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8023c8:	75 3c                	jne    802406 <free+0x133>
			usz[cur] += usz[nxt];
  8023ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cd:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8023d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023d7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023de:	01 c2                	add    %eax,%edx
  8023e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8023ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023ed:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8023f4:	00 00 00 00 
			uremgap(nxt);
  8023f8:	83 ec 0c             	sub    $0xc,%esp
  8023fb:	ff 75 dc             	pushl  -0x24(%ebp)
  8023fe:	e8 d6 fa ff ff       	call   801ed9 <uremgap>
  802403:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802406:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80240d:	74 5b                	je     80246a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80240f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802412:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802419:	c1 e8 0c             	shr    $0xc,%eax
  80241c:	89 c2                	mov    %eax,%edx
  80241e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802421:	01 d0                	add    %edx,%eax
  802423:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802426:	75 42                	jne    80246a <free+0x197>
			usz[prv] += usz[cur];
  802428:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80242b:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802432:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802435:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80243c:	01 c2                	add    %eax,%edx
  80243e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802441:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802448:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80244b:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802452:	00 00 00 00 
			uremgap(cur);
  802456:	83 ec 0c             	sub    $0xc,%esp
  802459:	ff 75 e0             	pushl  -0x20(%ebp)
  80245c:	e8 78 fa ff ff       	call   801ed9 <uremgap>
  802461:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802464:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802467:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80246a:	83 ec 08             	sub    $0x8,%esp
  80246d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802470:	ff 75 ec             	pushl  -0x14(%ebp)
  802473:	e8 b8 07 00 00       	call   802c30 <sys_free_user_mem>
  802478:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80247b:	eb 5c                	jmp    8024d9 <free+0x206>
		uint32 tmp = ULastGap;
  80247d:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802482:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802485:	83 ec 0c             	sub    $0xc,%esp
  802488:	ff 75 d4             	pushl  -0x2c(%ebp)
  80248b:	e8 39 fa ff ff       	call   801ec9 <ugetaddr>
  802490:	83 c4 10             	add    $0x10,%esp
  802493:	89 c2                	mov    %eax,%edx
  802495:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802498:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80249f:	01 c2                	add    %eax,%edx
  8024a1:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8024a6:	39 c2                	cmp    %eax,%edx
  8024a8:	75 40                	jne    8024ea <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8024aa:	83 ec 0c             	sub    $0xc,%esp
  8024ad:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024b0:	e8 14 fa ff ff       	call   801ec9 <ugetaddr>
  8024b5:	83 c4 10             	add    $0x10,%esp
  8024b8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8024bd:	83 ec 0c             	sub    $0xc,%esp
  8024c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024c3:	e8 11 fa ff ff       	call   801ed9 <uremgap>
  8024c8:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8024cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ce:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8024d5:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024d9:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024de:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024e3:	75 98                	jne    80247d <free+0x1aa>
  8024e5:	eb 04                	jmp    8024eb <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024e7:	90                   	nop
  8024e8:	eb 01                	jmp    8024eb <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024ea:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024eb:	c9                   	leave  
  8024ec:	c3                   	ret    

008024ed <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024ed:	55                   	push   %ebp
  8024ee:	89 e5                	mov    %esp,%ebp
  8024f0:	83 ec 38             	sub    $0x38,%esp
  8024f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f6:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024f9:	e8 6d f9 ff ff       	call   801e6b <uheap_init>
	if (size == 0) return NULL ;
  8024fe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802502:	75 0a                	jne    80250e <smalloc+0x21>
  802504:	b8 00 00 00 00       	mov    $0x0,%eax
  802509:	e9 93 00 00 00       	jmp    8025a1 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80250e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802515:	8b 55 0c             	mov    0xc(%ebp),%edx
  802518:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80251b:	01 d0                	add    %edx,%eax
  80251d:	48                   	dec    %eax
  80251e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802521:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802524:	ba 00 00 00 00       	mov    $0x0,%edx
  802529:	f7 75 f4             	divl   -0xc(%ebp)
  80252c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252f:	29 d0                	sub    %edx,%eax
  802531:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802534:	83 ec 0c             	sub    $0xc,%esp
  802537:	ff 75 ec             	pushl  -0x14(%ebp)
  80253a:	e8 4a fb ff ff       	call   802089 <malloc>
  80253f:	83 c4 10             	add    $0x10,%esp
  802542:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802545:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802549:	75 07                	jne    802552 <smalloc+0x65>
  80254b:	b8 00 00 00 00       	mov    $0x0,%eax
  802550:	eb 4f                	jmp    8025a1 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802552:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802556:	ff 75 e8             	pushl  -0x18(%ebp)
  802559:	50                   	push   %eax
  80255a:	ff 75 0c             	pushl  0xc(%ebp)
  80255d:	ff 75 08             	pushl  0x8(%ebp)
  802560:	e8 87 03 00 00       	call   8028ec <sys_create_shared_object>
  802565:	83 c4 10             	add    $0x10,%esp
  802568:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80256b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80256f:	7f 15                	jg     802586 <smalloc+0x99>
		free(va);
  802571:	83 ec 0c             	sub    $0xc,%esp
  802574:	ff 75 e8             	pushl  -0x18(%ebp)
  802577:	e8 57 fd ff ff       	call   8022d3 <free>
  80257c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80257f:	b8 00 00 00 00       	mov    $0x0,%eax
  802584:	eb 1b                	jmp    8025a1 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802586:	83 ec 0c             	sub    $0xc,%esp
  802589:	ff 75 e8             	pushl  -0x18(%ebp)
  80258c:	e8 19 f9 ff ff       	call   801eaa <ugetindex>
  802591:	83 c4 10             	add    $0x10,%esp
  802594:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802597:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80259e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8025a1:	c9                   	leave  
  8025a2:	c3                   	ret    

008025a3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025a3:	55                   	push   %ebp
  8025a4:	89 e5                	mov    %esp,%ebp
  8025a6:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025a9:	e8 bd f8 ff ff       	call   801e6b <uheap_init>
	//==============================================================
	int size = 0;
  8025ae:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8025b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b8:	83 ec 04             	sub    $0x4,%esp
  8025bb:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8025be:	52                   	push   %edx
  8025bf:	ff 75 0c             	pushl  0xc(%ebp)
  8025c2:	50                   	push   %eax
  8025c3:	e8 4e 03 00 00       	call   802916 <sys_get_share_info>
  8025c8:	83 c4 10             	add    $0x10,%esp
  8025cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8025ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8025d2:	7f 0a                	jg     8025de <sget+0x3b>
  8025d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8025d9:	e9 91 00 00 00       	jmp    80266f <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8025de:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8025e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025e8:	89 c2                	mov    %eax,%edx
  8025ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ed:	01 d0                	add    %edx,%eax
  8025ef:	48                   	dec    %eax
  8025f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f6:	ba 00 00 00 00       	mov    $0x0,%edx
  8025fb:	f7 75 f0             	divl   -0x10(%ebp)
  8025fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802601:	29 d0                	sub    %edx,%eax
  802603:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802606:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802609:	83 ec 0c             	sub    $0xc,%esp
  80260c:	50                   	push   %eax
  80260d:	e8 77 fa ff ff       	call   802089 <malloc>
  802612:	83 c4 10             	add    $0x10,%esp
  802615:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802618:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80261c:	75 07                	jne    802625 <sget+0x82>
  80261e:	b8 00 00 00 00       	mov    $0x0,%eax
  802623:	eb 4a                	jmp    80266f <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802625:	83 ec 08             	sub    $0x8,%esp
  802628:	ff 75 e8             	pushl  -0x18(%ebp)
  80262b:	ff 75 f4             	pushl  -0xc(%ebp)
  80262e:	e8 01 03 00 00       	call   802934 <sys_get_shared_object>
  802633:	83 c4 10             	add    $0x10,%esp
  802636:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802639:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80263d:	74 15                	je     802654 <sget+0xb1>
		free(va);
  80263f:	83 ec 0c             	sub    $0xc,%esp
  802642:	ff 75 e8             	pushl  -0x18(%ebp)
  802645:	e8 89 fc ff ff       	call   8022d3 <free>
  80264a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80264d:	b8 00 00 00 00       	mov    $0x0,%eax
  802652:	eb 1b                	jmp    80266f <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802654:	83 ec 0c             	sub    $0xc,%esp
  802657:	ff 75 e8             	pushl  -0x18(%ebp)
  80265a:	e8 4b f8 ff ff       	call   801eaa <ugetindex>
  80265f:	83 c4 10             	add    $0x10,%esp
  802662:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802665:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80266c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
  802674:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802677:	8b 45 08             	mov    0x8(%ebp),%eax
  80267a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80267d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802680:	85 c0                	test   %eax,%eax
  802682:	79 6b                	jns    8026ef <sfree+0x7e>
  802684:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802689:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80268c:	73 61                	jae    8026ef <sfree+0x7e>
  80268e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802691:	25 ff 0f 00 00       	and    $0xfff,%eax
  802696:	85 c0                	test   %eax,%eax
  802698:	75 55                	jne    8026ef <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80269a:	ff 75 08             	pushl  0x8(%ebp)
  80269d:	e8 08 f8 ff ff       	call   801eaa <ugetindex>
  8026a2:	83 c4 04             	add    $0x4,%esp
  8026a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8026a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ab:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8026b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026b5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8026b9:	74 37                	je     8026f2 <sfree+0x81>
  8026bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026be:	83 ec 08             	sub    $0x8,%esp
  8026c1:	ff 75 08             	pushl  0x8(%ebp)
  8026c4:	50                   	push   %eax
  8026c5:	e8 87 02 00 00       	call   802951 <sys_delete_shared_object>
  8026ca:	83 c4 10             	add    $0x10,%esp
  8026cd:	85 c0                	test   %eax,%eax
  8026cf:	75 21                	jne    8026f2 <sfree+0x81>
	Shared_ID[i]=0;
  8026d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d4:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8026db:	00 00 00 00 
	free(virtual_address);
  8026df:	83 ec 0c             	sub    $0xc,%esp
  8026e2:	ff 75 08             	pushl  0x8(%ebp)
  8026e5:	e8 e9 fb ff ff       	call   8022d3 <free>
  8026ea:	83 c4 10             	add    $0x10,%esp
  8026ed:	eb 04                	jmp    8026f3 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8026ef:	90                   	nop
  8026f0:	eb 01                	jmp    8026f3 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026f2:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8026f3:	c9                   	leave  
  8026f4:	c3                   	ret    

008026f5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8026f5:	55                   	push   %ebp
  8026f6:	89 e5                	mov    %esp,%ebp
  8026f8:	57                   	push   %edi
  8026f9:	56                   	push   %esi
  8026fa:	53                   	push   %ebx
  8026fb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8026fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802701:	8b 55 0c             	mov    0xc(%ebp),%edx
  802704:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802707:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80270a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80270d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802710:	cd 30                	int    $0x30
  802712:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802715:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802718:	83 c4 10             	add    $0x10,%esp
  80271b:	5b                   	pop    %ebx
  80271c:	5e                   	pop    %esi
  80271d:	5f                   	pop    %edi
  80271e:	5d                   	pop    %ebp
  80271f:	c3                   	ret    

00802720 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
  802723:	83 ec 04             	sub    $0x4,%esp
  802726:	8b 45 10             	mov    0x10(%ebp),%eax
  802729:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80272c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80272f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802733:	8b 45 08             	mov    0x8(%ebp),%eax
  802736:	6a 00                	push   $0x0
  802738:	51                   	push   %ecx
  802739:	52                   	push   %edx
  80273a:	ff 75 0c             	pushl  0xc(%ebp)
  80273d:	50                   	push   %eax
  80273e:	6a 00                	push   $0x0
  802740:	e8 b0 ff ff ff       	call   8026f5 <syscall>
  802745:	83 c4 18             	add    $0x18,%esp
}
  802748:	90                   	nop
  802749:	c9                   	leave  
  80274a:	c3                   	ret    

0080274b <sys_cgetc>:

int
sys_cgetc(void)
{
  80274b:	55                   	push   %ebp
  80274c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 02                	push   $0x2
  80275a:	e8 96 ff ff ff       	call   8026f5 <syscall>
  80275f:	83 c4 18             	add    $0x18,%esp
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 03                	push   $0x3
  802773:	e8 7d ff ff ff       	call   8026f5 <syscall>
  802778:	83 c4 18             	add    $0x18,%esp
}
  80277b:	90                   	nop
  80277c:	c9                   	leave  
  80277d:	c3                   	ret    

0080277e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80277e:	55                   	push   %ebp
  80277f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 04                	push   $0x4
  80278d:	e8 63 ff ff ff       	call   8026f5 <syscall>
  802792:	83 c4 18             	add    $0x18,%esp
}
  802795:	90                   	nop
  802796:	c9                   	leave  
  802797:	c3                   	ret    

00802798 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80279b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80279e:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 00                	push   $0x0
  8027a7:	52                   	push   %edx
  8027a8:	50                   	push   %eax
  8027a9:	6a 08                	push   $0x8
  8027ab:	e8 45 ff ff ff       	call   8026f5 <syscall>
  8027b0:	83 c4 18             	add    $0x18,%esp
}
  8027b3:	c9                   	leave  
  8027b4:	c3                   	ret    

008027b5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
  8027b8:	56                   	push   %esi
  8027b9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8027ba:	8b 75 18             	mov    0x18(%ebp),%esi
  8027bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027c0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	56                   	push   %esi
  8027ca:	53                   	push   %ebx
  8027cb:	51                   	push   %ecx
  8027cc:	52                   	push   %edx
  8027cd:	50                   	push   %eax
  8027ce:	6a 09                	push   $0x9
  8027d0:	e8 20 ff ff ff       	call   8026f5 <syscall>
  8027d5:	83 c4 18             	add    $0x18,%esp
}
  8027d8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027db:	5b                   	pop    %ebx
  8027dc:	5e                   	pop    %esi
  8027dd:	5d                   	pop    %ebp
  8027de:	c3                   	ret    

008027df <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8027df:	55                   	push   %ebp
  8027e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	ff 75 08             	pushl  0x8(%ebp)
  8027ed:	6a 0a                	push   $0xa
  8027ef:	e8 01 ff ff ff       	call   8026f5 <syscall>
  8027f4:	83 c4 18             	add    $0x18,%esp
}
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 00                	push   $0x0
  802802:	ff 75 0c             	pushl  0xc(%ebp)
  802805:	ff 75 08             	pushl  0x8(%ebp)
  802808:	6a 0b                	push   $0xb
  80280a:	e8 e6 fe ff ff       	call   8026f5 <syscall>
  80280f:	83 c4 18             	add    $0x18,%esp
}
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 0c                	push   $0xc
  802823:	e8 cd fe ff ff       	call   8026f5 <syscall>
  802828:	83 c4 18             	add    $0x18,%esp
}
  80282b:	c9                   	leave  
  80282c:	c3                   	ret    

0080282d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80282d:	55                   	push   %ebp
  80282e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	6a 0d                	push   $0xd
  80283c:	e8 b4 fe ff ff       	call   8026f5 <syscall>
  802841:	83 c4 18             	add    $0x18,%esp
}
  802844:	c9                   	leave  
  802845:	c3                   	ret    

00802846 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802846:	55                   	push   %ebp
  802847:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	6a 0e                	push   $0xe
  802855:	e8 9b fe ff ff       	call   8026f5 <syscall>
  80285a:	83 c4 18             	add    $0x18,%esp
}
  80285d:	c9                   	leave  
  80285e:	c3                   	ret    

0080285f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80285f:	55                   	push   %ebp
  802860:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802862:	6a 00                	push   $0x0
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	6a 0f                	push   $0xf
  80286e:	e8 82 fe ff ff       	call   8026f5 <syscall>
  802873:	83 c4 18             	add    $0x18,%esp
}
  802876:	c9                   	leave  
  802877:	c3                   	ret    

00802878 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802878:	55                   	push   %ebp
  802879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80287b:	6a 00                	push   $0x0
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	ff 75 08             	pushl  0x8(%ebp)
  802886:	6a 10                	push   $0x10
  802888:	e8 68 fe ff ff       	call   8026f5 <syscall>
  80288d:	83 c4 18             	add    $0x18,%esp
}
  802890:	c9                   	leave  
  802891:	c3                   	ret    

00802892 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802892:	55                   	push   %ebp
  802893:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802895:	6a 00                	push   $0x0
  802897:	6a 00                	push   $0x0
  802899:	6a 00                	push   $0x0
  80289b:	6a 00                	push   $0x0
  80289d:	6a 00                	push   $0x0
  80289f:	6a 11                	push   $0x11
  8028a1:	e8 4f fe ff ff       	call   8026f5 <syscall>
  8028a6:	83 c4 18             	add    $0x18,%esp
}
  8028a9:	90                   	nop
  8028aa:	c9                   	leave  
  8028ab:	c3                   	ret    

008028ac <sys_cputc>:

void
sys_cputc(const char c)
{
  8028ac:	55                   	push   %ebp
  8028ad:	89 e5                	mov    %esp,%ebp
  8028af:	83 ec 04             	sub    $0x4,%esp
  8028b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8028b8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	6a 00                	push   $0x0
  8028c2:	6a 00                	push   $0x0
  8028c4:	50                   	push   %eax
  8028c5:	6a 01                	push   $0x1
  8028c7:	e8 29 fe ff ff       	call   8026f5 <syscall>
  8028cc:	83 c4 18             	add    $0x18,%esp
}
  8028cf:	90                   	nop
  8028d0:	c9                   	leave  
  8028d1:	c3                   	ret    

008028d2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8028d2:	55                   	push   %ebp
  8028d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8028d5:	6a 00                	push   $0x0
  8028d7:	6a 00                	push   $0x0
  8028d9:	6a 00                	push   $0x0
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 14                	push   $0x14
  8028e1:	e8 0f fe ff ff       	call   8026f5 <syscall>
  8028e6:	83 c4 18             	add    $0x18,%esp
}
  8028e9:	90                   	nop
  8028ea:	c9                   	leave  
  8028eb:	c3                   	ret    

008028ec <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8028ec:	55                   	push   %ebp
  8028ed:	89 e5                	mov    %esp,%ebp
  8028ef:	83 ec 04             	sub    $0x4,%esp
  8028f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8028f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8028f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028fb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802902:	6a 00                	push   $0x0
  802904:	51                   	push   %ecx
  802905:	52                   	push   %edx
  802906:	ff 75 0c             	pushl  0xc(%ebp)
  802909:	50                   	push   %eax
  80290a:	6a 15                	push   $0x15
  80290c:	e8 e4 fd ff ff       	call   8026f5 <syscall>
  802911:	83 c4 18             	add    $0x18,%esp
}
  802914:	c9                   	leave  
  802915:	c3                   	ret    

00802916 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802916:	55                   	push   %ebp
  802917:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802919:	8b 55 10             	mov    0x10(%ebp),%edx
  80291c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	52                   	push   %edx
  802924:	50                   	push   %eax
  802925:	ff 75 08             	pushl  0x8(%ebp)
  802928:	6a 16                	push   $0x16
  80292a:	e8 c6 fd ff ff       	call   8026f5 <syscall>
  80292f:	83 c4 18             	add    $0x18,%esp
}
  802932:	c9                   	leave  
  802933:	c3                   	ret    

00802934 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802934:	55                   	push   %ebp
  802935:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802937:	8b 55 0c             	mov    0xc(%ebp),%edx
  80293a:	8b 45 08             	mov    0x8(%ebp),%eax
  80293d:	6a 00                	push   $0x0
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	52                   	push   %edx
  802944:	50                   	push   %eax
  802945:	6a 17                	push   $0x17
  802947:	e8 a9 fd ff ff       	call   8026f5 <syscall>
  80294c:	83 c4 18             	add    $0x18,%esp
}
  80294f:	c9                   	leave  
  802950:	c3                   	ret    

00802951 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802951:	55                   	push   %ebp
  802952:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802954:	8b 55 0c             	mov    0xc(%ebp),%edx
  802957:	8b 45 08             	mov    0x8(%ebp),%eax
  80295a:	6a 00                	push   $0x0
  80295c:	6a 00                	push   $0x0
  80295e:	6a 00                	push   $0x0
  802960:	52                   	push   %edx
  802961:	50                   	push   %eax
  802962:	6a 18                	push   $0x18
  802964:	e8 8c fd ff ff       	call   8026f5 <syscall>
  802969:	83 c4 18             	add    $0x18,%esp
}
  80296c:	c9                   	leave  
  80296d:	c3                   	ret    

0080296e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80296e:	55                   	push   %ebp
  80296f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802971:	8b 45 08             	mov    0x8(%ebp),%eax
  802974:	6a 00                	push   $0x0
  802976:	ff 75 14             	pushl  0x14(%ebp)
  802979:	ff 75 10             	pushl  0x10(%ebp)
  80297c:	ff 75 0c             	pushl  0xc(%ebp)
  80297f:	50                   	push   %eax
  802980:	6a 19                	push   $0x19
  802982:	e8 6e fd ff ff       	call   8026f5 <syscall>
  802987:	83 c4 18             	add    $0x18,%esp
}
  80298a:	c9                   	leave  
  80298b:	c3                   	ret    

0080298c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80298c:	55                   	push   %ebp
  80298d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80298f:	8b 45 08             	mov    0x8(%ebp),%eax
  802992:	6a 00                	push   $0x0
  802994:	6a 00                	push   $0x0
  802996:	6a 00                	push   $0x0
  802998:	6a 00                	push   $0x0
  80299a:	50                   	push   %eax
  80299b:	6a 1a                	push   $0x1a
  80299d:	e8 53 fd ff ff       	call   8026f5 <syscall>
  8029a2:	83 c4 18             	add    $0x18,%esp
}
  8029a5:	90                   	nop
  8029a6:	c9                   	leave  
  8029a7:	c3                   	ret    

008029a8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8029a8:	55                   	push   %ebp
  8029a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8029ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	6a 00                	push   $0x0
  8029b4:	6a 00                	push   $0x0
  8029b6:	50                   	push   %eax
  8029b7:	6a 1b                	push   $0x1b
  8029b9:	e8 37 fd ff ff       	call   8026f5 <syscall>
  8029be:	83 c4 18             	add    $0x18,%esp
}
  8029c1:	c9                   	leave  
  8029c2:	c3                   	ret    

008029c3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8029c3:	55                   	push   %ebp
  8029c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8029c6:	6a 00                	push   $0x0
  8029c8:	6a 00                	push   $0x0
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 05                	push   $0x5
  8029d2:	e8 1e fd ff ff       	call   8026f5 <syscall>
  8029d7:	83 c4 18             	add    $0x18,%esp
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8029df:	6a 00                	push   $0x0
  8029e1:	6a 00                	push   $0x0
  8029e3:	6a 00                	push   $0x0
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 06                	push   $0x6
  8029eb:	e8 05 fd ff ff       	call   8026f5 <syscall>
  8029f0:	83 c4 18             	add    $0x18,%esp
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	6a 07                	push   $0x7
  802a04:	e8 ec fc ff ff       	call   8026f5 <syscall>
  802a09:	83 c4 18             	add    $0x18,%esp
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <sys_exit_env>:


void sys_exit_env(void)
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	6a 00                	push   $0x0
  802a19:	6a 00                	push   $0x0
  802a1b:	6a 1c                	push   $0x1c
  802a1d:	e8 d3 fc ff ff       	call   8026f5 <syscall>
  802a22:	83 c4 18             	add    $0x18,%esp
}
  802a25:	90                   	nop
  802a26:	c9                   	leave  
  802a27:	c3                   	ret    

00802a28 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802a28:	55                   	push   %ebp
  802a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802a2b:	6a 00                	push   $0x0
  802a2d:	6a 00                	push   $0x0
  802a2f:	ff 75 10             	pushl  0x10(%ebp)
  802a32:	ff 75 0c             	pushl  0xc(%ebp)
  802a35:	ff 75 08             	pushl  0x8(%ebp)
  802a38:	6a 13                	push   $0x13
  802a3a:	e8 b6 fc ff ff       	call   8026f5 <syscall>
  802a3f:	83 c4 18             	add    $0x18,%esp
	return ;
  802a42:	90                   	nop
}
  802a43:	c9                   	leave  
  802a44:	c3                   	ret    

00802a45 <sys_rcr2>:
uint32 sys_rcr2()
{
  802a45:	55                   	push   %ebp
  802a46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802a48:	6a 00                	push   $0x0
  802a4a:	6a 00                	push   $0x0
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 00                	push   $0x0
  802a52:	6a 1e                	push   $0x1e
  802a54:	e8 9c fc ff ff       	call   8026f5 <syscall>
  802a59:	83 c4 18             	add    $0x18,%esp
}
  802a5c:	c9                   	leave  
  802a5d:	c3                   	ret    

00802a5e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802a5e:	55                   	push   %ebp
  802a5f:	89 e5                	mov    %esp,%ebp
  802a61:	83 ec 04             	sub    $0x4,%esp
  802a64:	8b 45 08             	mov    0x8(%ebp),%eax
  802a67:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802a6a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802a6e:	6a 00                	push   $0x0
  802a70:	6a 00                	push   $0x0
  802a72:	6a 00                	push   $0x0
  802a74:	6a 00                	push   $0x0
  802a76:	50                   	push   %eax
  802a77:	6a 1f                	push   $0x1f
  802a79:	e8 77 fc ff ff       	call   8026f5 <syscall>
  802a7e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a81:	90                   	nop
}
  802a82:	c9                   	leave  
  802a83:	c3                   	ret    

00802a84 <rsttst>:
void rsttst()
{
  802a84:	55                   	push   %ebp
  802a85:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802a87:	6a 00                	push   $0x0
  802a89:	6a 00                	push   $0x0
  802a8b:	6a 00                	push   $0x0
  802a8d:	6a 00                	push   $0x0
  802a8f:	6a 00                	push   $0x0
  802a91:	6a 21                	push   $0x21
  802a93:	e8 5d fc ff ff       	call   8026f5 <syscall>
  802a98:	83 c4 18             	add    $0x18,%esp
	return ;
  802a9b:	90                   	nop
}
  802a9c:	c9                   	leave  
  802a9d:	c3                   	ret    

00802a9e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a9e:	55                   	push   %ebp
  802a9f:	89 e5                	mov    %esp,%ebp
  802aa1:	83 ec 04             	sub    $0x4,%esp
  802aa4:	8b 45 14             	mov    0x14(%ebp),%eax
  802aa7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802aaa:	8b 55 18             	mov    0x18(%ebp),%edx
  802aad:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802ab1:	52                   	push   %edx
  802ab2:	50                   	push   %eax
  802ab3:	ff 75 10             	pushl  0x10(%ebp)
  802ab6:	ff 75 0c             	pushl  0xc(%ebp)
  802ab9:	ff 75 08             	pushl  0x8(%ebp)
  802abc:	6a 20                	push   $0x20
  802abe:	e8 32 fc ff ff       	call   8026f5 <syscall>
  802ac3:	83 c4 18             	add    $0x18,%esp
	return ;
  802ac6:	90                   	nop
}
  802ac7:	c9                   	leave  
  802ac8:	c3                   	ret    

00802ac9 <chktst>:
void chktst(uint32 n)
{
  802ac9:	55                   	push   %ebp
  802aca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802acc:	6a 00                	push   $0x0
  802ace:	6a 00                	push   $0x0
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 00                	push   $0x0
  802ad4:	ff 75 08             	pushl  0x8(%ebp)
  802ad7:	6a 22                	push   $0x22
  802ad9:	e8 17 fc ff ff       	call   8026f5 <syscall>
  802ade:	83 c4 18             	add    $0x18,%esp
	return ;
  802ae1:	90                   	nop
}
  802ae2:	c9                   	leave  
  802ae3:	c3                   	ret    

00802ae4 <inctst>:

void inctst()
{
  802ae4:	55                   	push   %ebp
  802ae5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 00                	push   $0x0
  802aed:	6a 00                	push   $0x0
  802aef:	6a 00                	push   $0x0
  802af1:	6a 23                	push   $0x23
  802af3:	e8 fd fb ff ff       	call   8026f5 <syscall>
  802af8:	83 c4 18             	add    $0x18,%esp
	return ;
  802afb:	90                   	nop
}
  802afc:	c9                   	leave  
  802afd:	c3                   	ret    

00802afe <gettst>:
uint32 gettst()
{
  802afe:	55                   	push   %ebp
  802aff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802b01:	6a 00                	push   $0x0
  802b03:	6a 00                	push   $0x0
  802b05:	6a 00                	push   $0x0
  802b07:	6a 00                	push   $0x0
  802b09:	6a 00                	push   $0x0
  802b0b:	6a 24                	push   $0x24
  802b0d:	e8 e3 fb ff ff       	call   8026f5 <syscall>
  802b12:	83 c4 18             	add    $0x18,%esp
}
  802b15:	c9                   	leave  
  802b16:	c3                   	ret    

00802b17 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802b17:	55                   	push   %ebp
  802b18:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802b1a:	6a 00                	push   $0x0
  802b1c:	6a 00                	push   $0x0
  802b1e:	6a 00                	push   $0x0
  802b20:	6a 00                	push   $0x0
  802b22:	6a 00                	push   $0x0
  802b24:	6a 25                	push   $0x25
  802b26:	e8 ca fb ff ff       	call   8026f5 <syscall>
  802b2b:	83 c4 18             	add    $0x18,%esp
  802b2e:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802b33:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802b38:	c9                   	leave  
  802b39:	c3                   	ret    

00802b3a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802b3a:	55                   	push   %ebp
  802b3b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b40:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802b45:	6a 00                	push   $0x0
  802b47:	6a 00                	push   $0x0
  802b49:	6a 00                	push   $0x0
  802b4b:	6a 00                	push   $0x0
  802b4d:	ff 75 08             	pushl  0x8(%ebp)
  802b50:	6a 26                	push   $0x26
  802b52:	e8 9e fb ff ff       	call   8026f5 <syscall>
  802b57:	83 c4 18             	add    $0x18,%esp
	return ;
  802b5a:	90                   	nop
}
  802b5b:	c9                   	leave  
  802b5c:	c3                   	ret    

00802b5d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802b5d:	55                   	push   %ebp
  802b5e:	89 e5                	mov    %esp,%ebp
  802b60:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802b61:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b64:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6d:	6a 00                	push   $0x0
  802b6f:	53                   	push   %ebx
  802b70:	51                   	push   %ecx
  802b71:	52                   	push   %edx
  802b72:	50                   	push   %eax
  802b73:	6a 27                	push   $0x27
  802b75:	e8 7b fb ff ff       	call   8026f5 <syscall>
  802b7a:	83 c4 18             	add    $0x18,%esp
}
  802b7d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802b80:	c9                   	leave  
  802b81:	c3                   	ret    

00802b82 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802b82:	55                   	push   %ebp
  802b83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802b85:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b88:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8b:	6a 00                	push   $0x0
  802b8d:	6a 00                	push   $0x0
  802b8f:	6a 00                	push   $0x0
  802b91:	52                   	push   %edx
  802b92:	50                   	push   %eax
  802b93:	6a 28                	push   $0x28
  802b95:	e8 5b fb ff ff       	call   8026f5 <syscall>
  802b9a:	83 c4 18             	add    $0x18,%esp
}
  802b9d:	c9                   	leave  
  802b9e:	c3                   	ret    

00802b9f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b9f:	55                   	push   %ebp
  802ba0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802ba2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ba5:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bab:	6a 00                	push   $0x0
  802bad:	51                   	push   %ecx
  802bae:	ff 75 10             	pushl  0x10(%ebp)
  802bb1:	52                   	push   %edx
  802bb2:	50                   	push   %eax
  802bb3:	6a 29                	push   $0x29
  802bb5:	e8 3b fb ff ff       	call   8026f5 <syscall>
  802bba:	83 c4 18             	add    $0x18,%esp
}
  802bbd:	c9                   	leave  
  802bbe:	c3                   	ret    

00802bbf <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802bbf:	55                   	push   %ebp
  802bc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802bc2:	6a 00                	push   $0x0
  802bc4:	6a 00                	push   $0x0
  802bc6:	ff 75 10             	pushl  0x10(%ebp)
  802bc9:	ff 75 0c             	pushl  0xc(%ebp)
  802bcc:	ff 75 08             	pushl  0x8(%ebp)
  802bcf:	6a 12                	push   $0x12
  802bd1:	e8 1f fb ff ff       	call   8026f5 <syscall>
  802bd6:	83 c4 18             	add    $0x18,%esp
	return ;
  802bd9:	90                   	nop
}
  802bda:	c9                   	leave  
  802bdb:	c3                   	ret    

00802bdc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802bdc:	55                   	push   %ebp
  802bdd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802bdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  802be2:	8b 45 08             	mov    0x8(%ebp),%eax
  802be5:	6a 00                	push   $0x0
  802be7:	6a 00                	push   $0x0
  802be9:	6a 00                	push   $0x0
  802beb:	52                   	push   %edx
  802bec:	50                   	push   %eax
  802bed:	6a 2a                	push   $0x2a
  802bef:	e8 01 fb ff ff       	call   8026f5 <syscall>
  802bf4:	83 c4 18             	add    $0x18,%esp
	return;
  802bf7:	90                   	nop
}
  802bf8:	c9                   	leave  
  802bf9:	c3                   	ret    

00802bfa <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802bfa:	55                   	push   %ebp
  802bfb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802bfd:	6a 00                	push   $0x0
  802bff:	6a 00                	push   $0x0
  802c01:	6a 00                	push   $0x0
  802c03:	6a 00                	push   $0x0
  802c05:	6a 00                	push   $0x0
  802c07:	6a 2b                	push   $0x2b
  802c09:	e8 e7 fa ff ff       	call   8026f5 <syscall>
  802c0e:	83 c4 18             	add    $0x18,%esp
}
  802c11:	c9                   	leave  
  802c12:	c3                   	ret    

00802c13 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802c13:	55                   	push   %ebp
  802c14:	89 e5                	mov    %esp,%ebp
  802c16:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802c19:	83 ec 04             	sub    $0x4,%esp
  802c1c:	68 a8 42 80 00       	push   $0x8042a8
  802c21:	68 0a 01 00 00       	push   $0x10a
  802c26:	68 b8 42 80 00       	push   $0x8042b8
  802c2b:	e8 88 e0 ff ff       	call   800cb8 <_panic>

00802c30 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802c30:	55                   	push   %ebp
  802c31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802c33:	6a 00                	push   $0x0
  802c35:	6a 00                	push   $0x0
  802c37:	6a 00                	push   $0x0
  802c39:	ff 75 0c             	pushl  0xc(%ebp)
  802c3c:	ff 75 08             	pushl  0x8(%ebp)
  802c3f:	6a 33                	push   $0x33
  802c41:	e8 af fa ff ff       	call   8026f5 <syscall>
  802c46:	83 c4 18             	add    $0x18,%esp
	return;
  802c49:	90                   	nop
}
  802c4a:	c9                   	leave  
  802c4b:	c3                   	ret    

00802c4c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802c4c:	55                   	push   %ebp
  802c4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802c4f:	6a 00                	push   $0x0
  802c51:	6a 00                	push   $0x0
  802c53:	6a 00                	push   $0x0
  802c55:	ff 75 0c             	pushl  0xc(%ebp)
  802c58:	ff 75 08             	pushl  0x8(%ebp)
  802c5b:	6a 34                	push   $0x34
  802c5d:	e8 93 fa ff ff       	call   8026f5 <syscall>
  802c62:	83 c4 18             	add    $0x18,%esp
	return ;
  802c65:	90                   	nop
}
  802c66:	c9                   	leave  
  802c67:	c3                   	ret    

00802c68 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802c68:	55                   	push   %ebp
  802c69:	89 e5                	mov    %esp,%ebp
  802c6b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c6e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802c75:	eb 36                	jmp    802cad <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802c77:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c7a:	c1 e0 04             	shl    $0x4,%eax
  802c7d:	05 60 50 80 00       	add    $0x805060,%eax
  802c82:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8b:	c1 e0 04             	shl    $0x4,%eax
  802c8e:	05 64 50 80 00       	add    $0x805064,%eax
  802c93:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c9c:	c1 e0 04             	shl    $0x4,%eax
  802c9f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ca4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802caa:	ff 45 fc             	incl   -0x4(%ebp)
  802cad:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802cb1:	7e c4                	jle    802c77 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802cb3:	90                   	nop
  802cb4:	c9                   	leave  
  802cb5:	c3                   	ret    

00802cb6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802cb6:	55                   	push   %ebp
  802cb7:	89 e5                	mov    %esp,%ebp
  802cb9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802cbc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802cc3:	eb 24                	jmp    802ce9 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802cc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc8:	c1 e0 04             	shl    $0x4,%eax
  802ccb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cd0:	8b 00                	mov    (%eax),%eax
  802cd2:	83 ec 04             	sub    $0x4,%esp
  802cd5:	50                   	push   %eax
  802cd6:	ff 75 f4             	pushl  -0xc(%ebp)
  802cd9:	68 c8 42 80 00       	push   $0x8042c8
  802cde:	e8 a3 e2 ff ff       	call   800f86 <cprintf>
  802ce3:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ce6:	ff 45 f4             	incl   -0xc(%ebp)
  802ce9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802ced:	7e d6                	jle    802cc5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802cef:	90                   	nop
  802cf0:	c9                   	leave  
  802cf1:	c3                   	ret    

00802cf2 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802cf2:	55                   	push   %ebp
  802cf3:	89 e5                	mov    %esp,%ebp
  802cf5:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfb:	83 e8 0a             	sub    $0xa,%eax
  802cfe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802d01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d04:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802d07:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d0a:	8a 00                	mov    (%eax),%al
  802d0c:	0f b6 c0             	movzbl %al,%eax
  802d0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802d12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d15:	ba 01 00 00 00       	mov    $0x1,%edx
  802d1a:	88 c1                	mov    %al,%cl
  802d1c:	d3 e2                	shl    %cl,%edx
  802d1e:	89 d0                	mov    %edx,%eax

}
  802d20:	c9                   	leave  
  802d21:	c3                   	ret    

00802d22 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802d22:	55                   	push   %ebp
  802d23:	89 e5                	mov    %esp,%ebp
  802d25:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802d28:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d2c:	75 0a                	jne    802d38 <alloc_block+0x16>
  802d2e:	b8 00 00 00 00       	mov    $0x0,%eax
  802d33:	e9 9e 04 00 00       	jmp    8031d6 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802d38:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3b:	83 c0 0a             	add    $0xa,%eax
  802d3e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d41:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802d48:	eb 1e                	jmp    802d68 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802d4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d4d:	ba 01 00 00 00       	mov    $0x1,%edx
  802d52:	88 c1                	mov    %al,%cl
  802d54:	d3 e2                	shl    %cl,%edx
  802d56:	89 d0                	mov    %edx,%eax
  802d58:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802d5b:	72 08                	jb     802d65 <alloc_block+0x43>
			level=i;
  802d5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d60:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802d63:	eb 09                	jmp    802d6e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d65:	ff 45 f0             	incl   -0x10(%ebp)
  802d68:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802d6c:	7e dc                	jle    802d4a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802d6e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802d7b:	eb 23                	jmp    802da0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802d7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d80:	c1 e0 04             	shl    $0x4,%eax
  802d83:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d88:	8b 00                	mov    (%eax),%eax
  802d8a:	85 c0                	test   %eax,%eax
  802d8c:	74 0f                	je     802d9d <alloc_block+0x7b>
			found = 1;
  802d8e:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802d95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d98:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802d9b:	eb 09                	jmp    802da6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d9d:	ff 45 e4             	incl   -0x1c(%ebp)
  802da0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802da4:	7e d7                	jle    802d7d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802da6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802daa:	0f 85 4e 03 00 00    	jne    8030fe <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802db0:	e8 46 f2 ff ff       	call   801ffb <create_buddy_space>
  802db5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802db8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802dbc:	75 0a                	jne    802dc8 <alloc_block+0xa6>
  802dbe:	b8 00 00 00 00       	mov    $0x0,%eax
  802dc3:	e9 0e 04 00 00       	jmp    8031d6 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802dc8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802dcb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802dce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802dd1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802dd4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802dd7:	05 00 08 00 00       	add    $0x800,%eax
  802ddc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ddf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802de2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802de5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802de8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802dec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802def:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802df2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802df5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802df9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dfc:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802dff:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802e03:	75 14                	jne    802e19 <alloc_block+0xf7>
  802e05:	83 ec 04             	sub    $0x4,%esp
  802e08:	68 d8 42 80 00       	push   $0x8042d8
  802e0d:	6a 5a                	push   $0x5a
  802e0f:	68 fb 42 80 00       	push   $0x8042fb
  802e14:	e8 9f de ff ff       	call   800cb8 <_panic>
  802e19:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e22:	89 50 02             	mov    %edx,0x2(%eax)
  802e25:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e28:	8b 40 02             	mov    0x2(%eax),%eax
  802e2b:	85 c0                	test   %eax,%eax
  802e2d:	74 0d                	je     802e3c <alloc_block+0x11a>
  802e2f:	a1 10 51 80 00       	mov    0x805110,%eax
  802e34:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802e37:	89 50 06             	mov    %edx,0x6(%eax)
  802e3a:	eb 08                	jmp    802e44 <alloc_block+0x122>
  802e3c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e3f:	a3 14 51 80 00       	mov    %eax,0x805114
  802e44:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e47:	a3 10 51 80 00       	mov    %eax,0x805110
  802e4c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e4f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e56:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e5b:	40                   	inc    %eax
  802e5c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802e61:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e65:	75 14                	jne    802e7b <alloc_block+0x159>
  802e67:	83 ec 04             	sub    $0x4,%esp
  802e6a:	68 d8 42 80 00       	push   $0x8042d8
  802e6f:	6a 5b                	push   $0x5b
  802e71:	68 fb 42 80 00       	push   $0x8042fb
  802e76:	e8 3d de ff ff       	call   800cb8 <_panic>
  802e7b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e84:	89 50 02             	mov    %edx,0x2(%eax)
  802e87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e8a:	8b 40 02             	mov    0x2(%eax),%eax
  802e8d:	85 c0                	test   %eax,%eax
  802e8f:	74 0d                	je     802e9e <alloc_block+0x17c>
  802e91:	a1 10 51 80 00       	mov    0x805110,%eax
  802e96:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e99:	89 50 06             	mov    %edx,0x6(%eax)
  802e9c:	eb 08                	jmp    802ea6 <alloc_block+0x184>
  802e9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ea1:	a3 14 51 80 00       	mov    %eax,0x805114
  802ea6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ea9:	a3 10 51 80 00       	mov    %eax,0x805110
  802eae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802eb1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ebd:	40                   	inc    %eax
  802ebe:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802ec3:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802eca:	e9 2f 02 00 00       	jmp    8030fe <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802ecf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed2:	c1 e0 04             	shl    $0x4,%eax
  802ed5:	05 60 50 80 00       	add    $0x805060,%eax
  802eda:	8b 00                	mov    (%eax),%eax
  802edc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802edf:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ee3:	75 14                	jne    802ef9 <alloc_block+0x1d7>
  802ee5:	83 ec 04             	sub    $0x4,%esp
  802ee8:	68 13 43 80 00       	push   $0x804313
  802eed:	6a 62                	push   $0x62
  802eef:	68 fb 42 80 00       	push   $0x8042fb
  802ef4:	e8 bf dd ff ff       	call   800cb8 <_panic>
  802ef9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802efc:	8b 40 02             	mov    0x2(%eax),%eax
  802eff:	85 c0                	test   %eax,%eax
  802f01:	74 11                	je     802f14 <alloc_block+0x1f2>
  802f03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f06:	8b 40 02             	mov    0x2(%eax),%eax
  802f09:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f0c:	8b 52 06             	mov    0x6(%edx),%edx
  802f0f:	89 50 06             	mov    %edx,0x6(%eax)
  802f12:	eb 14                	jmp    802f28 <alloc_block+0x206>
  802f14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f17:	8b 40 06             	mov    0x6(%eax),%eax
  802f1a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f1d:	c1 e2 04             	shl    $0x4,%edx
  802f20:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f26:	89 02                	mov    %eax,(%edx)
  802f28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f2b:	8b 40 06             	mov    0x6(%eax),%eax
  802f2e:	85 c0                	test   %eax,%eax
  802f30:	74 11                	je     802f43 <alloc_block+0x221>
  802f32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f35:	8b 40 06             	mov    0x6(%eax),%eax
  802f38:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f3b:	8b 52 02             	mov    0x2(%edx),%edx
  802f3e:	89 50 02             	mov    %edx,0x2(%eax)
  802f41:	eb 14                	jmp    802f57 <alloc_block+0x235>
  802f43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f46:	8b 40 02             	mov    0x2(%eax),%eax
  802f49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f4c:	c1 e2 04             	shl    $0x4,%edx
  802f4f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f55:	89 02                	mov    %eax,(%edx)
  802f57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f5a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f61:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f64:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f6e:	c1 e0 04             	shl    $0x4,%eax
  802f71:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f76:	8b 00                	mov    (%eax),%eax
  802f78:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f7e:	c1 e0 04             	shl    $0x4,%eax
  802f81:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f86:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802f88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f8b:	48                   	dec    %eax
  802f8c:	ba 01 00 00 00       	mov    $0x1,%edx
  802f91:	88 c1                	mov    %al,%cl
  802f93:	d3 e2                	shl    %cl,%edx
  802f95:	89 d0                	mov    %edx,%eax
  802f97:	89 c2                	mov    %eax,%edx
  802f99:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f9c:	31 d0                	xor    %edx,%eax
  802f9e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802fa1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fa4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802fa7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802faa:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fad:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fb0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802fb2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fb5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802fb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fbc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802fc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fc9:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802fcb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802fcf:	75 14                	jne    802fe5 <alloc_block+0x2c3>
  802fd1:	83 ec 04             	sub    $0x4,%esp
  802fd4:	68 d8 42 80 00       	push   $0x8042d8
  802fd9:	6a 69                	push   $0x69
  802fdb:	68 fb 42 80 00       	push   $0x8042fb
  802fe0:	e8 d3 dc ff ff       	call   800cb8 <_panic>
  802fe5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe8:	48                   	dec    %eax
  802fe9:	c1 e0 04             	shl    $0x4,%eax
  802fec:	05 60 50 80 00       	add    $0x805060,%eax
  802ff1:	8b 10                	mov    (%eax),%edx
  802ff3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ff6:	89 50 02             	mov    %edx,0x2(%eax)
  802ff9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ffc:	8b 40 02             	mov    0x2(%eax),%eax
  802fff:	85 c0                	test   %eax,%eax
  803001:	74 16                	je     803019 <alloc_block+0x2f7>
  803003:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803006:	48                   	dec    %eax
  803007:	c1 e0 04             	shl    $0x4,%eax
  80300a:	05 60 50 80 00       	add    $0x805060,%eax
  80300f:	8b 00                	mov    (%eax),%eax
  803011:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803014:	89 50 06             	mov    %edx,0x6(%eax)
  803017:	eb 12                	jmp    80302b <alloc_block+0x309>
  803019:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80301c:	48                   	dec    %eax
  80301d:	c1 e0 04             	shl    $0x4,%eax
  803020:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803026:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803029:	89 02                	mov    %eax,(%edx)
  80302b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80302e:	48                   	dec    %eax
  80302f:	c1 e0 04             	shl    $0x4,%eax
  803032:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803038:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80303b:	89 02                	mov    %eax,(%edx)
  80303d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803040:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803047:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80304a:	48                   	dec    %eax
  80304b:	89 c2                	mov    %eax,%edx
  80304d:	c1 e2 04             	shl    $0x4,%edx
  803050:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803056:	8b 12                	mov    (%edx),%edx
  803058:	42                   	inc    %edx
  803059:	c1 e0 04             	shl    $0x4,%eax
  80305c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803061:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803063:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803067:	75 14                	jne    80307d <alloc_block+0x35b>
  803069:	83 ec 04             	sub    $0x4,%esp
  80306c:	68 d8 42 80 00       	push   $0x8042d8
  803071:	6a 6a                	push   $0x6a
  803073:	68 fb 42 80 00       	push   $0x8042fb
  803078:	e8 3b dc ff ff       	call   800cb8 <_panic>
  80307d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803080:	48                   	dec    %eax
  803081:	c1 e0 04             	shl    $0x4,%eax
  803084:	05 60 50 80 00       	add    $0x805060,%eax
  803089:	8b 10                	mov    (%eax),%edx
  80308b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80308e:	89 50 02             	mov    %edx,0x2(%eax)
  803091:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803094:	8b 40 02             	mov    0x2(%eax),%eax
  803097:	85 c0                	test   %eax,%eax
  803099:	74 16                	je     8030b1 <alloc_block+0x38f>
  80309b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80309e:	48                   	dec    %eax
  80309f:	c1 e0 04             	shl    $0x4,%eax
  8030a2:	05 60 50 80 00       	add    $0x805060,%eax
  8030a7:	8b 00                	mov    (%eax),%eax
  8030a9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8030ac:	89 50 06             	mov    %edx,0x6(%eax)
  8030af:	eb 12                	jmp    8030c3 <alloc_block+0x3a1>
  8030b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b4:	48                   	dec    %eax
  8030b5:	c1 e0 04             	shl    $0x4,%eax
  8030b8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030be:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030c1:	89 02                	mov    %eax,(%edx)
  8030c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c6:	48                   	dec    %eax
  8030c7:	c1 e0 04             	shl    $0x4,%eax
  8030ca:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030d0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030d3:	89 02                	mov    %eax,(%edx)
  8030d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030d8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030e2:	48                   	dec    %eax
  8030e3:	89 c2                	mov    %eax,%edx
  8030e5:	c1 e2 04             	shl    $0x4,%edx
  8030e8:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030ee:	8b 12                	mov    (%edx),%edx
  8030f0:	42                   	inc    %edx
  8030f1:	c1 e0 04             	shl    $0x4,%eax
  8030f4:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030f9:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8030fb:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8030fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803101:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803104:	0f 87 c5 fd ff ff    	ja     802ecf <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80310a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80310d:	c1 e0 04             	shl    $0x4,%eax
  803110:	05 60 50 80 00       	add    $0x805060,%eax
  803115:	8b 00                	mov    (%eax),%eax
  803117:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80311a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80311e:	75 14                	jne    803134 <alloc_block+0x412>
  803120:	83 ec 04             	sub    $0x4,%esp
  803123:	68 13 43 80 00       	push   $0x804313
  803128:	6a 6e                	push   $0x6e
  80312a:	68 fb 42 80 00       	push   $0x8042fb
  80312f:	e8 84 db ff ff       	call   800cb8 <_panic>
  803134:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803137:	8b 40 02             	mov    0x2(%eax),%eax
  80313a:	85 c0                	test   %eax,%eax
  80313c:	74 11                	je     80314f <alloc_block+0x42d>
  80313e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803141:	8b 40 02             	mov    0x2(%eax),%eax
  803144:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803147:	8b 52 06             	mov    0x6(%edx),%edx
  80314a:	89 50 06             	mov    %edx,0x6(%eax)
  80314d:	eb 14                	jmp    803163 <alloc_block+0x441>
  80314f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803152:	8b 40 06             	mov    0x6(%eax),%eax
  803155:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803158:	c1 e2 04             	shl    $0x4,%edx
  80315b:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803161:	89 02                	mov    %eax,(%edx)
  803163:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803166:	8b 40 06             	mov    0x6(%eax),%eax
  803169:	85 c0                	test   %eax,%eax
  80316b:	74 11                	je     80317e <alloc_block+0x45c>
  80316d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803170:	8b 40 06             	mov    0x6(%eax),%eax
  803173:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803176:	8b 52 02             	mov    0x2(%edx),%edx
  803179:	89 50 02             	mov    %edx,0x2(%eax)
  80317c:	eb 14                	jmp    803192 <alloc_block+0x470>
  80317e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803181:	8b 40 02             	mov    0x2(%eax),%eax
  803184:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803187:	c1 e2 04             	shl    $0x4,%edx
  80318a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803190:	89 02                	mov    %eax,(%edx)
  803192:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803195:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80319c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80319f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a9:	c1 e0 04             	shl    $0x4,%eax
  8031ac:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031b1:	8b 00                	mov    (%eax),%eax
  8031b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b9:	c1 e0 04             	shl    $0x4,%eax
  8031bc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031c1:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8031c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031c6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8031ca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031cd:	83 c0 0a             	add    $0xa,%eax
  8031d0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8031d3:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8031d6:	c9                   	leave  
  8031d7:	c3                   	ret    

008031d8 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8031d8:	55                   	push   %ebp
  8031d9:	89 e5                	mov    %esp,%ebp
  8031db:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8031de:	8b 45 08             	mov    0x8(%ebp),%eax
  8031e1:	83 e8 0a             	sub    $0xa,%eax
  8031e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8031e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8031ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8031f4:	e9 1a 01 00 00       	jmp    803313 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8031f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031fc:	83 c0 0a             	add    $0xa,%eax
  8031ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803202:	ff 75 ec             	pushl  -0x14(%ebp)
  803205:	e8 e8 fa ff ff       	call   802cf2 <get_block_size>
  80320a:	83 c4 04             	add    $0x4,%esp
  80320d:	33 45 f4             	xor    -0xc(%ebp),%eax
  803210:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803213:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803216:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803219:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80321c:	8a 40 01             	mov    0x1(%eax),%al
  80321f:	3c 01                	cmp    $0x1,%al
  803221:	0f 85 f9 00 00 00    	jne    803320 <free_block+0x148>
  803227:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80322a:	8a 10                	mov    (%eax),%dl
  80322c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322f:	8a 00                	mov    (%eax),%al
  803231:	38 c2                	cmp    %al,%dl
  803233:	0f 85 e7 00 00 00    	jne    803320 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803239:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80323c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80323f:	73 06                	jae    803247 <free_block+0x6f>
  803241:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803244:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803247:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80324b:	75 17                	jne    803264 <free_block+0x8c>
  80324d:	83 ec 04             	sub    $0x4,%esp
  803250:	68 13 43 80 00       	push   $0x804313
  803255:	68 83 00 00 00       	push   $0x83
  80325a:	68 fb 42 80 00       	push   $0x8042fb
  80325f:	e8 54 da ff ff       	call   800cb8 <_panic>
  803264:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803267:	8b 40 02             	mov    0x2(%eax),%eax
  80326a:	85 c0                	test   %eax,%eax
  80326c:	74 11                	je     80327f <free_block+0xa7>
  80326e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803271:	8b 40 02             	mov    0x2(%eax),%eax
  803274:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803277:	8b 52 06             	mov    0x6(%edx),%edx
  80327a:	89 50 06             	mov    %edx,0x6(%eax)
  80327d:	eb 19                	jmp    803298 <free_block+0xc0>
  80327f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803282:	8a 00                	mov    (%eax),%al
  803284:	0f b6 d0             	movzbl %al,%edx
  803287:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80328a:	8b 40 06             	mov    0x6(%eax),%eax
  80328d:	c1 e2 04             	shl    $0x4,%edx
  803290:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803296:	89 02                	mov    %eax,(%edx)
  803298:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329b:	8b 40 06             	mov    0x6(%eax),%eax
  80329e:	85 c0                	test   %eax,%eax
  8032a0:	74 11                	je     8032b3 <free_block+0xdb>
  8032a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032a5:	8b 40 06             	mov    0x6(%eax),%eax
  8032a8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8032ab:	8b 52 02             	mov    0x2(%edx),%edx
  8032ae:	89 50 02             	mov    %edx,0x2(%eax)
  8032b1:	eb 19                	jmp    8032cc <free_block+0xf4>
  8032b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b6:	8a 00                	mov    (%eax),%al
  8032b8:	0f b6 d0             	movzbl %al,%edx
  8032bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032be:	8b 40 02             	mov    0x2(%eax),%eax
  8032c1:	c1 e2 04             	shl    $0x4,%edx
  8032c4:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8032ca:	89 02                	mov    %eax,(%edx)
  8032cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032cf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8032d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032d9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032e3:	8a 00                	mov    (%eax),%al
  8032e5:	0f b6 c0             	movzbl %al,%eax
  8032e8:	89 c2                	mov    %eax,%edx
  8032ea:	c1 e2 04             	shl    $0x4,%edx
  8032ed:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032f3:	8b 12                	mov    (%edx),%edx
  8032f5:	4a                   	dec    %edx
  8032f6:	c1 e0 04             	shl    $0x4,%eax
  8032f9:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032fe:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803300:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803303:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803306:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803309:	8a 00                	mov    (%eax),%al
  80330b:	8d 50 01             	lea    0x1(%eax),%edx
  80330e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803311:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803313:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803316:	8a 00                	mov    (%eax),%al
  803318:	3c 0b                	cmp    $0xb,%al
  80331a:	0f 86 d9 fe ff ff    	jbe    8031f9 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803320:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803323:	8a 00                	mov    (%eax),%al
  803325:	3c 0b                	cmp    $0xb,%al
  803327:	76 1c                	jbe    803345 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803329:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80332c:	83 c0 0a             	add    $0xa,%eax
  80332f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803332:	83 ec 0c             	sub    $0xc,%esp
  803335:	ff 75 e0             	pushl  -0x20(%ebp)
  803338:	e8 08 ed ff ff       	call   802045 <delete_buddy_space>
  80333d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803340:	e9 af 00 00 00       	jmp    8033f4 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803345:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803349:	75 17                	jne    803362 <free_block+0x18a>
  80334b:	83 ec 04             	sub    $0x4,%esp
  80334e:	68 d8 42 80 00       	push   $0x8042d8
  803353:	68 8d 00 00 00       	push   $0x8d
  803358:	68 fb 42 80 00       	push   $0x8042fb
  80335d:	e8 56 d9 ff ff       	call   800cb8 <_panic>
  803362:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803365:	8a 00                	mov    (%eax),%al
  803367:	0f b6 c0             	movzbl %al,%eax
  80336a:	c1 e0 04             	shl    $0x4,%eax
  80336d:	05 60 50 80 00       	add    $0x805060,%eax
  803372:	8b 10                	mov    (%eax),%edx
  803374:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803377:	89 50 02             	mov    %edx,0x2(%eax)
  80337a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80337d:	8b 40 02             	mov    0x2(%eax),%eax
  803380:	85 c0                	test   %eax,%eax
  803382:	74 1a                	je     80339e <free_block+0x1c6>
  803384:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803387:	8a 00                	mov    (%eax),%al
  803389:	0f b6 c0             	movzbl %al,%eax
  80338c:	c1 e0 04             	shl    $0x4,%eax
  80338f:	05 60 50 80 00       	add    $0x805060,%eax
  803394:	8b 00                	mov    (%eax),%eax
  803396:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803399:	89 50 06             	mov    %edx,0x6(%eax)
  80339c:	eb 16                	jmp    8033b4 <free_block+0x1dc>
  80339e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033a1:	8a 00                	mov    (%eax),%al
  8033a3:	0f b6 c0             	movzbl %al,%eax
  8033a6:	c1 e0 04             	shl    $0x4,%eax
  8033a9:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8033af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b2:	89 02                	mov    %eax,(%edx)
  8033b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b7:	8a 00                	mov    (%eax),%al
  8033b9:	0f b6 c0             	movzbl %al,%eax
  8033bc:	c1 e0 04             	shl    $0x4,%eax
  8033bf:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8033c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033c8:	89 02                	mov    %eax,(%edx)
  8033ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033d7:	8a 00                	mov    (%eax),%al
  8033d9:	0f b6 c0             	movzbl %al,%eax
  8033dc:	89 c2                	mov    %eax,%edx
  8033de:	c1 e2 04             	shl    $0x4,%edx
  8033e1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033e7:	8b 12                	mov    (%edx),%edx
  8033e9:	42                   	inc    %edx
  8033ea:	c1 e0 04             	shl    $0x4,%eax
  8033ed:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033f2:	89 10                	mov    %edx,(%eax)
}
  8033f4:	90                   	nop
  8033f5:	c9                   	leave  
  8033f6:	c3                   	ret    

008033f7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8033f7:	55                   	push   %ebp
  8033f8:	89 e5                	mov    %esp,%ebp
  8033fa:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8033fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803401:	75 13                	jne    803416 <realloc_block+0x1f>
  803403:	83 ec 0c             	sub    $0xc,%esp
  803406:	ff 75 0c             	pushl  0xc(%ebp)
  803409:	e8 14 f9 ff ff       	call   802d22 <alloc_block>
  80340e:	83 c4 10             	add    $0x10,%esp
  803411:	e9 a7 03 00 00       	jmp    8037bd <realloc_block+0x3c6>
	if(newSize==0){
  803416:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80341a:	75 18                	jne    803434 <realloc_block+0x3d>
		free_block(va);
  80341c:	83 ec 0c             	sub    $0xc,%esp
  80341f:	ff 75 08             	pushl  0x8(%ebp)
  803422:	e8 b1 fd ff ff       	call   8031d8 <free_block>
  803427:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80342a:	b8 00 00 00 00       	mov    $0x0,%eax
  80342f:	e9 89 03 00 00       	jmp    8037bd <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803434:	8b 45 08             	mov    0x8(%ebp),%eax
  803437:	83 e8 0a             	sub    $0xa,%eax
  80343a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80343d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803440:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803443:	8b 45 0c             	mov    0xc(%ebp),%eax
  803446:	83 c0 0a             	add    $0xa,%eax
  803449:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80344c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803453:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80345a:	eb 1e                	jmp    80347a <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80345c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345f:	ba 01 00 00 00       	mov    $0x1,%edx
  803464:	88 c1                	mov    %al,%cl
  803466:	d3 e2                	shl    %cl,%edx
  803468:	89 d0                	mov    %edx,%eax
  80346a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80346d:	72 08                	jb     803477 <realloc_block+0x80>
			needed_level=i;
  80346f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803472:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803475:	eb 09                	jmp    803480 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803477:	ff 45 f0             	incl   -0x10(%ebp)
  80347a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80347e:	7e dc                	jle    80345c <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803480:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803484:	75 0a                	jne    803490 <realloc_block+0x99>
  803486:	b8 00 00 00 00       	mov    $0x0,%eax
  80348b:	e9 2d 03 00 00       	jmp    8037bd <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803490:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803493:	8a 00                	mov    (%eax),%al
  803495:	0f b6 c0             	movzbl %al,%eax
  803498:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80349b:	0f 8c 0b 01 00 00    	jl     8035ac <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8034a1:	e9 ed 00 00 00       	jmp    803593 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8034a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034a9:	8a 00                	mov    (%eax),%al
  8034ab:	0f b6 c0             	movzbl %al,%eax
  8034ae:	48                   	dec    %eax
  8034af:	ba 01 00 00 00       	mov    $0x1,%edx
  8034b4:	88 c1                	mov    %al,%cl
  8034b6:	d3 e2                	shl    %cl,%edx
  8034b8:	89 d0                	mov    %edx,%eax
  8034ba:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8034bd:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8034c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034c3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8034c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034c9:	8a 00                	mov    (%eax),%al
  8034cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8034ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034d1:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8034d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034d6:	8a 10                	mov    (%eax),%dl
  8034d8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034db:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8034dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034e0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8034e4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8034e8:	75 17                	jne    803501 <realloc_block+0x10a>
  8034ea:	83 ec 04             	sub    $0x4,%esp
  8034ed:	68 d8 42 80 00       	push   $0x8042d8
  8034f2:	68 b4 00 00 00       	push   $0xb4
  8034f7:	68 fb 42 80 00       	push   $0x8042fb
  8034fc:	e8 b7 d7 ff ff       	call   800cb8 <_panic>
  803501:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803504:	8a 00                	mov    (%eax),%al
  803506:	0f b6 c0             	movzbl %al,%eax
  803509:	c1 e0 04             	shl    $0x4,%eax
  80350c:	05 60 50 80 00       	add    $0x805060,%eax
  803511:	8b 10                	mov    (%eax),%edx
  803513:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803516:	89 50 02             	mov    %edx,0x2(%eax)
  803519:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80351c:	8b 40 02             	mov    0x2(%eax),%eax
  80351f:	85 c0                	test   %eax,%eax
  803521:	74 1a                	je     80353d <realloc_block+0x146>
  803523:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803526:	8a 00                	mov    (%eax),%al
  803528:	0f b6 c0             	movzbl %al,%eax
  80352b:	c1 e0 04             	shl    $0x4,%eax
  80352e:	05 60 50 80 00       	add    $0x805060,%eax
  803533:	8b 00                	mov    (%eax),%eax
  803535:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803538:	89 50 06             	mov    %edx,0x6(%eax)
  80353b:	eb 16                	jmp    803553 <realloc_block+0x15c>
  80353d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803540:	8a 00                	mov    (%eax),%al
  803542:	0f b6 c0             	movzbl %al,%eax
  803545:	c1 e0 04             	shl    $0x4,%eax
  803548:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80354e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803551:	89 02                	mov    %eax,(%edx)
  803553:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803556:	8a 00                	mov    (%eax),%al
  803558:	0f b6 c0             	movzbl %al,%eax
  80355b:	c1 e0 04             	shl    $0x4,%eax
  80355e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803564:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803567:	89 02                	mov    %eax,(%edx)
  803569:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80356c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803573:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803576:	8a 00                	mov    (%eax),%al
  803578:	0f b6 c0             	movzbl %al,%eax
  80357b:	89 c2                	mov    %eax,%edx
  80357d:	c1 e2 04             	shl    $0x4,%edx
  803580:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803586:	8b 12                	mov    (%edx),%edx
  803588:	42                   	inc    %edx
  803589:	c1 e0 04             	shl    $0x4,%eax
  80358c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803591:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803593:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803596:	8a 00                	mov    (%eax),%al
  803598:	0f b6 c0             	movzbl %al,%eax
  80359b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80359e:	0f 8f 02 ff ff ff    	jg     8034a6 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8035a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8035a7:	e9 11 02 00 00       	jmp    8037bd <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8035ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035af:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8035b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035b5:	8a 00                	mov    (%eax),%al
  8035b7:	0f b6 c0             	movzbl %al,%eax
  8035ba:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8035bd:	eb 42                	jmp    803601 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8035bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035c2:	ba 01 00 00 00       	mov    $0x1,%edx
  8035c7:	88 c1                	mov    %al,%cl
  8035c9:	d3 e2                	shl    %cl,%edx
  8035cb:	89 d0                	mov    %edx,%eax
  8035cd:	33 45 ec             	xor    -0x14(%ebp),%eax
  8035d0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8035d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035d6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8035d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035dc:	8a 40 01             	mov    0x1(%eax),%al
  8035df:	3c 01                	cmp    $0x1,%al
  8035e1:	75 26                	jne    803609 <realloc_block+0x212>
  8035e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035e6:	8a 00                	mov    (%eax),%al
  8035e8:	0f b6 c0             	movzbl %al,%eax
  8035eb:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8035ee:	75 19                	jne    803609 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8035f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035f3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8035f6:	73 06                	jae    8035fe <realloc_block+0x207>
  8035f8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8035fe:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803601:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803604:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803607:	7c b6                	jl     8035bf <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803609:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80360c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80360f:	0f 85 56 01 00 00    	jne    80376b <realloc_block+0x374>
		check_address=address;
  803615:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803618:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80361b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80361e:	8a 00                	mov    (%eax),%al
  803620:	0f b6 c0             	movzbl %al,%eax
  803623:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803626:	e9 e4 00 00 00       	jmp    80370f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80362b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80362e:	ba 01 00 00 00       	mov    $0x1,%edx
  803633:	88 c1                	mov    %al,%cl
  803635:	d3 e2                	shl    %cl,%edx
  803637:	89 d0                	mov    %edx,%eax
  803639:	33 45 ec             	xor    -0x14(%ebp),%eax
  80363c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80363f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803642:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803645:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803649:	75 17                	jne    803662 <realloc_block+0x26b>
  80364b:	83 ec 04             	sub    $0x4,%esp
  80364e:	68 13 43 80 00       	push   $0x804313
  803653:	68 ca 00 00 00       	push   $0xca
  803658:	68 fb 42 80 00       	push   $0x8042fb
  80365d:	e8 56 d6 ff ff       	call   800cb8 <_panic>
  803662:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803665:	8b 40 02             	mov    0x2(%eax),%eax
  803668:	85 c0                	test   %eax,%eax
  80366a:	74 11                	je     80367d <realloc_block+0x286>
  80366c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80366f:	8b 40 02             	mov    0x2(%eax),%eax
  803672:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803675:	8b 52 06             	mov    0x6(%edx),%edx
  803678:	89 50 06             	mov    %edx,0x6(%eax)
  80367b:	eb 19                	jmp    803696 <realloc_block+0x29f>
  80367d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803680:	8a 00                	mov    (%eax),%al
  803682:	0f b6 d0             	movzbl %al,%edx
  803685:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803688:	8b 40 06             	mov    0x6(%eax),%eax
  80368b:	c1 e2 04             	shl    $0x4,%edx
  80368e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803694:	89 02                	mov    %eax,(%edx)
  803696:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803699:	8b 40 06             	mov    0x6(%eax),%eax
  80369c:	85 c0                	test   %eax,%eax
  80369e:	74 11                	je     8036b1 <realloc_block+0x2ba>
  8036a0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036a3:	8b 40 06             	mov    0x6(%eax),%eax
  8036a6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8036a9:	8b 52 02             	mov    0x2(%edx),%edx
  8036ac:	89 50 02             	mov    %edx,0x2(%eax)
  8036af:	eb 19                	jmp    8036ca <realloc_block+0x2d3>
  8036b1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036b4:	8a 00                	mov    (%eax),%al
  8036b6:	0f b6 d0             	movzbl %al,%edx
  8036b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036bc:	8b 40 02             	mov    0x2(%eax),%eax
  8036bf:	c1 e2 04             	shl    $0x4,%edx
  8036c2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8036c8:	89 02                	mov    %eax,(%edx)
  8036ca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036cd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8036d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8036de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036e1:	8a 00                	mov    (%eax),%al
  8036e3:	0f b6 c0             	movzbl %al,%eax
  8036e6:	89 c2                	mov    %eax,%edx
  8036e8:	c1 e2 04             	shl    $0x4,%edx
  8036eb:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8036f1:	8b 12                	mov    (%edx),%edx
  8036f3:	4a                   	dec    %edx
  8036f4:	c1 e0 04             	shl    $0x4,%eax
  8036f7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8036fc:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8036fe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803701:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803704:	73 06                	jae    80370c <realloc_block+0x315>
  803706:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803709:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80370c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80370f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803712:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803715:	0f 8c 10 ff ff ff    	jl     80362b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80371b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80371e:	83 c0 0a             	add    $0xa,%eax
  803721:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803724:	8b 45 08             	mov    0x8(%ebp),%eax
  803727:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80372a:	74 23                	je     80374f <realloc_block+0x358>
  80372c:	83 ec 0c             	sub    $0xc,%esp
  80372f:	ff 75 08             	pushl  0x8(%ebp)
  803732:	e8 bb f5 ff ff       	call   802cf2 <get_block_size>
  803737:	83 c4 10             	add    $0x10,%esp
  80373a:	83 e8 0a             	sub    $0xa,%eax
  80373d:	83 ec 04             	sub    $0x4,%esp
  803740:	50                   	push   %eax
  803741:	ff 75 08             	pushl  0x8(%ebp)
  803744:	ff 75 c0             	pushl  -0x40(%ebp)
  803747:	e8 1c e2 ff ff       	call   801968 <memmove>
  80374c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80374f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803752:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803755:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803758:	88 c2                	mov    %al,%dl
  80375a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80375d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80375f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803762:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803766:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803769:	eb 52                	jmp    8037bd <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80376b:	83 ec 0c             	sub    $0xc,%esp
  80376e:	ff 75 0c             	pushl  0xc(%ebp)
  803771:	e8 ac f5 ff ff       	call   802d22 <alloc_block>
  803776:	83 c4 10             	add    $0x10,%esp
  803779:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80377c:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803780:	74 36                	je     8037b8 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803782:	83 ec 0c             	sub    $0xc,%esp
  803785:	ff 75 08             	pushl  0x8(%ebp)
  803788:	e8 65 f5 ff ff       	call   802cf2 <get_block_size>
  80378d:	83 c4 10             	add    $0x10,%esp
  803790:	83 e8 0a             	sub    $0xa,%eax
  803793:	83 ec 04             	sub    $0x4,%esp
  803796:	50                   	push   %eax
  803797:	ff 75 08             	pushl  0x8(%ebp)
  80379a:	ff 75 b8             	pushl  -0x48(%ebp)
  80379d:	e8 4e e1 ff ff       	call   8018f0 <memcpy>
  8037a2:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8037a5:	83 ec 0c             	sub    $0xc,%esp
  8037a8:	ff 75 08             	pushl  0x8(%ebp)
  8037ab:	e8 28 fa ff ff       	call   8031d8 <free_block>
  8037b0:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8037b3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8037b6:	eb 05                	jmp    8037bd <realloc_block+0x3c6>
	}
	return NULL;
  8037b8:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8037bd:	c9                   	leave  
  8037be:	c3                   	ret    
  8037bf:	90                   	nop

008037c0 <__udivdi3>:
  8037c0:	55                   	push   %ebp
  8037c1:	57                   	push   %edi
  8037c2:	56                   	push   %esi
  8037c3:	53                   	push   %ebx
  8037c4:	83 ec 1c             	sub    $0x1c,%esp
  8037c7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8037cb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8037cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037d3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8037d7:	89 ca                	mov    %ecx,%edx
  8037d9:	89 f8                	mov    %edi,%eax
  8037db:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8037df:	85 f6                	test   %esi,%esi
  8037e1:	75 2d                	jne    803810 <__udivdi3+0x50>
  8037e3:	39 cf                	cmp    %ecx,%edi
  8037e5:	77 65                	ja     80384c <__udivdi3+0x8c>
  8037e7:	89 fd                	mov    %edi,%ebp
  8037e9:	85 ff                	test   %edi,%edi
  8037eb:	75 0b                	jne    8037f8 <__udivdi3+0x38>
  8037ed:	b8 01 00 00 00       	mov    $0x1,%eax
  8037f2:	31 d2                	xor    %edx,%edx
  8037f4:	f7 f7                	div    %edi
  8037f6:	89 c5                	mov    %eax,%ebp
  8037f8:	31 d2                	xor    %edx,%edx
  8037fa:	89 c8                	mov    %ecx,%eax
  8037fc:	f7 f5                	div    %ebp
  8037fe:	89 c1                	mov    %eax,%ecx
  803800:	89 d8                	mov    %ebx,%eax
  803802:	f7 f5                	div    %ebp
  803804:	89 cf                	mov    %ecx,%edi
  803806:	89 fa                	mov    %edi,%edx
  803808:	83 c4 1c             	add    $0x1c,%esp
  80380b:	5b                   	pop    %ebx
  80380c:	5e                   	pop    %esi
  80380d:	5f                   	pop    %edi
  80380e:	5d                   	pop    %ebp
  80380f:	c3                   	ret    
  803810:	39 ce                	cmp    %ecx,%esi
  803812:	77 28                	ja     80383c <__udivdi3+0x7c>
  803814:	0f bd fe             	bsr    %esi,%edi
  803817:	83 f7 1f             	xor    $0x1f,%edi
  80381a:	75 40                	jne    80385c <__udivdi3+0x9c>
  80381c:	39 ce                	cmp    %ecx,%esi
  80381e:	72 0a                	jb     80382a <__udivdi3+0x6a>
  803820:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803824:	0f 87 9e 00 00 00    	ja     8038c8 <__udivdi3+0x108>
  80382a:	b8 01 00 00 00       	mov    $0x1,%eax
  80382f:	89 fa                	mov    %edi,%edx
  803831:	83 c4 1c             	add    $0x1c,%esp
  803834:	5b                   	pop    %ebx
  803835:	5e                   	pop    %esi
  803836:	5f                   	pop    %edi
  803837:	5d                   	pop    %ebp
  803838:	c3                   	ret    
  803839:	8d 76 00             	lea    0x0(%esi),%esi
  80383c:	31 ff                	xor    %edi,%edi
  80383e:	31 c0                	xor    %eax,%eax
  803840:	89 fa                	mov    %edi,%edx
  803842:	83 c4 1c             	add    $0x1c,%esp
  803845:	5b                   	pop    %ebx
  803846:	5e                   	pop    %esi
  803847:	5f                   	pop    %edi
  803848:	5d                   	pop    %ebp
  803849:	c3                   	ret    
  80384a:	66 90                	xchg   %ax,%ax
  80384c:	89 d8                	mov    %ebx,%eax
  80384e:	f7 f7                	div    %edi
  803850:	31 ff                	xor    %edi,%edi
  803852:	89 fa                	mov    %edi,%edx
  803854:	83 c4 1c             	add    $0x1c,%esp
  803857:	5b                   	pop    %ebx
  803858:	5e                   	pop    %esi
  803859:	5f                   	pop    %edi
  80385a:	5d                   	pop    %ebp
  80385b:	c3                   	ret    
  80385c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803861:	89 eb                	mov    %ebp,%ebx
  803863:	29 fb                	sub    %edi,%ebx
  803865:	89 f9                	mov    %edi,%ecx
  803867:	d3 e6                	shl    %cl,%esi
  803869:	89 c5                	mov    %eax,%ebp
  80386b:	88 d9                	mov    %bl,%cl
  80386d:	d3 ed                	shr    %cl,%ebp
  80386f:	89 e9                	mov    %ebp,%ecx
  803871:	09 f1                	or     %esi,%ecx
  803873:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803877:	89 f9                	mov    %edi,%ecx
  803879:	d3 e0                	shl    %cl,%eax
  80387b:	89 c5                	mov    %eax,%ebp
  80387d:	89 d6                	mov    %edx,%esi
  80387f:	88 d9                	mov    %bl,%cl
  803881:	d3 ee                	shr    %cl,%esi
  803883:	89 f9                	mov    %edi,%ecx
  803885:	d3 e2                	shl    %cl,%edx
  803887:	8b 44 24 08          	mov    0x8(%esp),%eax
  80388b:	88 d9                	mov    %bl,%cl
  80388d:	d3 e8                	shr    %cl,%eax
  80388f:	09 c2                	or     %eax,%edx
  803891:	89 d0                	mov    %edx,%eax
  803893:	89 f2                	mov    %esi,%edx
  803895:	f7 74 24 0c          	divl   0xc(%esp)
  803899:	89 d6                	mov    %edx,%esi
  80389b:	89 c3                	mov    %eax,%ebx
  80389d:	f7 e5                	mul    %ebp
  80389f:	39 d6                	cmp    %edx,%esi
  8038a1:	72 19                	jb     8038bc <__udivdi3+0xfc>
  8038a3:	74 0b                	je     8038b0 <__udivdi3+0xf0>
  8038a5:	89 d8                	mov    %ebx,%eax
  8038a7:	31 ff                	xor    %edi,%edi
  8038a9:	e9 58 ff ff ff       	jmp    803806 <__udivdi3+0x46>
  8038ae:	66 90                	xchg   %ax,%ax
  8038b0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8038b4:	89 f9                	mov    %edi,%ecx
  8038b6:	d3 e2                	shl    %cl,%edx
  8038b8:	39 c2                	cmp    %eax,%edx
  8038ba:	73 e9                	jae    8038a5 <__udivdi3+0xe5>
  8038bc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8038bf:	31 ff                	xor    %edi,%edi
  8038c1:	e9 40 ff ff ff       	jmp    803806 <__udivdi3+0x46>
  8038c6:	66 90                	xchg   %ax,%ax
  8038c8:	31 c0                	xor    %eax,%eax
  8038ca:	e9 37 ff ff ff       	jmp    803806 <__udivdi3+0x46>
  8038cf:	90                   	nop

008038d0 <__umoddi3>:
  8038d0:	55                   	push   %ebp
  8038d1:	57                   	push   %edi
  8038d2:	56                   	push   %esi
  8038d3:	53                   	push   %ebx
  8038d4:	83 ec 1c             	sub    $0x1c,%esp
  8038d7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8038db:	8b 74 24 34          	mov    0x34(%esp),%esi
  8038df:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038e3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8038e7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8038eb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8038ef:	89 f3                	mov    %esi,%ebx
  8038f1:	89 fa                	mov    %edi,%edx
  8038f3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038f7:	89 34 24             	mov    %esi,(%esp)
  8038fa:	85 c0                	test   %eax,%eax
  8038fc:	75 1a                	jne    803918 <__umoddi3+0x48>
  8038fe:	39 f7                	cmp    %esi,%edi
  803900:	0f 86 a2 00 00 00    	jbe    8039a8 <__umoddi3+0xd8>
  803906:	89 c8                	mov    %ecx,%eax
  803908:	89 f2                	mov    %esi,%edx
  80390a:	f7 f7                	div    %edi
  80390c:	89 d0                	mov    %edx,%eax
  80390e:	31 d2                	xor    %edx,%edx
  803910:	83 c4 1c             	add    $0x1c,%esp
  803913:	5b                   	pop    %ebx
  803914:	5e                   	pop    %esi
  803915:	5f                   	pop    %edi
  803916:	5d                   	pop    %ebp
  803917:	c3                   	ret    
  803918:	39 f0                	cmp    %esi,%eax
  80391a:	0f 87 ac 00 00 00    	ja     8039cc <__umoddi3+0xfc>
  803920:	0f bd e8             	bsr    %eax,%ebp
  803923:	83 f5 1f             	xor    $0x1f,%ebp
  803926:	0f 84 ac 00 00 00    	je     8039d8 <__umoddi3+0x108>
  80392c:	bf 20 00 00 00       	mov    $0x20,%edi
  803931:	29 ef                	sub    %ebp,%edi
  803933:	89 fe                	mov    %edi,%esi
  803935:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803939:	89 e9                	mov    %ebp,%ecx
  80393b:	d3 e0                	shl    %cl,%eax
  80393d:	89 d7                	mov    %edx,%edi
  80393f:	89 f1                	mov    %esi,%ecx
  803941:	d3 ef                	shr    %cl,%edi
  803943:	09 c7                	or     %eax,%edi
  803945:	89 e9                	mov    %ebp,%ecx
  803947:	d3 e2                	shl    %cl,%edx
  803949:	89 14 24             	mov    %edx,(%esp)
  80394c:	89 d8                	mov    %ebx,%eax
  80394e:	d3 e0                	shl    %cl,%eax
  803950:	89 c2                	mov    %eax,%edx
  803952:	8b 44 24 08          	mov    0x8(%esp),%eax
  803956:	d3 e0                	shl    %cl,%eax
  803958:	89 44 24 04          	mov    %eax,0x4(%esp)
  80395c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803960:	89 f1                	mov    %esi,%ecx
  803962:	d3 e8                	shr    %cl,%eax
  803964:	09 d0                	or     %edx,%eax
  803966:	d3 eb                	shr    %cl,%ebx
  803968:	89 da                	mov    %ebx,%edx
  80396a:	f7 f7                	div    %edi
  80396c:	89 d3                	mov    %edx,%ebx
  80396e:	f7 24 24             	mull   (%esp)
  803971:	89 c6                	mov    %eax,%esi
  803973:	89 d1                	mov    %edx,%ecx
  803975:	39 d3                	cmp    %edx,%ebx
  803977:	0f 82 87 00 00 00    	jb     803a04 <__umoddi3+0x134>
  80397d:	0f 84 91 00 00 00    	je     803a14 <__umoddi3+0x144>
  803983:	8b 54 24 04          	mov    0x4(%esp),%edx
  803987:	29 f2                	sub    %esi,%edx
  803989:	19 cb                	sbb    %ecx,%ebx
  80398b:	89 d8                	mov    %ebx,%eax
  80398d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803991:	d3 e0                	shl    %cl,%eax
  803993:	89 e9                	mov    %ebp,%ecx
  803995:	d3 ea                	shr    %cl,%edx
  803997:	09 d0                	or     %edx,%eax
  803999:	89 e9                	mov    %ebp,%ecx
  80399b:	d3 eb                	shr    %cl,%ebx
  80399d:	89 da                	mov    %ebx,%edx
  80399f:	83 c4 1c             	add    $0x1c,%esp
  8039a2:	5b                   	pop    %ebx
  8039a3:	5e                   	pop    %esi
  8039a4:	5f                   	pop    %edi
  8039a5:	5d                   	pop    %ebp
  8039a6:	c3                   	ret    
  8039a7:	90                   	nop
  8039a8:	89 fd                	mov    %edi,%ebp
  8039aa:	85 ff                	test   %edi,%edi
  8039ac:	75 0b                	jne    8039b9 <__umoddi3+0xe9>
  8039ae:	b8 01 00 00 00       	mov    $0x1,%eax
  8039b3:	31 d2                	xor    %edx,%edx
  8039b5:	f7 f7                	div    %edi
  8039b7:	89 c5                	mov    %eax,%ebp
  8039b9:	89 f0                	mov    %esi,%eax
  8039bb:	31 d2                	xor    %edx,%edx
  8039bd:	f7 f5                	div    %ebp
  8039bf:	89 c8                	mov    %ecx,%eax
  8039c1:	f7 f5                	div    %ebp
  8039c3:	89 d0                	mov    %edx,%eax
  8039c5:	e9 44 ff ff ff       	jmp    80390e <__umoddi3+0x3e>
  8039ca:	66 90                	xchg   %ax,%ax
  8039cc:	89 c8                	mov    %ecx,%eax
  8039ce:	89 f2                	mov    %esi,%edx
  8039d0:	83 c4 1c             	add    $0x1c,%esp
  8039d3:	5b                   	pop    %ebx
  8039d4:	5e                   	pop    %esi
  8039d5:	5f                   	pop    %edi
  8039d6:	5d                   	pop    %ebp
  8039d7:	c3                   	ret    
  8039d8:	3b 04 24             	cmp    (%esp),%eax
  8039db:	72 06                	jb     8039e3 <__umoddi3+0x113>
  8039dd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8039e1:	77 0f                	ja     8039f2 <__umoddi3+0x122>
  8039e3:	89 f2                	mov    %esi,%edx
  8039e5:	29 f9                	sub    %edi,%ecx
  8039e7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8039eb:	89 14 24             	mov    %edx,(%esp)
  8039ee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039f2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039f6:	8b 14 24             	mov    (%esp),%edx
  8039f9:	83 c4 1c             	add    $0x1c,%esp
  8039fc:	5b                   	pop    %ebx
  8039fd:	5e                   	pop    %esi
  8039fe:	5f                   	pop    %edi
  8039ff:	5d                   	pop    %ebp
  803a00:	c3                   	ret    
  803a01:	8d 76 00             	lea    0x0(%esi),%esi
  803a04:	2b 04 24             	sub    (%esp),%eax
  803a07:	19 fa                	sbb    %edi,%edx
  803a09:	89 d1                	mov    %edx,%ecx
  803a0b:	89 c6                	mov    %eax,%esi
  803a0d:	e9 71 ff ff ff       	jmp    803983 <__umoddi3+0xb3>
  803a12:	66 90                	xchg   %ax,%ax
  803a14:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803a18:	72 ea                	jb     803a04 <__umoddi3+0x134>
  803a1a:	89 d9                	mov    %ebx,%ecx
  803a1c:	e9 62 ff ff ff       	jmp    803983 <__umoddi3+0xb3>
