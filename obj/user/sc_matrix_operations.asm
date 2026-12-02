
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
  80005e:	e8 34 26 00 00       	call   802697 <sys_lock_cons>
		{
			cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 c0 35 80 00       	push   $0x8035c0
  80006b:	e8 fa 0e 00 00       	call   800f6a <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 c4 35 80 00       	push   $0x8035c4
  80007b:	e8 ea 0e 00 00       	call   800f6a <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 e8 35 80 00       	push   $0x8035e8
  80008b:	e8 da 0e 00 00       	call   800f6a <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 c4 35 80 00       	push   $0x8035c4
  80009b:	e8 ca 0e 00 00       	call   800f6a <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 c0 35 80 00       	push   $0x8035c0
  8000ab:	e8 ba 0e 00 00       	call   800f6a <cprintf>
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
  8000d9:	68 0c 36 80 00       	push   $0x80360c
  8000de:	e8 87 0e 00 00       	call   800f6a <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 2e 36 80 00       	push   $0x80362e
  8000ee:	e8 77 0e 00 00       	call   800f6a <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000f9:	83 c0 02             	add    $0x2,%eax
  8000fc:	83 f8 04             	cmp    $0x4,%eax
  8000ff:	77 16                	ja     800117 <_main+0xdf>
  800101:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 37 36 80 00       	push   $0x803637
  80010d:	e8 58 0e 00 00       	call   800f6a <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
  800115:	eb 40                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  800117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80011a:	83 e8 03             	sub    $0x3,%eax
  80011d:	83 f8 02             	cmp    $0x2,%eax
  800120:	77 16                	ja     800138 <_main+0x100>
  800122:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800126:	83 ec 0c             	sub    $0xc,%esp
  800129:	68 45 36 80 00       	push   $0x803645
  80012e:	e8 37 0e 00 00       	call   800f6a <cprintf>
  800133:	83 c4 10             	add    $0x10,%esp
  800136:	eb 1f                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  800138:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80013b:	83 e8 06             	sub    $0x6,%eax
  80013e:	83 f8 02             	cmp    $0x2,%eax
  800141:	77 14                	ja     800157 <_main+0x11f>
  800143:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800147:	83 ec 0c             	sub    $0xc,%esp
  80014a:	68 53 36 80 00       	push   $0x803653
  80014f:	e8 16 0e 00 00       	call   800f6a <cprintf>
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
  80017a:	e8 32 25 00 00       	call   8026b1 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  80017f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800182:	c1 e0 02             	shl    $0x2,%eax
  800185:	83 ec 0c             	sub    $0xc,%esp
  800188:	50                   	push   %eax
  800189:	e8 ce 1e 00 00       	call   80205c <malloc>
  80018e:	83 c4 10             	add    $0x10,%esp
  800191:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  800194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800197:	c1 e0 02             	shl    $0x2,%eax
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	50                   	push   %eax
  80019e:	e8 b9 1e 00 00       	call   80205c <malloc>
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
  8001cc:	e8 8b 1e 00 00       	call   80205c <malloc>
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
  8001f0:	e8 67 1e 00 00       	call   80205c <malloc>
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
  8002ac:	e8 e6 23 00 00       	call   802697 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	68 2e 36 80 00       	push   $0x80362e
  8002b9:	e8 ac 0c 00 00       	call   800f6a <cprintf>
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
  8002d9:	68 63 36 80 00       	push   $0x803663
  8002de:	e8 87 0c 00 00       	call   800f6a <cprintf>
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
  800301:	68 70 36 80 00       	push   $0x803670
  800306:	e8 5f 0c 00 00       	call   800f6a <cprintf>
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
  800329:	68 7d 36 80 00       	push   $0x80367d
  80032e:	e8 37 0c 00 00       	call   800f6a <cprintf>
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
  80034c:	e8 60 23 00 00       	call   8026b1 <sys_unlock_cons>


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
  8003dc:	68 8a 36 80 00       	push   $0x80368a
  8003e1:	68 87 00 00 00       	push   $0x87
  8003e6:	68 a2 36 80 00       	push   $0x8036a2
  8003eb:	e8 ac 08 00 00       	call   800c9c <_panic>

		sys_lock_cons();
  8003f0:	e8 a2 22 00 00       	call   802697 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 be 36 80 00       	push   $0x8036be
  8003fd:	e8 68 0b 00 00       	call   800f6a <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800405:	e8 a7 22 00 00       	call   8026b1 <sys_unlock_cons>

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
  800428:	e8 75 1e 00 00       	call   8022a2 <free>
  80042d:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	50                   	push   %eax
  800445:	e8 58 1e 00 00       	call   8022a2 <free>
  80044a:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80044d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800450:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80045a:	01 d0                	add    %edx,%eax
  80045c:	8b 00                	mov    (%eax),%eax
  80045e:	83 ec 0c             	sub    $0xc,%esp
  800461:	50                   	push   %eax
  800462:	e8 3b 1e 00 00       	call   8022a2 <free>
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
  80047b:	e8 22 1e 00 00       	call   8022a2 <free>
  800480:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800483:	83 ec 0c             	sub    $0xc,%esp
  800486:	ff 75 d4             	pushl  -0x2c(%ebp)
  800489:	e8 14 1e 00 00       	call   8022a2 <free>
  80048e:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	ff 75 e0             	pushl  -0x20(%ebp)
  800497:	e8 06 1e 00 00       	call   8022a2 <free>
  80049c:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  80049f:	ff 45 e8             	incl   -0x18(%ebp)

		sys_lock_cons();
  8004a2:	e8 f0 21 00 00       	call   802697 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 d7 36 80 00       	push   $0x8036d7
  8004af:	e8 b6 0a 00 00       	call   800f6a <cprintf>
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
  8004e4:	e8 c8 21 00 00       	call   8026b1 <sys_unlock_cons>

	} while (Chose == 'y');
  8004e9:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004ed:	0f 84 64 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004f3:	e8 1f 25 00 00       	call   802a17 <inctst>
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
  800511:	e8 46 1b 00 00       	call   80205c <malloc>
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
  80053f:	e8 18 1b 00 00       	call   80205c <malloc>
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
  80065f:	e8 f8 19 00 00       	call   80205c <malloc>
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
  80068d:	e8 ca 19 00 00       	call   80205c <malloc>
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
  80073b:	e8 1c 19 00 00       	call   80205c <malloc>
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
  800769:	e8 ee 18 00 00       	call   80205c <malloc>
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
  800952:	68 f5 36 80 00       	push   $0x8036f5
  800957:	e8 0e 06 00 00       	call   800f6a <cprintf>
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
  80096d:	68 fc 36 80 00       	push   $0x8036fc
  800972:	e8 f3 05 00 00       	call   800f6a <cprintf>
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
  8009c3:	68 00 37 80 00       	push   $0x803700
  8009c8:	e8 9d 05 00 00       	call   800f6a <cprintf>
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
  8009de:	68 fc 36 80 00       	push   $0x8036fc
  8009e3:	e8 82 05 00 00       	call   800f6a <cprintf>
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
  800a0d:	e8 cd 1d 00 00       	call   8027df <sys_cputc>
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
  800a1e:	e8 5b 1c 00 00       	call   80267e <sys_cgetc>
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
  800a47:	e8 c3 1e 00 00       	call   80290f <sys_getenvindex>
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
  800a66:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a6b:	a1 20 40 80 00       	mov    0x804020,%eax
  800a70:	8a 40 18             	mov    0x18(%eax),%al
  800a73:	84 c0                	test   %al,%al
  800a75:	74 0d                	je     800a84 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a77:	a1 20 40 80 00       	mov    0x804020,%eax
  800a7c:	83 c0 18             	add    $0x18,%eax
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
  800aac:	0f 84 b8 01 00 00    	je     800c6a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800ab2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ab8:	bb 48 38 80 00       	mov    $0x803848,%ebx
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
  800af0:	e8 1a 20 00 00       	call   802b0f <sys_utilities>
  800af5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800af8:	e8 9a 1b 00 00       	call   802697 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800afd:	83 ec 0c             	sub    $0xc,%esp
  800b00:	68 24 37 80 00       	push   $0x803724
  800b05:	e8 60 04 00 00       	call   800f6a <cprintf>
  800b0a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b10:	85 c0                	test   %eax,%eax
  800b12:	74 58                	je     800b6c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b14:	e8 14 20 00 00       	call   802b2d <sys_get_optimal_num_faults>
  800b19:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b1c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b22:	bb ac 38 80 00       	mov    $0x8038ac,%ebx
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
  800b4f:	e8 bb 1f 00 00       	call   802b0f <sys_utilities>
  800b54:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800b5d:	68 4c 37 80 00       	push   $0x80374c
  800b62:	e8 03 04 00 00       	call   800f6a <cprintf>
  800b67:	83 c4 10             	add    $0x10,%esp
  800b6a:	eb 59                	jmp    800bc5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b6c:	a1 20 40 80 00       	mov    0x804020,%eax
  800b71:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b77:	a1 20 40 80 00       	mov    0x804020,%eax
  800b7c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b82:	83 ec 04             	sub    $0x4,%esp
  800b85:	52                   	push   %edx
  800b86:	50                   	push   %eax
  800b87:	68 70 37 80 00       	push   $0x803770
  800b8c:	e8 d9 03 00 00       	call   800f6a <cprintf>
  800b91:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b94:	a1 20 40 80 00       	mov    0x804020,%eax
  800b99:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b9f:	a1 20 40 80 00       	mov    0x804020,%eax
  800ba4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800baa:	a1 20 40 80 00       	mov    0x804020,%eax
  800baf:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800bb5:	51                   	push   %ecx
  800bb6:	52                   	push   %edx
  800bb7:	50                   	push   %eax
  800bb8:	68 98 37 80 00       	push   $0x803798
  800bbd:	e8 a8 03 00 00       	call   800f6a <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800bc5:	a1 20 40 80 00       	mov    0x804020,%eax
  800bca:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 f0 37 80 00       	push   $0x8037f0
  800bd9:	e8 8c 03 00 00       	call   800f6a <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800be1:	83 ec 0c             	sub    $0xc,%esp
  800be4:	68 04 38 80 00       	push   $0x803804
  800be9:	e8 7c 03 00 00       	call   800f6a <cprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bf1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bf8:	eb 29                	jmp    800c23 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bfa:	a1 20 40 80 00       	mov    0x804020,%eax
  800bff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800c02:	81 c2 74 04 00 00    	add    $0x474,%edx
  800c08:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800c0c:	83 ec 04             	sub    $0x4,%esp
  800c0f:	50                   	push   %eax
  800c10:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c13:	68 1b 38 80 00       	push   $0x80381b
  800c18:	e8 4d 03 00 00       	call   800f6a <cprintf>
  800c1d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c20:	ff 45 e4             	incl   -0x1c(%ebp)
  800c23:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c27:	7e d1                	jle    800bfa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c29:	83 ec 0c             	sub    $0xc,%esp
  800c2c:	68 2a 38 80 00       	push   $0x80382a
  800c31:	e8 34 03 00 00       	call   800f6a <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c39:	a1 20 40 80 00       	mov    0x804020,%eax
  800c3e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	50                   	push   %eax
  800c48:	68 2e 38 80 00       	push   $0x80382e
  800c4d:	e8 18 03 00 00       	call   800f6a <cprintf>
  800c52:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c55:	83 ec 0c             	sub    $0xc,%esp
  800c58:	68 24 37 80 00       	push   $0x803724
  800c5d:	e8 08 03 00 00       	call   800f6a <cprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c65:	e8 47 1a 00 00       	call   8026b1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c6a:	e8 1f 00 00 00       	call   800c8e <exit>
}
  800c6f:	90                   	nop
  800c70:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c73:	5b                   	pop    %ebx
  800c74:	5e                   	pop    %esi
  800c75:	5f                   	pop    %edi
  800c76:	5d                   	pop    %ebp
  800c77:	c3                   	ret    

00800c78 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c78:	55                   	push   %ebp
  800c79:	89 e5                	mov    %esp,%ebp
  800c7b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c7e:	83 ec 0c             	sub    $0xc,%esp
  800c81:	6a 00                	push   $0x0
  800c83:	e8 53 1c 00 00       	call   8028db <sys_destroy_env>
  800c88:	83 c4 10             	add    $0x10,%esp
}
  800c8b:	90                   	nop
  800c8c:	c9                   	leave  
  800c8d:	c3                   	ret    

00800c8e <exit>:

void
exit(void)
{
  800c8e:	55                   	push   %ebp
  800c8f:	89 e5                	mov    %esp,%ebp
  800c91:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c94:	e8 a8 1c 00 00       	call   802941 <sys_exit_env>
}
  800c99:	90                   	nop
  800c9a:	c9                   	leave  
  800c9b:	c3                   	ret    

00800c9c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800c9c:	55                   	push   %ebp
  800c9d:	89 e5                	mov    %esp,%ebp
  800c9f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800ca2:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca5:	83 c0 04             	add    $0x4,%eax
  800ca8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800cab:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800cb0:	85 c0                	test   %eax,%eax
  800cb2:	74 16                	je     800cca <_panic+0x2e>
		cprintf("%s: ", argv0);
  800cb4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800cb9:	83 ec 08             	sub    $0x8,%esp
  800cbc:	50                   	push   %eax
  800cbd:	68 10 39 80 00       	push   $0x803910
  800cc2:	e8 a3 02 00 00       	call   800f6a <cprintf>
  800cc7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800cca:	a1 04 40 80 00       	mov    0x804004,%eax
  800ccf:	83 ec 0c             	sub    $0xc,%esp
  800cd2:	ff 75 0c             	pushl  0xc(%ebp)
  800cd5:	ff 75 08             	pushl  0x8(%ebp)
  800cd8:	50                   	push   %eax
  800cd9:	68 18 39 80 00       	push   $0x803918
  800cde:	6a 74                	push   $0x74
  800ce0:	e8 b2 02 00 00       	call   800f97 <cprintf_colored>
  800ce5:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800ce8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ceb:	83 ec 08             	sub    $0x8,%esp
  800cee:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf1:	50                   	push   %eax
  800cf2:	e8 04 02 00 00       	call   800efb <vcprintf>
  800cf7:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	6a 00                	push   $0x0
  800cff:	68 40 39 80 00       	push   $0x803940
  800d04:	e8 f2 01 00 00       	call   800efb <vcprintf>
  800d09:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800d0c:	e8 7d ff ff ff       	call   800c8e <exit>

	// should not return here
	while (1) ;
  800d11:	eb fe                	jmp    800d11 <_panic+0x75>

00800d13 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800d13:	55                   	push   %ebp
  800d14:	89 e5                	mov    %esp,%ebp
  800d16:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800d19:	a1 20 40 80 00       	mov    0x804020,%eax
  800d1e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800d24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d27:	39 c2                	cmp    %eax,%edx
  800d29:	74 14                	je     800d3f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800d2b:	83 ec 04             	sub    $0x4,%esp
  800d2e:	68 44 39 80 00       	push   $0x803944
  800d33:	6a 26                	push   $0x26
  800d35:	68 90 39 80 00       	push   $0x803990
  800d3a:	e8 5d ff ff ff       	call   800c9c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800d3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800d46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d4d:	e9 c5 00 00 00       	jmp    800e17 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d55:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5f:	01 d0                	add    %edx,%eax
  800d61:	8b 00                	mov    (%eax),%eax
  800d63:	85 c0                	test   %eax,%eax
  800d65:	75 08                	jne    800d6f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d67:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d6a:	e9 a5 00 00 00       	jmp    800e14 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d6f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d76:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d7d:	eb 69                	jmp    800de8 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d7f:	a1 20 40 80 00       	mov    0x804020,%eax
  800d84:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800d8a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d8d:	89 d0                	mov    %edx,%eax
  800d8f:	01 c0                	add    %eax,%eax
  800d91:	01 d0                	add    %edx,%eax
  800d93:	c1 e0 03             	shl    $0x3,%eax
  800d96:	01 c8                	add    %ecx,%eax
  800d98:	8a 40 04             	mov    0x4(%eax),%al
  800d9b:	84 c0                	test   %al,%al
  800d9d:	75 46                	jne    800de5 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d9f:	a1 20 40 80 00       	mov    0x804020,%eax
  800da4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800daa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800dad:	89 d0                	mov    %edx,%eax
  800daf:	01 c0                	add    %eax,%eax
  800db1:	01 d0                	add    %edx,%eax
  800db3:	c1 e0 03             	shl    $0x3,%eax
  800db6:	01 c8                	add    %ecx,%eax
  800db8:	8b 00                	mov    (%eax),%eax
  800dba:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800dbd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800dc0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800dc5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800dc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dca:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	01 c8                	add    %ecx,%eax
  800dd6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800dd8:	39 c2                	cmp    %eax,%edx
  800dda:	75 09                	jne    800de5 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ddc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800de3:	eb 15                	jmp    800dfa <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800de5:	ff 45 e8             	incl   -0x18(%ebp)
  800de8:	a1 20 40 80 00       	mov    0x804020,%eax
  800ded:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800df3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800df6:	39 c2                	cmp    %eax,%edx
  800df8:	77 85                	ja     800d7f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800dfa:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800dfe:	75 14                	jne    800e14 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800e00:	83 ec 04             	sub    $0x4,%esp
  800e03:	68 9c 39 80 00       	push   $0x80399c
  800e08:	6a 3a                	push   $0x3a
  800e0a:	68 90 39 80 00       	push   $0x803990
  800e0f:	e8 88 fe ff ff       	call   800c9c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800e14:	ff 45 f0             	incl   -0x10(%ebp)
  800e17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e1a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800e1d:	0f 8c 2f ff ff ff    	jl     800d52 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800e23:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e2a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800e31:	eb 26                	jmp    800e59 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800e33:	a1 20 40 80 00       	mov    0x804020,%eax
  800e38:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800e3e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e41:	89 d0                	mov    %edx,%eax
  800e43:	01 c0                	add    %eax,%eax
  800e45:	01 d0                	add    %edx,%eax
  800e47:	c1 e0 03             	shl    $0x3,%eax
  800e4a:	01 c8                	add    %ecx,%eax
  800e4c:	8a 40 04             	mov    0x4(%eax),%al
  800e4f:	3c 01                	cmp    $0x1,%al
  800e51:	75 03                	jne    800e56 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800e53:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e56:	ff 45 e0             	incl   -0x20(%ebp)
  800e59:	a1 20 40 80 00       	mov    0x804020,%eax
  800e5e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800e64:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e67:	39 c2                	cmp    %eax,%edx
  800e69:	77 c8                	ja     800e33 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e6e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e71:	74 14                	je     800e87 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e73:	83 ec 04             	sub    $0x4,%esp
  800e76:	68 f0 39 80 00       	push   $0x8039f0
  800e7b:	6a 44                	push   $0x44
  800e7d:	68 90 39 80 00       	push   $0x803990
  800e82:	e8 15 fe ff ff       	call   800c9c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800e87:	90                   	nop
  800e88:	c9                   	leave  
  800e89:	c3                   	ret    

00800e8a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800e8a:	55                   	push   %ebp
  800e8b:	89 e5                	mov    %esp,%ebp
  800e8d:	53                   	push   %ebx
  800e8e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800e91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e94:	8b 00                	mov    (%eax),%eax
  800e96:	8d 48 01             	lea    0x1(%eax),%ecx
  800e99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e9c:	89 0a                	mov    %ecx,(%edx)
  800e9e:	8b 55 08             	mov    0x8(%ebp),%edx
  800ea1:	88 d1                	mov    %dl,%cl
  800ea3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ea6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800eaa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ead:	8b 00                	mov    (%eax),%eax
  800eaf:	3d ff 00 00 00       	cmp    $0xff,%eax
  800eb4:	75 30                	jne    800ee6 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800eb6:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800ebc:	a0 40 40 80 00       	mov    0x804040,%al
  800ec1:	0f b6 c0             	movzbl %al,%eax
  800ec4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ec7:	8b 09                	mov    (%ecx),%ecx
  800ec9:	89 cb                	mov    %ecx,%ebx
  800ecb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ece:	83 c1 08             	add    $0x8,%ecx
  800ed1:	52                   	push   %edx
  800ed2:	50                   	push   %eax
  800ed3:	53                   	push   %ebx
  800ed4:	51                   	push   %ecx
  800ed5:	e8 79 17 00 00       	call   802653 <sys_cputs>
  800eda:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800edd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ee6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee9:	8b 40 04             	mov    0x4(%eax),%eax
  800eec:	8d 50 01             	lea    0x1(%eax),%edx
  800eef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef2:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ef5:	90                   	nop
  800ef6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ef9:	c9                   	leave  
  800efa:	c3                   	ret    

00800efb <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800efb:	55                   	push   %ebp
  800efc:	89 e5                	mov    %esp,%ebp
  800efe:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800f04:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800f0b:	00 00 00 
	b.cnt = 0;
  800f0e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800f15:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800f18:	ff 75 0c             	pushl  0xc(%ebp)
  800f1b:	ff 75 08             	pushl  0x8(%ebp)
  800f1e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f24:	50                   	push   %eax
  800f25:	68 8a 0e 80 00       	push   $0x800e8a
  800f2a:	e8 5a 02 00 00       	call   801189 <vprintfmt>
  800f2f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800f32:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800f38:	a0 40 40 80 00       	mov    0x804040,%al
  800f3d:	0f b6 c0             	movzbl %al,%eax
  800f40:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800f46:	52                   	push   %edx
  800f47:	50                   	push   %eax
  800f48:	51                   	push   %ecx
  800f49:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f4f:	83 c0 08             	add    $0x8,%eax
  800f52:	50                   	push   %eax
  800f53:	e8 fb 16 00 00       	call   802653 <sys_cputs>
  800f58:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f5b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800f62:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f68:	c9                   	leave  
  800f69:	c3                   	ret    

00800f6a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f6a:	55                   	push   %ebp
  800f6b:	89 e5                	mov    %esp,%ebp
  800f6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f70:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800f77:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	83 ec 08             	sub    $0x8,%esp
  800f83:	ff 75 f4             	pushl  -0xc(%ebp)
  800f86:	50                   	push   %eax
  800f87:	e8 6f ff ff ff       	call   800efb <vcprintf>
  800f8c:	83 c4 10             	add    $0x10,%esp
  800f8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800f92:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f95:	c9                   	leave  
  800f96:	c3                   	ret    

00800f97 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800f97:	55                   	push   %ebp
  800f98:	89 e5                	mov    %esp,%ebp
  800f9a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f9d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	c1 e0 08             	shl    $0x8,%eax
  800faa:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800faf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fb2:	83 c0 04             	add    $0x4,%eax
  800fb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800fb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbb:	83 ec 08             	sub    $0x8,%esp
  800fbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800fc1:	50                   	push   %eax
  800fc2:	e8 34 ff ff ff       	call   800efb <vcprintf>
  800fc7:	83 c4 10             	add    $0x10,%esp
  800fca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800fcd:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800fd4:	07 00 00 

	return cnt;
  800fd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fda:	c9                   	leave  
  800fdb:	c3                   	ret    

00800fdc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800fdc:	55                   	push   %ebp
  800fdd:	89 e5                	mov    %esp,%ebp
  800fdf:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800fe2:	e8 b0 16 00 00       	call   802697 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800fe7:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fea:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	83 ec 08             	sub    $0x8,%esp
  800ff3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ff6:	50                   	push   %eax
  800ff7:	e8 ff fe ff ff       	call   800efb <vcprintf>
  800ffc:	83 c4 10             	add    $0x10,%esp
  800fff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801002:	e8 aa 16 00 00       	call   8026b1 <sys_unlock_cons>
	return cnt;
  801007:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80100a:	c9                   	leave  
  80100b:	c3                   	ret    

0080100c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80100c:	55                   	push   %ebp
  80100d:	89 e5                	mov    %esp,%ebp
  80100f:	53                   	push   %ebx
  801010:	83 ec 14             	sub    $0x14,%esp
  801013:	8b 45 10             	mov    0x10(%ebp),%eax
  801016:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801019:	8b 45 14             	mov    0x14(%ebp),%eax
  80101c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80101f:	8b 45 18             	mov    0x18(%ebp),%eax
  801022:	ba 00 00 00 00       	mov    $0x0,%edx
  801027:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80102a:	77 55                	ja     801081 <printnum+0x75>
  80102c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80102f:	72 05                	jb     801036 <printnum+0x2a>
  801031:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801034:	77 4b                	ja     801081 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801036:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801039:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80103c:	8b 45 18             	mov    0x18(%ebp),%eax
  80103f:	ba 00 00 00 00       	mov    $0x0,%edx
  801044:	52                   	push   %edx
  801045:	50                   	push   %eax
  801046:	ff 75 f4             	pushl  -0xc(%ebp)
  801049:	ff 75 f0             	pushl  -0x10(%ebp)
  80104c:	e8 f7 22 00 00       	call   803348 <__udivdi3>
  801051:	83 c4 10             	add    $0x10,%esp
  801054:	83 ec 04             	sub    $0x4,%esp
  801057:	ff 75 20             	pushl  0x20(%ebp)
  80105a:	53                   	push   %ebx
  80105b:	ff 75 18             	pushl  0x18(%ebp)
  80105e:	52                   	push   %edx
  80105f:	50                   	push   %eax
  801060:	ff 75 0c             	pushl  0xc(%ebp)
  801063:	ff 75 08             	pushl  0x8(%ebp)
  801066:	e8 a1 ff ff ff       	call   80100c <printnum>
  80106b:	83 c4 20             	add    $0x20,%esp
  80106e:	eb 1a                	jmp    80108a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801070:	83 ec 08             	sub    $0x8,%esp
  801073:	ff 75 0c             	pushl  0xc(%ebp)
  801076:	ff 75 20             	pushl  0x20(%ebp)
  801079:	8b 45 08             	mov    0x8(%ebp),%eax
  80107c:	ff d0                	call   *%eax
  80107e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801081:	ff 4d 1c             	decl   0x1c(%ebp)
  801084:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801088:	7f e6                	jg     801070 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80108a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80108d:	bb 00 00 00 00       	mov    $0x0,%ebx
  801092:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801095:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801098:	53                   	push   %ebx
  801099:	51                   	push   %ecx
  80109a:	52                   	push   %edx
  80109b:	50                   	push   %eax
  80109c:	e8 b7 23 00 00       	call   803458 <__umoddi3>
  8010a1:	83 c4 10             	add    $0x10,%esp
  8010a4:	05 54 3c 80 00       	add    $0x803c54,%eax
  8010a9:	8a 00                	mov    (%eax),%al
  8010ab:	0f be c0             	movsbl %al,%eax
  8010ae:	83 ec 08             	sub    $0x8,%esp
  8010b1:	ff 75 0c             	pushl  0xc(%ebp)
  8010b4:	50                   	push   %eax
  8010b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b8:	ff d0                	call   *%eax
  8010ba:	83 c4 10             	add    $0x10,%esp
}
  8010bd:	90                   	nop
  8010be:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8010c1:	c9                   	leave  
  8010c2:	c3                   	ret    

008010c3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8010c3:	55                   	push   %ebp
  8010c4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010c6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010ca:	7e 1c                	jle    8010e8 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8010cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cf:	8b 00                	mov    (%eax),%eax
  8010d1:	8d 50 08             	lea    0x8(%eax),%edx
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	89 10                	mov    %edx,(%eax)
  8010d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dc:	8b 00                	mov    (%eax),%eax
  8010de:	83 e8 08             	sub    $0x8,%eax
  8010e1:	8b 50 04             	mov    0x4(%eax),%edx
  8010e4:	8b 00                	mov    (%eax),%eax
  8010e6:	eb 40                	jmp    801128 <getuint+0x65>
	else if (lflag)
  8010e8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010ec:	74 1e                	je     80110c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8010ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f1:	8b 00                	mov    (%eax),%eax
  8010f3:	8d 50 04             	lea    0x4(%eax),%edx
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	89 10                	mov    %edx,(%eax)
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	8b 00                	mov    (%eax),%eax
  801100:	83 e8 04             	sub    $0x4,%eax
  801103:	8b 00                	mov    (%eax),%eax
  801105:	ba 00 00 00 00       	mov    $0x0,%edx
  80110a:	eb 1c                	jmp    801128 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80110c:	8b 45 08             	mov    0x8(%ebp),%eax
  80110f:	8b 00                	mov    (%eax),%eax
  801111:	8d 50 04             	lea    0x4(%eax),%edx
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
  801117:	89 10                	mov    %edx,(%eax)
  801119:	8b 45 08             	mov    0x8(%ebp),%eax
  80111c:	8b 00                	mov    (%eax),%eax
  80111e:	83 e8 04             	sub    $0x4,%eax
  801121:	8b 00                	mov    (%eax),%eax
  801123:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801128:	5d                   	pop    %ebp
  801129:	c3                   	ret    

0080112a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80112a:	55                   	push   %ebp
  80112b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80112d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801131:	7e 1c                	jle    80114f <getint+0x25>
		return va_arg(*ap, long long);
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	8b 00                	mov    (%eax),%eax
  801138:	8d 50 08             	lea    0x8(%eax),%edx
  80113b:	8b 45 08             	mov    0x8(%ebp),%eax
  80113e:	89 10                	mov    %edx,(%eax)
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8b 00                	mov    (%eax),%eax
  801145:	83 e8 08             	sub    $0x8,%eax
  801148:	8b 50 04             	mov    0x4(%eax),%edx
  80114b:	8b 00                	mov    (%eax),%eax
  80114d:	eb 38                	jmp    801187 <getint+0x5d>
	else if (lflag)
  80114f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801153:	74 1a                	je     80116f <getint+0x45>
		return va_arg(*ap, long);
  801155:	8b 45 08             	mov    0x8(%ebp),%eax
  801158:	8b 00                	mov    (%eax),%eax
  80115a:	8d 50 04             	lea    0x4(%eax),%edx
  80115d:	8b 45 08             	mov    0x8(%ebp),%eax
  801160:	89 10                	mov    %edx,(%eax)
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	8b 00                	mov    (%eax),%eax
  801167:	83 e8 04             	sub    $0x4,%eax
  80116a:	8b 00                	mov    (%eax),%eax
  80116c:	99                   	cltd   
  80116d:	eb 18                	jmp    801187 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80116f:	8b 45 08             	mov    0x8(%ebp),%eax
  801172:	8b 00                	mov    (%eax),%eax
  801174:	8d 50 04             	lea    0x4(%eax),%edx
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	89 10                	mov    %edx,(%eax)
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8b 00                	mov    (%eax),%eax
  801181:	83 e8 04             	sub    $0x4,%eax
  801184:	8b 00                	mov    (%eax),%eax
  801186:	99                   	cltd   
}
  801187:	5d                   	pop    %ebp
  801188:	c3                   	ret    

00801189 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801189:	55                   	push   %ebp
  80118a:	89 e5                	mov    %esp,%ebp
  80118c:	56                   	push   %esi
  80118d:	53                   	push   %ebx
  80118e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801191:	eb 17                	jmp    8011aa <vprintfmt+0x21>
			if (ch == '\0')
  801193:	85 db                	test   %ebx,%ebx
  801195:	0f 84 c1 03 00 00    	je     80155c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80119b:	83 ec 08             	sub    $0x8,%esp
  80119e:	ff 75 0c             	pushl  0xc(%ebp)
  8011a1:	53                   	push   %ebx
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	ff d0                	call   *%eax
  8011a7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ad:	8d 50 01             	lea    0x1(%eax),%edx
  8011b0:	89 55 10             	mov    %edx,0x10(%ebp)
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	0f b6 d8             	movzbl %al,%ebx
  8011b8:	83 fb 25             	cmp    $0x25,%ebx
  8011bb:	75 d6                	jne    801193 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8011bd:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8011c1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8011c8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8011cf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8011d6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8011dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	0f b6 d8             	movzbl %al,%ebx
  8011eb:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8011ee:	83 f8 5b             	cmp    $0x5b,%eax
  8011f1:	0f 87 3d 03 00 00    	ja     801534 <vprintfmt+0x3ab>
  8011f7:	8b 04 85 78 3c 80 00 	mov    0x803c78(,%eax,4),%eax
  8011fe:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801200:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801204:	eb d7                	jmp    8011dd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801206:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80120a:	eb d1                	jmp    8011dd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80120c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801213:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801216:	89 d0                	mov    %edx,%eax
  801218:	c1 e0 02             	shl    $0x2,%eax
  80121b:	01 d0                	add    %edx,%eax
  80121d:	01 c0                	add    %eax,%eax
  80121f:	01 d8                	add    %ebx,%eax
  801221:	83 e8 30             	sub    $0x30,%eax
  801224:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801227:	8b 45 10             	mov    0x10(%ebp),%eax
  80122a:	8a 00                	mov    (%eax),%al
  80122c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80122f:	83 fb 2f             	cmp    $0x2f,%ebx
  801232:	7e 3e                	jle    801272 <vprintfmt+0xe9>
  801234:	83 fb 39             	cmp    $0x39,%ebx
  801237:	7f 39                	jg     801272 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801239:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80123c:	eb d5                	jmp    801213 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80123e:	8b 45 14             	mov    0x14(%ebp),%eax
  801241:	83 c0 04             	add    $0x4,%eax
  801244:	89 45 14             	mov    %eax,0x14(%ebp)
  801247:	8b 45 14             	mov    0x14(%ebp),%eax
  80124a:	83 e8 04             	sub    $0x4,%eax
  80124d:	8b 00                	mov    (%eax),%eax
  80124f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801252:	eb 1f                	jmp    801273 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801254:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801258:	79 83                	jns    8011dd <vprintfmt+0x54>
				width = 0;
  80125a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801261:	e9 77 ff ff ff       	jmp    8011dd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801266:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80126d:	e9 6b ff ff ff       	jmp    8011dd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801272:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801273:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801277:	0f 89 60 ff ff ff    	jns    8011dd <vprintfmt+0x54>
				width = precision, precision = -1;
  80127d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801280:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801283:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80128a:	e9 4e ff ff ff       	jmp    8011dd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80128f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801292:	e9 46 ff ff ff       	jmp    8011dd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801297:	8b 45 14             	mov    0x14(%ebp),%eax
  80129a:	83 c0 04             	add    $0x4,%eax
  80129d:	89 45 14             	mov    %eax,0x14(%ebp)
  8012a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a3:	83 e8 04             	sub    $0x4,%eax
  8012a6:	8b 00                	mov    (%eax),%eax
  8012a8:	83 ec 08             	sub    $0x8,%esp
  8012ab:	ff 75 0c             	pushl  0xc(%ebp)
  8012ae:	50                   	push   %eax
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	ff d0                	call   *%eax
  8012b4:	83 c4 10             	add    $0x10,%esp
			break;
  8012b7:	e9 9b 02 00 00       	jmp    801557 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8012bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bf:	83 c0 04             	add    $0x4,%eax
  8012c2:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c8:	83 e8 04             	sub    $0x4,%eax
  8012cb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8012cd:	85 db                	test   %ebx,%ebx
  8012cf:	79 02                	jns    8012d3 <vprintfmt+0x14a>
				err = -err;
  8012d1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8012d3:	83 fb 64             	cmp    $0x64,%ebx
  8012d6:	7f 0b                	jg     8012e3 <vprintfmt+0x15a>
  8012d8:	8b 34 9d c0 3a 80 00 	mov    0x803ac0(,%ebx,4),%esi
  8012df:	85 f6                	test   %esi,%esi
  8012e1:	75 19                	jne    8012fc <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8012e3:	53                   	push   %ebx
  8012e4:	68 65 3c 80 00       	push   $0x803c65
  8012e9:	ff 75 0c             	pushl  0xc(%ebp)
  8012ec:	ff 75 08             	pushl  0x8(%ebp)
  8012ef:	e8 70 02 00 00       	call   801564 <printfmt>
  8012f4:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8012f7:	e9 5b 02 00 00       	jmp    801557 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8012fc:	56                   	push   %esi
  8012fd:	68 6e 3c 80 00       	push   $0x803c6e
  801302:	ff 75 0c             	pushl  0xc(%ebp)
  801305:	ff 75 08             	pushl  0x8(%ebp)
  801308:	e8 57 02 00 00       	call   801564 <printfmt>
  80130d:	83 c4 10             	add    $0x10,%esp
			break;
  801310:	e9 42 02 00 00       	jmp    801557 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801315:	8b 45 14             	mov    0x14(%ebp),%eax
  801318:	83 c0 04             	add    $0x4,%eax
  80131b:	89 45 14             	mov    %eax,0x14(%ebp)
  80131e:	8b 45 14             	mov    0x14(%ebp),%eax
  801321:	83 e8 04             	sub    $0x4,%eax
  801324:	8b 30                	mov    (%eax),%esi
  801326:	85 f6                	test   %esi,%esi
  801328:	75 05                	jne    80132f <vprintfmt+0x1a6>
				p = "(null)";
  80132a:	be 71 3c 80 00       	mov    $0x803c71,%esi
			if (width > 0 && padc != '-')
  80132f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801333:	7e 6d                	jle    8013a2 <vprintfmt+0x219>
  801335:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801339:	74 67                	je     8013a2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80133b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80133e:	83 ec 08             	sub    $0x8,%esp
  801341:	50                   	push   %eax
  801342:	56                   	push   %esi
  801343:	e8 1e 03 00 00       	call   801666 <strnlen>
  801348:	83 c4 10             	add    $0x10,%esp
  80134b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80134e:	eb 16                	jmp    801366 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801350:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801354:	83 ec 08             	sub    $0x8,%esp
  801357:	ff 75 0c             	pushl  0xc(%ebp)
  80135a:	50                   	push   %eax
  80135b:	8b 45 08             	mov    0x8(%ebp),%eax
  80135e:	ff d0                	call   *%eax
  801360:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801363:	ff 4d e4             	decl   -0x1c(%ebp)
  801366:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80136a:	7f e4                	jg     801350 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80136c:	eb 34                	jmp    8013a2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80136e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801372:	74 1c                	je     801390 <vprintfmt+0x207>
  801374:	83 fb 1f             	cmp    $0x1f,%ebx
  801377:	7e 05                	jle    80137e <vprintfmt+0x1f5>
  801379:	83 fb 7e             	cmp    $0x7e,%ebx
  80137c:	7e 12                	jle    801390 <vprintfmt+0x207>
					putch('?', putdat);
  80137e:	83 ec 08             	sub    $0x8,%esp
  801381:	ff 75 0c             	pushl  0xc(%ebp)
  801384:	6a 3f                	push   $0x3f
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	ff d0                	call   *%eax
  80138b:	83 c4 10             	add    $0x10,%esp
  80138e:	eb 0f                	jmp    80139f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801390:	83 ec 08             	sub    $0x8,%esp
  801393:	ff 75 0c             	pushl  0xc(%ebp)
  801396:	53                   	push   %ebx
  801397:	8b 45 08             	mov    0x8(%ebp),%eax
  80139a:	ff d0                	call   *%eax
  80139c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80139f:	ff 4d e4             	decl   -0x1c(%ebp)
  8013a2:	89 f0                	mov    %esi,%eax
  8013a4:	8d 70 01             	lea    0x1(%eax),%esi
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	0f be d8             	movsbl %al,%ebx
  8013ac:	85 db                	test   %ebx,%ebx
  8013ae:	74 24                	je     8013d4 <vprintfmt+0x24b>
  8013b0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013b4:	78 b8                	js     80136e <vprintfmt+0x1e5>
  8013b6:	ff 4d e0             	decl   -0x20(%ebp)
  8013b9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013bd:	79 af                	jns    80136e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013bf:	eb 13                	jmp    8013d4 <vprintfmt+0x24b>
				putch(' ', putdat);
  8013c1:	83 ec 08             	sub    $0x8,%esp
  8013c4:	ff 75 0c             	pushl  0xc(%ebp)
  8013c7:	6a 20                	push   $0x20
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	ff d0                	call   *%eax
  8013ce:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013d1:	ff 4d e4             	decl   -0x1c(%ebp)
  8013d4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013d8:	7f e7                	jg     8013c1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8013da:	e9 78 01 00 00       	jmp    801557 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8013df:	83 ec 08             	sub    $0x8,%esp
  8013e2:	ff 75 e8             	pushl  -0x18(%ebp)
  8013e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8013e8:	50                   	push   %eax
  8013e9:	e8 3c fd ff ff       	call   80112a <getint>
  8013ee:	83 c4 10             	add    $0x10,%esp
  8013f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8013f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013fd:	85 d2                	test   %edx,%edx
  8013ff:	79 23                	jns    801424 <vprintfmt+0x29b>
				putch('-', putdat);
  801401:	83 ec 08             	sub    $0x8,%esp
  801404:	ff 75 0c             	pushl  0xc(%ebp)
  801407:	6a 2d                	push   $0x2d
  801409:	8b 45 08             	mov    0x8(%ebp),%eax
  80140c:	ff d0                	call   *%eax
  80140e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801411:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801414:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801417:	f7 d8                	neg    %eax
  801419:	83 d2 00             	adc    $0x0,%edx
  80141c:	f7 da                	neg    %edx
  80141e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801421:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801424:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80142b:	e9 bc 00 00 00       	jmp    8014ec <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801430:	83 ec 08             	sub    $0x8,%esp
  801433:	ff 75 e8             	pushl  -0x18(%ebp)
  801436:	8d 45 14             	lea    0x14(%ebp),%eax
  801439:	50                   	push   %eax
  80143a:	e8 84 fc ff ff       	call   8010c3 <getuint>
  80143f:	83 c4 10             	add    $0x10,%esp
  801442:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801445:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801448:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80144f:	e9 98 00 00 00       	jmp    8014ec <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801454:	83 ec 08             	sub    $0x8,%esp
  801457:	ff 75 0c             	pushl  0xc(%ebp)
  80145a:	6a 58                	push   $0x58
  80145c:	8b 45 08             	mov    0x8(%ebp),%eax
  80145f:	ff d0                	call   *%eax
  801461:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801464:	83 ec 08             	sub    $0x8,%esp
  801467:	ff 75 0c             	pushl  0xc(%ebp)
  80146a:	6a 58                	push   $0x58
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	ff d0                	call   *%eax
  801471:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801474:	83 ec 08             	sub    $0x8,%esp
  801477:	ff 75 0c             	pushl  0xc(%ebp)
  80147a:	6a 58                	push   $0x58
  80147c:	8b 45 08             	mov    0x8(%ebp),%eax
  80147f:	ff d0                	call   *%eax
  801481:	83 c4 10             	add    $0x10,%esp
			break;
  801484:	e9 ce 00 00 00       	jmp    801557 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801489:	83 ec 08             	sub    $0x8,%esp
  80148c:	ff 75 0c             	pushl  0xc(%ebp)
  80148f:	6a 30                	push   $0x30
  801491:	8b 45 08             	mov    0x8(%ebp),%eax
  801494:	ff d0                	call   *%eax
  801496:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801499:	83 ec 08             	sub    $0x8,%esp
  80149c:	ff 75 0c             	pushl  0xc(%ebp)
  80149f:	6a 78                	push   $0x78
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	ff d0                	call   *%eax
  8014a6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8014a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014ac:	83 c0 04             	add    $0x4,%eax
  8014af:	89 45 14             	mov    %eax,0x14(%ebp)
  8014b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b5:	83 e8 04             	sub    $0x4,%eax
  8014b8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8014ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014bd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8014c4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8014cb:	eb 1f                	jmp    8014ec <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8014cd:	83 ec 08             	sub    $0x8,%esp
  8014d0:	ff 75 e8             	pushl  -0x18(%ebp)
  8014d3:	8d 45 14             	lea    0x14(%ebp),%eax
  8014d6:	50                   	push   %eax
  8014d7:	e8 e7 fb ff ff       	call   8010c3 <getuint>
  8014dc:	83 c4 10             	add    $0x10,%esp
  8014df:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8014e5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8014ec:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8014f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8014f3:	83 ec 04             	sub    $0x4,%esp
  8014f6:	52                   	push   %edx
  8014f7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8014fa:	50                   	push   %eax
  8014fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8014fe:	ff 75 f0             	pushl  -0x10(%ebp)
  801501:	ff 75 0c             	pushl  0xc(%ebp)
  801504:	ff 75 08             	pushl  0x8(%ebp)
  801507:	e8 00 fb ff ff       	call   80100c <printnum>
  80150c:	83 c4 20             	add    $0x20,%esp
			break;
  80150f:	eb 46                	jmp    801557 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801511:	83 ec 08             	sub    $0x8,%esp
  801514:	ff 75 0c             	pushl  0xc(%ebp)
  801517:	53                   	push   %ebx
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	ff d0                	call   *%eax
  80151d:	83 c4 10             	add    $0x10,%esp
			break;
  801520:	eb 35                	jmp    801557 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801522:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801529:	eb 2c                	jmp    801557 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80152b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801532:	eb 23                	jmp    801557 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801534:	83 ec 08             	sub    $0x8,%esp
  801537:	ff 75 0c             	pushl  0xc(%ebp)
  80153a:	6a 25                	push   $0x25
  80153c:	8b 45 08             	mov    0x8(%ebp),%eax
  80153f:	ff d0                	call   *%eax
  801541:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801544:	ff 4d 10             	decl   0x10(%ebp)
  801547:	eb 03                	jmp    80154c <vprintfmt+0x3c3>
  801549:	ff 4d 10             	decl   0x10(%ebp)
  80154c:	8b 45 10             	mov    0x10(%ebp),%eax
  80154f:	48                   	dec    %eax
  801550:	8a 00                	mov    (%eax),%al
  801552:	3c 25                	cmp    $0x25,%al
  801554:	75 f3                	jne    801549 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801556:	90                   	nop
		}
	}
  801557:	e9 35 fc ff ff       	jmp    801191 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80155c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80155d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801560:	5b                   	pop    %ebx
  801561:	5e                   	pop    %esi
  801562:	5d                   	pop    %ebp
  801563:	c3                   	ret    

00801564 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
  801567:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80156a:	8d 45 10             	lea    0x10(%ebp),%eax
  80156d:	83 c0 04             	add    $0x4,%eax
  801570:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801573:	8b 45 10             	mov    0x10(%ebp),%eax
  801576:	ff 75 f4             	pushl  -0xc(%ebp)
  801579:	50                   	push   %eax
  80157a:	ff 75 0c             	pushl  0xc(%ebp)
  80157d:	ff 75 08             	pushl  0x8(%ebp)
  801580:	e8 04 fc ff ff       	call   801189 <vprintfmt>
  801585:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801588:	90                   	nop
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	8b 40 08             	mov    0x8(%eax),%eax
  801594:	8d 50 01             	lea    0x1(%eax),%edx
  801597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80159d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a0:	8b 10                	mov    (%eax),%edx
  8015a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a5:	8b 40 04             	mov    0x4(%eax),%eax
  8015a8:	39 c2                	cmp    %eax,%edx
  8015aa:	73 12                	jae    8015be <sprintputch+0x33>
		*b->buf++ = ch;
  8015ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015af:	8b 00                	mov    (%eax),%eax
  8015b1:	8d 48 01             	lea    0x1(%eax),%ecx
  8015b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b7:	89 0a                	mov    %ecx,(%edx)
  8015b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015bc:	88 10                	mov    %dl,(%eax)
}
  8015be:	90                   	nop
  8015bf:	5d                   	pop    %ebp
  8015c0:	c3                   	ret    

008015c1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8015cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d6:	01 d0                	add    %edx,%eax
  8015d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015db:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8015e2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015e6:	74 06                	je     8015ee <vsnprintf+0x2d>
  8015e8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015ec:	7f 07                	jg     8015f5 <vsnprintf+0x34>
		return -E_INVAL;
  8015ee:	b8 03 00 00 00       	mov    $0x3,%eax
  8015f3:	eb 20                	jmp    801615 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8015f5:	ff 75 14             	pushl  0x14(%ebp)
  8015f8:	ff 75 10             	pushl  0x10(%ebp)
  8015fb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8015fe:	50                   	push   %eax
  8015ff:	68 8b 15 80 00       	push   $0x80158b
  801604:	e8 80 fb ff ff       	call   801189 <vprintfmt>
  801609:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80160c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80160f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801612:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801615:	c9                   	leave  
  801616:	c3                   	ret    

00801617 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801617:	55                   	push   %ebp
  801618:	89 e5                	mov    %esp,%ebp
  80161a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80161d:	8d 45 10             	lea    0x10(%ebp),%eax
  801620:	83 c0 04             	add    $0x4,%eax
  801623:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801626:	8b 45 10             	mov    0x10(%ebp),%eax
  801629:	ff 75 f4             	pushl  -0xc(%ebp)
  80162c:	50                   	push   %eax
  80162d:	ff 75 0c             	pushl  0xc(%ebp)
  801630:	ff 75 08             	pushl  0x8(%ebp)
  801633:	e8 89 ff ff ff       	call   8015c1 <vsnprintf>
  801638:	83 c4 10             	add    $0x10,%esp
  80163b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80163e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
  801646:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801649:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801650:	eb 06                	jmp    801658 <strlen+0x15>
		n++;
  801652:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801655:	ff 45 08             	incl   0x8(%ebp)
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
  80165b:	8a 00                	mov    (%eax),%al
  80165d:	84 c0                	test   %al,%al
  80165f:	75 f1                	jne    801652 <strlen+0xf>
		n++;
	return n;
  801661:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
  801669:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80166c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801673:	eb 09                	jmp    80167e <strnlen+0x18>
		n++;
  801675:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801678:	ff 45 08             	incl   0x8(%ebp)
  80167b:	ff 4d 0c             	decl   0xc(%ebp)
  80167e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801682:	74 09                	je     80168d <strnlen+0x27>
  801684:	8b 45 08             	mov    0x8(%ebp),%eax
  801687:	8a 00                	mov    (%eax),%al
  801689:	84 c0                	test   %al,%al
  80168b:	75 e8                	jne    801675 <strnlen+0xf>
		n++;
	return n;
  80168d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801690:	c9                   	leave  
  801691:	c3                   	ret    

00801692 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801692:	55                   	push   %ebp
  801693:	89 e5                	mov    %esp,%ebp
  801695:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80169e:	90                   	nop
  80169f:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a2:	8d 50 01             	lea    0x1(%eax),%edx
  8016a5:	89 55 08             	mov    %edx,0x8(%ebp)
  8016a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ab:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ae:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016b1:	8a 12                	mov    (%edx),%dl
  8016b3:	88 10                	mov    %dl,(%eax)
  8016b5:	8a 00                	mov    (%eax),%al
  8016b7:	84 c0                	test   %al,%al
  8016b9:	75 e4                	jne    80169f <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
  8016c3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016cc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016d3:	eb 1f                	jmp    8016f4 <strncpy+0x34>
		*dst++ = *src;
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d8:	8d 50 01             	lea    0x1(%eax),%edx
  8016db:	89 55 08             	mov    %edx,0x8(%ebp)
  8016de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e1:	8a 12                	mov    (%edx),%dl
  8016e3:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	8a 00                	mov    (%eax),%al
  8016ea:	84 c0                	test   %al,%al
  8016ec:	74 03                	je     8016f1 <strncpy+0x31>
			src++;
  8016ee:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016f1:	ff 45 fc             	incl   -0x4(%ebp)
  8016f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016fa:	72 d9                	jb     8016d5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ff:	c9                   	leave  
  801700:	c3                   	ret    

00801701 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801701:	55                   	push   %ebp
  801702:	89 e5                	mov    %esp,%ebp
  801704:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801707:	8b 45 08             	mov    0x8(%ebp),%eax
  80170a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80170d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801711:	74 30                	je     801743 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801713:	eb 16                	jmp    80172b <strlcpy+0x2a>
			*dst++ = *src++;
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	8d 50 01             	lea    0x1(%eax),%edx
  80171b:	89 55 08             	mov    %edx,0x8(%ebp)
  80171e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801721:	8d 4a 01             	lea    0x1(%edx),%ecx
  801724:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801727:	8a 12                	mov    (%edx),%dl
  801729:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80172b:	ff 4d 10             	decl   0x10(%ebp)
  80172e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801732:	74 09                	je     80173d <strlcpy+0x3c>
  801734:	8b 45 0c             	mov    0xc(%ebp),%eax
  801737:	8a 00                	mov    (%eax),%al
  801739:	84 c0                	test   %al,%al
  80173b:	75 d8                	jne    801715 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80173d:	8b 45 08             	mov    0x8(%ebp),%eax
  801740:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801743:	8b 55 08             	mov    0x8(%ebp),%edx
  801746:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801749:	29 c2                	sub    %eax,%edx
  80174b:	89 d0                	mov    %edx,%eax
}
  80174d:	c9                   	leave  
  80174e:	c3                   	ret    

0080174f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80174f:	55                   	push   %ebp
  801750:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801752:	eb 06                	jmp    80175a <strcmp+0xb>
		p++, q++;
  801754:	ff 45 08             	incl   0x8(%ebp)
  801757:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80175a:	8b 45 08             	mov    0x8(%ebp),%eax
  80175d:	8a 00                	mov    (%eax),%al
  80175f:	84 c0                	test   %al,%al
  801761:	74 0e                	je     801771 <strcmp+0x22>
  801763:	8b 45 08             	mov    0x8(%ebp),%eax
  801766:	8a 10                	mov    (%eax),%dl
  801768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176b:	8a 00                	mov    (%eax),%al
  80176d:	38 c2                	cmp    %al,%dl
  80176f:	74 e3                	je     801754 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801771:	8b 45 08             	mov    0x8(%ebp),%eax
  801774:	8a 00                	mov    (%eax),%al
  801776:	0f b6 d0             	movzbl %al,%edx
  801779:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177c:	8a 00                	mov    (%eax),%al
  80177e:	0f b6 c0             	movzbl %al,%eax
  801781:	29 c2                	sub    %eax,%edx
  801783:	89 d0                	mov    %edx,%eax
}
  801785:	5d                   	pop    %ebp
  801786:	c3                   	ret    

00801787 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80178a:	eb 09                	jmp    801795 <strncmp+0xe>
		n--, p++, q++;
  80178c:	ff 4d 10             	decl   0x10(%ebp)
  80178f:	ff 45 08             	incl   0x8(%ebp)
  801792:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801795:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801799:	74 17                	je     8017b2 <strncmp+0x2b>
  80179b:	8b 45 08             	mov    0x8(%ebp),%eax
  80179e:	8a 00                	mov    (%eax),%al
  8017a0:	84 c0                	test   %al,%al
  8017a2:	74 0e                	je     8017b2 <strncmp+0x2b>
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	8a 10                	mov    (%eax),%dl
  8017a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ac:	8a 00                	mov    (%eax),%al
  8017ae:	38 c2                	cmp    %al,%dl
  8017b0:	74 da                	je     80178c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b6:	75 07                	jne    8017bf <strncmp+0x38>
		return 0;
  8017b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8017bd:	eb 14                	jmp    8017d3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	8a 00                	mov    (%eax),%al
  8017c4:	0f b6 d0             	movzbl %al,%edx
  8017c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ca:	8a 00                	mov    (%eax),%al
  8017cc:	0f b6 c0             	movzbl %al,%eax
  8017cf:	29 c2                	sub    %eax,%edx
  8017d1:	89 d0                	mov    %edx,%eax
}
  8017d3:	5d                   	pop    %ebp
  8017d4:	c3                   	ret    

008017d5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
  8017d8:	83 ec 04             	sub    $0x4,%esp
  8017db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017de:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017e1:	eb 12                	jmp    8017f5 <strchr+0x20>
		if (*s == c)
  8017e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e6:	8a 00                	mov    (%eax),%al
  8017e8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017eb:	75 05                	jne    8017f2 <strchr+0x1d>
			return (char *) s;
  8017ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f0:	eb 11                	jmp    801803 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017f2:	ff 45 08             	incl   0x8(%ebp)
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	8a 00                	mov    (%eax),%al
  8017fa:	84 c0                	test   %al,%al
  8017fc:	75 e5                	jne    8017e3 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017fe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
  801808:	83 ec 04             	sub    $0x4,%esp
  80180b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80180e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801811:	eb 0d                	jmp    801820 <strfind+0x1b>
		if (*s == c)
  801813:	8b 45 08             	mov    0x8(%ebp),%eax
  801816:	8a 00                	mov    (%eax),%al
  801818:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80181b:	74 0e                	je     80182b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80181d:	ff 45 08             	incl   0x8(%ebp)
  801820:	8b 45 08             	mov    0x8(%ebp),%eax
  801823:	8a 00                	mov    (%eax),%al
  801825:	84 c0                	test   %al,%al
  801827:	75 ea                	jne    801813 <strfind+0xe>
  801829:	eb 01                	jmp    80182c <strfind+0x27>
		if (*s == c)
			break;
  80182b:	90                   	nop
	return (char *) s;
  80182c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80182f:	c9                   	leave  
  801830:	c3                   	ret    

00801831 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801831:	55                   	push   %ebp
  801832:	89 e5                	mov    %esp,%ebp
  801834:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80183d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801841:	76 63                	jbe    8018a6 <memset+0x75>
		uint64 data_block = c;
  801843:	8b 45 0c             	mov    0xc(%ebp),%eax
  801846:	99                   	cltd   
  801847:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80184a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80184d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801850:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801853:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801857:	c1 e0 08             	shl    $0x8,%eax
  80185a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80185d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801860:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801863:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801866:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80186a:	c1 e0 10             	shl    $0x10,%eax
  80186d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801870:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801873:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801876:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801879:	89 c2                	mov    %eax,%edx
  80187b:	b8 00 00 00 00       	mov    $0x0,%eax
  801880:	09 45 f0             	or     %eax,-0x10(%ebp)
  801883:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801886:	eb 18                	jmp    8018a0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801888:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80188b:	8d 41 08             	lea    0x8(%ecx),%eax
  80188e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801891:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801894:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801897:	89 01                	mov    %eax,(%ecx)
  801899:	89 51 04             	mov    %edx,0x4(%ecx)
  80189c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018a4:	77 e2                	ja     801888 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018aa:	74 23                	je     8018cf <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018af:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018b2:	eb 0e                	jmp    8018c2 <memset+0x91>
			*p8++ = (uint8)c;
  8018b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b7:	8d 50 01             	lea    0x1(%eax),%edx
  8018ba:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018c0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018c8:	89 55 10             	mov    %edx,0x10(%ebp)
  8018cb:	85 c0                	test   %eax,%eax
  8018cd:	75 e5                	jne    8018b4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018d2:	c9                   	leave  
  8018d3:	c3                   	ret    

008018d4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018d4:	55                   	push   %ebp
  8018d5:	89 e5                	mov    %esp,%ebp
  8018d7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018e6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018ea:	76 24                	jbe    801910 <memcpy+0x3c>
		while(n >= 8){
  8018ec:	eb 1c                	jmp    80190a <memcpy+0x36>
			*d64 = *s64;
  8018ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018f1:	8b 50 04             	mov    0x4(%eax),%edx
  8018f4:	8b 00                	mov    (%eax),%eax
  8018f6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018f9:	89 01                	mov    %eax,(%ecx)
  8018fb:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018fe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801902:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801906:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80190a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80190e:	77 de                	ja     8018ee <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801910:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801914:	74 31                	je     801947 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801916:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801919:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80191c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801922:	eb 16                	jmp    80193a <memcpy+0x66>
			*d8++ = *s8++;
  801924:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801927:	8d 50 01             	lea    0x1(%eax),%edx
  80192a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80192d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801930:	8d 4a 01             	lea    0x1(%edx),%ecx
  801933:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801936:	8a 12                	mov    (%edx),%dl
  801938:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80193a:	8b 45 10             	mov    0x10(%ebp),%eax
  80193d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801940:	89 55 10             	mov    %edx,0x10(%ebp)
  801943:	85 c0                	test   %eax,%eax
  801945:	75 dd                	jne    801924 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801947:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
  80194f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801952:	8b 45 0c             	mov    0xc(%ebp),%eax
  801955:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80195e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801961:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801964:	73 50                	jae    8019b6 <memmove+0x6a>
  801966:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801969:	8b 45 10             	mov    0x10(%ebp),%eax
  80196c:	01 d0                	add    %edx,%eax
  80196e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801971:	76 43                	jbe    8019b6 <memmove+0x6a>
		s += n;
  801973:	8b 45 10             	mov    0x10(%ebp),%eax
  801976:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801979:	8b 45 10             	mov    0x10(%ebp),%eax
  80197c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80197f:	eb 10                	jmp    801991 <memmove+0x45>
			*--d = *--s;
  801981:	ff 4d f8             	decl   -0x8(%ebp)
  801984:	ff 4d fc             	decl   -0x4(%ebp)
  801987:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80198a:	8a 10                	mov    (%eax),%dl
  80198c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80198f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801991:	8b 45 10             	mov    0x10(%ebp),%eax
  801994:	8d 50 ff             	lea    -0x1(%eax),%edx
  801997:	89 55 10             	mov    %edx,0x10(%ebp)
  80199a:	85 c0                	test   %eax,%eax
  80199c:	75 e3                	jne    801981 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80199e:	eb 23                	jmp    8019c3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a3:	8d 50 01             	lea    0x1(%eax),%edx
  8019a6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ac:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019af:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019b2:	8a 12                	mov    (%edx),%dl
  8019b4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8019bf:	85 c0                	test   %eax,%eax
  8019c1:	75 dd                	jne    8019a0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019c3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019c6:	c9                   	leave  
  8019c7:	c3                   	ret    

008019c8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019c8:	55                   	push   %ebp
  8019c9:	89 e5                	mov    %esp,%ebp
  8019cb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019da:	eb 2a                	jmp    801a06 <memcmp+0x3e>
		if (*s1 != *s2)
  8019dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019df:	8a 10                	mov    (%eax),%dl
  8019e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e4:	8a 00                	mov    (%eax),%al
  8019e6:	38 c2                	cmp    %al,%dl
  8019e8:	74 16                	je     801a00 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ed:	8a 00                	mov    (%eax),%al
  8019ef:	0f b6 d0             	movzbl %al,%edx
  8019f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f5:	8a 00                	mov    (%eax),%al
  8019f7:	0f b6 c0             	movzbl %al,%eax
  8019fa:	29 c2                	sub    %eax,%edx
  8019fc:	89 d0                	mov    %edx,%eax
  8019fe:	eb 18                	jmp    801a18 <memcmp+0x50>
		s1++, s2++;
  801a00:	ff 45 fc             	incl   -0x4(%ebp)
  801a03:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a06:	8b 45 10             	mov    0x10(%ebp),%eax
  801a09:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a0c:	89 55 10             	mov    %edx,0x10(%ebp)
  801a0f:	85 c0                	test   %eax,%eax
  801a11:	75 c9                	jne    8019dc <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a13:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
  801a1d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a20:	8b 55 08             	mov    0x8(%ebp),%edx
  801a23:	8b 45 10             	mov    0x10(%ebp),%eax
  801a26:	01 d0                	add    %edx,%eax
  801a28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a2b:	eb 15                	jmp    801a42 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a30:	8a 00                	mov    (%eax),%al
  801a32:	0f b6 d0             	movzbl %al,%edx
  801a35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a38:	0f b6 c0             	movzbl %al,%eax
  801a3b:	39 c2                	cmp    %eax,%edx
  801a3d:	74 0d                	je     801a4c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a3f:	ff 45 08             	incl   0x8(%ebp)
  801a42:	8b 45 08             	mov    0x8(%ebp),%eax
  801a45:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a48:	72 e3                	jb     801a2d <memfind+0x13>
  801a4a:	eb 01                	jmp    801a4d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a4c:	90                   	nop
	return (void *) s;
  801a4d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
  801a55:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a5f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a66:	eb 03                	jmp    801a6b <strtol+0x19>
		s++;
  801a68:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6e:	8a 00                	mov    (%eax),%al
  801a70:	3c 20                	cmp    $0x20,%al
  801a72:	74 f4                	je     801a68 <strtol+0x16>
  801a74:	8b 45 08             	mov    0x8(%ebp),%eax
  801a77:	8a 00                	mov    (%eax),%al
  801a79:	3c 09                	cmp    $0x9,%al
  801a7b:	74 eb                	je     801a68 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a80:	8a 00                	mov    (%eax),%al
  801a82:	3c 2b                	cmp    $0x2b,%al
  801a84:	75 05                	jne    801a8b <strtol+0x39>
		s++;
  801a86:	ff 45 08             	incl   0x8(%ebp)
  801a89:	eb 13                	jmp    801a9e <strtol+0x4c>
	else if (*s == '-')
  801a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8e:	8a 00                	mov    (%eax),%al
  801a90:	3c 2d                	cmp    $0x2d,%al
  801a92:	75 0a                	jne    801a9e <strtol+0x4c>
		s++, neg = 1;
  801a94:	ff 45 08             	incl   0x8(%ebp)
  801a97:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a9e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801aa2:	74 06                	je     801aaa <strtol+0x58>
  801aa4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801aa8:	75 20                	jne    801aca <strtol+0x78>
  801aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  801aad:	8a 00                	mov    (%eax),%al
  801aaf:	3c 30                	cmp    $0x30,%al
  801ab1:	75 17                	jne    801aca <strtol+0x78>
  801ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab6:	40                   	inc    %eax
  801ab7:	8a 00                	mov    (%eax),%al
  801ab9:	3c 78                	cmp    $0x78,%al
  801abb:	75 0d                	jne    801aca <strtol+0x78>
		s += 2, base = 16;
  801abd:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ac1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ac8:	eb 28                	jmp    801af2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801aca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ace:	75 15                	jne    801ae5 <strtol+0x93>
  801ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad3:	8a 00                	mov    (%eax),%al
  801ad5:	3c 30                	cmp    $0x30,%al
  801ad7:	75 0c                	jne    801ae5 <strtol+0x93>
		s++, base = 8;
  801ad9:	ff 45 08             	incl   0x8(%ebp)
  801adc:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801ae3:	eb 0d                	jmp    801af2 <strtol+0xa0>
	else if (base == 0)
  801ae5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae9:	75 07                	jne    801af2 <strtol+0xa0>
		base = 10;
  801aeb:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	8a 00                	mov    (%eax),%al
  801af7:	3c 2f                	cmp    $0x2f,%al
  801af9:	7e 19                	jle    801b14 <strtol+0xc2>
  801afb:	8b 45 08             	mov    0x8(%ebp),%eax
  801afe:	8a 00                	mov    (%eax),%al
  801b00:	3c 39                	cmp    $0x39,%al
  801b02:	7f 10                	jg     801b14 <strtol+0xc2>
			dig = *s - '0';
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	8a 00                	mov    (%eax),%al
  801b09:	0f be c0             	movsbl %al,%eax
  801b0c:	83 e8 30             	sub    $0x30,%eax
  801b0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b12:	eb 42                	jmp    801b56 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b14:	8b 45 08             	mov    0x8(%ebp),%eax
  801b17:	8a 00                	mov    (%eax),%al
  801b19:	3c 60                	cmp    $0x60,%al
  801b1b:	7e 19                	jle    801b36 <strtol+0xe4>
  801b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b20:	8a 00                	mov    (%eax),%al
  801b22:	3c 7a                	cmp    $0x7a,%al
  801b24:	7f 10                	jg     801b36 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b26:	8b 45 08             	mov    0x8(%ebp),%eax
  801b29:	8a 00                	mov    (%eax),%al
  801b2b:	0f be c0             	movsbl %al,%eax
  801b2e:	83 e8 57             	sub    $0x57,%eax
  801b31:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b34:	eb 20                	jmp    801b56 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b36:	8b 45 08             	mov    0x8(%ebp),%eax
  801b39:	8a 00                	mov    (%eax),%al
  801b3b:	3c 40                	cmp    $0x40,%al
  801b3d:	7e 39                	jle    801b78 <strtol+0x126>
  801b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b42:	8a 00                	mov    (%eax),%al
  801b44:	3c 5a                	cmp    $0x5a,%al
  801b46:	7f 30                	jg     801b78 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b48:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4b:	8a 00                	mov    (%eax),%al
  801b4d:	0f be c0             	movsbl %al,%eax
  801b50:	83 e8 37             	sub    $0x37,%eax
  801b53:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b59:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b5c:	7d 19                	jge    801b77 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b5e:	ff 45 08             	incl   0x8(%ebp)
  801b61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b64:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b68:	89 c2                	mov    %eax,%edx
  801b6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6d:	01 d0                	add    %edx,%eax
  801b6f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b72:	e9 7b ff ff ff       	jmp    801af2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b77:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b78:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b7c:	74 08                	je     801b86 <strtol+0x134>
		*endptr = (char *) s;
  801b7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b81:	8b 55 08             	mov    0x8(%ebp),%edx
  801b84:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b86:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b8a:	74 07                	je     801b93 <strtol+0x141>
  801b8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b8f:	f7 d8                	neg    %eax
  801b91:	eb 03                	jmp    801b96 <strtol+0x144>
  801b93:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b96:	c9                   	leave  
  801b97:	c3                   	ret    

00801b98 <ltostr>:

void
ltostr(long value, char *str)
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
  801b9b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801ba5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bb0:	79 13                	jns    801bc5 <ltostr+0x2d>
	{
		neg = 1;
  801bb2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bbc:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bbf:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bc2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801bcd:	99                   	cltd   
  801bce:	f7 f9                	idiv   %ecx
  801bd0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bd6:	8d 50 01             	lea    0x1(%eax),%edx
  801bd9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bdc:	89 c2                	mov    %eax,%edx
  801bde:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be1:	01 d0                	add    %edx,%eax
  801be3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801be6:	83 c2 30             	add    $0x30,%edx
  801be9:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801beb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801bee:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801bf3:	f7 e9                	imul   %ecx
  801bf5:	c1 fa 02             	sar    $0x2,%edx
  801bf8:	89 c8                	mov    %ecx,%eax
  801bfa:	c1 f8 1f             	sar    $0x1f,%eax
  801bfd:	29 c2                	sub    %eax,%edx
  801bff:	89 d0                	mov    %edx,%eax
  801c01:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c04:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c08:	75 bb                	jne    801bc5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c14:	48                   	dec    %eax
  801c15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c18:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c1c:	74 3d                	je     801c5b <ltostr+0xc3>
		start = 1 ;
  801c1e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c25:	eb 34                	jmp    801c5b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c27:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2d:	01 d0                	add    %edx,%eax
  801c2f:	8a 00                	mov    (%eax),%al
  801c31:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c34:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3a:	01 c2                	add    %eax,%edx
  801c3c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c42:	01 c8                	add    %ecx,%eax
  801c44:	8a 00                	mov    (%eax),%al
  801c46:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c48:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4e:	01 c2                	add    %eax,%edx
  801c50:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c53:	88 02                	mov    %al,(%edx)
		start++ ;
  801c55:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c58:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c5e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c61:	7c c4                	jl     801c27 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c63:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c69:	01 d0                	add    %edx,%eax
  801c6b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c6e:	90                   	nop
  801c6f:	c9                   	leave  
  801c70:	c3                   	ret    

00801c71 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c71:	55                   	push   %ebp
  801c72:	89 e5                	mov    %esp,%ebp
  801c74:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c77:	ff 75 08             	pushl  0x8(%ebp)
  801c7a:	e8 c4 f9 ff ff       	call   801643 <strlen>
  801c7f:	83 c4 04             	add    $0x4,%esp
  801c82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c85:	ff 75 0c             	pushl  0xc(%ebp)
  801c88:	e8 b6 f9 ff ff       	call   801643 <strlen>
  801c8d:	83 c4 04             	add    $0x4,%esp
  801c90:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c93:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c9a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ca1:	eb 17                	jmp    801cba <strcconcat+0x49>
		final[s] = str1[s] ;
  801ca3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ca6:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca9:	01 c2                	add    %eax,%edx
  801cab:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cae:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb1:	01 c8                	add    %ecx,%eax
  801cb3:	8a 00                	mov    (%eax),%al
  801cb5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801cb7:	ff 45 fc             	incl   -0x4(%ebp)
  801cba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cbd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cc0:	7c e1                	jl     801ca3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cc2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cc9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801cd0:	eb 1f                	jmp    801cf1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801cd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd5:	8d 50 01             	lea    0x1(%eax),%edx
  801cd8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cdb:	89 c2                	mov    %eax,%edx
  801cdd:	8b 45 10             	mov    0x10(%ebp),%eax
  801ce0:	01 c2                	add    %eax,%edx
  801ce2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ce5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce8:	01 c8                	add    %ecx,%eax
  801cea:	8a 00                	mov    (%eax),%al
  801cec:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801cee:	ff 45 f8             	incl   -0x8(%ebp)
  801cf1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cf4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cf7:	7c d9                	jl     801cd2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cf9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cfc:	8b 45 10             	mov    0x10(%ebp),%eax
  801cff:	01 d0                	add    %edx,%eax
  801d01:	c6 00 00             	movb   $0x0,(%eax)
}
  801d04:	90                   	nop
  801d05:	c9                   	leave  
  801d06:	c3                   	ret    

00801d07 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d07:	55                   	push   %ebp
  801d08:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d0a:	8b 45 14             	mov    0x14(%ebp),%eax
  801d0d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d13:	8b 45 14             	mov    0x14(%ebp),%eax
  801d16:	8b 00                	mov    (%eax),%eax
  801d18:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d1f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d22:	01 d0                	add    %edx,%eax
  801d24:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d2a:	eb 0c                	jmp    801d38 <strsplit+0x31>
			*string++ = 0;
  801d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2f:	8d 50 01             	lea    0x1(%eax),%edx
  801d32:	89 55 08             	mov    %edx,0x8(%ebp)
  801d35:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d38:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3b:	8a 00                	mov    (%eax),%al
  801d3d:	84 c0                	test   %al,%al
  801d3f:	74 18                	je     801d59 <strsplit+0x52>
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	8a 00                	mov    (%eax),%al
  801d46:	0f be c0             	movsbl %al,%eax
  801d49:	50                   	push   %eax
  801d4a:	ff 75 0c             	pushl  0xc(%ebp)
  801d4d:	e8 83 fa ff ff       	call   8017d5 <strchr>
  801d52:	83 c4 08             	add    $0x8,%esp
  801d55:	85 c0                	test   %eax,%eax
  801d57:	75 d3                	jne    801d2c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d59:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5c:	8a 00                	mov    (%eax),%al
  801d5e:	84 c0                	test   %al,%al
  801d60:	74 5a                	je     801dbc <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d62:	8b 45 14             	mov    0x14(%ebp),%eax
  801d65:	8b 00                	mov    (%eax),%eax
  801d67:	83 f8 0f             	cmp    $0xf,%eax
  801d6a:	75 07                	jne    801d73 <strsplit+0x6c>
		{
			return 0;
  801d6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d71:	eb 66                	jmp    801dd9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d73:	8b 45 14             	mov    0x14(%ebp),%eax
  801d76:	8b 00                	mov    (%eax),%eax
  801d78:	8d 48 01             	lea    0x1(%eax),%ecx
  801d7b:	8b 55 14             	mov    0x14(%ebp),%edx
  801d7e:	89 0a                	mov    %ecx,(%edx)
  801d80:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d87:	8b 45 10             	mov    0x10(%ebp),%eax
  801d8a:	01 c2                	add    %eax,%edx
  801d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d91:	eb 03                	jmp    801d96 <strsplit+0x8f>
			string++;
  801d93:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d96:	8b 45 08             	mov    0x8(%ebp),%eax
  801d99:	8a 00                	mov    (%eax),%al
  801d9b:	84 c0                	test   %al,%al
  801d9d:	74 8b                	je     801d2a <strsplit+0x23>
  801d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801da2:	8a 00                	mov    (%eax),%al
  801da4:	0f be c0             	movsbl %al,%eax
  801da7:	50                   	push   %eax
  801da8:	ff 75 0c             	pushl  0xc(%ebp)
  801dab:	e8 25 fa ff ff       	call   8017d5 <strchr>
  801db0:	83 c4 08             	add    $0x8,%esp
  801db3:	85 c0                	test   %eax,%eax
  801db5:	74 dc                	je     801d93 <strsplit+0x8c>
			string++;
	}
  801db7:	e9 6e ff ff ff       	jmp    801d2a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dbc:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dbd:	8b 45 14             	mov    0x14(%ebp),%eax
  801dc0:	8b 00                	mov    (%eax),%eax
  801dc2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dc9:	8b 45 10             	mov    0x10(%ebp),%eax
  801dcc:	01 d0                	add    %edx,%eax
  801dce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801dd4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801dd9:	c9                   	leave  
  801dda:	c3                   	ret    

00801ddb <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ddb:	55                   	push   %ebp
  801ddc:	89 e5                	mov    %esp,%ebp
  801dde:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801de1:	8b 45 08             	mov    0x8(%ebp),%eax
  801de4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801de7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801dee:	eb 4a                	jmp    801e3a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801df0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801df3:	8b 45 08             	mov    0x8(%ebp),%eax
  801df6:	01 c2                	add    %eax,%edx
  801df8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dfe:	01 c8                	add    %ecx,%eax
  801e00:	8a 00                	mov    (%eax),%al
  801e02:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e04:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e0a:	01 d0                	add    %edx,%eax
  801e0c:	8a 00                	mov    (%eax),%al
  801e0e:	3c 40                	cmp    $0x40,%al
  801e10:	7e 25                	jle    801e37 <str2lower+0x5c>
  801e12:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e18:	01 d0                	add    %edx,%eax
  801e1a:	8a 00                	mov    (%eax),%al
  801e1c:	3c 5a                	cmp    $0x5a,%al
  801e1e:	7f 17                	jg     801e37 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e23:	8b 45 08             	mov    0x8(%ebp),%eax
  801e26:	01 d0                	add    %edx,%eax
  801e28:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e2b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e2e:	01 ca                	add    %ecx,%edx
  801e30:	8a 12                	mov    (%edx),%dl
  801e32:	83 c2 20             	add    $0x20,%edx
  801e35:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e37:	ff 45 fc             	incl   -0x4(%ebp)
  801e3a:	ff 75 0c             	pushl  0xc(%ebp)
  801e3d:	e8 01 f8 ff ff       	call   801643 <strlen>
  801e42:	83 c4 04             	add    $0x4,%esp
  801e45:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e48:	7f a6                	jg     801df0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e4d:	c9                   	leave  
  801e4e:	c3                   	ret    

00801e4f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e4f:	55                   	push   %ebp
  801e50:	89 e5                	mov    %esp,%ebp
  801e52:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e55:	a1 10 40 80 00       	mov    0x804010,%eax
  801e5a:	85 c0                	test   %eax,%eax
  801e5c:	74 2d                	je     801e8b <uheap_init+0x3c>
	{
		buddy_init();
  801e5e:	e8 38 0d 00 00       	call   802b9b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e63:	e8 e2 0b 00 00       	call   802a4a <sys_get_uheap_strategy>
  801e68:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801e6d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801e74:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e77:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801e7e:	00 00 80 
		__firstTimeFlag = 0;
  801e81:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801e88:	00 00 00 
	}
}
  801e8b:	90                   	nop
  801e8c:	c9                   	leave  
  801e8d:	c3                   	ret    

00801e8e <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e8e:	55                   	push   %ebp
  801e8f:	89 e5                	mov    %esp,%ebp
  801e91:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e94:	8b 45 08             	mov    0x8(%ebp),%eax
  801e97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e9d:	05 00 00 00 80       	add    $0x80000000,%eax
  801ea2:	c1 e8 0c             	shr    $0xc,%eax
  801ea5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ea8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801eab:	c9                   	leave  
  801eac:	c3                   	ret    

00801ead <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ead:	55                   	push   %ebp
  801eae:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb3:	05 00 00 08 00       	add    $0x80000,%eax
  801eb8:	c1 e0 0c             	shl    $0xc,%eax
}
  801ebb:	5d                   	pop    %ebp
  801ebc:	c3                   	ret    

00801ebd <uremgap>:

void uremgap(uint32 curgap)
{
  801ebd:	55                   	push   %ebp
  801ebe:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801eca:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ecf:	74 1d                	je     801eee <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801edb:	8b 55 08             	mov    0x8(%ebp),%edx
  801ede:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801ee5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801eec:	eb 0f                	jmp    801efd <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801eee:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ef8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801efd:	8b 45 08             	mov    0x8(%ebp),%eax
  801f00:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f07:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f0c:	74 1d                	je     801f2b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f11:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f18:	8b 55 08             	mov    0x8(%ebp),%edx
  801f1b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801f22:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801f29:	eb 0f                	jmp    801f3a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f35:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801f44:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f48:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801f52:	00 00 00 a0 
}
  801f56:	90                   	nop
  801f57:	5d                   	pop    %ebp
  801f58:	c3                   	ret    

00801f59 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f59:	55                   	push   %ebp
  801f5a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f5f:	8b 55 08             	mov    0x8(%ebp),%edx
  801f62:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f69:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f70:	75 1a                	jne    801f8c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f72:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801f78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801f82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f85:	a3 08 40 80 00       	mov    %eax,0x804008
  801f8a:	eb 21                	jmp    801fad <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8f:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801f96:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f99:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fad:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801fb7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fbc:	74 16                	je     801fd4 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801fc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fcb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801fd2:	eb 08                	jmp    801fdc <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd7:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801fdc:	90                   	nop
  801fdd:	5d                   	pop    %ebp
  801fde:	c3                   	ret    

00801fdf <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801fdf:	55                   	push   %ebp
  801fe0:	89 e5                	mov    %esp,%ebp
  801fe2:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801fe5:	83 ec 0c             	sub    $0xc,%esp
  801fe8:	68 00 10 00 00       	push   $0x1000
  801fed:	e8 6a 00 00 00       	call   80205c <malloc>
  801ff2:	83 c4 10             	add    $0x10,%esp
  801ff5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ff8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ffc:	75 07                	jne    802005 <create_buddy_space+0x26>
  801ffe:	b8 00 00 00 00       	mov    $0x0,%eax
  802003:	eb 22                	jmp    802027 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802005:	83 ec 0c             	sub    $0xc,%esp
  802008:	ff 75 f4             	pushl  -0xc(%ebp)
  80200b:	e8 7e fe ff ff       	call   801e8e <ugetindex>
  802010:	83 c4 10             	add    $0x10,%esp
  802013:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802016:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802019:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  802020:	01 00 00 00 
	return va;
  802024:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802027:	c9                   	leave  
  802028:	c3                   	ret    

00802029 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802029:	55                   	push   %ebp
  80202a:	89 e5                	mov    %esp,%ebp
  80202c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80202f:	ff 75 08             	pushl  0x8(%ebp)
  802032:	e8 57 fe ff ff       	call   801e8e <ugetindex>
  802037:	83 c4 04             	add    $0x4,%esp
  80203a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80203d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802040:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  802047:	00 00 00 00 
	free(va);
  80204b:	83 ec 0c             	sub    $0xc,%esp
  80204e:	ff 75 08             	pushl  0x8(%ebp)
  802051:	e8 4c 02 00 00       	call   8022a2 <free>
  802056:	83 c4 10             	add    $0x10,%esp
}
  802059:	90                   	nop
  80205a:	c9                   	leave  
  80205b:	c3                   	ret    

0080205c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
  80205f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802062:	e8 e8 fd ff ff       	call   801e4f <uheap_init>
	if (size == 0) return NULL ;
  802067:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80206b:	75 0a                	jne    802077 <malloc+0x1b>
  80206d:	b8 00 00 00 00       	mov    $0x0,%eax
  802072:	e9 29 02 00 00       	jmp    8022a0 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802077:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80207e:	77 13                	ja     802093 <malloc+0x37>
  802080:	83 ec 0c             	sub    $0xc,%esp
  802083:	ff 75 08             	pushl  0x8(%ebp)
  802086:	e8 ca 0b 00 00       	call   802c55 <alloc_block>
  80208b:	83 c4 10             	add    $0x10,%esp
  80208e:	e9 0d 02 00 00       	jmp    8022a0 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802093:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80209a:	76 0a                	jbe    8020a6 <malloc+0x4a>
  80209c:	b8 00 00 00 00       	mov    $0x0,%eax
  8020a1:	e9 fa 01 00 00       	jmp    8022a0 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8020a6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8020b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b3:	01 d0                	add    %edx,%eax
  8020b5:	48                   	dec    %eax
  8020b6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bc:	ba 00 00 00 00       	mov    $0x0,%edx
  8020c1:	f7 75 ec             	divl   -0x14(%ebp)
  8020c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c7:	29 d0                	sub    %edx,%eax
  8020c9:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8020cc:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020d3:	a1 08 40 80 00       	mov    0x804008,%eax
  8020d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020db:	eb 4b                	jmp    802128 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8020dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020e7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020ea:	75 08                	jne    8020f4 <malloc+0x98>
			mx = cur;
  8020ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020f2:	eb 3d                	jmp    802131 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020f4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020fb:	74 18                	je     802115 <malloc+0xb9>
  8020fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802100:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802107:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802111:	39 c2                	cmp    %eax,%edx
  802113:	73 06                	jae    80211b <malloc+0xbf>
  802115:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802118:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80211b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802125:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802128:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80212f:	75 ac                	jne    8020dd <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802131:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802138:	0f 84 a3 00 00 00    	je     8021e1 <malloc+0x185>
  80213e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802141:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802148:	3b 45 08             	cmp    0x8(%ebp),%eax
  80214b:	0f 86 90 00 00 00    	jbe    8021e1 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802151:	83 ec 0c             	sub    $0xc,%esp
  802154:	ff 75 f0             	pushl  -0x10(%ebp)
  802157:	e8 51 fd ff ff       	call   801ead <ugetaddr>
  80215c:	83 c4 10             	add    $0x10,%esp
  80215f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802162:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802165:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80216c:	2b 45 08             	sub    0x8(%ebp),%eax
  80216f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802172:	8b 45 08             	mov    0x8(%ebp),%eax
  802175:	c1 e8 0c             	shr    $0xc,%eax
  802178:	89 c2                	mov    %eax,%edx
  80217a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217d:	01 d0                	add    %edx,%eax
  80217f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802182:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802185:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80218c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80218f:	83 ec 0c             	sub    $0xc,%esp
  802192:	ff 75 f0             	pushl  -0x10(%ebp)
  802195:	e8 23 fd ff ff       	call   801ebd <uremgap>
  80219a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80219d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8021a3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8021aa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021ad:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021b0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8021b7:	83 ec 08             	sub    $0x8,%esp
  8021ba:	ff 75 dc             	pushl  -0x24(%ebp)
  8021bd:	ff 75 d8             	pushl  -0x28(%ebp)
  8021c0:	e8 94 fd ff ff       	call   801f59 <uaddgap>
  8021c5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021c8:	83 ec 08             	sub    $0x8,%esp
  8021cb:	ff 75 08             	pushl  0x8(%ebp)
  8021ce:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021d1:	e8 a9 09 00 00       	call   802b7f <sys_allocate_user_mem>
  8021d6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021dc:	e9 bf 00 00 00       	jmp    8022a0 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021e1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021e8:	74 51                	je     80223b <malloc+0x1df>
  8021ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ed:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021f4:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021f7:	75 42                	jne    80223b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021f9:	83 ec 0c             	sub    $0xc,%esp
  8021fc:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ff:	e8 a9 fc ff ff       	call   801ead <ugetaddr>
  802204:	83 c4 10             	add    $0x10,%esp
  802207:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80220a:	83 ec 0c             	sub    $0xc,%esp
  80220d:	ff 75 f0             	pushl  -0x10(%ebp)
  802210:	e8 a8 fc ff ff       	call   801ebd <uremgap>
  802215:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802218:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221b:	8b 55 08             	mov    0x8(%ebp),%edx
  80221e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802225:	83 ec 08             	sub    $0x8,%esp
  802228:	ff 75 08             	pushl  0x8(%ebp)
  80222b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80222e:	e8 4c 09 00 00       	call   802b7f <sys_allocate_user_mem>
  802233:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802236:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802239:	eb 65                	jmp    8022a0 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80223b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802240:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802245:	29 c2                	sub    %eax,%edx
  802247:	89 d0                	mov    %edx,%eax
  802249:	3b 45 08             	cmp    0x8(%ebp),%eax
  80224c:	73 07                	jae    802255 <malloc+0x1f9>
  80224e:	b8 00 00 00 00       	mov    $0x0,%eax
  802253:	eb 4b                	jmp    8022a0 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802255:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80225a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80225d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802260:	83 ec 0c             	sub    $0xc,%esp
  802263:	50                   	push   %eax
  802264:	e8 25 fc ff ff       	call   801e8e <ugetindex>
  802269:	83 c4 10             	add    $0x10,%esp
  80226c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80226f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802272:	8b 55 08             	mov    0x8(%ebp),%edx
  802275:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80227c:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802282:	8b 45 08             	mov    0x8(%ebp),%eax
  802285:	01 d0                	add    %edx,%eax
  802287:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80228c:	83 ec 08             	sub    $0x8,%esp
  80228f:	ff 75 08             	pushl  0x8(%ebp)
  802292:	ff 75 d0             	pushl  -0x30(%ebp)
  802295:	e8 e5 08 00 00       	call   802b7f <sys_allocate_user_mem>
  80229a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80229d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8022a0:	c9                   	leave  
  8022a1:	c3                   	ret    

008022a2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8022a2:	55                   	push   %ebp
  8022a3:	89 e5                	mov    %esp,%ebp
  8022a5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b1:	85 c0                	test   %eax,%eax
  8022b3:	0f 89 fd 01 00 00    	jns    8024b6 <free+0x214>
  8022b9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8022be:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022c1:	0f 83 ef 01 00 00    	jae    8024b6 <free+0x214>
  8022c7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022cb:	0f 84 e5 01 00 00    	je     8024b6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022d4:	50                   	push   %eax
  8022d5:	e8 b4 fb ff ff       	call   801e8e <ugetindex>
  8022da:	83 c4 04             	add    $0x4,%esp
  8022dd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022e3:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8022ea:	85 c0                	test   %eax,%eax
  8022ec:	74 13                	je     802301 <free+0x5f>
		free_block(virtual_address);
  8022ee:	83 ec 0c             	sub    $0xc,%esp
  8022f1:	ff 75 08             	pushl  0x8(%ebp)
  8022f4:	e8 12 0e 00 00       	call   80310b <free_block>
  8022f9:	83 c4 10             	add    $0x10,%esp
		return;
  8022fc:	e9 b9 01 00 00       	jmp    8024ba <free+0x218>
	}
	uint32 size = usz[index];
  802301:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802304:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80230b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80230e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802311:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802314:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80231b:	a1 08 40 80 00       	mov    0x804008,%eax
  802320:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802323:	eb 1b                	jmp    802340 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802325:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802328:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80232b:	73 1e                	jae    80234b <free+0xa9>
  80232d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802330:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802333:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802336:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80233d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802340:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802347:	75 dc                	jne    802325 <free+0x83>
  802349:	eb 01                	jmp    80234c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80234b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80234c:	83 ec 08             	sub    $0x8,%esp
  80234f:	ff 75 e0             	pushl  -0x20(%ebp)
  802352:	ff 75 f0             	pushl  -0x10(%ebp)
  802355:	e8 ff fb ff ff       	call   801f59 <uaddgap>
  80235a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80235d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802360:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802367:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80236a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80236d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802374:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802377:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80237e:	74 55                	je     8023d5 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802380:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802383:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80238a:	c1 e8 0c             	shr    $0xc,%eax
  80238d:	89 c2                	mov    %eax,%edx
  80238f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802392:	01 d0                	add    %edx,%eax
  802394:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802397:	75 3c                	jne    8023d5 <free+0x133>
			usz[cur] += usz[nxt];
  802399:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8023a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023a6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023ad:	01 c2                	add    %eax,%edx
  8023af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8023b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023bc:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8023c3:	00 00 00 00 
			uremgap(nxt);
  8023c7:	83 ec 0c             	sub    $0xc,%esp
  8023ca:	ff 75 dc             	pushl  -0x24(%ebp)
  8023cd:	e8 eb fa ff ff       	call   801ebd <uremgap>
  8023d2:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023d5:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023dc:	74 5b                	je     802439 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023de:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023e8:	c1 e8 0c             	shr    $0xc,%eax
  8023eb:	89 c2                	mov    %eax,%edx
  8023ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f0:	01 d0                	add    %edx,%eax
  8023f2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023f5:	75 42                	jne    802439 <free+0x197>
			usz[prv] += usz[cur];
  8023f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023fa:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802401:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802404:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80240b:	01 c2                	add    %eax,%edx
  80240d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802410:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802417:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80241a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802421:	00 00 00 00 
			uremgap(cur);
  802425:	83 ec 0c             	sub    $0xc,%esp
  802428:	ff 75 e0             	pushl  -0x20(%ebp)
  80242b:	e8 8d fa ff ff       	call   801ebd <uremgap>
  802430:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802433:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802436:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802439:	83 ec 08             	sub    $0x8,%esp
  80243c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80243f:	ff 75 ec             	pushl  -0x14(%ebp)
  802442:	e8 1c 07 00 00       	call   802b63 <sys_free_user_mem>
  802447:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80244a:	eb 5c                	jmp    8024a8 <free+0x206>
		uint32 tmp = ULastGap;
  80244c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802451:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802454:	83 ec 0c             	sub    $0xc,%esp
  802457:	ff 75 d4             	pushl  -0x2c(%ebp)
  80245a:	e8 4e fa ff ff       	call   801ead <ugetaddr>
  80245f:	83 c4 10             	add    $0x10,%esp
  802462:	89 c2                	mov    %eax,%edx
  802464:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802467:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80246e:	01 c2                	add    %eax,%edx
  802470:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802475:	39 c2                	cmp    %eax,%edx
  802477:	75 40                	jne    8024b9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802479:	83 ec 0c             	sub    $0xc,%esp
  80247c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80247f:	e8 29 fa ff ff       	call   801ead <ugetaddr>
  802484:	83 c4 10             	add    $0x10,%esp
  802487:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80248c:	83 ec 0c             	sub    $0xc,%esp
  80248f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802492:	e8 26 fa ff ff       	call   801ebd <uremgap>
  802497:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80249a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80249d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8024a4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024a8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8024ad:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024b2:	75 98                	jne    80244c <free+0x1aa>
  8024b4:	eb 04                	jmp    8024ba <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024b6:	90                   	nop
  8024b7:	eb 01                	jmp    8024ba <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024b9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024ba:	c9                   	leave  
  8024bb:	c3                   	ret    

008024bc <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024bc:	55                   	push   %ebp
  8024bd:	89 e5                	mov    %esp,%ebp
  8024bf:	83 ec 38             	sub    $0x38,%esp
  8024c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8024c5:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c8:	e8 82 f9 ff ff       	call   801e4f <uheap_init>
	if (size == 0) return NULL ;
  8024cd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024d1:	75 0a                	jne    8024dd <smalloc+0x21>
  8024d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8024d8:	e9 87 00 00 00       	jmp    802564 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024dd:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ea:	01 d0                	add    %edx,%eax
  8024ec:	48                   	dec    %eax
  8024ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f3:	ba 00 00 00 00       	mov    $0x0,%edx
  8024f8:	f7 75 f4             	divl   -0xc(%ebp)
  8024fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024fe:	29 d0                	sub    %edx,%eax
  802500:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802503:	83 ec 0c             	sub    $0xc,%esp
  802506:	ff 75 ec             	pushl  -0x14(%ebp)
  802509:	e8 4e fb ff ff       	call   80205c <malloc>
  80250e:	83 c4 10             	add    $0x10,%esp
  802511:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802514:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802518:	75 07                	jne    802521 <smalloc+0x65>
  80251a:	b8 00 00 00 00       	mov    $0x0,%eax
  80251f:	eb 43                	jmp    802564 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802521:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802525:	ff 75 e8             	pushl  -0x18(%ebp)
  802528:	50                   	push   %eax
  802529:	ff 75 0c             	pushl  0xc(%ebp)
  80252c:	ff 75 08             	pushl  0x8(%ebp)
  80252f:	e8 eb 02 00 00       	call   80281f <sys_create_shared_object>
  802534:	83 c4 10             	add    $0x10,%esp
  802537:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80253a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80253e:	74 0c                	je     80254c <smalloc+0x90>
  802540:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802544:	74 06                	je     80254c <smalloc+0x90>
  802546:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80254a:	75 15                	jne    802561 <smalloc+0xa5>
		free(va);
  80254c:	83 ec 0c             	sub    $0xc,%esp
  80254f:	ff 75 e8             	pushl  -0x18(%ebp)
  802552:	e8 4b fd ff ff       	call   8022a2 <free>
  802557:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80255a:	b8 00 00 00 00       	mov    $0x0,%eax
  80255f:	eb 03                	jmp    802564 <smalloc+0xa8>
	}
	return va;
  802561:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802564:	c9                   	leave  
  802565:	c3                   	ret    

00802566 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802566:	55                   	push   %ebp
  802567:	89 e5                	mov    %esp,%ebp
  802569:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80256c:	e8 de f8 ff ff       	call   801e4f <uheap_init>
	//==============================================================
	int size = 0;
  802571:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802578:	8b 45 08             	mov    0x8(%ebp),%eax
  80257b:	83 ec 04             	sub    $0x4,%esp
  80257e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802581:	52                   	push   %edx
  802582:	ff 75 0c             	pushl  0xc(%ebp)
  802585:	50                   	push   %eax
  802586:	e8 be 02 00 00       	call   802849 <sys_get_share_info>
  80258b:	83 c4 10             	add    $0x10,%esp
  80258e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802591:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802595:	75 07                	jne    80259e <sget+0x38>
  802597:	b8 00 00 00 00       	mov    $0x0,%eax
  80259c:	eb 6b                	jmp    802609 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80259e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8025a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025a8:	89 c2                	mov    %eax,%edx
  8025aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ad:	01 d0                	add    %edx,%eax
  8025af:	48                   	dec    %eax
  8025b0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b6:	ba 00 00 00 00       	mov    $0x0,%edx
  8025bb:	f7 75 f0             	divl   -0x10(%ebp)
  8025be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c1:	29 d0                	sub    %edx,%eax
  8025c3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c9:	83 ec 0c             	sub    $0xc,%esp
  8025cc:	50                   	push   %eax
  8025cd:	e8 8a fa ff ff       	call   80205c <malloc>
  8025d2:	83 c4 10             	add    $0x10,%esp
  8025d5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8025d8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025dc:	75 07                	jne    8025e5 <sget+0x7f>
  8025de:	b8 00 00 00 00       	mov    $0x0,%eax
  8025e3:	eb 24                	jmp    802609 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8025e5:	83 ec 08             	sub    $0x8,%esp
  8025e8:	ff 75 e8             	pushl  -0x18(%ebp)
  8025eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8025ee:	e8 74 02 00 00       	call   802867 <sys_get_shared_object>
  8025f3:	83 c4 10             	add    $0x10,%esp
  8025f6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8025f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025fd:	75 05                	jne    802604 <sget+0x9e>
  8025ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802602:	eb 05                	jmp    802609 <sget+0xa3>
	else return NULL;
  802604:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
  80260e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802611:	83 ec 04             	sub    $0x4,%esp
  802614:	68 e8 3d 80 00       	push   $0x803de8
  802619:	68 0b 01 00 00       	push   $0x10b
  80261e:	68 0c 3e 80 00       	push   $0x803e0c
  802623:	e8 74 e6 ff ff       	call   800c9c <_panic>

00802628 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
  80262b:	57                   	push   %edi
  80262c:	56                   	push   %esi
  80262d:	53                   	push   %ebx
  80262e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802631:	8b 45 08             	mov    0x8(%ebp),%eax
  802634:	8b 55 0c             	mov    0xc(%ebp),%edx
  802637:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80263a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80263d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802640:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802643:	cd 30                	int    $0x30
  802645:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802648:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80264b:	83 c4 10             	add    $0x10,%esp
  80264e:	5b                   	pop    %ebx
  80264f:	5e                   	pop    %esi
  802650:	5f                   	pop    %edi
  802651:	5d                   	pop    %ebp
  802652:	c3                   	ret    

00802653 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
  802656:	83 ec 04             	sub    $0x4,%esp
  802659:	8b 45 10             	mov    0x10(%ebp),%eax
  80265c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80265f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802662:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802666:	8b 45 08             	mov    0x8(%ebp),%eax
  802669:	6a 00                	push   $0x0
  80266b:	51                   	push   %ecx
  80266c:	52                   	push   %edx
  80266d:	ff 75 0c             	pushl  0xc(%ebp)
  802670:	50                   	push   %eax
  802671:	6a 00                	push   $0x0
  802673:	e8 b0 ff ff ff       	call   802628 <syscall>
  802678:	83 c4 18             	add    $0x18,%esp
}
  80267b:	90                   	nop
  80267c:	c9                   	leave  
  80267d:	c3                   	ret    

0080267e <sys_cgetc>:

int
sys_cgetc(void)
{
  80267e:	55                   	push   %ebp
  80267f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 02                	push   $0x2
  80268d:	e8 96 ff ff ff       	call   802628 <syscall>
  802692:	83 c4 18             	add    $0x18,%esp
}
  802695:	c9                   	leave  
  802696:	c3                   	ret    

00802697 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802697:	55                   	push   %ebp
  802698:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	6a 00                	push   $0x0
  8026a0:	6a 00                	push   $0x0
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 03                	push   $0x3
  8026a6:	e8 7d ff ff ff       	call   802628 <syscall>
  8026ab:	83 c4 18             	add    $0x18,%esp
}
  8026ae:	90                   	nop
  8026af:	c9                   	leave  
  8026b0:	c3                   	ret    

008026b1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026b1:	55                   	push   %ebp
  8026b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 04                	push   $0x4
  8026c0:	e8 63 ff ff ff       	call   802628 <syscall>
  8026c5:	83 c4 18             	add    $0x18,%esp
}
  8026c8:	90                   	nop
  8026c9:	c9                   	leave  
  8026ca:	c3                   	ret    

008026cb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8026cb:	55                   	push   %ebp
  8026cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8026ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 00                	push   $0x0
  8026da:	52                   	push   %edx
  8026db:	50                   	push   %eax
  8026dc:	6a 08                	push   $0x8
  8026de:	e8 45 ff ff ff       	call   802628 <syscall>
  8026e3:	83 c4 18             	add    $0x18,%esp
}
  8026e6:	c9                   	leave  
  8026e7:	c3                   	ret    

008026e8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026e8:	55                   	push   %ebp
  8026e9:	89 e5                	mov    %esp,%ebp
  8026eb:	56                   	push   %esi
  8026ec:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026ed:	8b 75 18             	mov    0x18(%ebp),%esi
  8026f0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026f3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fc:	56                   	push   %esi
  8026fd:	53                   	push   %ebx
  8026fe:	51                   	push   %ecx
  8026ff:	52                   	push   %edx
  802700:	50                   	push   %eax
  802701:	6a 09                	push   $0x9
  802703:	e8 20 ff ff ff       	call   802628 <syscall>
  802708:	83 c4 18             	add    $0x18,%esp
}
  80270b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80270e:	5b                   	pop    %ebx
  80270f:	5e                   	pop    %esi
  802710:	5d                   	pop    %ebp
  802711:	c3                   	ret    

00802712 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	ff 75 08             	pushl  0x8(%ebp)
  802720:	6a 0a                	push   $0xa
  802722:	e8 01 ff ff ff       	call   802628 <syscall>
  802727:	83 c4 18             	add    $0x18,%esp
}
  80272a:	c9                   	leave  
  80272b:	c3                   	ret    

0080272c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80272c:	55                   	push   %ebp
  80272d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	ff 75 0c             	pushl  0xc(%ebp)
  802738:	ff 75 08             	pushl  0x8(%ebp)
  80273b:	6a 0b                	push   $0xb
  80273d:	e8 e6 fe ff ff       	call   802628 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 0c                	push   $0xc
  802756:	e8 cd fe ff ff       	call   802628 <syscall>
  80275b:	83 c4 18             	add    $0x18,%esp
}
  80275e:	c9                   	leave  
  80275f:	c3                   	ret    

00802760 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802760:	55                   	push   %ebp
  802761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 0d                	push   $0xd
  80276f:	e8 b4 fe ff ff       	call   802628 <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
}
  802777:	c9                   	leave  
  802778:	c3                   	ret    

00802779 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802779:	55                   	push   %ebp
  80277a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 00                	push   $0x0
  802782:	6a 00                	push   $0x0
  802784:	6a 00                	push   $0x0
  802786:	6a 0e                	push   $0xe
  802788:	e8 9b fe ff ff       	call   802628 <syscall>
  80278d:	83 c4 18             	add    $0x18,%esp
}
  802790:	c9                   	leave  
  802791:	c3                   	ret    

00802792 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802792:	55                   	push   %ebp
  802793:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802795:	6a 00                	push   $0x0
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 0f                	push   $0xf
  8027a1:	e8 82 fe ff ff       	call   802628 <syscall>
  8027a6:	83 c4 18             	add    $0x18,%esp
}
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	ff 75 08             	pushl  0x8(%ebp)
  8027b9:	6a 10                	push   $0x10
  8027bb:	e8 68 fe ff ff       	call   802628 <syscall>
  8027c0:	83 c4 18             	add    $0x18,%esp
}
  8027c3:	c9                   	leave  
  8027c4:	c3                   	ret    

008027c5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8027c5:	55                   	push   %ebp
  8027c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 00                	push   $0x0
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 11                	push   $0x11
  8027d4:	e8 4f fe ff ff       	call   802628 <syscall>
  8027d9:	83 c4 18             	add    $0x18,%esp
}
  8027dc:	90                   	nop
  8027dd:	c9                   	leave  
  8027de:	c3                   	ret    

008027df <sys_cputc>:

void
sys_cputc(const char c)
{
  8027df:	55                   	push   %ebp
  8027e0:	89 e5                	mov    %esp,%ebp
  8027e2:	83 ec 04             	sub    $0x4,%esp
  8027e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027eb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	6a 00                	push   $0x0
  8027f5:	6a 00                	push   $0x0
  8027f7:	50                   	push   %eax
  8027f8:	6a 01                	push   $0x1
  8027fa:	e8 29 fe ff ff       	call   802628 <syscall>
  8027ff:	83 c4 18             	add    $0x18,%esp
}
  802802:	90                   	nop
  802803:	c9                   	leave  
  802804:	c3                   	ret    

00802805 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802805:	55                   	push   %ebp
  802806:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	6a 00                	push   $0x0
  802810:	6a 00                	push   $0x0
  802812:	6a 14                	push   $0x14
  802814:	e8 0f fe ff ff       	call   802628 <syscall>
  802819:	83 c4 18             	add    $0x18,%esp
}
  80281c:	90                   	nop
  80281d:	c9                   	leave  
  80281e:	c3                   	ret    

0080281f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80281f:	55                   	push   %ebp
  802820:	89 e5                	mov    %esp,%ebp
  802822:	83 ec 04             	sub    $0x4,%esp
  802825:	8b 45 10             	mov    0x10(%ebp),%eax
  802828:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80282b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80282e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802832:	8b 45 08             	mov    0x8(%ebp),%eax
  802835:	6a 00                	push   $0x0
  802837:	51                   	push   %ecx
  802838:	52                   	push   %edx
  802839:	ff 75 0c             	pushl  0xc(%ebp)
  80283c:	50                   	push   %eax
  80283d:	6a 15                	push   $0x15
  80283f:	e8 e4 fd ff ff       	call   802628 <syscall>
  802844:	83 c4 18             	add    $0x18,%esp
}
  802847:	c9                   	leave  
  802848:	c3                   	ret    

00802849 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802849:	55                   	push   %ebp
  80284a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80284c:	8b 55 10             	mov    0x10(%ebp),%edx
  80284f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	52                   	push   %edx
  802857:	50                   	push   %eax
  802858:	ff 75 08             	pushl  0x8(%ebp)
  80285b:	6a 16                	push   $0x16
  80285d:	e8 c6 fd ff ff       	call   802628 <syscall>
  802862:	83 c4 18             	add    $0x18,%esp
}
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80286a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80286d:	8b 45 08             	mov    0x8(%ebp),%eax
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	6a 00                	push   $0x0
  802876:	52                   	push   %edx
  802877:	50                   	push   %eax
  802878:	6a 17                	push   $0x17
  80287a:	e8 a9 fd ff ff       	call   802628 <syscall>
  80287f:	83 c4 18             	add    $0x18,%esp
}
  802882:	c9                   	leave  
  802883:	c3                   	ret    

00802884 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802884:	55                   	push   %ebp
  802885:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802887:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288a:	8b 45 08             	mov    0x8(%ebp),%eax
  80288d:	6a 00                	push   $0x0
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	52                   	push   %edx
  802894:	50                   	push   %eax
  802895:	6a 18                	push   $0x18
  802897:	e8 8c fd ff ff       	call   802628 <syscall>
  80289c:	83 c4 18             	add    $0x18,%esp
}
  80289f:	c9                   	leave  
  8028a0:	c3                   	ret    

008028a1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8028a1:	55                   	push   %ebp
  8028a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8028a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a7:	6a 00                	push   $0x0
  8028a9:	ff 75 14             	pushl  0x14(%ebp)
  8028ac:	ff 75 10             	pushl  0x10(%ebp)
  8028af:	ff 75 0c             	pushl  0xc(%ebp)
  8028b2:	50                   	push   %eax
  8028b3:	6a 19                	push   $0x19
  8028b5:	e8 6e fd ff ff       	call   802628 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_run_env>:

void sys_run_env(int32 envId)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8028c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	6a 00                	push   $0x0
  8028cb:	6a 00                	push   $0x0
  8028cd:	50                   	push   %eax
  8028ce:	6a 1a                	push   $0x1a
  8028d0:	e8 53 fd ff ff       	call   802628 <syscall>
  8028d5:	83 c4 18             	add    $0x18,%esp
}
  8028d8:	90                   	nop
  8028d9:	c9                   	leave  
  8028da:	c3                   	ret    

008028db <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028db:	55                   	push   %ebp
  8028dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028de:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 00                	push   $0x0
  8028e7:	6a 00                	push   $0x0
  8028e9:	50                   	push   %eax
  8028ea:	6a 1b                	push   $0x1b
  8028ec:	e8 37 fd ff ff       	call   802628 <syscall>
  8028f1:	83 c4 18             	add    $0x18,%esp
}
  8028f4:	c9                   	leave  
  8028f5:	c3                   	ret    

008028f6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028f6:	55                   	push   %ebp
  8028f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 00                	push   $0x0
  8028fd:	6a 00                	push   $0x0
  8028ff:	6a 00                	push   $0x0
  802901:	6a 00                	push   $0x0
  802903:	6a 05                	push   $0x5
  802905:	e8 1e fd ff ff       	call   802628 <syscall>
  80290a:	83 c4 18             	add    $0x18,%esp
}
  80290d:	c9                   	leave  
  80290e:	c3                   	ret    

0080290f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80290f:	55                   	push   %ebp
  802910:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 00                	push   $0x0
  802918:	6a 00                	push   $0x0
  80291a:	6a 00                	push   $0x0
  80291c:	6a 06                	push   $0x6
  80291e:	e8 05 fd ff ff       	call   802628 <syscall>
  802923:	83 c4 18             	add    $0x18,%esp
}
  802926:	c9                   	leave  
  802927:	c3                   	ret    

00802928 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802928:	55                   	push   %ebp
  802929:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	6a 00                	push   $0x0
  802931:	6a 00                	push   $0x0
  802933:	6a 00                	push   $0x0
  802935:	6a 07                	push   $0x7
  802937:	e8 ec fc ff ff       	call   802628 <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
}
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <sys_exit_env>:


void sys_exit_env(void)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 00                	push   $0x0
  80294c:	6a 00                	push   $0x0
  80294e:	6a 1c                	push   $0x1c
  802950:	e8 d3 fc ff ff       	call   802628 <syscall>
  802955:	83 c4 18             	add    $0x18,%esp
}
  802958:	90                   	nop
  802959:	c9                   	leave  
  80295a:	c3                   	ret    

0080295b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80295b:	55                   	push   %ebp
  80295c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	ff 75 10             	pushl  0x10(%ebp)
  802965:	ff 75 0c             	pushl  0xc(%ebp)
  802968:	ff 75 08             	pushl  0x8(%ebp)
  80296b:	6a 13                	push   $0x13
  80296d:	e8 b6 fc ff ff       	call   802628 <syscall>
  802972:	83 c4 18             	add    $0x18,%esp
	return ;
  802975:	90                   	nop
}
  802976:	c9                   	leave  
  802977:	c3                   	ret    

00802978 <sys_rcr2>:
uint32 sys_rcr2()
{
  802978:	55                   	push   %ebp
  802979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80297b:	6a 00                	push   $0x0
  80297d:	6a 00                	push   $0x0
  80297f:	6a 00                	push   $0x0
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	6a 1e                	push   $0x1e
  802987:	e8 9c fc ff ff       	call   802628 <syscall>
  80298c:	83 c4 18             	add    $0x18,%esp
}
  80298f:	c9                   	leave  
  802990:	c3                   	ret    

00802991 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802991:	55                   	push   %ebp
  802992:	89 e5                	mov    %esp,%ebp
  802994:	83 ec 04             	sub    $0x4,%esp
  802997:	8b 45 08             	mov    0x8(%ebp),%eax
  80299a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80299d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8029a1:	6a 00                	push   $0x0
  8029a3:	6a 00                	push   $0x0
  8029a5:	6a 00                	push   $0x0
  8029a7:	6a 00                	push   $0x0
  8029a9:	50                   	push   %eax
  8029aa:	6a 1f                	push   $0x1f
  8029ac:	e8 77 fc ff ff       	call   802628 <syscall>
  8029b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8029b4:	90                   	nop
}
  8029b5:	c9                   	leave  
  8029b6:	c3                   	ret    

008029b7 <rsttst>:
void rsttst()
{
  8029b7:	55                   	push   %ebp
  8029b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8029ba:	6a 00                	push   $0x0
  8029bc:	6a 00                	push   $0x0
  8029be:	6a 00                	push   $0x0
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 00                	push   $0x0
  8029c4:	6a 21                	push   $0x21
  8029c6:	e8 5d fc ff ff       	call   802628 <syscall>
  8029cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8029ce:	90                   	nop
}
  8029cf:	c9                   	leave  
  8029d0:	c3                   	ret    

008029d1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8029d1:	55                   	push   %ebp
  8029d2:	89 e5                	mov    %esp,%ebp
  8029d4:	83 ec 04             	sub    $0x4,%esp
  8029d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8029da:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029dd:	8b 55 18             	mov    0x18(%ebp),%edx
  8029e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029e4:	52                   	push   %edx
  8029e5:	50                   	push   %eax
  8029e6:	ff 75 10             	pushl  0x10(%ebp)
  8029e9:	ff 75 0c             	pushl  0xc(%ebp)
  8029ec:	ff 75 08             	pushl  0x8(%ebp)
  8029ef:	6a 20                	push   $0x20
  8029f1:	e8 32 fc ff ff       	call   802628 <syscall>
  8029f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f9:	90                   	nop
}
  8029fa:	c9                   	leave  
  8029fb:	c3                   	ret    

008029fc <chktst>:
void chktst(uint32 n)
{
  8029fc:	55                   	push   %ebp
  8029fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	6a 00                	push   $0x0
  802a05:	6a 00                	push   $0x0
  802a07:	ff 75 08             	pushl  0x8(%ebp)
  802a0a:	6a 22                	push   $0x22
  802a0c:	e8 17 fc ff ff       	call   802628 <syscall>
  802a11:	83 c4 18             	add    $0x18,%esp
	return ;
  802a14:	90                   	nop
}
  802a15:	c9                   	leave  
  802a16:	c3                   	ret    

00802a17 <inctst>:

void inctst()
{
  802a17:	55                   	push   %ebp
  802a18:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 00                	push   $0x0
  802a1e:	6a 00                	push   $0x0
  802a20:	6a 00                	push   $0x0
  802a22:	6a 00                	push   $0x0
  802a24:	6a 23                	push   $0x23
  802a26:	e8 fd fb ff ff       	call   802628 <syscall>
  802a2b:	83 c4 18             	add    $0x18,%esp
	return ;
  802a2e:	90                   	nop
}
  802a2f:	c9                   	leave  
  802a30:	c3                   	ret    

00802a31 <gettst>:
uint32 gettst()
{
  802a31:	55                   	push   %ebp
  802a32:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a34:	6a 00                	push   $0x0
  802a36:	6a 00                	push   $0x0
  802a38:	6a 00                	push   $0x0
  802a3a:	6a 00                	push   $0x0
  802a3c:	6a 00                	push   $0x0
  802a3e:	6a 24                	push   $0x24
  802a40:	e8 e3 fb ff ff       	call   802628 <syscall>
  802a45:	83 c4 18             	add    $0x18,%esp
}
  802a48:	c9                   	leave  
  802a49:	c3                   	ret    

00802a4a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a4a:	55                   	push   %ebp
  802a4b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a4d:	6a 00                	push   $0x0
  802a4f:	6a 00                	push   $0x0
  802a51:	6a 00                	push   $0x0
  802a53:	6a 00                	push   $0x0
  802a55:	6a 00                	push   $0x0
  802a57:	6a 25                	push   $0x25
  802a59:	e8 ca fb ff ff       	call   802628 <syscall>
  802a5e:	83 c4 18             	add    $0x18,%esp
  802a61:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802a66:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802a6b:	c9                   	leave  
  802a6c:	c3                   	ret    

00802a6d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a6d:	55                   	push   %ebp
  802a6e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a70:	8b 45 08             	mov    0x8(%ebp),%eax
  802a73:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a78:	6a 00                	push   $0x0
  802a7a:	6a 00                	push   $0x0
  802a7c:	6a 00                	push   $0x0
  802a7e:	6a 00                	push   $0x0
  802a80:	ff 75 08             	pushl  0x8(%ebp)
  802a83:	6a 26                	push   $0x26
  802a85:	e8 9e fb ff ff       	call   802628 <syscall>
  802a8a:	83 c4 18             	add    $0x18,%esp
	return ;
  802a8d:	90                   	nop
}
  802a8e:	c9                   	leave  
  802a8f:	c3                   	ret    

00802a90 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a90:	55                   	push   %ebp
  802a91:	89 e5                	mov    %esp,%ebp
  802a93:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a94:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a97:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa0:	6a 00                	push   $0x0
  802aa2:	53                   	push   %ebx
  802aa3:	51                   	push   %ecx
  802aa4:	52                   	push   %edx
  802aa5:	50                   	push   %eax
  802aa6:	6a 27                	push   $0x27
  802aa8:	e8 7b fb ff ff       	call   802628 <syscall>
  802aad:	83 c4 18             	add    $0x18,%esp
}
  802ab0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802ab3:	c9                   	leave  
  802ab4:	c3                   	ret    

00802ab5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802ab5:	55                   	push   %ebp
  802ab6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802ab8:	8b 55 0c             	mov    0xc(%ebp),%edx
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	6a 00                	push   $0x0
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 00                	push   $0x0
  802ac4:	52                   	push   %edx
  802ac5:	50                   	push   %eax
  802ac6:	6a 28                	push   $0x28
  802ac8:	e8 5b fb ff ff       	call   802628 <syscall>
  802acd:	83 c4 18             	add    $0x18,%esp
}
  802ad0:	c9                   	leave  
  802ad1:	c3                   	ret    

00802ad2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802ad2:	55                   	push   %ebp
  802ad3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802ad5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ad8:	8b 55 0c             	mov    0xc(%ebp),%edx
  802adb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ade:	6a 00                	push   $0x0
  802ae0:	51                   	push   %ecx
  802ae1:	ff 75 10             	pushl  0x10(%ebp)
  802ae4:	52                   	push   %edx
  802ae5:	50                   	push   %eax
  802ae6:	6a 29                	push   $0x29
  802ae8:	e8 3b fb ff ff       	call   802628 <syscall>
  802aed:	83 c4 18             	add    $0x18,%esp
}
  802af0:	c9                   	leave  
  802af1:	c3                   	ret    

00802af2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802af2:	55                   	push   %ebp
  802af3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802af5:	6a 00                	push   $0x0
  802af7:	6a 00                	push   $0x0
  802af9:	ff 75 10             	pushl  0x10(%ebp)
  802afc:	ff 75 0c             	pushl  0xc(%ebp)
  802aff:	ff 75 08             	pushl  0x8(%ebp)
  802b02:	6a 12                	push   $0x12
  802b04:	e8 1f fb ff ff       	call   802628 <syscall>
  802b09:	83 c4 18             	add    $0x18,%esp
	return ;
  802b0c:	90                   	nop
}
  802b0d:	c9                   	leave  
  802b0e:	c3                   	ret    

00802b0f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b0f:	55                   	push   %ebp
  802b10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b12:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b15:	8b 45 08             	mov    0x8(%ebp),%eax
  802b18:	6a 00                	push   $0x0
  802b1a:	6a 00                	push   $0x0
  802b1c:	6a 00                	push   $0x0
  802b1e:	52                   	push   %edx
  802b1f:	50                   	push   %eax
  802b20:	6a 2a                	push   $0x2a
  802b22:	e8 01 fb ff ff       	call   802628 <syscall>
  802b27:	83 c4 18             	add    $0x18,%esp
	return;
  802b2a:	90                   	nop
}
  802b2b:	c9                   	leave  
  802b2c:	c3                   	ret    

00802b2d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b2d:	55                   	push   %ebp
  802b2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b30:	6a 00                	push   $0x0
  802b32:	6a 00                	push   $0x0
  802b34:	6a 00                	push   $0x0
  802b36:	6a 00                	push   $0x0
  802b38:	6a 00                	push   $0x0
  802b3a:	6a 2b                	push   $0x2b
  802b3c:	e8 e7 fa ff ff       	call   802628 <syscall>
  802b41:	83 c4 18             	add    $0x18,%esp
}
  802b44:	c9                   	leave  
  802b45:	c3                   	ret    

00802b46 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b46:	55                   	push   %ebp
  802b47:	89 e5                	mov    %esp,%ebp
  802b49:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b4c:	83 ec 04             	sub    $0x4,%esp
  802b4f:	68 18 3e 80 00       	push   $0x803e18
  802b54:	68 0a 01 00 00       	push   $0x10a
  802b59:	68 28 3e 80 00       	push   $0x803e28
  802b5e:	e8 39 e1 ff ff       	call   800c9c <_panic>

00802b63 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b63:	55                   	push   %ebp
  802b64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b66:	6a 00                	push   $0x0
  802b68:	6a 00                	push   $0x0
  802b6a:	6a 00                	push   $0x0
  802b6c:	ff 75 0c             	pushl  0xc(%ebp)
  802b6f:	ff 75 08             	pushl  0x8(%ebp)
  802b72:	6a 33                	push   $0x33
  802b74:	e8 af fa ff ff       	call   802628 <syscall>
  802b79:	83 c4 18             	add    $0x18,%esp
	return;
  802b7c:	90                   	nop
}
  802b7d:	c9                   	leave  
  802b7e:	c3                   	ret    

00802b7f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b7f:	55                   	push   %ebp
  802b80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b82:	6a 00                	push   $0x0
  802b84:	6a 00                	push   $0x0
  802b86:	6a 00                	push   $0x0
  802b88:	ff 75 0c             	pushl  0xc(%ebp)
  802b8b:	ff 75 08             	pushl  0x8(%ebp)
  802b8e:	6a 34                	push   $0x34
  802b90:	e8 93 fa ff ff       	call   802628 <syscall>
  802b95:	83 c4 18             	add    $0x18,%esp
	return ;
  802b98:	90                   	nop
}
  802b99:	c9                   	leave  
  802b9a:	c3                   	ret    

00802b9b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b9b:	55                   	push   %ebp
  802b9c:	89 e5                	mov    %esp,%ebp
  802b9e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ba1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ba8:	eb 36                	jmp    802be0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802baa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bad:	c1 e0 04             	shl    $0x4,%eax
  802bb0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bb5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bbb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bbe:	c1 e0 04             	shl    $0x4,%eax
  802bc1:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802bc6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bcc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bcf:	c1 e0 04             	shl    $0x4,%eax
  802bd2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bd7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bdd:	ff 45 fc             	incl   -0x4(%ebp)
  802be0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802be4:	7e c4                	jle    802baa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802be6:	90                   	nop
  802be7:	c9                   	leave  
  802be8:	c3                   	ret    

00802be9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802be9:	55                   	push   %ebp
  802bea:	89 e5                	mov    %esp,%ebp
  802bec:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bef:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bf6:	eb 24                	jmp    802c1c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c03:	8b 00                	mov    (%eax),%eax
  802c05:	83 ec 04             	sub    $0x4,%esp
  802c08:	50                   	push   %eax
  802c09:	ff 75 f4             	pushl  -0xc(%ebp)
  802c0c:	68 38 3e 80 00       	push   $0x803e38
  802c11:	e8 54 e3 ff ff       	call   800f6a <cprintf>
  802c16:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c19:	ff 45 f4             	incl   -0xc(%ebp)
  802c1c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c20:	7e d6                	jle    802bf8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c22:	90                   	nop
  802c23:	c9                   	leave  
  802c24:	c3                   	ret    

00802c25 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802c25:	55                   	push   %ebp
  802c26:	89 e5                	mov    %esp,%ebp
  802c28:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2e:	83 e8 0a             	sub    $0xa,%eax
  802c31:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c37:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c3a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c3d:	8a 00                	mov    (%eax),%al
  802c3f:	0f b6 c0             	movzbl %al,%eax
  802c42:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802c45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c48:	ba 01 00 00 00       	mov    $0x1,%edx
  802c4d:	88 c1                	mov    %al,%cl
  802c4f:	d3 e2                	shl    %cl,%edx
  802c51:	89 d0                	mov    %edx,%eax

}
  802c53:	c9                   	leave  
  802c54:	c3                   	ret    

00802c55 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c55:	55                   	push   %ebp
  802c56:	89 e5                	mov    %esp,%ebp
  802c58:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c5b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c5f:	75 0a                	jne    802c6b <alloc_block+0x16>
  802c61:	b8 00 00 00 00       	mov    $0x0,%eax
  802c66:	e9 9e 04 00 00       	jmp    803109 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6e:	83 c0 0a             	add    $0xa,%eax
  802c71:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c74:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c7b:	eb 1e                	jmp    802c9b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c80:	ba 01 00 00 00       	mov    $0x1,%edx
  802c85:	88 c1                	mov    %al,%cl
  802c87:	d3 e2                	shl    %cl,%edx
  802c89:	89 d0                	mov    %edx,%eax
  802c8b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802c8e:	72 08                	jb     802c98 <alloc_block+0x43>
			level=i;
  802c90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c93:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c96:	eb 09                	jmp    802ca1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c98:	ff 45 f0             	incl   -0x10(%ebp)
  802c9b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c9f:	7e dc                	jle    802c7d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802ca1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802cae:	eb 23                	jmp    802cd3 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802cb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cb3:	c1 e0 04             	shl    $0x4,%eax
  802cb6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802cbb:	8b 00                	mov    (%eax),%eax
  802cbd:	85 c0                	test   %eax,%eax
  802cbf:	74 0f                	je     802cd0 <alloc_block+0x7b>
			found = 1;
  802cc1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802cc8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ccb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802cce:	eb 09                	jmp    802cd9 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802cd0:	ff 45 e4             	incl   -0x1c(%ebp)
  802cd3:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802cd7:	7e d7                	jle    802cb0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802cd9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802cdd:	0f 85 4e 03 00 00    	jne    803031 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ce3:	e8 f7 f2 ff ff       	call   801fdf <create_buddy_space>
  802ce8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ceb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802cef:	75 0a                	jne    802cfb <alloc_block+0xa6>
  802cf1:	b8 00 00 00 00       	mov    $0x0,%eax
  802cf6:	e9 0e 04 00 00       	jmp    803109 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802cfb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cfe:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802d01:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d04:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d07:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d0a:	05 00 08 00 00       	add    $0x800,%eax
  802d0f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d12:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d15:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d1b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d22:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802d25:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d28:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d2c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d2f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d32:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d36:	75 14                	jne    802d4c <alloc_block+0xf7>
  802d38:	83 ec 04             	sub    $0x4,%esp
  802d3b:	68 48 3e 80 00       	push   $0x803e48
  802d40:	6a 5a                	push   $0x5a
  802d42:	68 6b 3e 80 00       	push   $0x803e6b
  802d47:	e8 50 df ff ff       	call   800c9c <_panic>
  802d4c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802d52:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d55:	89 50 02             	mov    %edx,0x2(%eax)
  802d58:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d5b:	8b 40 02             	mov    0x2(%eax),%eax
  802d5e:	85 c0                	test   %eax,%eax
  802d60:	74 0d                	je     802d6f <alloc_block+0x11a>
  802d62:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802d67:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d6a:	89 50 06             	mov    %edx,0x6(%eax)
  802d6d:	eb 08                	jmp    802d77 <alloc_block+0x122>
  802d6f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d72:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802d77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d7a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802d7f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d82:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d89:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802d8e:	40                   	inc    %eax
  802d8f:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802d94:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d98:	75 14                	jne    802dae <alloc_block+0x159>
  802d9a:	83 ec 04             	sub    $0x4,%esp
  802d9d:	68 48 3e 80 00       	push   $0x803e48
  802da2:	6a 5b                	push   $0x5b
  802da4:	68 6b 3e 80 00       	push   $0x803e6b
  802da9:	e8 ee de ff ff       	call   800c9c <_panic>
  802dae:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802db4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db7:	89 50 02             	mov    %edx,0x2(%eax)
  802dba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dbd:	8b 40 02             	mov    0x2(%eax),%eax
  802dc0:	85 c0                	test   %eax,%eax
  802dc2:	74 0d                	je     802dd1 <alloc_block+0x17c>
  802dc4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802dc9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802dcc:	89 50 06             	mov    %edx,0x6(%eax)
  802dcf:	eb 08                	jmp    802dd9 <alloc_block+0x184>
  802dd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802dd9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ddc:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802de1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802de4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802deb:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802df0:	40                   	inc    %eax
  802df1:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802df6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802dfd:	e9 2f 02 00 00       	jmp    803031 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802e02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e05:	c1 e0 04             	shl    $0x4,%eax
  802e08:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e0d:	8b 00                	mov    (%eax),%eax
  802e0f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e12:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e16:	75 14                	jne    802e2c <alloc_block+0x1d7>
  802e18:	83 ec 04             	sub    $0x4,%esp
  802e1b:	68 83 3e 80 00       	push   $0x803e83
  802e20:	6a 62                	push   $0x62
  802e22:	68 6b 3e 80 00       	push   $0x803e6b
  802e27:	e8 70 de ff ff       	call   800c9c <_panic>
  802e2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e2f:	8b 40 02             	mov    0x2(%eax),%eax
  802e32:	85 c0                	test   %eax,%eax
  802e34:	74 11                	je     802e47 <alloc_block+0x1f2>
  802e36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e39:	8b 40 02             	mov    0x2(%eax),%eax
  802e3c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e3f:	8b 52 06             	mov    0x6(%edx),%edx
  802e42:	89 50 06             	mov    %edx,0x6(%eax)
  802e45:	eb 14                	jmp    802e5b <alloc_block+0x206>
  802e47:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e4a:	8b 40 06             	mov    0x6(%eax),%eax
  802e4d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e50:	c1 e2 04             	shl    $0x4,%edx
  802e53:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e59:	89 02                	mov    %eax,(%edx)
  802e5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e5e:	8b 40 06             	mov    0x6(%eax),%eax
  802e61:	85 c0                	test   %eax,%eax
  802e63:	74 11                	je     802e76 <alloc_block+0x221>
  802e65:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e68:	8b 40 06             	mov    0x6(%eax),%eax
  802e6b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e6e:	8b 52 02             	mov    0x2(%edx),%edx
  802e71:	89 50 02             	mov    %edx,0x2(%eax)
  802e74:	eb 14                	jmp    802e8a <alloc_block+0x235>
  802e76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e79:	8b 40 02             	mov    0x2(%eax),%eax
  802e7c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e7f:	c1 e2 04             	shl    $0x4,%edx
  802e82:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e88:	89 02                	mov    %eax,(%edx)
  802e8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e8d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e97:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea1:	c1 e0 04             	shl    $0x4,%eax
  802ea4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ea9:	8b 00                	mov    (%eax),%eax
  802eab:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb1:	c1 e0 04             	shl    $0x4,%eax
  802eb4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802eb9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ebb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ebe:	48                   	dec    %eax
  802ebf:	ba 01 00 00 00       	mov    $0x1,%edx
  802ec4:	88 c1                	mov    %al,%cl
  802ec6:	d3 e2                	shl    %cl,%edx
  802ec8:	89 d0                	mov    %edx,%eax
  802eca:	89 c2                	mov    %eax,%edx
  802ecc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ecf:	31 d0                	xor    %edx,%eax
  802ed1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ed4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ed7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802eda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802edd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ee0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ee3:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ee5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ee8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802eec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eef:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ef3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ef9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802efc:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802efe:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802f02:	75 14                	jne    802f18 <alloc_block+0x2c3>
  802f04:	83 ec 04             	sub    $0x4,%esp
  802f07:	68 48 3e 80 00       	push   $0x803e48
  802f0c:	6a 69                	push   $0x69
  802f0e:	68 6b 3e 80 00       	push   $0x803e6b
  802f13:	e8 84 dd ff ff       	call   800c9c <_panic>
  802f18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1b:	48                   	dec    %eax
  802f1c:	c1 e0 04             	shl    $0x4,%eax
  802f1f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f24:	8b 10                	mov    (%eax),%edx
  802f26:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f29:	89 50 02             	mov    %edx,0x2(%eax)
  802f2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f2f:	8b 40 02             	mov    0x2(%eax),%eax
  802f32:	85 c0                	test   %eax,%eax
  802f34:	74 16                	je     802f4c <alloc_block+0x2f7>
  802f36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f39:	48                   	dec    %eax
  802f3a:	c1 e0 04             	shl    $0x4,%eax
  802f3d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f42:	8b 00                	mov    (%eax),%eax
  802f44:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802f47:	89 50 06             	mov    %edx,0x6(%eax)
  802f4a:	eb 12                	jmp    802f5e <alloc_block+0x309>
  802f4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f4f:	48                   	dec    %eax
  802f50:	c1 e0 04             	shl    $0x4,%eax
  802f53:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802f59:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f5c:	89 02                	mov    %eax,(%edx)
  802f5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f61:	48                   	dec    %eax
  802f62:	c1 e0 04             	shl    $0x4,%eax
  802f65:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f6e:	89 02                	mov    %eax,(%edx)
  802f70:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f73:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f7d:	48                   	dec    %eax
  802f7e:	89 c2                	mov    %eax,%edx
  802f80:	c1 e2 04             	shl    $0x4,%edx
  802f83:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f89:	8b 12                	mov    (%edx),%edx
  802f8b:	42                   	inc    %edx
  802f8c:	c1 e0 04             	shl    $0x4,%eax
  802f8f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f94:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802f96:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f9a:	75 14                	jne    802fb0 <alloc_block+0x35b>
  802f9c:	83 ec 04             	sub    $0x4,%esp
  802f9f:	68 48 3e 80 00       	push   $0x803e48
  802fa4:	6a 6a                	push   $0x6a
  802fa6:	68 6b 3e 80 00       	push   $0x803e6b
  802fab:	e8 ec dc ff ff       	call   800c9c <_panic>
  802fb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fb3:	48                   	dec    %eax
  802fb4:	c1 e0 04             	shl    $0x4,%eax
  802fb7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fbc:	8b 10                	mov    (%eax),%edx
  802fbe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fc1:	89 50 02             	mov    %edx,0x2(%eax)
  802fc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fc7:	8b 40 02             	mov    0x2(%eax),%eax
  802fca:	85 c0                	test   %eax,%eax
  802fcc:	74 16                	je     802fe4 <alloc_block+0x38f>
  802fce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fd1:	48                   	dec    %eax
  802fd2:	c1 e0 04             	shl    $0x4,%eax
  802fd5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fda:	8b 00                	mov    (%eax),%eax
  802fdc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802fdf:	89 50 06             	mov    %edx,0x6(%eax)
  802fe2:	eb 12                	jmp    802ff6 <alloc_block+0x3a1>
  802fe4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe7:	48                   	dec    %eax
  802fe8:	c1 e0 04             	shl    $0x4,%eax
  802feb:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802ff1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ff4:	89 02                	mov    %eax,(%edx)
  802ff6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ff9:	48                   	dec    %eax
  802ffa:	c1 e0 04             	shl    $0x4,%eax
  802ffd:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803003:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803006:	89 02                	mov    %eax,(%edx)
  803008:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80300b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803012:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803015:	48                   	dec    %eax
  803016:	89 c2                	mov    %eax,%edx
  803018:	c1 e2 04             	shl    $0x4,%edx
  80301b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803021:	8b 12                	mov    (%edx),%edx
  803023:	42                   	inc    %edx
  803024:	c1 e0 04             	shl    $0x4,%eax
  803027:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80302c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80302e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803031:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803034:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803037:	0f 87 c5 fd ff ff    	ja     802e02 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80303d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803040:	c1 e0 04             	shl    $0x4,%eax
  803043:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803048:	8b 00                	mov    (%eax),%eax
  80304a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80304d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803051:	75 14                	jne    803067 <alloc_block+0x412>
  803053:	83 ec 04             	sub    $0x4,%esp
  803056:	68 83 3e 80 00       	push   $0x803e83
  80305b:	6a 6e                	push   $0x6e
  80305d:	68 6b 3e 80 00       	push   $0x803e6b
  803062:	e8 35 dc ff ff       	call   800c9c <_panic>
  803067:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80306a:	8b 40 02             	mov    0x2(%eax),%eax
  80306d:	85 c0                	test   %eax,%eax
  80306f:	74 11                	je     803082 <alloc_block+0x42d>
  803071:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803074:	8b 40 02             	mov    0x2(%eax),%eax
  803077:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80307a:	8b 52 06             	mov    0x6(%edx),%edx
  80307d:	89 50 06             	mov    %edx,0x6(%eax)
  803080:	eb 14                	jmp    803096 <alloc_block+0x441>
  803082:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803085:	8b 40 06             	mov    0x6(%eax),%eax
  803088:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80308b:	c1 e2 04             	shl    $0x4,%edx
  80308e:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  803094:	89 02                	mov    %eax,(%edx)
  803096:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803099:	8b 40 06             	mov    0x6(%eax),%eax
  80309c:	85 c0                	test   %eax,%eax
  80309e:	74 11                	je     8030b1 <alloc_block+0x45c>
  8030a0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030a3:	8b 40 06             	mov    0x6(%eax),%eax
  8030a6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030a9:	8b 52 02             	mov    0x2(%edx),%edx
  8030ac:	89 50 02             	mov    %edx,0x2(%eax)
  8030af:	eb 14                	jmp    8030c5 <alloc_block+0x470>
  8030b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030b4:	8b 40 02             	mov    0x2(%eax),%eax
  8030b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030ba:	c1 e2 04             	shl    $0x4,%edx
  8030bd:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8030c3:	89 02                	mov    %eax,(%edx)
  8030c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030c8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030cf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030d2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030dc:	c1 e0 04             	shl    $0x4,%eax
  8030df:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030e4:	8b 00                	mov    (%eax),%eax
  8030e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ec:	c1 e0 04             	shl    $0x4,%eax
  8030ef:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030f4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8030f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8030fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803100:	83 c0 0a             	add    $0xa,%eax
  803103:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803106:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803109:	c9                   	leave  
  80310a:	c3                   	ret    

0080310b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80310b:	55                   	push   %ebp
  80310c:	89 e5                	mov    %esp,%ebp
  80310e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803111:	8b 45 08             	mov    0x8(%ebp),%eax
  803114:	83 e8 0a             	sub    $0xa,%eax
  803117:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80311a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80311d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803120:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803123:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803127:	e9 1a 01 00 00       	jmp    803246 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80312c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80312f:	83 c0 0a             	add    $0xa,%eax
  803132:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803135:	ff 75 ec             	pushl  -0x14(%ebp)
  803138:	e8 e8 fa ff ff       	call   802c25 <get_block_size>
  80313d:	83 c4 04             	add    $0x4,%esp
  803140:	33 45 f4             	xor    -0xc(%ebp),%eax
  803143:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803146:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803149:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80314c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80314f:	8a 40 01             	mov    0x1(%eax),%al
  803152:	3c 01                	cmp    $0x1,%al
  803154:	0f 85 f9 00 00 00    	jne    803253 <free_block+0x148>
  80315a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80315d:	8a 10                	mov    (%eax),%dl
  80315f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803162:	8a 00                	mov    (%eax),%al
  803164:	38 c2                	cmp    %al,%dl
  803166:	0f 85 e7 00 00 00    	jne    803253 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80316c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80316f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803172:	73 06                	jae    80317a <free_block+0x6f>
  803174:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803177:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80317a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80317e:	75 17                	jne    803197 <free_block+0x8c>
  803180:	83 ec 04             	sub    $0x4,%esp
  803183:	68 83 3e 80 00       	push   $0x803e83
  803188:	68 83 00 00 00       	push   $0x83
  80318d:	68 6b 3e 80 00       	push   $0x803e6b
  803192:	e8 05 db ff ff       	call   800c9c <_panic>
  803197:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80319a:	8b 40 02             	mov    0x2(%eax),%eax
  80319d:	85 c0                	test   %eax,%eax
  80319f:	74 11                	je     8031b2 <free_block+0xa7>
  8031a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a4:	8b 40 02             	mov    0x2(%eax),%eax
  8031a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031aa:	8b 52 06             	mov    0x6(%edx),%edx
  8031ad:	89 50 06             	mov    %edx,0x6(%eax)
  8031b0:	eb 19                	jmp    8031cb <free_block+0xc0>
  8031b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b5:	8a 00                	mov    (%eax),%al
  8031b7:	0f b6 d0             	movzbl %al,%edx
  8031ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031bd:	8b 40 06             	mov    0x6(%eax),%eax
  8031c0:	c1 e2 04             	shl    $0x4,%edx
  8031c3:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8031c9:	89 02                	mov    %eax,(%edx)
  8031cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ce:	8b 40 06             	mov    0x6(%eax),%eax
  8031d1:	85 c0                	test   %eax,%eax
  8031d3:	74 11                	je     8031e6 <free_block+0xdb>
  8031d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031d8:	8b 40 06             	mov    0x6(%eax),%eax
  8031db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031de:	8b 52 02             	mov    0x2(%edx),%edx
  8031e1:	89 50 02             	mov    %edx,0x2(%eax)
  8031e4:	eb 19                	jmp    8031ff <free_block+0xf4>
  8031e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e9:	8a 00                	mov    (%eax),%al
  8031eb:	0f b6 d0             	movzbl %al,%edx
  8031ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031f1:	8b 40 02             	mov    0x2(%eax),%eax
  8031f4:	c1 e2 04             	shl    $0x4,%edx
  8031f7:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8031fd:	89 02                	mov    %eax,(%edx)
  8031ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803202:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803209:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803213:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803216:	8a 00                	mov    (%eax),%al
  803218:	0f b6 c0             	movzbl %al,%eax
  80321b:	89 c2                	mov    %eax,%edx
  80321d:	c1 e2 04             	shl    $0x4,%edx
  803220:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803226:	8b 12                	mov    (%edx),%edx
  803228:	4a                   	dec    %edx
  803229:	c1 e0 04             	shl    $0x4,%eax
  80322c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803231:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803233:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803236:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803239:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80323c:	8a 00                	mov    (%eax),%al
  80323e:	8d 50 01             	lea    0x1(%eax),%edx
  803241:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803244:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803246:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803249:	8a 00                	mov    (%eax),%al
  80324b:	3c 0b                	cmp    $0xb,%al
  80324d:	0f 86 d9 fe ff ff    	jbe    80312c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803253:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803256:	8a 00                	mov    (%eax),%al
  803258:	3c 0b                	cmp    $0xb,%al
  80325a:	76 1c                	jbe    803278 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80325c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80325f:	83 c0 0a             	add    $0xa,%eax
  803262:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803265:	83 ec 0c             	sub    $0xc,%esp
  803268:	ff 75 e0             	pushl  -0x20(%ebp)
  80326b:	e8 b9 ed ff ff       	call   802029 <delete_buddy_space>
  803270:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803273:	e9 af 00 00 00       	jmp    803327 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803278:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80327c:	75 17                	jne    803295 <free_block+0x18a>
  80327e:	83 ec 04             	sub    $0x4,%esp
  803281:	68 48 3e 80 00       	push   $0x803e48
  803286:	68 8d 00 00 00       	push   $0x8d
  80328b:	68 6b 3e 80 00       	push   $0x803e6b
  803290:	e8 07 da ff ff       	call   800c9c <_panic>
  803295:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803298:	8a 00                	mov    (%eax),%al
  80329a:	0f b6 c0             	movzbl %al,%eax
  80329d:	c1 e0 04             	shl    $0x4,%eax
  8032a0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8032a5:	8b 10                	mov    (%eax),%edx
  8032a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032aa:	89 50 02             	mov    %edx,0x2(%eax)
  8032ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032b0:	8b 40 02             	mov    0x2(%eax),%eax
  8032b3:	85 c0                	test   %eax,%eax
  8032b5:	74 1a                	je     8032d1 <free_block+0x1c6>
  8032b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ba:	8a 00                	mov    (%eax),%al
  8032bc:	0f b6 c0             	movzbl %al,%eax
  8032bf:	c1 e0 04             	shl    $0x4,%eax
  8032c2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8032c7:	8b 00                	mov    (%eax),%eax
  8032c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032cc:	89 50 06             	mov    %edx,0x6(%eax)
  8032cf:	eb 16                	jmp    8032e7 <free_block+0x1dc>
  8032d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032d4:	8a 00                	mov    (%eax),%al
  8032d6:	0f b6 c0             	movzbl %al,%eax
  8032d9:	c1 e0 04             	shl    $0x4,%eax
  8032dc:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8032e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e5:	89 02                	mov    %eax,(%edx)
  8032e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ea:	8a 00                	mov    (%eax),%al
  8032ec:	0f b6 c0             	movzbl %al,%eax
  8032ef:	c1 e0 04             	shl    $0x4,%eax
  8032f2:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8032f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032fb:	89 02                	mov    %eax,(%edx)
  8032fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803300:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803307:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330a:	8a 00                	mov    (%eax),%al
  80330c:	0f b6 c0             	movzbl %al,%eax
  80330f:	89 c2                	mov    %eax,%edx
  803311:	c1 e2 04             	shl    $0x4,%edx
  803314:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80331a:	8b 12                	mov    (%edx),%edx
  80331c:	42                   	inc    %edx
  80331d:	c1 e0 04             	shl    $0x4,%eax
  803320:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803325:	89 10                	mov    %edx,(%eax)
}
  803327:	90                   	nop
  803328:	c9                   	leave  
  803329:	c3                   	ret    

0080332a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80332a:	55                   	push   %ebp
  80332b:	89 e5                	mov    %esp,%ebp
  80332d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803330:	83 ec 04             	sub    $0x4,%esp
  803333:	68 a4 3e 80 00       	push   $0x803ea4
  803338:	68 9c 00 00 00       	push   $0x9c
  80333d:	68 6b 3e 80 00       	push   $0x803e6b
  803342:	e8 55 d9 ff ff       	call   800c9c <_panic>
  803347:	90                   	nop

00803348 <__udivdi3>:
  803348:	55                   	push   %ebp
  803349:	57                   	push   %edi
  80334a:	56                   	push   %esi
  80334b:	53                   	push   %ebx
  80334c:	83 ec 1c             	sub    $0x1c,%esp
  80334f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803353:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803357:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80335b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80335f:	89 ca                	mov    %ecx,%edx
  803361:	89 f8                	mov    %edi,%eax
  803363:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803367:	85 f6                	test   %esi,%esi
  803369:	75 2d                	jne    803398 <__udivdi3+0x50>
  80336b:	39 cf                	cmp    %ecx,%edi
  80336d:	77 65                	ja     8033d4 <__udivdi3+0x8c>
  80336f:	89 fd                	mov    %edi,%ebp
  803371:	85 ff                	test   %edi,%edi
  803373:	75 0b                	jne    803380 <__udivdi3+0x38>
  803375:	b8 01 00 00 00       	mov    $0x1,%eax
  80337a:	31 d2                	xor    %edx,%edx
  80337c:	f7 f7                	div    %edi
  80337e:	89 c5                	mov    %eax,%ebp
  803380:	31 d2                	xor    %edx,%edx
  803382:	89 c8                	mov    %ecx,%eax
  803384:	f7 f5                	div    %ebp
  803386:	89 c1                	mov    %eax,%ecx
  803388:	89 d8                	mov    %ebx,%eax
  80338a:	f7 f5                	div    %ebp
  80338c:	89 cf                	mov    %ecx,%edi
  80338e:	89 fa                	mov    %edi,%edx
  803390:	83 c4 1c             	add    $0x1c,%esp
  803393:	5b                   	pop    %ebx
  803394:	5e                   	pop    %esi
  803395:	5f                   	pop    %edi
  803396:	5d                   	pop    %ebp
  803397:	c3                   	ret    
  803398:	39 ce                	cmp    %ecx,%esi
  80339a:	77 28                	ja     8033c4 <__udivdi3+0x7c>
  80339c:	0f bd fe             	bsr    %esi,%edi
  80339f:	83 f7 1f             	xor    $0x1f,%edi
  8033a2:	75 40                	jne    8033e4 <__udivdi3+0x9c>
  8033a4:	39 ce                	cmp    %ecx,%esi
  8033a6:	72 0a                	jb     8033b2 <__udivdi3+0x6a>
  8033a8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8033ac:	0f 87 9e 00 00 00    	ja     803450 <__udivdi3+0x108>
  8033b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8033b7:	89 fa                	mov    %edi,%edx
  8033b9:	83 c4 1c             	add    $0x1c,%esp
  8033bc:	5b                   	pop    %ebx
  8033bd:	5e                   	pop    %esi
  8033be:	5f                   	pop    %edi
  8033bf:	5d                   	pop    %ebp
  8033c0:	c3                   	ret    
  8033c1:	8d 76 00             	lea    0x0(%esi),%esi
  8033c4:	31 ff                	xor    %edi,%edi
  8033c6:	31 c0                	xor    %eax,%eax
  8033c8:	89 fa                	mov    %edi,%edx
  8033ca:	83 c4 1c             	add    $0x1c,%esp
  8033cd:	5b                   	pop    %ebx
  8033ce:	5e                   	pop    %esi
  8033cf:	5f                   	pop    %edi
  8033d0:	5d                   	pop    %ebp
  8033d1:	c3                   	ret    
  8033d2:	66 90                	xchg   %ax,%ax
  8033d4:	89 d8                	mov    %ebx,%eax
  8033d6:	f7 f7                	div    %edi
  8033d8:	31 ff                	xor    %edi,%edi
  8033da:	89 fa                	mov    %edi,%edx
  8033dc:	83 c4 1c             	add    $0x1c,%esp
  8033df:	5b                   	pop    %ebx
  8033e0:	5e                   	pop    %esi
  8033e1:	5f                   	pop    %edi
  8033e2:	5d                   	pop    %ebp
  8033e3:	c3                   	ret    
  8033e4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8033e9:	89 eb                	mov    %ebp,%ebx
  8033eb:	29 fb                	sub    %edi,%ebx
  8033ed:	89 f9                	mov    %edi,%ecx
  8033ef:	d3 e6                	shl    %cl,%esi
  8033f1:	89 c5                	mov    %eax,%ebp
  8033f3:	88 d9                	mov    %bl,%cl
  8033f5:	d3 ed                	shr    %cl,%ebp
  8033f7:	89 e9                	mov    %ebp,%ecx
  8033f9:	09 f1                	or     %esi,%ecx
  8033fb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8033ff:	89 f9                	mov    %edi,%ecx
  803401:	d3 e0                	shl    %cl,%eax
  803403:	89 c5                	mov    %eax,%ebp
  803405:	89 d6                	mov    %edx,%esi
  803407:	88 d9                	mov    %bl,%cl
  803409:	d3 ee                	shr    %cl,%esi
  80340b:	89 f9                	mov    %edi,%ecx
  80340d:	d3 e2                	shl    %cl,%edx
  80340f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803413:	88 d9                	mov    %bl,%cl
  803415:	d3 e8                	shr    %cl,%eax
  803417:	09 c2                	or     %eax,%edx
  803419:	89 d0                	mov    %edx,%eax
  80341b:	89 f2                	mov    %esi,%edx
  80341d:	f7 74 24 0c          	divl   0xc(%esp)
  803421:	89 d6                	mov    %edx,%esi
  803423:	89 c3                	mov    %eax,%ebx
  803425:	f7 e5                	mul    %ebp
  803427:	39 d6                	cmp    %edx,%esi
  803429:	72 19                	jb     803444 <__udivdi3+0xfc>
  80342b:	74 0b                	je     803438 <__udivdi3+0xf0>
  80342d:	89 d8                	mov    %ebx,%eax
  80342f:	31 ff                	xor    %edi,%edi
  803431:	e9 58 ff ff ff       	jmp    80338e <__udivdi3+0x46>
  803436:	66 90                	xchg   %ax,%ax
  803438:	8b 54 24 08          	mov    0x8(%esp),%edx
  80343c:	89 f9                	mov    %edi,%ecx
  80343e:	d3 e2                	shl    %cl,%edx
  803440:	39 c2                	cmp    %eax,%edx
  803442:	73 e9                	jae    80342d <__udivdi3+0xe5>
  803444:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803447:	31 ff                	xor    %edi,%edi
  803449:	e9 40 ff ff ff       	jmp    80338e <__udivdi3+0x46>
  80344e:	66 90                	xchg   %ax,%ax
  803450:	31 c0                	xor    %eax,%eax
  803452:	e9 37 ff ff ff       	jmp    80338e <__udivdi3+0x46>
  803457:	90                   	nop

00803458 <__umoddi3>:
  803458:	55                   	push   %ebp
  803459:	57                   	push   %edi
  80345a:	56                   	push   %esi
  80345b:	53                   	push   %ebx
  80345c:	83 ec 1c             	sub    $0x1c,%esp
  80345f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803463:	8b 74 24 34          	mov    0x34(%esp),%esi
  803467:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80346b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80346f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803473:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803477:	89 f3                	mov    %esi,%ebx
  803479:	89 fa                	mov    %edi,%edx
  80347b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80347f:	89 34 24             	mov    %esi,(%esp)
  803482:	85 c0                	test   %eax,%eax
  803484:	75 1a                	jne    8034a0 <__umoddi3+0x48>
  803486:	39 f7                	cmp    %esi,%edi
  803488:	0f 86 a2 00 00 00    	jbe    803530 <__umoddi3+0xd8>
  80348e:	89 c8                	mov    %ecx,%eax
  803490:	89 f2                	mov    %esi,%edx
  803492:	f7 f7                	div    %edi
  803494:	89 d0                	mov    %edx,%eax
  803496:	31 d2                	xor    %edx,%edx
  803498:	83 c4 1c             	add    $0x1c,%esp
  80349b:	5b                   	pop    %ebx
  80349c:	5e                   	pop    %esi
  80349d:	5f                   	pop    %edi
  80349e:	5d                   	pop    %ebp
  80349f:	c3                   	ret    
  8034a0:	39 f0                	cmp    %esi,%eax
  8034a2:	0f 87 ac 00 00 00    	ja     803554 <__umoddi3+0xfc>
  8034a8:	0f bd e8             	bsr    %eax,%ebp
  8034ab:	83 f5 1f             	xor    $0x1f,%ebp
  8034ae:	0f 84 ac 00 00 00    	je     803560 <__umoddi3+0x108>
  8034b4:	bf 20 00 00 00       	mov    $0x20,%edi
  8034b9:	29 ef                	sub    %ebp,%edi
  8034bb:	89 fe                	mov    %edi,%esi
  8034bd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8034c1:	89 e9                	mov    %ebp,%ecx
  8034c3:	d3 e0                	shl    %cl,%eax
  8034c5:	89 d7                	mov    %edx,%edi
  8034c7:	89 f1                	mov    %esi,%ecx
  8034c9:	d3 ef                	shr    %cl,%edi
  8034cb:	09 c7                	or     %eax,%edi
  8034cd:	89 e9                	mov    %ebp,%ecx
  8034cf:	d3 e2                	shl    %cl,%edx
  8034d1:	89 14 24             	mov    %edx,(%esp)
  8034d4:	89 d8                	mov    %ebx,%eax
  8034d6:	d3 e0                	shl    %cl,%eax
  8034d8:	89 c2                	mov    %eax,%edx
  8034da:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034de:	d3 e0                	shl    %cl,%eax
  8034e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8034e4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034e8:	89 f1                	mov    %esi,%ecx
  8034ea:	d3 e8                	shr    %cl,%eax
  8034ec:	09 d0                	or     %edx,%eax
  8034ee:	d3 eb                	shr    %cl,%ebx
  8034f0:	89 da                	mov    %ebx,%edx
  8034f2:	f7 f7                	div    %edi
  8034f4:	89 d3                	mov    %edx,%ebx
  8034f6:	f7 24 24             	mull   (%esp)
  8034f9:	89 c6                	mov    %eax,%esi
  8034fb:	89 d1                	mov    %edx,%ecx
  8034fd:	39 d3                	cmp    %edx,%ebx
  8034ff:	0f 82 87 00 00 00    	jb     80358c <__umoddi3+0x134>
  803505:	0f 84 91 00 00 00    	je     80359c <__umoddi3+0x144>
  80350b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80350f:	29 f2                	sub    %esi,%edx
  803511:	19 cb                	sbb    %ecx,%ebx
  803513:	89 d8                	mov    %ebx,%eax
  803515:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803519:	d3 e0                	shl    %cl,%eax
  80351b:	89 e9                	mov    %ebp,%ecx
  80351d:	d3 ea                	shr    %cl,%edx
  80351f:	09 d0                	or     %edx,%eax
  803521:	89 e9                	mov    %ebp,%ecx
  803523:	d3 eb                	shr    %cl,%ebx
  803525:	89 da                	mov    %ebx,%edx
  803527:	83 c4 1c             	add    $0x1c,%esp
  80352a:	5b                   	pop    %ebx
  80352b:	5e                   	pop    %esi
  80352c:	5f                   	pop    %edi
  80352d:	5d                   	pop    %ebp
  80352e:	c3                   	ret    
  80352f:	90                   	nop
  803530:	89 fd                	mov    %edi,%ebp
  803532:	85 ff                	test   %edi,%edi
  803534:	75 0b                	jne    803541 <__umoddi3+0xe9>
  803536:	b8 01 00 00 00       	mov    $0x1,%eax
  80353b:	31 d2                	xor    %edx,%edx
  80353d:	f7 f7                	div    %edi
  80353f:	89 c5                	mov    %eax,%ebp
  803541:	89 f0                	mov    %esi,%eax
  803543:	31 d2                	xor    %edx,%edx
  803545:	f7 f5                	div    %ebp
  803547:	89 c8                	mov    %ecx,%eax
  803549:	f7 f5                	div    %ebp
  80354b:	89 d0                	mov    %edx,%eax
  80354d:	e9 44 ff ff ff       	jmp    803496 <__umoddi3+0x3e>
  803552:	66 90                	xchg   %ax,%ax
  803554:	89 c8                	mov    %ecx,%eax
  803556:	89 f2                	mov    %esi,%edx
  803558:	83 c4 1c             	add    $0x1c,%esp
  80355b:	5b                   	pop    %ebx
  80355c:	5e                   	pop    %esi
  80355d:	5f                   	pop    %edi
  80355e:	5d                   	pop    %ebp
  80355f:	c3                   	ret    
  803560:	3b 04 24             	cmp    (%esp),%eax
  803563:	72 06                	jb     80356b <__umoddi3+0x113>
  803565:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803569:	77 0f                	ja     80357a <__umoddi3+0x122>
  80356b:	89 f2                	mov    %esi,%edx
  80356d:	29 f9                	sub    %edi,%ecx
  80356f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803573:	89 14 24             	mov    %edx,(%esp)
  803576:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80357a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80357e:	8b 14 24             	mov    (%esp),%edx
  803581:	83 c4 1c             	add    $0x1c,%esp
  803584:	5b                   	pop    %ebx
  803585:	5e                   	pop    %esi
  803586:	5f                   	pop    %edi
  803587:	5d                   	pop    %ebp
  803588:	c3                   	ret    
  803589:	8d 76 00             	lea    0x0(%esi),%esi
  80358c:	2b 04 24             	sub    (%esp),%eax
  80358f:	19 fa                	sbb    %edi,%edx
  803591:	89 d1                	mov    %edx,%ecx
  803593:	89 c6                	mov    %eax,%esi
  803595:	e9 71 ff ff ff       	jmp    80350b <__umoddi3+0xb3>
  80359a:	66 90                	xchg   %ax,%ax
  80359c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8035a0:	72 ea                	jb     80358c <__umoddi3+0x134>
  8035a2:	89 d9                	mov    %ebx,%ecx
  8035a4:	e9 62 ff ff ff       	jmp    80350b <__umoddi3+0xb3>
