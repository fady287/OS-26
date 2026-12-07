
obj/user/sc_matrix_operations_small:     file format elf32-i386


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
  800031:	e8 e9 09 00 00       	call   800a1f <libmain>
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
  800049:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
	int NumOfRep = 0;
  800050:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	do
	{
		val = 0;
  800057:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		NumOfElements = 3;
  80005e:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800065:	e8 df 24 00 00       	call   802549 <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 00 3a 80 00       	push   $0x803a00
  800072:	e8 05 0d 00 00       	call   800d7c <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 04 3a 80 00       	push   $0x803a04
  800082:	e8 f5 0c 00 00       	call   800d7c <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 28 3a 80 00       	push   $0x803a28
  800092:	e8 e5 0c 00 00       	call   800d7c <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 04 3a 80 00       	push   $0x803a04
  8000a2:	e8 d5 0c 00 00       	call   800d7c <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 00 3a 80 00       	push   $0x803a00
  8000b2:	e8 c5 0c 00 00       	call   800d7c <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

			//readline("Enter the number of elements: ", Line);
			//NumOfElements = strtol(Line, NULL, 10) ;
			int NumOfElements = 600 ;						//Add & Sub
  8000ba:	c7 45 e8 58 02 00 00 	movl   $0x258,-0x18(%ebp)
			if (NumOfRep % 3 == 2) 	NumOfElements = 40 ;	//Mul
  8000c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000c4:	b9 03 00 00 00       	mov    $0x3,%ecx
  8000c9:	99                   	cltd   
  8000ca:	f7 f9                	idiv   %ecx
  8000cc:	89 d0                	mov    %edx,%eax
  8000ce:	83 f8 02             	cmp    $0x2,%eax
  8000d1:	75 07                	jne    8000da <_main+0xa2>
  8000d3:	c7 45 e8 28 00 00 00 	movl   $0x28,-0x18(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000da:	83 ec 08             	sub    $0x8,%esp
  8000dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8000e0:	68 4c 3a 80 00       	push   $0x803a4c
  8000e5:	e8 92 0c 00 00       	call   800d7c <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 6e 3a 80 00       	push   $0x803a6e
  8000f5:	e8 82 0c 00 00       	call   800d7c <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 77 3a 80 00       	push   $0x803a77
  800114:	e8 63 0c 00 00       	call   800d7c <cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	eb 40                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  80011e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800121:	83 e8 03             	sub    $0x3,%eax
  800124:	83 f8 02             	cmp    $0x2,%eax
  800127:	77 16                	ja     80013f <_main+0x107>
  800129:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	68 85 3a 80 00       	push   $0x803a85
  800135:	e8 42 0c 00 00       	call   800d7c <cprintf>
  80013a:	83 c4 10             	add    $0x10,%esp
  80013d:	eb 1f                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  80013f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800142:	83 e8 06             	sub    $0x6,%eax
  800145:	83 f8 02             	cmp    $0x2,%eax
  800148:	77 14                	ja     80015e <_main+0x126>
  80014a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	68 93 3a 80 00       	push   $0x803a93
  800156:	e8 21 0c 00 00       	call   800d7c <cprintf>
  80015b:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80015e:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800162:	74 10                	je     800174 <_main+0x13c>
  800164:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800168:	74 0a                	je     800174 <_main+0x13c>
  80016a:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80016e:	0f 85 79 ff ff ff    	jne    8000ed <_main+0xb5>

			if (Chose == 'b')
  800174:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800178:	75 07                	jne    800181 <_main+0x149>
			{
				//			readline("Enter the value to be initialized: ", Line);
				//			val = strtol(Line, NULL, 10) ;
				val = 1;
  80017a:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
			}
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  800181:	e8 dd 23 00 00       	call   802563 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  800186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800189:	c1 e0 02             	shl    $0x2,%eax
  80018c:	83 ec 0c             	sub    $0xc,%esp
  80018f:	50                   	push   %eax
  800190:	e8 d9 1c 00 00       	call   801e6e <malloc>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	c1 e0 02             	shl    $0x2,%eax
  8001a1:	83 ec 0c             	sub    $0xc,%esp
  8001a4:	50                   	push   %eax
  8001a5:	e8 c4 1c 00 00       	call   801e6e <malloc>
  8001aa:	83 c4 10             	add    $0x10,%esp
  8001ad:	89 45 d0             	mov    %eax,-0x30(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001b0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b7:	eb 4b                	jmp    800204 <_main+0x1cc>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8001c6:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001cc:	c1 e0 02             	shl    $0x2,%eax
  8001cf:	83 ec 0c             	sub    $0xc,%esp
  8001d2:	50                   	push   %eax
  8001d3:	e8 96 1c 00 00       	call   801e6e <malloc>
  8001d8:	83 c4 10             	add    $0x10,%esp
  8001db:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ea:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001f0:	c1 e0 02             	shl    $0x2,%eax
  8001f3:	83 ec 0c             	sub    $0xc,%esp
  8001f6:	50                   	push   %eax
  8001f7:	e8 72 1c 00 00       	call   801e6e <malloc>
  8001fc:	83 c4 10             	add    $0x10,%esp
  8001ff:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800201:	ff 45 e4             	incl   -0x1c(%ebp)
  800204:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800207:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80020a:	7c ad                	jl     8001b9 <_main+0x181>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80020c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800210:	83 f8 62             	cmp    $0x62,%eax
  800213:	74 2e                	je     800243 <_main+0x20b>
  800215:	83 f8 63             	cmp    $0x63,%eax
  800218:	74 53                	je     80026d <_main+0x235>
  80021a:	83 f8 61             	cmp    $0x61,%eax
  80021d:	75 72                	jne    800291 <_main+0x259>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80021f:	83 ec 08             	sub    $0x8,%esp
  800222:	ff 75 d8             	pushl  -0x28(%ebp)
  800225:	ff 75 d4             	pushl  -0x2c(%ebp)
  800228:	e8 bf 05 00 00       	call   8007ec <InitializeAscending>
  80022d:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	ff 75 d8             	pushl  -0x28(%ebp)
  800236:	ff 75 d0             	pushl  -0x30(%ebp)
  800239:	e8 ae 05 00 00       	call   8007ec <InitializeAscending>
  80023e:	83 c4 10             	add    $0x10,%esp
			break ;
  800241:	eb 70                	jmp    8002b3 <_main+0x27b>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800243:	83 ec 04             	sub    $0x4,%esp
  800246:	ff 75 f0             	pushl  -0x10(%ebp)
  800249:	ff 75 d8             	pushl  -0x28(%ebp)
  80024c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80024f:	e8 e7 05 00 00       	call   80083b <InitializeIdentical>
  800254:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800257:	83 ec 04             	sub    $0x4,%esp
  80025a:	ff 75 f0             	pushl  -0x10(%ebp)
  80025d:	ff 75 d8             	pushl  -0x28(%ebp)
  800260:	ff 75 d0             	pushl  -0x30(%ebp)
  800263:	e8 d3 05 00 00       	call   80083b <InitializeIdentical>
  800268:	83 c4 10             	add    $0x10,%esp
			break ;
  80026b:	eb 46                	jmp    8002b3 <_main+0x27b>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80026d:	83 ec 08             	sub    $0x8,%esp
  800270:	ff 75 d8             	pushl  -0x28(%ebp)
  800273:	ff 75 d4             	pushl  -0x2c(%ebp)
  800276:	e8 0f 06 00 00       	call   80088a <InitializeSemiRandom>
  80027b:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 d8             	pushl  -0x28(%ebp)
  800284:	ff 75 d0             	pushl  -0x30(%ebp)
  800287:	e8 fe 05 00 00       	call   80088a <InitializeSemiRandom>
  80028c:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  80028f:	eb 22                	jmp    8002b3 <_main+0x27b>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  800291:	83 ec 08             	sub    $0x8,%esp
  800294:	ff 75 d8             	pushl  -0x28(%ebp)
  800297:	ff 75 d4             	pushl  -0x2c(%ebp)
  80029a:	e8 eb 05 00 00       	call   80088a <InitializeSemiRandom>
  80029f:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002a2:	83 ec 08             	sub    $0x8,%esp
  8002a5:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a8:	ff 75 d0             	pushl  -0x30(%ebp)
  8002ab:	e8 da 05 00 00       	call   80088a <InitializeSemiRandom>
  8002b0:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002b3:	e8 91 22 00 00       	call   802549 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 6e 3a 80 00       	push   $0x803a6e
  8002c0:	e8 b7 0a 00 00       	call   800d7c <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep % 3 == 0) 		{ Chose = 'a'; cprintf("a) Add (+) \n");}
  8002c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002cb:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002d0:	99                   	cltd   
  8002d1:	f7 f9                	idiv   %ecx
  8002d3:	89 d0                	mov    %edx,%eax
  8002d5:	85 c0                	test   %eax,%eax
  8002d7:	75 16                	jne    8002ef <_main+0x2b7>
  8002d9:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  8002dd:	83 ec 0c             	sub    $0xc,%esp
  8002e0:	68 a3 3a 80 00       	push   $0x803aa3
  8002e5:	e8 92 0a 00 00       	call   800d7c <cprintf>
  8002ea:	83 c4 10             	add    $0x10,%esp
  8002ed:	eb 4e                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 1) 	{ Chose = 'b'; cprintf("b) Sub (-) \n");}
  8002ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002f2:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002f7:	99                   	cltd   
  8002f8:	f7 f9                	idiv   %ecx
  8002fa:	89 d0                	mov    %edx,%eax
  8002fc:	83 f8 01             	cmp    $0x1,%eax
  8002ff:	75 16                	jne    800317 <_main+0x2df>
  800301:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800305:	83 ec 0c             	sub    $0xc,%esp
  800308:	68 b0 3a 80 00       	push   $0x803ab0
  80030d:	e8 6a 0a 00 00       	call   800d7c <cprintf>
  800312:	83 c4 10             	add    $0x10,%esp
  800315:	eb 26                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 2) 	{ Chose = 'c'; cprintf("c) Mul (x) \n");}
  800317:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80031a:	b9 03 00 00 00       	mov    $0x3,%ecx
  80031f:	99                   	cltd   
  800320:	f7 f9                	idiv   %ecx
  800322:	89 d0                	mov    %edx,%eax
  800324:	83 f8 02             	cmp    $0x2,%eax
  800327:	75 14                	jne    80033d <_main+0x305>
  800329:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80032d:	83 ec 0c             	sub    $0xc,%esp
  800330:	68 bd 3a 80 00       	push   $0x803abd
  800335:	e8 42 0a 00 00       	call   800d7c <cprintf>
  80033a:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80033d:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800341:	74 10                	je     800353 <_main+0x31b>
  800343:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800347:	74 0a                	je     800353 <_main+0x31b>
  800349:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80034d:	0f 85 65 ff ff ff    	jne    8002b8 <_main+0x280>
		}
		sys_unlock_cons();
  800353:	e8 0b 22 00 00       	call   802563 <sys_unlock_cons>


		int64** Res = NULL ;
  800358:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		switch (Chose)
  80035f:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800363:	83 f8 62             	cmp    $0x62,%eax
  800366:	74 23                	je     80038b <_main+0x353>
  800368:	83 f8 63             	cmp    $0x63,%eax
  80036b:	74 37                	je     8003a4 <_main+0x36c>
  80036d:	83 f8 61             	cmp    $0x61,%eax
  800370:	75 4b                	jne    8003bd <_main+0x385>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  800372:	83 ec 04             	sub    $0x4,%esp
  800375:	ff 75 d8             	pushl  -0x28(%ebp)
  800378:	ff 75 d0             	pushl  -0x30(%ebp)
  80037b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80037e:	e8 af 02 00 00       	call   800632 <MatrixAddition>
  800383:	83 c4 10             	add    $0x10,%esp
  800386:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800389:	eb 49                	jmp    8003d4 <_main+0x39c>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  80038b:	83 ec 04             	sub    $0x4,%esp
  80038e:	ff 75 d8             	pushl  -0x28(%ebp)
  800391:	ff 75 d0             	pushl  -0x30(%ebp)
  800394:	ff 75 d4             	pushl  -0x2c(%ebp)
  800397:	e8 72 03 00 00       	call   80070e <MatrixSubtraction>
  80039c:	83 c4 10             	add    $0x10,%esp
  80039f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003a2:	eb 30                	jmp    8003d4 <_main+0x39c>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003a4:	83 ec 04             	sub    $0x4,%esp
  8003a7:	ff 75 d8             	pushl  -0x28(%ebp)
  8003aa:	ff 75 d0             	pushl  -0x30(%ebp)
  8003ad:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003b0:	e8 2d 01 00 00       	call   8004e2 <MatrixMultiply>
  8003b5:	83 c4 10             	add    $0x10,%esp
  8003b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003bb:	eb 17                	jmp    8003d4 <_main+0x39c>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003bd:	83 ec 04             	sub    $0x4,%esp
  8003c0:	ff 75 d8             	pushl  -0x28(%ebp)
  8003c3:	ff 75 d0             	pushl  -0x30(%ebp)
  8003c6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003c9:	e8 64 02 00 00       	call   800632 <MatrixAddition>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003d4:	e8 70 21 00 00       	call   802549 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 ca 3a 80 00       	push   $0x803aca
  8003e1:	e8 96 09 00 00       	call   800d7c <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 75 21 00 00       	call   802563 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003ee:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8003f5:	eb 5a                	jmp    800451 <_main+0x419>
		{
			free(M1[i]);
  8003f7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 00                	mov    (%eax),%eax
  800408:	83 ec 0c             	sub    $0xc,%esp
  80040b:	50                   	push   %eax
  80040c:	e8 a7 1c 00 00       	call   8020b8 <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 8a 1c 00 00       	call   8020b8 <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 6d 1c 00 00       	call   8020b8 <free>
  80044b:	83 c4 10             	add    $0x10,%esp
		{
			cprintf("Operation is COMPLETED.\n");
		}
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  80044e:	ff 45 dc             	incl   -0x24(%ebp)
  800451:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800454:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800457:	7c 9e                	jl     8003f7 <_main+0x3bf>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800459:	83 ec 0c             	sub    $0xc,%esp
  80045c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80045f:	e8 54 1c 00 00       	call   8020b8 <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 46 1c 00 00       	call   8020b8 <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 38 1c 00 00       	call   8020b8 <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 be 20 00 00       	call   802549 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 e3 3a 80 00       	push   $0x803ae3
  800493:	e8 e4 08 00 00       	call   800d7c <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			if (NumOfRep == 3)
  80049b:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  80049f:	75 06                	jne    8004a7 <_main+0x46f>
				Chose = 'n' ;
  8004a1:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
  8004a5:	eb 04                	jmp    8004ab <_main+0x473>
			else
				Chose = 'y' ;
  8004a7:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
			cputchar(Chose);
  8004ab:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 25 05 00 00       	call   8009dd <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 18 05 00 00       	call   8009dd <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004c8:	e8 96 20 00 00       	call   802563 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 ed 23 00 00       	call   8028c9 <inctst>
}
  8004dc:	90                   	nop
  8004dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004e0:	c9                   	leave  
  8004e1:	c3                   	ret    

008004e2 <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004e2:	55                   	push   %ebp
  8004e3:	89 e5                	mov    %esp,%ebp
  8004e5:	57                   	push   %edi
  8004e6:	56                   	push   %esi
  8004e7:	53                   	push   %ebx
  8004e8:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ee:	c1 e0 03             	shl    $0x3,%eax
  8004f1:	83 ec 0c             	sub    $0xc,%esp
  8004f4:	50                   	push   %eax
  8004f5:	e8 74 19 00 00       	call   801e6e <malloc>
  8004fa:	83 c4 10             	add    $0x10,%esp
  8004fd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800500:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800507:	eb 27                	jmp    800530 <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800509:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80050c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800513:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800516:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800519:	8b 45 10             	mov    0x10(%ebp),%eax
  80051c:	c1 e0 03             	shl    $0x3,%eax
  80051f:	83 ec 0c             	sub    $0xc,%esp
  800522:	50                   	push   %eax
  800523:	e8 46 19 00 00       	call   801e6e <malloc>
  800528:	83 c4 10             	add    $0x10,%esp
  80052b:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80052d:	ff 45 e4             	incl   -0x1c(%ebp)
  800530:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800533:	3b 45 10             	cmp    0x10(%ebp),%eax
  800536:	7c d1                	jl     800509 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800538:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053f:	e9 d7 00 00 00       	jmp    80061b <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800544:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80054b:	e9 bc 00 00 00       	jmp    80060c <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  800550:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800553:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80055d:	01 d0                	add    %edx,%eax
  80055f:	8b 00                	mov    (%eax),%eax
  800561:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800564:	c1 e2 03             	shl    $0x3,%edx
  800567:	01 d0                	add    %edx,%eax
  800569:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056f:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800576:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80057d:	eb 7e                	jmp    8005fd <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800582:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800589:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80058c:	01 d0                	add    %edx,%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800593:	c1 e2 03             	shl    $0x3,%edx
  800596:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800599:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005ad:	c1 e2 03             	shl    $0x3,%edx
  8005b0:	01 d0                	add    %edx,%eax
  8005b2:	8b 08                	mov    (%eax),%ecx
  8005b4:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 d0                	add    %edx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005cb:	c1 e2 02             	shl    $0x2,%edx
  8005ce:	01 d0                	add    %edx,%eax
  8005d0:	8b 10                	mov    (%eax),%edx
  8005d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d5:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005df:	01 f8                	add    %edi,%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e6:	c1 e7 02             	shl    $0x2,%edi
  8005e9:	01 f8                	add    %edi,%eax
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	0f af c2             	imul   %edx,%eax
  8005f0:	99                   	cltd   
  8005f1:	01 c8                	add    %ecx,%eax
  8005f3:	11 da                	adc    %ebx,%edx
  8005f5:	89 06                	mov    %eax,(%esi)
  8005f7:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005fa:	ff 45 d8             	incl   -0x28(%ebp)
  8005fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800600:	3b 45 10             	cmp    0x10(%ebp),%eax
  800603:	0f 8c 76 ff ff ff    	jl     80057f <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800609:	ff 45 dc             	incl   -0x24(%ebp)
  80060c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800612:	0f 8c 38 ff ff ff    	jl     800550 <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800618:	ff 45 e0             	incl   -0x20(%ebp)
  80061b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800621:	0f 8c 1d ff ff ff    	jl     800544 <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  80062a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80062d:	5b                   	pop    %ebx
  80062e:	5e                   	pop    %esi
  80062f:	5f                   	pop    %edi
  800630:	5d                   	pop    %ebp
  800631:	c3                   	ret    

00800632 <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  800632:	55                   	push   %ebp
  800633:	89 e5                	mov    %esp,%ebp
  800635:	53                   	push   %ebx
  800636:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800639:	8b 45 10             	mov    0x10(%ebp),%eax
  80063c:	c1 e0 03             	shl    $0x3,%eax
  80063f:	83 ec 0c             	sub    $0xc,%esp
  800642:	50                   	push   %eax
  800643:	e8 26 18 00 00       	call   801e6e <malloc>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80064e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800655:	eb 27                	jmp    80067e <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800657:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80065a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800661:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800664:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800667:	8b 45 10             	mov    0x10(%ebp),%eax
  80066a:	c1 e0 03             	shl    $0x3,%eax
  80066d:	83 ec 0c             	sub    $0xc,%esp
  800670:	50                   	push   %eax
  800671:	e8 f8 17 00 00       	call   801e6e <malloc>
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80067b:	ff 45 f4             	incl   -0xc(%ebp)
  80067e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800681:	3b 45 10             	cmp    0x10(%ebp),%eax
  800684:	7c d1                	jl     800657 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800686:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80068d:	eb 6f                	jmp    8006fe <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800696:	eb 5b                	jmp    8006f3 <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a5:	01 d0                	add    %edx,%eax
  8006a7:	8b 00                	mov    (%eax),%eax
  8006a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006ac:	c1 e2 03             	shl    $0x3,%edx
  8006af:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bf:	01 d0                	add    %edx,%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c6:	c1 e2 02             	shl    $0x2,%edx
  8006c9:	01 d0                	add    %edx,%eax
  8006cb:	8b 10                	mov    (%eax),%edx
  8006cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d0:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006da:	01 d8                	add    %ebx,%eax
  8006dc:	8b 00                	mov    (%eax),%eax
  8006de:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006e1:	c1 e3 02             	shl    $0x2,%ebx
  8006e4:	01 d8                	add    %ebx,%eax
  8006e6:	8b 00                	mov    (%eax),%eax
  8006e8:	01 d0                	add    %edx,%eax
  8006ea:	99                   	cltd   
  8006eb:	89 01                	mov    %eax,(%ecx)
  8006ed:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006f0:	ff 45 ec             	incl   -0x14(%ebp)
  8006f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f9:	7c 9d                	jl     800698 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006fb:	ff 45 f0             	incl   -0x10(%ebp)
  8006fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800701:	3b 45 10             	cmp    0x10(%ebp),%eax
  800704:	7c 89                	jl     80068f <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800706:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800709:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	53                   	push   %ebx
  800712:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800715:	8b 45 10             	mov    0x10(%ebp),%eax
  800718:	c1 e0 03             	shl    $0x3,%eax
  80071b:	83 ec 0c             	sub    $0xc,%esp
  80071e:	50                   	push   %eax
  80071f:	e8 4a 17 00 00       	call   801e6e <malloc>
  800724:	83 c4 10             	add    $0x10,%esp
  800727:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80072a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800731:	eb 27                	jmp    80075a <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800733:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800736:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800740:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800743:	8b 45 10             	mov    0x10(%ebp),%eax
  800746:	c1 e0 03             	shl    $0x3,%eax
  800749:	83 ec 0c             	sub    $0xc,%esp
  80074c:	50                   	push   %eax
  80074d:	e8 1c 17 00 00       	call   801e6e <malloc>
  800752:	83 c4 10             	add    $0x10,%esp
  800755:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800757:	ff 45 f4             	incl   -0xc(%ebp)
  80075a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80075d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800760:	7c d1                	jl     800733 <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800762:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800769:	eb 71                	jmp    8007dc <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80076b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800772:	eb 5d                	jmp    8007d1 <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  800774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800777:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80077e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800781:	01 d0                	add    %edx,%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800788:	c1 e2 03             	shl    $0x3,%edx
  80078b:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  80078e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800791:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	01 d0                	add    %edx,%eax
  80079d:	8b 00                	mov    (%eax),%eax
  80079f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007a2:	c1 e2 02             	shl    $0x2,%edx
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	8b 10                	mov    (%eax),%edx
  8007a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ac:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b6:	01 d8                	add    %ebx,%eax
  8007b8:	8b 00                	mov    (%eax),%eax
  8007ba:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007bd:	c1 e3 02             	shl    $0x2,%ebx
  8007c0:	01 d8                	add    %ebx,%eax
  8007c2:	8b 00                	mov    (%eax),%eax
  8007c4:	29 c2                	sub    %eax,%edx
  8007c6:	89 d0                	mov    %edx,%eax
  8007c8:	99                   	cltd   
  8007c9:	89 01                	mov    %eax,(%ecx)
  8007cb:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007ce:	ff 45 ec             	incl   -0x14(%ebp)
  8007d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007d4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d7:	7c 9b                	jl     800774 <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d9:	ff 45 f0             	incl   -0x10(%ebp)
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007df:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007e2:	7c 87                	jl     80076b <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ea:	c9                   	leave  
  8007eb:	c3                   	ret    

008007ec <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007ec:	55                   	push   %ebp
  8007ed:	89 e5                	mov    %esp,%ebp
  8007ef:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f9:	eb 35                	jmp    800830 <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800802:	eb 21                	jmp    800825 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  800804:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800807:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	01 d0                	add    %edx,%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800818:	c1 e2 02             	shl    $0x2,%edx
  80081b:	01 c2                	add    %eax,%edx
  80081d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800820:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800822:	ff 45 f8             	incl   -0x8(%ebp)
  800825:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800828:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80082b:	7c d7                	jl     800804 <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80082d:	ff 45 fc             	incl   -0x4(%ebp)
  800830:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800833:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800836:	7c c3                	jl     8007fb <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800838:	90                   	nop
  800839:	c9                   	leave  
  80083a:	c3                   	ret    

0080083b <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  80083b:	55                   	push   %ebp
  80083c:	89 e5                	mov    %esp,%ebp
  80083e:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800841:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800848:	eb 35                	jmp    80087f <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80084a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800851:	eb 21                	jmp    800874 <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  800853:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800856:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80085d:	8b 45 08             	mov    0x8(%ebp),%eax
  800860:	01 d0                	add    %edx,%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800867:	c1 e2 02             	shl    $0x2,%edx
  80086a:	01 c2                	add    %eax,%edx
  80086c:	8b 45 10             	mov    0x10(%ebp),%eax
  80086f:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800871:	ff 45 f8             	incl   -0x8(%ebp)
  800874:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800877:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80087a:	7c d7                	jl     800853 <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80087c:	ff 45 fc             	incl   -0x4(%ebp)
  80087f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800882:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800885:	7c c3                	jl     80084a <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800887:	90                   	nop
  800888:	c9                   	leave  
  800889:	c3                   	ret    

0080088a <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  80088a:	55                   	push   %ebp
  80088b:	89 e5                	mov    %esp,%ebp
  80088d:	53                   	push   %ebx
  80088e:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800891:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800898:	eb 56                	jmp    8008f0 <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80089a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008a1:	eb 42                	jmp    8008e5 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  8008a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	8b 00                	mov    (%eax),%eax
  8008b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b7:	c1 e2 02             	shl    $0x2,%edx
  8008ba:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008bd:	0f 31                	rdtsc  
  8008bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008c2:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008ce:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008d4:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8008dc:	f7 f3                	div    %ebx
  8008de:	89 d0                	mov    %edx,%eax
  8008e0:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008e2:	ff 45 f4             	incl   -0xc(%ebp)
  8008e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008eb:	7c b6                	jl     8008a3 <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008ed:	ff 45 f8             	incl   -0x8(%ebp)
  8008f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008f3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f6:	7c a2                	jl     80089a <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f8:	90                   	nop
  8008f9:	83 c4 20             	add    $0x20,%esp
  8008fc:	5b                   	pop    %ebx
  8008fd:	5d                   	pop    %ebp
  8008fe:	c3                   	ret    

008008ff <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008ff:	55                   	push   %ebp
  800900:	89 e5                	mov    %esp,%ebp
  800902:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800905:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80090c:	eb 53                	jmp    800961 <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80090e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800915:	eb 2f                	jmp    800946 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80091a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	01 d0                	add    %edx,%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80092b:	c1 e2 02             	shl    $0x2,%edx
  80092e:	01 d0                	add    %edx,%eax
  800930:	8b 00                	mov    (%eax),%eax
  800932:	83 ec 08             	sub    $0x8,%esp
  800935:	50                   	push   %eax
  800936:	68 01 3b 80 00       	push   $0x803b01
  80093b:	e8 3c 04 00 00       	call   800d7c <cprintf>
  800940:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800943:	ff 45 f0             	incl   -0x10(%ebp)
  800946:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800949:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80094c:	7c c9                	jl     800917 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  80094e:	83 ec 0c             	sub    $0xc,%esp
  800951:	68 08 3b 80 00       	push   $0x803b08
  800956:	e8 21 04 00 00       	call   800d7c <cprintf>
  80095b:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80095e:	ff 45 f4             	incl   -0xc(%ebp)
  800961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800964:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800967:	7c a5                	jl     80090e <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800969:	90                   	nop
  80096a:	c9                   	leave  
  80096b:	c3                   	ret    

0080096c <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  80096c:	55                   	push   %ebp
  80096d:	89 e5                	mov    %esp,%ebp
  80096f:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800972:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800979:	eb 57                	jmp    8009d2 <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80097b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800982:	eb 33                	jmp    8009b7 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  800984:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800987:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	01 d0                	add    %edx,%eax
  800993:	8b 00                	mov    (%eax),%eax
  800995:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800998:	c1 e2 03             	shl    $0x3,%edx
  80099b:	01 d0                	add    %edx,%eax
  80099d:	8b 50 04             	mov    0x4(%eax),%edx
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	83 ec 04             	sub    $0x4,%esp
  8009a5:	52                   	push   %edx
  8009a6:	50                   	push   %eax
  8009a7:	68 0c 3b 80 00       	push   $0x803b0c
  8009ac:	e8 cb 03 00 00       	call   800d7c <cprintf>
  8009b1:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009b4:	ff 45 f0             	incl   -0x10(%ebp)
  8009b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ba:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009bd:	7c c5                	jl     800984 <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009bf:	83 ec 0c             	sub    $0xc,%esp
  8009c2:	68 08 3b 80 00       	push   $0x803b08
  8009c7:	e8 b0 03 00 00       	call   800d7c <cprintf>
  8009cc:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009cf:	ff 45 f4             	incl   -0xc(%ebp)
  8009d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d8:	7c a1                	jl     80097b <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009da:	90                   	nop
  8009db:	c9                   	leave  
  8009dc:	c3                   	ret    

008009dd <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009dd:	55                   	push   %ebp
  8009de:	89 e5                	mov    %esp,%ebp
  8009e0:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e9:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009ed:	83 ec 0c             	sub    $0xc,%esp
  8009f0:	50                   	push   %eax
  8009f1:	e8 9b 1c 00 00       	call   802691 <sys_cputc>
  8009f6:	83 c4 10             	add    $0x10,%esp
}
  8009f9:	90                   	nop
  8009fa:	c9                   	leave  
  8009fb:	c3                   	ret    

008009fc <getchar>:


int
getchar(void)
{
  8009fc:	55                   	push   %ebp
  8009fd:	89 e5                	mov    %esp,%ebp
  8009ff:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800a02:	e8 29 1b 00 00       	call   802530 <sys_cgetc>
  800a07:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a0a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a0e:	74 f2                	je     800a02 <getchar+0x6>
	return c;
  800a10:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a13:	c9                   	leave  
  800a14:	c3                   	ret    

00800a15 <iscons>:

int iscons(int fdnum)
{
  800a15:	55                   	push   %ebp
  800a16:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a18:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	57                   	push   %edi
  800a23:	56                   	push   %esi
  800a24:	53                   	push   %ebx
  800a25:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a2b:	e8 91 1d 00 00       	call   8027c1 <sys_getenvindex>
  800a30:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a36:	89 d0                	mov    %edx,%eax
  800a38:	c1 e0 03             	shl    $0x3,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 07             	shl    $0x7,%eax
  800a40:	01 d0                	add    %edx,%eax
  800a42:	c1 e0 02             	shl    $0x2,%eax
  800a45:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a4a:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4f:	a1 20 50 80 00       	mov    0x805020,%eax
  800a54:	8a 40 18             	mov    0x18(%eax),%al
  800a57:	84 c0                	test   %al,%al
  800a59:	74 0d                	je     800a68 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a5b:	a1 20 50 80 00       	mov    0x805020,%eax
  800a60:	83 c0 18             	add    $0x18,%eax
  800a63:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a68:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a6c:	7e 0a                	jle    800a78 <libmain+0x59>
		binaryname = argv[0];
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 0c             	pushl  0xc(%ebp)
  800a7e:	ff 75 08             	pushl  0x8(%ebp)
  800a81:	e8 b2 f5 ff ff       	call   800038 <_main>
  800a86:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a89:	a1 00 50 80 00       	mov    0x805000,%eax
  800a8e:	85 c0                	test   %eax,%eax
  800a90:	0f 84 d4 01 00 00    	je     800c6a <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a96:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a9c:	bb 93 3c 80 00       	mov    $0x803c93,%ebx
  800aa1:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa6:	89 c7                	mov    %eax,%edi
  800aa8:	89 de                	mov    %ebx,%esi
  800aaa:	89 d1                	mov    %edx,%ecx
  800aac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aae:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800ab4:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab9:	b0 00                	mov    $0x0,%al
  800abb:	89 d7                	mov    %edx,%edi
  800abd:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800abf:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac6:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac9:	83 ec 08             	sub    $0x8,%esp
  800acc:	50                   	push   %eax
  800acd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	e8 e8 1e 00 00       	call   8029c1 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 68 1a 00 00       	call   802549 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 30 3b 80 00       	push   $0x803b30
  800ae9:	e8 8e 02 00 00       	call   800d7c <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 e2 1e 00 00       	call   8029df <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb f7 3c 80 00       	mov    $0x803cf7,%ebx
  800b0b:	ba 11 00 00 00       	mov    $0x11,%edx
  800b10:	89 c7                	mov    %eax,%edi
  800b12:	89 de                	mov    %ebx,%esi
  800b14:	89 d1                	mov    %edx,%ecx
  800b16:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b18:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b1b:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b20:	b0 00                	mov    $0x0,%al
  800b22:	89 d7                	mov    %edx,%edi
  800b24:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	ff 75 dc             	pushl  -0x24(%ebp)
  800b2c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b32:	50                   	push   %eax
  800b33:	e8 89 1e 00 00       	call   8029c1 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 58 3b 80 00       	push   $0x803b58
  800b46:	e8 31 02 00 00       	call   800d7c <cprintf>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	eb 59                	jmp    800ba9 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b50:	a1 20 50 80 00       	mov    0x805020,%eax
  800b55:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b5b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b60:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b66:	83 ec 04             	sub    $0x4,%esp
  800b69:	52                   	push   %edx
  800b6a:	50                   	push   %eax
  800b6b:	68 7c 3b 80 00       	push   $0x803b7c
  800b70:	e8 07 02 00 00       	call   800d7c <cprintf>
  800b75:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b78:	a1 20 50 80 00       	mov    0x805020,%eax
  800b7d:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b83:	a1 20 50 80 00       	mov    0x805020,%eax
  800b88:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800b8e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b93:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b99:	51                   	push   %ecx
  800b9a:	52                   	push   %edx
  800b9b:	50                   	push   %eax
  800b9c:	68 a8 3b 80 00       	push   $0x803ba8
  800ba1:	e8 d6 01 00 00       	call   800d7c <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 05 3c 80 00       	push   $0x803c05
  800bbd:	e8 ba 01 00 00       	call   800d7c <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 1e 3c 80 00       	push   $0x803c1e
  800bcd:	e8 aa 01 00 00       	call   800d7c <cprintf>
  800bd2:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bdc:	eb 29                	jmp    800c07 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bde:	a1 20 50 80 00       	mov    0x805020,%eax
  800be3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be6:	81 c2 74 04 00 00    	add    $0x474,%edx
  800bec:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800bf0:	83 ec 04             	sub    $0x4,%esp
  800bf3:	50                   	push   %eax
  800bf4:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf7:	68 3a 3c 80 00       	push   $0x803c3a
  800bfc:	e8 7b 01 00 00       	call   800d7c <cprintf>
  800c01:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c04:	ff 45 e4             	incl   -0x1c(%ebp)
  800c07:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c0b:	7e d1                	jle    800bde <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c0d:	83 ec 0c             	sub    $0xc,%esp
  800c10:	68 49 3c 80 00       	push   $0x803c49
  800c15:	e8 62 01 00 00       	call   800d7c <cprintf>
  800c1a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c1d:	a1 20 50 80 00       	mov    0x805020,%eax
  800c22:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	50                   	push   %eax
  800c2c:	68 50 3c 80 00       	push   $0x803c50
  800c31:	e8 46 01 00 00       	call   800d7c <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c39:	a1 20 50 80 00       	mov    0x805020,%eax
  800c3e:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	50                   	push   %eax
  800c48:	68 70 3c 80 00       	push   $0x803c70
  800c4d:	e8 2a 01 00 00       	call   800d7c <cprintf>
  800c52:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c55:	83 ec 0c             	sub    $0xc,%esp
  800c58:	68 30 3b 80 00       	push   $0x803b30
  800c5d:	e8 1a 01 00 00       	call   800d7c <cprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c65:	e8 f9 18 00 00       	call   802563 <sys_unlock_cons>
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
  800c83:	e8 05 1b 00 00       	call   80278d <sys_destroy_env>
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
  800c94:	e8 5a 1b 00 00       	call   8027f3 <sys_exit_env>
}
  800c99:	90                   	nop
  800c9a:	c9                   	leave  
  800c9b:	c3                   	ret    

00800c9c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c9c:	55                   	push   %ebp
  800c9d:	89 e5                	mov    %esp,%ebp
  800c9f:	53                   	push   %ebx
  800ca0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	8b 00                	mov    (%eax),%eax
  800ca8:	8d 48 01             	lea    0x1(%eax),%ecx
  800cab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cae:	89 0a                	mov    %ecx,(%edx)
  800cb0:	8b 55 08             	mov    0x8(%ebp),%edx
  800cb3:	88 d1                	mov    %dl,%cl
  800cb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbf:	8b 00                	mov    (%eax),%eax
  800cc1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc6:	75 30                	jne    800cf8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc8:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800cce:	a0 40 50 80 00       	mov    0x805040,%al
  800cd3:	0f b6 c0             	movzbl %al,%eax
  800cd6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd9:	8b 09                	mov    (%ecx),%ecx
  800cdb:	89 cb                	mov    %ecx,%ebx
  800cdd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ce0:	83 c1 08             	add    $0x8,%ecx
  800ce3:	52                   	push   %edx
  800ce4:	50                   	push   %eax
  800ce5:	53                   	push   %ebx
  800ce6:	51                   	push   %ecx
  800ce7:	e8 19 18 00 00       	call   802505 <sys_cputs>
  800cec:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfb:	8b 40 04             	mov    0x4(%eax),%eax
  800cfe:	8d 50 01             	lea    0x1(%eax),%edx
  800d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d04:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d07:	90                   	nop
  800d08:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d0b:	c9                   	leave  
  800d0c:	c3                   	ret    

00800d0d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d0d:	55                   	push   %ebp
  800d0e:	89 e5                	mov    %esp,%ebp
  800d10:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d16:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d1d:	00 00 00 
	b.cnt = 0;
  800d20:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d27:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d2a:	ff 75 0c             	pushl  0xc(%ebp)
  800d2d:	ff 75 08             	pushl  0x8(%ebp)
  800d30:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d36:	50                   	push   %eax
  800d37:	68 9c 0c 80 00       	push   $0x800c9c
  800d3c:	e8 5a 02 00 00       	call   800f9b <vprintfmt>
  800d41:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d44:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800d4a:	a0 40 50 80 00       	mov    0x805040,%al
  800d4f:	0f b6 c0             	movzbl %al,%eax
  800d52:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d58:	52                   	push   %edx
  800d59:	50                   	push   %eax
  800d5a:	51                   	push   %ecx
  800d5b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d61:	83 c0 08             	add    $0x8,%eax
  800d64:	50                   	push   %eax
  800d65:	e8 9b 17 00 00       	call   802505 <sys_cputs>
  800d6a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d6d:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d74:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d7a:	c9                   	leave  
  800d7b:	c3                   	ret    

00800d7c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d7c:	55                   	push   %ebp
  800d7d:	89 e5                	mov    %esp,%ebp
  800d7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d82:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d89:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	83 ec 08             	sub    $0x8,%esp
  800d95:	ff 75 f4             	pushl  -0xc(%ebp)
  800d98:	50                   	push   %eax
  800d99:	e8 6f ff ff ff       	call   800d0d <vcprintf>
  800d9e:	83 c4 10             	add    $0x10,%esp
  800da1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800da4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da7:	c9                   	leave  
  800da8:	c3                   	ret    

00800da9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da9:	55                   	push   %ebp
  800daa:	89 e5                	mov    %esp,%ebp
  800dac:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800daf:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	c1 e0 08             	shl    $0x8,%eax
  800dbc:	a3 28 51 80 00       	mov    %eax,0x805128
	va_start(ap, fmt);
  800dc1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dc4:	83 c0 04             	add    $0x4,%eax
  800dc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcd:	83 ec 08             	sub    $0x8,%esp
  800dd0:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd3:	50                   	push   %eax
  800dd4:	e8 34 ff ff ff       	call   800d0d <vcprintf>
  800dd9:	83 c4 10             	add    $0x10,%esp
  800ddc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ddf:	c7 05 28 51 80 00 00 	movl   $0x700,0x805128
  800de6:	07 00 00 

	return cnt;
  800de9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dec:	c9                   	leave  
  800ded:	c3                   	ret    

00800dee <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800dee:	55                   	push   %ebp
  800def:	89 e5                	mov    %esp,%ebp
  800df1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800df4:	e8 50 17 00 00       	call   802549 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	83 ec 08             	sub    $0x8,%esp
  800e05:	ff 75 f4             	pushl  -0xc(%ebp)
  800e08:	50                   	push   %eax
  800e09:	e8 ff fe ff ff       	call   800d0d <vcprintf>
  800e0e:	83 c4 10             	add    $0x10,%esp
  800e11:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e14:	e8 4a 17 00 00       	call   802563 <sys_unlock_cons>
	return cnt;
  800e19:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e1c:	c9                   	leave  
  800e1d:	c3                   	ret    

00800e1e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e1e:	55                   	push   %ebp
  800e1f:	89 e5                	mov    %esp,%ebp
  800e21:	53                   	push   %ebx
  800e22:	83 ec 14             	sub    $0x14,%esp
  800e25:	8b 45 10             	mov    0x10(%ebp),%eax
  800e28:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e31:	8b 45 18             	mov    0x18(%ebp),%eax
  800e34:	ba 00 00 00 00       	mov    $0x0,%edx
  800e39:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3c:	77 55                	ja     800e93 <printnum+0x75>
  800e3e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e41:	72 05                	jb     800e48 <printnum+0x2a>
  800e43:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e46:	77 4b                	ja     800e93 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e48:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e4b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e4e:	8b 45 18             	mov    0x18(%ebp),%eax
  800e51:	ba 00 00 00 00       	mov    $0x0,%edx
  800e56:	52                   	push   %edx
  800e57:	50                   	push   %eax
  800e58:	ff 75 f4             	pushl  -0xc(%ebp)
  800e5b:	ff 75 f0             	pushl  -0x10(%ebp)
  800e5e:	e8 31 29 00 00       	call   803794 <__udivdi3>
  800e63:	83 c4 10             	add    $0x10,%esp
  800e66:	83 ec 04             	sub    $0x4,%esp
  800e69:	ff 75 20             	pushl  0x20(%ebp)
  800e6c:	53                   	push   %ebx
  800e6d:	ff 75 18             	pushl  0x18(%ebp)
  800e70:	52                   	push   %edx
  800e71:	50                   	push   %eax
  800e72:	ff 75 0c             	pushl  0xc(%ebp)
  800e75:	ff 75 08             	pushl  0x8(%ebp)
  800e78:	e8 a1 ff ff ff       	call   800e1e <printnum>
  800e7d:	83 c4 20             	add    $0x20,%esp
  800e80:	eb 1a                	jmp    800e9c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e82:	83 ec 08             	sub    $0x8,%esp
  800e85:	ff 75 0c             	pushl  0xc(%ebp)
  800e88:	ff 75 20             	pushl  0x20(%ebp)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	ff d0                	call   *%eax
  800e90:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e93:	ff 4d 1c             	decl   0x1c(%ebp)
  800e96:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e9a:	7f e6                	jg     800e82 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e9c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e9f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ea4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eaa:	53                   	push   %ebx
  800eab:	51                   	push   %ecx
  800eac:	52                   	push   %edx
  800ead:	50                   	push   %eax
  800eae:	e8 f1 29 00 00       	call   8038a4 <__umoddi3>
  800eb3:	83 c4 10             	add    $0x10,%esp
  800eb6:	05 74 3f 80 00       	add    $0x803f74,%eax
  800ebb:	8a 00                	mov    (%eax),%al
  800ebd:	0f be c0             	movsbl %al,%eax
  800ec0:	83 ec 08             	sub    $0x8,%esp
  800ec3:	ff 75 0c             	pushl  0xc(%ebp)
  800ec6:	50                   	push   %eax
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	ff d0                	call   *%eax
  800ecc:	83 c4 10             	add    $0x10,%esp
}
  800ecf:	90                   	nop
  800ed0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ed3:	c9                   	leave  
  800ed4:	c3                   	ret    

00800ed5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ed5:	55                   	push   %ebp
  800ed6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800edc:	7e 1c                	jle    800efa <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	8b 00                	mov    (%eax),%eax
  800ee3:	8d 50 08             	lea    0x8(%eax),%edx
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	89 10                	mov    %edx,(%eax)
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	8b 00                	mov    (%eax),%eax
  800ef0:	83 e8 08             	sub    $0x8,%eax
  800ef3:	8b 50 04             	mov    0x4(%eax),%edx
  800ef6:	8b 00                	mov    (%eax),%eax
  800ef8:	eb 40                	jmp    800f3a <getuint+0x65>
	else if (lflag)
  800efa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800efe:	74 1e                	je     800f1e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800f00:	8b 45 08             	mov    0x8(%ebp),%eax
  800f03:	8b 00                	mov    (%eax),%eax
  800f05:	8d 50 04             	lea    0x4(%eax),%edx
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	89 10                	mov    %edx,(%eax)
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8b 00                	mov    (%eax),%eax
  800f12:	83 e8 04             	sub    $0x4,%eax
  800f15:	8b 00                	mov    (%eax),%eax
  800f17:	ba 00 00 00 00       	mov    $0x0,%edx
  800f1c:	eb 1c                	jmp    800f3a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	8b 00                	mov    (%eax),%eax
  800f23:	8d 50 04             	lea    0x4(%eax),%edx
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	89 10                	mov    %edx,(%eax)
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8b 00                	mov    (%eax),%eax
  800f30:	83 e8 04             	sub    $0x4,%eax
  800f33:	8b 00                	mov    (%eax),%eax
  800f35:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f3a:	5d                   	pop    %ebp
  800f3b:	c3                   	ret    

00800f3c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f3c:	55                   	push   %ebp
  800f3d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f3f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f43:	7e 1c                	jle    800f61 <getint+0x25>
		return va_arg(*ap, long long);
  800f45:	8b 45 08             	mov    0x8(%ebp),%eax
  800f48:	8b 00                	mov    (%eax),%eax
  800f4a:	8d 50 08             	lea    0x8(%eax),%edx
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	89 10                	mov    %edx,(%eax)
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	8b 00                	mov    (%eax),%eax
  800f57:	83 e8 08             	sub    $0x8,%eax
  800f5a:	8b 50 04             	mov    0x4(%eax),%edx
  800f5d:	8b 00                	mov    (%eax),%eax
  800f5f:	eb 38                	jmp    800f99 <getint+0x5d>
	else if (lflag)
  800f61:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f65:	74 1a                	je     800f81 <getint+0x45>
		return va_arg(*ap, long);
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8b 00                	mov    (%eax),%eax
  800f6c:	8d 50 04             	lea    0x4(%eax),%edx
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	89 10                	mov    %edx,(%eax)
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	8b 00                	mov    (%eax),%eax
  800f79:	83 e8 04             	sub    $0x4,%eax
  800f7c:	8b 00                	mov    (%eax),%eax
  800f7e:	99                   	cltd   
  800f7f:	eb 18                	jmp    800f99 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	8b 00                	mov    (%eax),%eax
  800f86:	8d 50 04             	lea    0x4(%eax),%edx
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	89 10                	mov    %edx,(%eax)
  800f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f91:	8b 00                	mov    (%eax),%eax
  800f93:	83 e8 04             	sub    $0x4,%eax
  800f96:	8b 00                	mov    (%eax),%eax
  800f98:	99                   	cltd   
}
  800f99:	5d                   	pop    %ebp
  800f9a:	c3                   	ret    

00800f9b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f9b:	55                   	push   %ebp
  800f9c:	89 e5                	mov    %esp,%ebp
  800f9e:	56                   	push   %esi
  800f9f:	53                   	push   %ebx
  800fa0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fa3:	eb 17                	jmp    800fbc <vprintfmt+0x21>
			if (ch == '\0')
  800fa5:	85 db                	test   %ebx,%ebx
  800fa7:	0f 84 c1 03 00 00    	je     80136e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fad:	83 ec 08             	sub    $0x8,%esp
  800fb0:	ff 75 0c             	pushl  0xc(%ebp)
  800fb3:	53                   	push   %ebx
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	ff d0                	call   *%eax
  800fb9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbf:	8d 50 01             	lea    0x1(%eax),%edx
  800fc2:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	0f b6 d8             	movzbl %al,%ebx
  800fca:	83 fb 25             	cmp    $0x25,%ebx
  800fcd:	75 d6                	jne    800fa5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fcf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fd3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fda:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fe1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fef:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff2:	8d 50 01             	lea    0x1(%eax),%edx
  800ff5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff8:	8a 00                	mov    (%eax),%al
  800ffa:	0f b6 d8             	movzbl %al,%ebx
  800ffd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801000:	83 f8 5b             	cmp    $0x5b,%eax
  801003:	0f 87 3d 03 00 00    	ja     801346 <vprintfmt+0x3ab>
  801009:	8b 04 85 98 3f 80 00 	mov    0x803f98(,%eax,4),%eax
  801010:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801012:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801016:	eb d7                	jmp    800fef <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801018:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80101c:	eb d1                	jmp    800fef <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80101e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801025:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801028:	89 d0                	mov    %edx,%eax
  80102a:	c1 e0 02             	shl    $0x2,%eax
  80102d:	01 d0                	add    %edx,%eax
  80102f:	01 c0                	add    %eax,%eax
  801031:	01 d8                	add    %ebx,%eax
  801033:	83 e8 30             	sub    $0x30,%eax
  801036:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801039:	8b 45 10             	mov    0x10(%ebp),%eax
  80103c:	8a 00                	mov    (%eax),%al
  80103e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801041:	83 fb 2f             	cmp    $0x2f,%ebx
  801044:	7e 3e                	jle    801084 <vprintfmt+0xe9>
  801046:	83 fb 39             	cmp    $0x39,%ebx
  801049:	7f 39                	jg     801084 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80104b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80104e:	eb d5                	jmp    801025 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  801050:	8b 45 14             	mov    0x14(%ebp),%eax
  801053:	83 c0 04             	add    $0x4,%eax
  801056:	89 45 14             	mov    %eax,0x14(%ebp)
  801059:	8b 45 14             	mov    0x14(%ebp),%eax
  80105c:	83 e8 04             	sub    $0x4,%eax
  80105f:	8b 00                	mov    (%eax),%eax
  801061:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801064:	eb 1f                	jmp    801085 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801066:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106a:	79 83                	jns    800fef <vprintfmt+0x54>
				width = 0;
  80106c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801073:	e9 77 ff ff ff       	jmp    800fef <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801078:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80107f:	e9 6b ff ff ff       	jmp    800fef <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801084:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801085:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801089:	0f 89 60 ff ff ff    	jns    800fef <vprintfmt+0x54>
				width = precision, precision = -1;
  80108f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801092:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801095:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80109c:	e9 4e ff ff ff       	jmp    800fef <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8010a1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8010a4:	e9 46 ff ff ff       	jmp    800fef <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8010ac:	83 c0 04             	add    $0x4,%eax
  8010af:	89 45 14             	mov    %eax,0x14(%ebp)
  8010b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b5:	83 e8 04             	sub    $0x4,%eax
  8010b8:	8b 00                	mov    (%eax),%eax
  8010ba:	83 ec 08             	sub    $0x8,%esp
  8010bd:	ff 75 0c             	pushl  0xc(%ebp)
  8010c0:	50                   	push   %eax
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	ff d0                	call   *%eax
  8010c6:	83 c4 10             	add    $0x10,%esp
			break;
  8010c9:	e9 9b 02 00 00       	jmp    801369 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d1:	83 c0 04             	add    $0x4,%eax
  8010d4:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8010da:	83 e8 04             	sub    $0x4,%eax
  8010dd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010df:	85 db                	test   %ebx,%ebx
  8010e1:	79 02                	jns    8010e5 <vprintfmt+0x14a>
				err = -err;
  8010e3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010e5:	83 fb 64             	cmp    $0x64,%ebx
  8010e8:	7f 0b                	jg     8010f5 <vprintfmt+0x15a>
  8010ea:	8b 34 9d e0 3d 80 00 	mov    0x803de0(,%ebx,4),%esi
  8010f1:	85 f6                	test   %esi,%esi
  8010f3:	75 19                	jne    80110e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f5:	53                   	push   %ebx
  8010f6:	68 85 3f 80 00       	push   $0x803f85
  8010fb:	ff 75 0c             	pushl  0xc(%ebp)
  8010fe:	ff 75 08             	pushl  0x8(%ebp)
  801101:	e8 70 02 00 00       	call   801376 <printfmt>
  801106:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801109:	e9 5b 02 00 00       	jmp    801369 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80110e:	56                   	push   %esi
  80110f:	68 8e 3f 80 00       	push   $0x803f8e
  801114:	ff 75 0c             	pushl  0xc(%ebp)
  801117:	ff 75 08             	pushl  0x8(%ebp)
  80111a:	e8 57 02 00 00       	call   801376 <printfmt>
  80111f:	83 c4 10             	add    $0x10,%esp
			break;
  801122:	e9 42 02 00 00       	jmp    801369 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801127:	8b 45 14             	mov    0x14(%ebp),%eax
  80112a:	83 c0 04             	add    $0x4,%eax
  80112d:	89 45 14             	mov    %eax,0x14(%ebp)
  801130:	8b 45 14             	mov    0x14(%ebp),%eax
  801133:	83 e8 04             	sub    $0x4,%eax
  801136:	8b 30                	mov    (%eax),%esi
  801138:	85 f6                	test   %esi,%esi
  80113a:	75 05                	jne    801141 <vprintfmt+0x1a6>
				p = "(null)";
  80113c:	be 91 3f 80 00       	mov    $0x803f91,%esi
			if (width > 0 && padc != '-')
  801141:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801145:	7e 6d                	jle    8011b4 <vprintfmt+0x219>
  801147:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80114b:	74 67                	je     8011b4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80114d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801150:	83 ec 08             	sub    $0x8,%esp
  801153:	50                   	push   %eax
  801154:	56                   	push   %esi
  801155:	e8 1e 03 00 00       	call   801478 <strnlen>
  80115a:	83 c4 10             	add    $0x10,%esp
  80115d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801160:	eb 16                	jmp    801178 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801162:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801166:	83 ec 08             	sub    $0x8,%esp
  801169:	ff 75 0c             	pushl  0xc(%ebp)
  80116c:	50                   	push   %eax
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801175:	ff 4d e4             	decl   -0x1c(%ebp)
  801178:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80117c:	7f e4                	jg     801162 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80117e:	eb 34                	jmp    8011b4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801180:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801184:	74 1c                	je     8011a2 <vprintfmt+0x207>
  801186:	83 fb 1f             	cmp    $0x1f,%ebx
  801189:	7e 05                	jle    801190 <vprintfmt+0x1f5>
  80118b:	83 fb 7e             	cmp    $0x7e,%ebx
  80118e:	7e 12                	jle    8011a2 <vprintfmt+0x207>
					putch('?', putdat);
  801190:	83 ec 08             	sub    $0x8,%esp
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	6a 3f                	push   $0x3f
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	ff d0                	call   *%eax
  80119d:	83 c4 10             	add    $0x10,%esp
  8011a0:	eb 0f                	jmp    8011b1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8011a2:	83 ec 08             	sub    $0x8,%esp
  8011a5:	ff 75 0c             	pushl  0xc(%ebp)
  8011a8:	53                   	push   %ebx
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	ff d0                	call   *%eax
  8011ae:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011b1:	ff 4d e4             	decl   -0x1c(%ebp)
  8011b4:	89 f0                	mov    %esi,%eax
  8011b6:	8d 70 01             	lea    0x1(%eax),%esi
  8011b9:	8a 00                	mov    (%eax),%al
  8011bb:	0f be d8             	movsbl %al,%ebx
  8011be:	85 db                	test   %ebx,%ebx
  8011c0:	74 24                	je     8011e6 <vprintfmt+0x24b>
  8011c2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c6:	78 b8                	js     801180 <vprintfmt+0x1e5>
  8011c8:	ff 4d e0             	decl   -0x20(%ebp)
  8011cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011cf:	79 af                	jns    801180 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011d1:	eb 13                	jmp    8011e6 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011d3:	83 ec 08             	sub    $0x8,%esp
  8011d6:	ff 75 0c             	pushl  0xc(%ebp)
  8011d9:	6a 20                	push   $0x20
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	ff d0                	call   *%eax
  8011e0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011e3:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011ea:	7f e7                	jg     8011d3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011ec:	e9 78 01 00 00       	jmp    801369 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011f1:	83 ec 08             	sub    $0x8,%esp
  8011f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f7:	8d 45 14             	lea    0x14(%ebp),%eax
  8011fa:	50                   	push   %eax
  8011fb:	e8 3c fd ff ff       	call   800f3c <getint>
  801200:	83 c4 10             	add    $0x10,%esp
  801203:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801206:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801209:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80120f:	85 d2                	test   %edx,%edx
  801211:	79 23                	jns    801236 <vprintfmt+0x29b>
				putch('-', putdat);
  801213:	83 ec 08             	sub    $0x8,%esp
  801216:	ff 75 0c             	pushl  0xc(%ebp)
  801219:	6a 2d                	push   $0x2d
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	ff d0                	call   *%eax
  801220:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801226:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801229:	f7 d8                	neg    %eax
  80122b:	83 d2 00             	adc    $0x0,%edx
  80122e:	f7 da                	neg    %edx
  801230:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801233:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801236:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80123d:	e9 bc 00 00 00       	jmp    8012fe <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801242:	83 ec 08             	sub    $0x8,%esp
  801245:	ff 75 e8             	pushl  -0x18(%ebp)
  801248:	8d 45 14             	lea    0x14(%ebp),%eax
  80124b:	50                   	push   %eax
  80124c:	e8 84 fc ff ff       	call   800ed5 <getuint>
  801251:	83 c4 10             	add    $0x10,%esp
  801254:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801257:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80125a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801261:	e9 98 00 00 00       	jmp    8012fe <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801266:	83 ec 08             	sub    $0x8,%esp
  801269:	ff 75 0c             	pushl  0xc(%ebp)
  80126c:	6a 58                	push   $0x58
  80126e:	8b 45 08             	mov    0x8(%ebp),%eax
  801271:	ff d0                	call   *%eax
  801273:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801276:	83 ec 08             	sub    $0x8,%esp
  801279:	ff 75 0c             	pushl  0xc(%ebp)
  80127c:	6a 58                	push   $0x58
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	ff d0                	call   *%eax
  801283:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801286:	83 ec 08             	sub    $0x8,%esp
  801289:	ff 75 0c             	pushl  0xc(%ebp)
  80128c:	6a 58                	push   $0x58
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	ff d0                	call   *%eax
  801293:	83 c4 10             	add    $0x10,%esp
			break;
  801296:	e9 ce 00 00 00       	jmp    801369 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80129b:	83 ec 08             	sub    $0x8,%esp
  80129e:	ff 75 0c             	pushl  0xc(%ebp)
  8012a1:	6a 30                	push   $0x30
  8012a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a6:	ff d0                	call   *%eax
  8012a8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012ab:	83 ec 08             	sub    $0x8,%esp
  8012ae:	ff 75 0c             	pushl  0xc(%ebp)
  8012b1:	6a 78                	push   $0x78
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	ff d0                	call   *%eax
  8012b8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8012be:	83 c0 04             	add    $0x4,%eax
  8012c1:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c7:	83 e8 04             	sub    $0x4,%eax
  8012ca:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012cf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012dd:	eb 1f                	jmp    8012fe <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012df:	83 ec 08             	sub    $0x8,%esp
  8012e2:	ff 75 e8             	pushl  -0x18(%ebp)
  8012e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e8:	50                   	push   %eax
  8012e9:	e8 e7 fb ff ff       	call   800ed5 <getuint>
  8012ee:	83 c4 10             	add    $0x10,%esp
  8012f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012fe:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801302:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801305:	83 ec 04             	sub    $0x4,%esp
  801308:	52                   	push   %edx
  801309:	ff 75 e4             	pushl  -0x1c(%ebp)
  80130c:	50                   	push   %eax
  80130d:	ff 75 f4             	pushl  -0xc(%ebp)
  801310:	ff 75 f0             	pushl  -0x10(%ebp)
  801313:	ff 75 0c             	pushl  0xc(%ebp)
  801316:	ff 75 08             	pushl  0x8(%ebp)
  801319:	e8 00 fb ff ff       	call   800e1e <printnum>
  80131e:	83 c4 20             	add    $0x20,%esp
			break;
  801321:	eb 46                	jmp    801369 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801323:	83 ec 08             	sub    $0x8,%esp
  801326:	ff 75 0c             	pushl  0xc(%ebp)
  801329:	53                   	push   %ebx
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	ff d0                	call   *%eax
  80132f:	83 c4 10             	add    $0x10,%esp
			break;
  801332:	eb 35                	jmp    801369 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801334:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80133b:	eb 2c                	jmp    801369 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80133d:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801344:	eb 23                	jmp    801369 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801346:	83 ec 08             	sub    $0x8,%esp
  801349:	ff 75 0c             	pushl  0xc(%ebp)
  80134c:	6a 25                	push   $0x25
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	ff d0                	call   *%eax
  801353:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801356:	ff 4d 10             	decl   0x10(%ebp)
  801359:	eb 03                	jmp    80135e <vprintfmt+0x3c3>
  80135b:	ff 4d 10             	decl   0x10(%ebp)
  80135e:	8b 45 10             	mov    0x10(%ebp),%eax
  801361:	48                   	dec    %eax
  801362:	8a 00                	mov    (%eax),%al
  801364:	3c 25                	cmp    $0x25,%al
  801366:	75 f3                	jne    80135b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801368:	90                   	nop
		}
	}
  801369:	e9 35 fc ff ff       	jmp    800fa3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80136e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80136f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801372:	5b                   	pop    %ebx
  801373:	5e                   	pop    %esi
  801374:	5d                   	pop    %ebp
  801375:	c3                   	ret    

00801376 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801376:	55                   	push   %ebp
  801377:	89 e5                	mov    %esp,%ebp
  801379:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80137c:	8d 45 10             	lea    0x10(%ebp),%eax
  80137f:	83 c0 04             	add    $0x4,%eax
  801382:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801385:	8b 45 10             	mov    0x10(%ebp),%eax
  801388:	ff 75 f4             	pushl  -0xc(%ebp)
  80138b:	50                   	push   %eax
  80138c:	ff 75 0c             	pushl  0xc(%ebp)
  80138f:	ff 75 08             	pushl  0x8(%ebp)
  801392:	e8 04 fc ff ff       	call   800f9b <vprintfmt>
  801397:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80139a:	90                   	nop
  80139b:	c9                   	leave  
  80139c:	c3                   	ret    

0080139d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80139d:	55                   	push   %ebp
  80139e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8013a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a3:	8b 40 08             	mov    0x8(%eax),%eax
  8013a6:	8d 50 01             	lea    0x1(%eax),%edx
  8013a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ac:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b2:	8b 10                	mov    (%eax),%edx
  8013b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b7:	8b 40 04             	mov    0x4(%eax),%eax
  8013ba:	39 c2                	cmp    %eax,%edx
  8013bc:	73 12                	jae    8013d0 <sprintputch+0x33>
		*b->buf++ = ch;
  8013be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c1:	8b 00                	mov    (%eax),%eax
  8013c3:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c9:	89 0a                	mov    %ecx,(%edx)
  8013cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ce:	88 10                	mov    %dl,(%eax)
}
  8013d0:	90                   	nop
  8013d1:	5d                   	pop    %ebp
  8013d2:	c3                   	ret    

008013d3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013d3:	55                   	push   %ebp
  8013d4:	89 e5                	mov    %esp,%ebp
  8013d6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	01 d0                	add    %edx,%eax
  8013ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f8:	74 06                	je     801400 <vsnprintf+0x2d>
  8013fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fe:	7f 07                	jg     801407 <vsnprintf+0x34>
		return -E_INVAL;
  801400:	b8 03 00 00 00       	mov    $0x3,%eax
  801405:	eb 20                	jmp    801427 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801407:	ff 75 14             	pushl  0x14(%ebp)
  80140a:	ff 75 10             	pushl  0x10(%ebp)
  80140d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801410:	50                   	push   %eax
  801411:	68 9d 13 80 00       	push   $0x80139d
  801416:	e8 80 fb ff ff       	call   800f9b <vprintfmt>
  80141b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80141e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801421:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801424:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801427:	c9                   	leave  
  801428:	c3                   	ret    

00801429 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801429:	55                   	push   %ebp
  80142a:	89 e5                	mov    %esp,%ebp
  80142c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80142f:	8d 45 10             	lea    0x10(%ebp),%eax
  801432:	83 c0 04             	add    $0x4,%eax
  801435:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801438:	8b 45 10             	mov    0x10(%ebp),%eax
  80143b:	ff 75 f4             	pushl  -0xc(%ebp)
  80143e:	50                   	push   %eax
  80143f:	ff 75 0c             	pushl  0xc(%ebp)
  801442:	ff 75 08             	pushl  0x8(%ebp)
  801445:	e8 89 ff ff ff       	call   8013d3 <vsnprintf>
  80144a:	83 c4 10             	add    $0x10,%esp
  80144d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801450:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801453:	c9                   	leave  
  801454:	c3                   	ret    

00801455 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801455:	55                   	push   %ebp
  801456:	89 e5                	mov    %esp,%ebp
  801458:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80145b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801462:	eb 06                	jmp    80146a <strlen+0x15>
		n++;
  801464:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801467:	ff 45 08             	incl   0x8(%ebp)
  80146a:	8b 45 08             	mov    0x8(%ebp),%eax
  80146d:	8a 00                	mov    (%eax),%al
  80146f:	84 c0                	test   %al,%al
  801471:	75 f1                	jne    801464 <strlen+0xf>
		n++;
	return n;
  801473:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
  80147b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80147e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801485:	eb 09                	jmp    801490 <strnlen+0x18>
		n++;
  801487:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80148a:	ff 45 08             	incl   0x8(%ebp)
  80148d:	ff 4d 0c             	decl   0xc(%ebp)
  801490:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801494:	74 09                	je     80149f <strnlen+0x27>
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	8a 00                	mov    (%eax),%al
  80149b:	84 c0                	test   %al,%al
  80149d:	75 e8                	jne    801487 <strnlen+0xf>
		n++;
	return n;
  80149f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014a2:	c9                   	leave  
  8014a3:	c3                   	ret    

008014a4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8014a4:	55                   	push   %ebp
  8014a5:	89 e5                	mov    %esp,%ebp
  8014a7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8014b0:	90                   	nop
  8014b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b4:	8d 50 01             	lea    0x1(%eax),%edx
  8014b7:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014c0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014c3:	8a 12                	mov    (%edx),%dl
  8014c5:	88 10                	mov    %dl,(%eax)
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	84 c0                	test   %al,%al
  8014cb:	75 e4                	jne    8014b1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014d0:	c9                   	leave  
  8014d1:	c3                   	ret    

008014d2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014d2:	55                   	push   %ebp
  8014d3:	89 e5                	mov    %esp,%ebp
  8014d5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014db:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014e5:	eb 1f                	jmp    801506 <strncpy+0x34>
		*dst++ = *src;
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	8d 50 01             	lea    0x1(%eax),%edx
  8014ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8014f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f3:	8a 12                	mov    (%edx),%dl
  8014f5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fa:	8a 00                	mov    (%eax),%al
  8014fc:	84 c0                	test   %al,%al
  8014fe:	74 03                	je     801503 <strncpy+0x31>
			src++;
  801500:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801503:	ff 45 fc             	incl   -0x4(%ebp)
  801506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801509:	3b 45 10             	cmp    0x10(%ebp),%eax
  80150c:	72 d9                	jb     8014e7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80150e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
  801516:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80151f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801523:	74 30                	je     801555 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801525:	eb 16                	jmp    80153d <strlcpy+0x2a>
			*dst++ = *src++;
  801527:	8b 45 08             	mov    0x8(%ebp),%eax
  80152a:	8d 50 01             	lea    0x1(%eax),%edx
  80152d:	89 55 08             	mov    %edx,0x8(%ebp)
  801530:	8b 55 0c             	mov    0xc(%ebp),%edx
  801533:	8d 4a 01             	lea    0x1(%edx),%ecx
  801536:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801539:	8a 12                	mov    (%edx),%dl
  80153b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80153d:	ff 4d 10             	decl   0x10(%ebp)
  801540:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801544:	74 09                	je     80154f <strlcpy+0x3c>
  801546:	8b 45 0c             	mov    0xc(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	84 c0                	test   %al,%al
  80154d:	75 d8                	jne    801527 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801555:	8b 55 08             	mov    0x8(%ebp),%edx
  801558:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155b:	29 c2                	sub    %eax,%edx
  80155d:	89 d0                	mov    %edx,%eax
}
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801564:	eb 06                	jmp    80156c <strcmp+0xb>
		p++, q++;
  801566:	ff 45 08             	incl   0x8(%ebp)
  801569:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	84 c0                	test   %al,%al
  801573:	74 0e                	je     801583 <strcmp+0x22>
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
  801578:	8a 10                	mov    (%eax),%dl
  80157a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	38 c2                	cmp    %al,%dl
  801581:	74 e3                	je     801566 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	8a 00                	mov    (%eax),%al
  801588:	0f b6 d0             	movzbl %al,%edx
  80158b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158e:	8a 00                	mov    (%eax),%al
  801590:	0f b6 c0             	movzbl %al,%eax
  801593:	29 c2                	sub    %eax,%edx
  801595:	89 d0                	mov    %edx,%eax
}
  801597:	5d                   	pop    %ebp
  801598:	c3                   	ret    

00801599 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801599:	55                   	push   %ebp
  80159a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80159c:	eb 09                	jmp    8015a7 <strncmp+0xe>
		n--, p++, q++;
  80159e:	ff 4d 10             	decl   0x10(%ebp)
  8015a1:	ff 45 08             	incl   0x8(%ebp)
  8015a4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8015a7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015ab:	74 17                	je     8015c4 <strncmp+0x2b>
  8015ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b0:	8a 00                	mov    (%eax),%al
  8015b2:	84 c0                	test   %al,%al
  8015b4:	74 0e                	je     8015c4 <strncmp+0x2b>
  8015b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b9:	8a 10                	mov    (%eax),%dl
  8015bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	38 c2                	cmp    %al,%dl
  8015c2:	74 da                	je     80159e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c8:	75 07                	jne    8015d1 <strncmp+0x38>
		return 0;
  8015ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8015cf:	eb 14                	jmp    8015e5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d4:	8a 00                	mov    (%eax),%al
  8015d6:	0f b6 d0             	movzbl %al,%edx
  8015d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	0f b6 c0             	movzbl %al,%eax
  8015e1:	29 c2                	sub    %eax,%edx
  8015e3:	89 d0                	mov    %edx,%eax
}
  8015e5:	5d                   	pop    %ebp
  8015e6:	c3                   	ret    

008015e7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015e7:	55                   	push   %ebp
  8015e8:	89 e5                	mov    %esp,%ebp
  8015ea:	83 ec 04             	sub    $0x4,%esp
  8015ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015f3:	eb 12                	jmp    801607 <strchr+0x20>
		if (*s == c)
  8015f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f8:	8a 00                	mov    (%eax),%al
  8015fa:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015fd:	75 05                	jne    801604 <strchr+0x1d>
			return (char *) s;
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	eb 11                	jmp    801615 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801604:	ff 45 08             	incl   0x8(%ebp)
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	8a 00                	mov    (%eax),%al
  80160c:	84 c0                	test   %al,%al
  80160e:	75 e5                	jne    8015f5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801610:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801615:	c9                   	leave  
  801616:	c3                   	ret    

00801617 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801617:	55                   	push   %ebp
  801618:	89 e5                	mov    %esp,%ebp
  80161a:	83 ec 04             	sub    $0x4,%esp
  80161d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801620:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801623:	eb 0d                	jmp    801632 <strfind+0x1b>
		if (*s == c)
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	8a 00                	mov    (%eax),%al
  80162a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80162d:	74 0e                	je     80163d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80162f:	ff 45 08             	incl   0x8(%ebp)
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8a 00                	mov    (%eax),%al
  801637:	84 c0                	test   %al,%al
  801639:	75 ea                	jne    801625 <strfind+0xe>
  80163b:	eb 01                	jmp    80163e <strfind+0x27>
		if (*s == c)
			break;
  80163d:	90                   	nop
	return (char *) s;
  80163e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
  801646:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801649:	8b 45 08             	mov    0x8(%ebp),%eax
  80164c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80164f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801653:	76 63                	jbe    8016b8 <memset+0x75>
		uint64 data_block = c;
  801655:	8b 45 0c             	mov    0xc(%ebp),%eax
  801658:	99                   	cltd   
  801659:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80165c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80165f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801662:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801665:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801669:	c1 e0 08             	shl    $0x8,%eax
  80166c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801672:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801675:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801678:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80167c:	c1 e0 10             	shl    $0x10,%eax
  80167f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801682:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801685:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801688:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80168b:	89 c2                	mov    %eax,%edx
  80168d:	b8 00 00 00 00       	mov    $0x0,%eax
  801692:	09 45 f0             	or     %eax,-0x10(%ebp)
  801695:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801698:	eb 18                	jmp    8016b2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80169a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80169d:	8d 41 08             	lea    0x8(%ecx),%eax
  8016a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8016a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016a9:	89 01                	mov    %eax,(%ecx)
  8016ab:	89 51 04             	mov    %edx,0x4(%ecx)
  8016ae:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8016b2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016b6:	77 e2                	ja     80169a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016bc:	74 23                	je     8016e1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016c4:	eb 0e                	jmp    8016d4 <memset+0x91>
			*p8++ = (uint8)c;
  8016c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c9:	8d 50 01             	lea    0x1(%eax),%edx
  8016cc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016da:	89 55 10             	mov    %edx,0x10(%ebp)
  8016dd:	85 c0                	test   %eax,%eax
  8016df:	75 e5                	jne    8016c6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e4:	c9                   	leave  
  8016e5:	c3                   	ret    

008016e6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
  8016e9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016f8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fc:	76 24                	jbe    801722 <memcpy+0x3c>
		while(n >= 8){
  8016fe:	eb 1c                	jmp    80171c <memcpy+0x36>
			*d64 = *s64;
  801700:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801703:	8b 50 04             	mov    0x4(%eax),%edx
  801706:	8b 00                	mov    (%eax),%eax
  801708:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80170b:	89 01                	mov    %eax,(%ecx)
  80170d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801710:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801714:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801718:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80171c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801720:	77 de                	ja     801700 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801722:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801726:	74 31                	je     801759 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801728:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80172e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801731:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801734:	eb 16                	jmp    80174c <memcpy+0x66>
			*d8++ = *s8++;
  801736:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801739:	8d 50 01             	lea    0x1(%eax),%edx
  80173c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80173f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801742:	8d 4a 01             	lea    0x1(%edx),%ecx
  801745:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801748:	8a 12                	mov    (%edx),%dl
  80174a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80174c:	8b 45 10             	mov    0x10(%ebp),%eax
  80174f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801752:	89 55 10             	mov    %edx,0x10(%ebp)
  801755:	85 c0                	test   %eax,%eax
  801757:	75 dd                	jne    801736 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801759:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80175c:	c9                   	leave  
  80175d:	c3                   	ret    

0080175e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80175e:	55                   	push   %ebp
  80175f:	89 e5                	mov    %esp,%ebp
  801761:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801764:	8b 45 0c             	mov    0xc(%ebp),%eax
  801767:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801770:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801773:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801776:	73 50                	jae    8017c8 <memmove+0x6a>
  801778:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80177b:	8b 45 10             	mov    0x10(%ebp),%eax
  80177e:	01 d0                	add    %edx,%eax
  801780:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801783:	76 43                	jbe    8017c8 <memmove+0x6a>
		s += n;
  801785:	8b 45 10             	mov    0x10(%ebp),%eax
  801788:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80178b:	8b 45 10             	mov    0x10(%ebp),%eax
  80178e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801791:	eb 10                	jmp    8017a3 <memmove+0x45>
			*--d = *--s;
  801793:	ff 4d f8             	decl   -0x8(%ebp)
  801796:	ff 4d fc             	decl   -0x4(%ebp)
  801799:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80179c:	8a 10                	mov    (%eax),%dl
  80179e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017a1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8017a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ac:	85 c0                	test   %eax,%eax
  8017ae:	75 e3                	jne    801793 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8017b0:	eb 23                	jmp    8017d5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8017b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b5:	8d 50 01             	lea    0x1(%eax),%edx
  8017b8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017be:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017c1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017c4:	8a 12                	mov    (%edx),%dl
  8017c6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8017cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8017d1:	85 c0                	test   %eax,%eax
  8017d3:	75 dd                	jne    8017b2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017d5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017d8:	c9                   	leave  
  8017d9:	c3                   	ret    

008017da <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017da:	55                   	push   %ebp
  8017db:	89 e5                	mov    %esp,%ebp
  8017dd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017ec:	eb 2a                	jmp    801818 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017f1:	8a 10                	mov    (%eax),%dl
  8017f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017f6:	8a 00                	mov    (%eax),%al
  8017f8:	38 c2                	cmp    %al,%dl
  8017fa:	74 16                	je     801812 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017ff:	8a 00                	mov    (%eax),%al
  801801:	0f b6 d0             	movzbl %al,%edx
  801804:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801807:	8a 00                	mov    (%eax),%al
  801809:	0f b6 c0             	movzbl %al,%eax
  80180c:	29 c2                	sub    %eax,%edx
  80180e:	89 d0                	mov    %edx,%eax
  801810:	eb 18                	jmp    80182a <memcmp+0x50>
		s1++, s2++;
  801812:	ff 45 fc             	incl   -0x4(%ebp)
  801815:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801818:	8b 45 10             	mov    0x10(%ebp),%eax
  80181b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80181e:	89 55 10             	mov    %edx,0x10(%ebp)
  801821:	85 c0                	test   %eax,%eax
  801823:	75 c9                	jne    8017ee <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801825:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80182a:	c9                   	leave  
  80182b:	c3                   	ret    

0080182c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80182c:	55                   	push   %ebp
  80182d:	89 e5                	mov    %esp,%ebp
  80182f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801832:	8b 55 08             	mov    0x8(%ebp),%edx
  801835:	8b 45 10             	mov    0x10(%ebp),%eax
  801838:	01 d0                	add    %edx,%eax
  80183a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80183d:	eb 15                	jmp    801854 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80183f:	8b 45 08             	mov    0x8(%ebp),%eax
  801842:	8a 00                	mov    (%eax),%al
  801844:	0f b6 d0             	movzbl %al,%edx
  801847:	8b 45 0c             	mov    0xc(%ebp),%eax
  80184a:	0f b6 c0             	movzbl %al,%eax
  80184d:	39 c2                	cmp    %eax,%edx
  80184f:	74 0d                	je     80185e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801851:	ff 45 08             	incl   0x8(%ebp)
  801854:	8b 45 08             	mov    0x8(%ebp),%eax
  801857:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80185a:	72 e3                	jb     80183f <memfind+0x13>
  80185c:	eb 01                	jmp    80185f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80185e:	90                   	nop
	return (void *) s;
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801862:	c9                   	leave  
  801863:	c3                   	ret    

00801864 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801864:	55                   	push   %ebp
  801865:	89 e5                	mov    %esp,%ebp
  801867:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80186a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801871:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801878:	eb 03                	jmp    80187d <strtol+0x19>
		s++;
  80187a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80187d:	8b 45 08             	mov    0x8(%ebp),%eax
  801880:	8a 00                	mov    (%eax),%al
  801882:	3c 20                	cmp    $0x20,%al
  801884:	74 f4                	je     80187a <strtol+0x16>
  801886:	8b 45 08             	mov    0x8(%ebp),%eax
  801889:	8a 00                	mov    (%eax),%al
  80188b:	3c 09                	cmp    $0x9,%al
  80188d:	74 eb                	je     80187a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80188f:	8b 45 08             	mov    0x8(%ebp),%eax
  801892:	8a 00                	mov    (%eax),%al
  801894:	3c 2b                	cmp    $0x2b,%al
  801896:	75 05                	jne    80189d <strtol+0x39>
		s++;
  801898:	ff 45 08             	incl   0x8(%ebp)
  80189b:	eb 13                	jmp    8018b0 <strtol+0x4c>
	else if (*s == '-')
  80189d:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a0:	8a 00                	mov    (%eax),%al
  8018a2:	3c 2d                	cmp    $0x2d,%al
  8018a4:	75 0a                	jne    8018b0 <strtol+0x4c>
		s++, neg = 1;
  8018a6:	ff 45 08             	incl   0x8(%ebp)
  8018a9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8018b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018b4:	74 06                	je     8018bc <strtol+0x58>
  8018b6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018ba:	75 20                	jne    8018dc <strtol+0x78>
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	8a 00                	mov    (%eax),%al
  8018c1:	3c 30                	cmp    $0x30,%al
  8018c3:	75 17                	jne    8018dc <strtol+0x78>
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	40                   	inc    %eax
  8018c9:	8a 00                	mov    (%eax),%al
  8018cb:	3c 78                	cmp    $0x78,%al
  8018cd:	75 0d                	jne    8018dc <strtol+0x78>
		s += 2, base = 16;
  8018cf:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018d3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018da:	eb 28                	jmp    801904 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e0:	75 15                	jne    8018f7 <strtol+0x93>
  8018e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e5:	8a 00                	mov    (%eax),%al
  8018e7:	3c 30                	cmp    $0x30,%al
  8018e9:	75 0c                	jne    8018f7 <strtol+0x93>
		s++, base = 8;
  8018eb:	ff 45 08             	incl   0x8(%ebp)
  8018ee:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018f5:	eb 0d                	jmp    801904 <strtol+0xa0>
	else if (base == 0)
  8018f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018fb:	75 07                	jne    801904 <strtol+0xa0>
		base = 10;
  8018fd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801904:	8b 45 08             	mov    0x8(%ebp),%eax
  801907:	8a 00                	mov    (%eax),%al
  801909:	3c 2f                	cmp    $0x2f,%al
  80190b:	7e 19                	jle    801926 <strtol+0xc2>
  80190d:	8b 45 08             	mov    0x8(%ebp),%eax
  801910:	8a 00                	mov    (%eax),%al
  801912:	3c 39                	cmp    $0x39,%al
  801914:	7f 10                	jg     801926 <strtol+0xc2>
			dig = *s - '0';
  801916:	8b 45 08             	mov    0x8(%ebp),%eax
  801919:	8a 00                	mov    (%eax),%al
  80191b:	0f be c0             	movsbl %al,%eax
  80191e:	83 e8 30             	sub    $0x30,%eax
  801921:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801924:	eb 42                	jmp    801968 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801926:	8b 45 08             	mov    0x8(%ebp),%eax
  801929:	8a 00                	mov    (%eax),%al
  80192b:	3c 60                	cmp    $0x60,%al
  80192d:	7e 19                	jle    801948 <strtol+0xe4>
  80192f:	8b 45 08             	mov    0x8(%ebp),%eax
  801932:	8a 00                	mov    (%eax),%al
  801934:	3c 7a                	cmp    $0x7a,%al
  801936:	7f 10                	jg     801948 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801938:	8b 45 08             	mov    0x8(%ebp),%eax
  80193b:	8a 00                	mov    (%eax),%al
  80193d:	0f be c0             	movsbl %al,%eax
  801940:	83 e8 57             	sub    $0x57,%eax
  801943:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801946:	eb 20                	jmp    801968 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801948:	8b 45 08             	mov    0x8(%ebp),%eax
  80194b:	8a 00                	mov    (%eax),%al
  80194d:	3c 40                	cmp    $0x40,%al
  80194f:	7e 39                	jle    80198a <strtol+0x126>
  801951:	8b 45 08             	mov    0x8(%ebp),%eax
  801954:	8a 00                	mov    (%eax),%al
  801956:	3c 5a                	cmp    $0x5a,%al
  801958:	7f 30                	jg     80198a <strtol+0x126>
			dig = *s - 'A' + 10;
  80195a:	8b 45 08             	mov    0x8(%ebp),%eax
  80195d:	8a 00                	mov    (%eax),%al
  80195f:	0f be c0             	movsbl %al,%eax
  801962:	83 e8 37             	sub    $0x37,%eax
  801965:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801968:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80196e:	7d 19                	jge    801989 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801970:	ff 45 08             	incl   0x8(%ebp)
  801973:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801976:	0f af 45 10          	imul   0x10(%ebp),%eax
  80197a:	89 c2                	mov    %eax,%edx
  80197c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197f:	01 d0                	add    %edx,%eax
  801981:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801984:	e9 7b ff ff ff       	jmp    801904 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801989:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80198a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80198e:	74 08                	je     801998 <strtol+0x134>
		*endptr = (char *) s;
  801990:	8b 45 0c             	mov    0xc(%ebp),%eax
  801993:	8b 55 08             	mov    0x8(%ebp),%edx
  801996:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801998:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80199c:	74 07                	je     8019a5 <strtol+0x141>
  80199e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a1:	f7 d8                	neg    %eax
  8019a3:	eb 03                	jmp    8019a8 <strtol+0x144>
  8019a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019a8:	c9                   	leave  
  8019a9:	c3                   	ret    

008019aa <ltostr>:

void
ltostr(long value, char *str)
{
  8019aa:	55                   	push   %ebp
  8019ab:	89 e5                	mov    %esp,%ebp
  8019ad:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8019b0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8019b7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019c2:	79 13                	jns    8019d7 <ltostr+0x2d>
	{
		neg = 1;
  8019c4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019ce:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019d1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019d4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019df:	99                   	cltd   
  8019e0:	f7 f9                	idiv   %ecx
  8019e2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019e5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e8:	8d 50 01             	lea    0x1(%eax),%edx
  8019eb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ee:	89 c2                	mov    %eax,%edx
  8019f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f3:	01 d0                	add    %edx,%eax
  8019f5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019f8:	83 c2 30             	add    $0x30,%edx
  8019fb:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019fd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801a00:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801a05:	f7 e9                	imul   %ecx
  801a07:	c1 fa 02             	sar    $0x2,%edx
  801a0a:	89 c8                	mov    %ecx,%eax
  801a0c:	c1 f8 1f             	sar    $0x1f,%eax
  801a0f:	29 c2                	sub    %eax,%edx
  801a11:	89 d0                	mov    %edx,%eax
  801a13:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801a16:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a1a:	75 bb                	jne    8019d7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a1c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a23:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a26:	48                   	dec    %eax
  801a27:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a2a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a2e:	74 3d                	je     801a6d <ltostr+0xc3>
		start = 1 ;
  801a30:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a37:	eb 34                	jmp    801a6d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a39:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3f:	01 d0                	add    %edx,%eax
  801a41:	8a 00                	mov    (%eax),%al
  801a43:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4c:	01 c2                	add    %eax,%edx
  801a4e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a54:	01 c8                	add    %ecx,%eax
  801a56:	8a 00                	mov    (%eax),%al
  801a58:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a5a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a60:	01 c2                	add    %eax,%edx
  801a62:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a65:	88 02                	mov    %al,(%edx)
		start++ ;
  801a67:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a6a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a70:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a73:	7c c4                	jl     801a39 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a75:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a7b:	01 d0                	add    %edx,%eax
  801a7d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a80:	90                   	nop
  801a81:	c9                   	leave  
  801a82:	c3                   	ret    

00801a83 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a83:	55                   	push   %ebp
  801a84:	89 e5                	mov    %esp,%ebp
  801a86:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a89:	ff 75 08             	pushl  0x8(%ebp)
  801a8c:	e8 c4 f9 ff ff       	call   801455 <strlen>
  801a91:	83 c4 04             	add    $0x4,%esp
  801a94:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a97:	ff 75 0c             	pushl  0xc(%ebp)
  801a9a:	e8 b6 f9 ff ff       	call   801455 <strlen>
  801a9f:	83 c4 04             	add    $0x4,%esp
  801aa2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801aa5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801aac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ab3:	eb 17                	jmp    801acc <strcconcat+0x49>
		final[s] = str1[s] ;
  801ab5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ab8:	8b 45 10             	mov    0x10(%ebp),%eax
  801abb:	01 c2                	add    %eax,%edx
  801abd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac3:	01 c8                	add    %ecx,%eax
  801ac5:	8a 00                	mov    (%eax),%al
  801ac7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ac9:	ff 45 fc             	incl   -0x4(%ebp)
  801acc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801acf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ad2:	7c e1                	jl     801ab5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801ad4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801adb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ae2:	eb 1f                	jmp    801b03 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ae4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ae7:	8d 50 01             	lea    0x1(%eax),%edx
  801aea:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aed:	89 c2                	mov    %eax,%edx
  801aef:	8b 45 10             	mov    0x10(%ebp),%eax
  801af2:	01 c2                	add    %eax,%edx
  801af4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801af7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afa:	01 c8                	add    %ecx,%eax
  801afc:	8a 00                	mov    (%eax),%al
  801afe:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801b00:	ff 45 f8             	incl   -0x8(%ebp)
  801b03:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b06:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b09:	7c d9                	jl     801ae4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801b0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0e:	8b 45 10             	mov    0x10(%ebp),%eax
  801b11:	01 d0                	add    %edx,%eax
  801b13:	c6 00 00             	movb   $0x0,(%eax)
}
  801b16:	90                   	nop
  801b17:	c9                   	leave  
  801b18:	c3                   	ret    

00801b19 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b19:	55                   	push   %ebp
  801b1a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b1c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b1f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b25:	8b 45 14             	mov    0x14(%ebp),%eax
  801b28:	8b 00                	mov    (%eax),%eax
  801b2a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b31:	8b 45 10             	mov    0x10(%ebp),%eax
  801b34:	01 d0                	add    %edx,%eax
  801b36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b3c:	eb 0c                	jmp    801b4a <strsplit+0x31>
			*string++ = 0;
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	8d 50 01             	lea    0x1(%eax),%edx
  801b44:	89 55 08             	mov    %edx,0x8(%ebp)
  801b47:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4d:	8a 00                	mov    (%eax),%al
  801b4f:	84 c0                	test   %al,%al
  801b51:	74 18                	je     801b6b <strsplit+0x52>
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	0f be c0             	movsbl %al,%eax
  801b5b:	50                   	push   %eax
  801b5c:	ff 75 0c             	pushl  0xc(%ebp)
  801b5f:	e8 83 fa ff ff       	call   8015e7 <strchr>
  801b64:	83 c4 08             	add    $0x8,%esp
  801b67:	85 c0                	test   %eax,%eax
  801b69:	75 d3                	jne    801b3e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6e:	8a 00                	mov    (%eax),%al
  801b70:	84 c0                	test   %al,%al
  801b72:	74 5a                	je     801bce <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b74:	8b 45 14             	mov    0x14(%ebp),%eax
  801b77:	8b 00                	mov    (%eax),%eax
  801b79:	83 f8 0f             	cmp    $0xf,%eax
  801b7c:	75 07                	jne    801b85 <strsplit+0x6c>
		{
			return 0;
  801b7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801b83:	eb 66                	jmp    801beb <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b85:	8b 45 14             	mov    0x14(%ebp),%eax
  801b88:	8b 00                	mov    (%eax),%eax
  801b8a:	8d 48 01             	lea    0x1(%eax),%ecx
  801b8d:	8b 55 14             	mov    0x14(%ebp),%edx
  801b90:	89 0a                	mov    %ecx,(%edx)
  801b92:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b99:	8b 45 10             	mov    0x10(%ebp),%eax
  801b9c:	01 c2                	add    %eax,%edx
  801b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba3:	eb 03                	jmp    801ba8 <strsplit+0x8f>
			string++;
  801ba5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bab:	8a 00                	mov    (%eax),%al
  801bad:	84 c0                	test   %al,%al
  801baf:	74 8b                	je     801b3c <strsplit+0x23>
  801bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb4:	8a 00                	mov    (%eax),%al
  801bb6:	0f be c0             	movsbl %al,%eax
  801bb9:	50                   	push   %eax
  801bba:	ff 75 0c             	pushl  0xc(%ebp)
  801bbd:	e8 25 fa ff ff       	call   8015e7 <strchr>
  801bc2:	83 c4 08             	add    $0x8,%esp
  801bc5:	85 c0                	test   %eax,%eax
  801bc7:	74 dc                	je     801ba5 <strsplit+0x8c>
			string++;
	}
  801bc9:	e9 6e ff ff ff       	jmp    801b3c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bce:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bcf:	8b 45 14             	mov    0x14(%ebp),%eax
  801bd2:	8b 00                	mov    (%eax),%eax
  801bd4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bdb:	8b 45 10             	mov    0x10(%ebp),%eax
  801bde:	01 d0                	add    %edx,%eax
  801be0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801be6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801beb:	c9                   	leave  
  801bec:	c3                   	ret    

00801bed <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bed:	55                   	push   %ebp
  801bee:	89 e5                	mov    %esp,%ebp
  801bf0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bf9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c00:	eb 4a                	jmp    801c4c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801c02:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c05:	8b 45 08             	mov    0x8(%ebp),%eax
  801c08:	01 c2                	add    %eax,%edx
  801c0a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c10:	01 c8                	add    %ecx,%eax
  801c12:	8a 00                	mov    (%eax),%al
  801c14:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801c16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1c:	01 d0                	add    %edx,%eax
  801c1e:	8a 00                	mov    (%eax),%al
  801c20:	3c 40                	cmp    $0x40,%al
  801c22:	7e 25                	jle    801c49 <str2lower+0x5c>
  801c24:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c27:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2a:	01 d0                	add    %edx,%eax
  801c2c:	8a 00                	mov    (%eax),%al
  801c2e:	3c 5a                	cmp    $0x5a,%al
  801c30:	7f 17                	jg     801c49 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c32:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c35:	8b 45 08             	mov    0x8(%ebp),%eax
  801c38:	01 d0                	add    %edx,%eax
  801c3a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c3d:	8b 55 08             	mov    0x8(%ebp),%edx
  801c40:	01 ca                	add    %ecx,%edx
  801c42:	8a 12                	mov    (%edx),%dl
  801c44:	83 c2 20             	add    $0x20,%edx
  801c47:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c49:	ff 45 fc             	incl   -0x4(%ebp)
  801c4c:	ff 75 0c             	pushl  0xc(%ebp)
  801c4f:	e8 01 f8 ff ff       	call   801455 <strlen>
  801c54:	83 c4 04             	add    $0x4,%esp
  801c57:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c5a:	7f a6                	jg     801c02 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c5c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c5f:	c9                   	leave  
  801c60:	c3                   	ret    

00801c61 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c61:	55                   	push   %ebp
  801c62:	89 e5                	mov    %esp,%ebp
  801c64:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c67:	a1 10 50 80 00       	mov    0x805010,%eax
  801c6c:	85 c0                	test   %eax,%eax
  801c6e:	74 2d                	je     801c9d <uheap_init+0x3c>
	{
		buddy_init();
  801c70:	e8 d8 0d 00 00       	call   802a4d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c75:	e8 82 0c 00 00       	call   8028fc <sys_get_uheap_strategy>
  801c7a:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801c7f:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801c86:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c89:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801c90:	00 00 80 
		__firstTimeFlag = 0;
  801c93:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801c9a:	00 00 00 
	}
}
  801c9d:	90                   	nop
  801c9e:	c9                   	leave  
  801c9f:	c3                   	ret    

00801ca0 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801ca0:	55                   	push   %ebp
  801ca1:	89 e5                	mov    %esp,%ebp
  801ca3:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801cac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801caf:	05 00 00 00 80       	add    $0x80000000,%eax
  801cb4:	c1 e8 0c             	shr    $0xc,%eax
  801cb7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801cba:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801cbd:	c9                   	leave  
  801cbe:	c3                   	ret    

00801cbf <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801cbf:	55                   	push   %ebp
  801cc0:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc5:	05 00 00 08 00       	add    $0x80000,%eax
  801cca:	c1 e0 0c             	shl    $0xc,%eax
}
  801ccd:	5d                   	pop    %ebp
  801cce:	c3                   	ret    

00801ccf <uremgap>:

void uremgap(uint32 curgap)
{
  801ccf:	55                   	push   %ebp
  801cd0:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd5:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cdc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ce1:	74 1d                	je     801d00 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ced:	8b 55 08             	mov    0x8(%ebp),%edx
  801cf0:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801cf7:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801cfe:	eb 0f                	jmp    801d0f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801d00:	8b 45 08             	mov    0x8(%ebp),%eax
  801d03:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d0a:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d12:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d19:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d1e:	74 1d                	je     801d3d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801d20:	8b 45 08             	mov    0x8(%ebp),%eax
  801d23:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801d2d:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801d34:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801d3b:	eb 0f                	jmp    801d4c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d40:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d47:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4f:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801d56:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5d:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801d64:	00 00 00 a0 
}
  801d68:	90                   	nop
  801d69:	5d                   	pop    %ebp
  801d6a:	c3                   	ret    

00801d6b <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d6b:	55                   	push   %ebp
  801d6c:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d71:	8b 55 08             	mov    0x8(%ebp),%edx
  801d74:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d7b:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d82:	75 1a                	jne    801d9e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d84:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801d94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d97:	a3 08 50 80 00       	mov    %eax,0x805008
  801d9c:	eb 21                	jmp    801dbf <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801da1:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dab:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801db2:	8b 45 08             	mov    0x8(%ebp),%eax
  801db5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db8:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc2:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801dc9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801dce:	74 16                	je     801de6 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd3:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801dda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ddd:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801de4:	eb 08                	jmp    801dee <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801de6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de9:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801dee:	90                   	nop
  801def:	5d                   	pop    %ebp
  801df0:	c3                   	ret    

00801df1 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801df1:	55                   	push   %ebp
  801df2:	89 e5                	mov    %esp,%ebp
  801df4:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801df7:	83 ec 0c             	sub    $0xc,%esp
  801dfa:	68 00 10 00 00       	push   $0x1000
  801dff:	e8 6a 00 00 00       	call   801e6e <malloc>
  801e04:	83 c4 10             	add    $0x10,%esp
  801e07:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801e0a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e0e:	75 07                	jne    801e17 <create_buddy_space+0x26>
  801e10:	b8 00 00 00 00       	mov    $0x0,%eax
  801e15:	eb 22                	jmp    801e39 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	ff 75 f4             	pushl  -0xc(%ebp)
  801e1d:	e8 7e fe ff ff       	call   801ca0 <ugetindex>
  801e22:	83 c4 10             	add    $0x10,%esp
  801e25:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801e28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2b:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801e32:	01 00 00 00 
	return va;
  801e36:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e39:	c9                   	leave  
  801e3a:	c3                   	ret    

00801e3b <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e3b:	55                   	push   %ebp
  801e3c:	89 e5                	mov    %esp,%ebp
  801e3e:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e41:	ff 75 08             	pushl  0x8(%ebp)
  801e44:	e8 57 fe ff ff       	call   801ca0 <ugetindex>
  801e49:	83 c4 04             	add    $0x4,%esp
  801e4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e52:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801e59:	00 00 00 00 
	free(va);
  801e5d:	83 ec 0c             	sub    $0xc,%esp
  801e60:	ff 75 08             	pushl  0x8(%ebp)
  801e63:	e8 50 02 00 00       	call   8020b8 <free>
  801e68:	83 c4 10             	add    $0x10,%esp
}
  801e6b:	90                   	nop
  801e6c:	c9                   	leave  
  801e6d:	c3                   	ret    

00801e6e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e6e:	55                   	push   %ebp
  801e6f:	89 e5                	mov    %esp,%ebp
  801e71:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e74:	e8 e8 fd ff ff       	call   801c61 <uheap_init>
	if (size == 0) return NULL ;
  801e79:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e7d:	75 0a                	jne    801e89 <malloc+0x1b>
  801e7f:	b8 00 00 00 00       	mov    $0x0,%eax
  801e84:	e9 2d 02 00 00       	jmp    8020b6 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e89:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8c:	83 c0 0a             	add    $0xa,%eax
  801e8f:	3d 00 08 00 00       	cmp    $0x800,%eax
  801e94:	77 13                	ja     801ea9 <malloc+0x3b>
  801e96:	83 ec 0c             	sub    $0xc,%esp
  801e99:	ff 75 08             	pushl  0x8(%ebp)
  801e9c:	e8 66 0c 00 00       	call   802b07 <alloc_block>
  801ea1:	83 c4 10             	add    $0x10,%esp
  801ea4:	e9 0d 02 00 00       	jmp    8020b6 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801ea9:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801eb0:	8b 55 08             	mov    0x8(%ebp),%edx
  801eb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801eb6:	01 d0                	add    %edx,%eax
  801eb8:	48                   	dec    %eax
  801eb9:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ebc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebf:	ba 00 00 00 00       	mov    $0x0,%edx
  801ec4:	f7 75 ec             	divl   -0x14(%ebp)
  801ec7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eca:	29 d0                	sub    %edx,%eax
  801ecc:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ecf:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ed6:	76 0a                	jbe    801ee2 <malloc+0x74>
  801ed8:	b8 00 00 00 00       	mov    $0x0,%eax
  801edd:	e9 d4 01 00 00       	jmp    8020b6 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801ee2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ee9:	a1 08 50 80 00       	mov    0x805008,%eax
  801eee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ef1:	eb 4b                	jmp    801f3e <malloc+0xd0>
	{
		if(usz[cur] == size){
  801ef3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801efd:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f00:	75 08                	jne    801f0a <malloc+0x9c>
			mx = cur;
  801f02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f05:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801f08:	eb 3d                	jmp    801f47 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801f0a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f11:	74 18                	je     801f2b <malloc+0xbd>
  801f13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f16:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801f1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f20:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f27:	39 c2                	cmp    %eax,%edx
  801f29:	73 06                	jae    801f31 <malloc+0xc3>
  801f2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f31:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f34:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f3e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f45:	75 ac                	jne    801ef3 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f47:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f4e:	0f 84 a3 00 00 00    	je     801ff7 <malloc+0x189>
  801f54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f57:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f5e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f61:	0f 86 90 00 00 00    	jbe    801ff7 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801f67:	83 ec 0c             	sub    $0xc,%esp
  801f6a:	ff 75 f0             	pushl  -0x10(%ebp)
  801f6d:	e8 4d fd ff ff       	call   801cbf <ugetaddr>
  801f72:	83 c4 10             	add    $0x10,%esp
  801f75:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f82:	2b 45 08             	sub    0x8(%ebp),%eax
  801f85:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	c1 e8 0c             	shr    $0xc,%eax
  801f8e:	89 c2                	mov    %eax,%edx
  801f90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f93:	01 d0                	add    %edx,%eax
  801f95:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9b:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801fa2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801fa5:	83 ec 0c             	sub    $0xc,%esp
  801fa8:	ff 75 f0             	pushl  -0x10(%ebp)
  801fab:	e8 1f fd ff ff       	call   801ccf <uremgap>
  801fb0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fb6:	8b 55 08             	mov    0x8(%ebp),%edx
  801fb9:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801fc0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fc3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fc6:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801fcd:	83 ec 08             	sub    $0x8,%esp
  801fd0:	ff 75 dc             	pushl  -0x24(%ebp)
  801fd3:	ff 75 d8             	pushl  -0x28(%ebp)
  801fd6:	e8 90 fd ff ff       	call   801d6b <uaddgap>
  801fdb:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fde:	83 ec 08             	sub    $0x8,%esp
  801fe1:	ff 75 08             	pushl  0x8(%ebp)
  801fe4:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fe7:	e8 45 0a 00 00       	call   802a31 <sys_allocate_user_mem>
  801fec:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ff2:	e9 bf 00 00 00       	jmp    8020b6 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ff7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ffe:	74 51                	je     802051 <malloc+0x1e3>
  802000:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802003:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80200a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80200d:	75 42                	jne    802051 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80200f:	83 ec 0c             	sub    $0xc,%esp
  802012:	ff 75 f0             	pushl  -0x10(%ebp)
  802015:	e8 a5 fc ff ff       	call   801cbf <ugetaddr>
  80201a:	83 c4 10             	add    $0x10,%esp
  80201d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802020:	83 ec 0c             	sub    $0xc,%esp
  802023:	ff 75 f0             	pushl  -0x10(%ebp)
  802026:	e8 a4 fc ff ff       	call   801ccf <uremgap>
  80202b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80202e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802031:	8b 55 08             	mov    0x8(%ebp),%edx
  802034:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80203b:	83 ec 08             	sub    $0x8,%esp
  80203e:	ff 75 08             	pushl  0x8(%ebp)
  802041:	ff 75 d4             	pushl  -0x2c(%ebp)
  802044:	e8 e8 09 00 00       	call   802a31 <sys_allocate_user_mem>
  802049:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80204c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204f:	eb 65                	jmp    8020b6 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802051:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802056:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80205b:	29 c2                	sub    %eax,%edx
  80205d:	89 d0                	mov    %edx,%eax
  80205f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802062:	73 07                	jae    80206b <malloc+0x1fd>
  802064:	b8 00 00 00 00       	mov    $0x0,%eax
  802069:	eb 4b                	jmp    8020b6 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  80206b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802070:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802073:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802076:	83 ec 0c             	sub    $0xc,%esp
  802079:	50                   	push   %eax
  80207a:	e8 21 fc ff ff       	call   801ca0 <ugetindex>
  80207f:	83 c4 10             	add    $0x10,%esp
  802082:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802085:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802088:	8b 55 08             	mov    0x8(%ebp),%edx
  80208b:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  802092:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802098:	8b 45 08             	mov    0x8(%ebp),%eax
  80209b:	01 d0                	add    %edx,%eax
  80209d:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8020a2:	83 ec 08             	sub    $0x8,%esp
  8020a5:	ff 75 08             	pushl  0x8(%ebp)
  8020a8:	ff 75 d0             	pushl  -0x30(%ebp)
  8020ab:	e8 81 09 00 00       	call   802a31 <sys_allocate_user_mem>
  8020b0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8020b3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8020b6:	c9                   	leave  
  8020b7:	c3                   	ret    

008020b8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8020b8:	55                   	push   %ebp
  8020b9:	89 e5                	mov    %esp,%ebp
  8020bb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020be:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020c7:	85 c0                	test   %eax,%eax
  8020c9:	0f 89 fd 01 00 00    	jns    8022cc <free+0x214>
  8020cf:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020d4:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020d7:	0f 83 ef 01 00 00    	jae    8022cc <free+0x214>
  8020dd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020e1:	0f 84 e5 01 00 00    	je     8022cc <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ea:	50                   	push   %eax
  8020eb:	e8 b0 fb ff ff       	call   801ca0 <ugetindex>
  8020f0:	83 c4 04             	add    $0x4,%esp
  8020f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f9:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802100:	85 c0                	test   %eax,%eax
  802102:	74 13                	je     802117 <free+0x5f>
		free_block(virtual_address);
  802104:	83 ec 0c             	sub    $0xc,%esp
  802107:	ff 75 08             	pushl  0x8(%ebp)
  80210a:	e8 ae 0e 00 00       	call   802fbd <free_block>
  80210f:	83 c4 10             	add    $0x10,%esp
		return;
  802112:	e9 b9 01 00 00       	jmp    8022d0 <free+0x218>
	}
	uint32 size = usz[index];
  802117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80211a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802121:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802124:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802127:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80212a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802131:	a1 08 50 80 00       	mov    0x805008,%eax
  802136:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802139:	eb 1b                	jmp    802156 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80213b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802141:	73 1e                	jae    802161 <free+0xa9>
  802143:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802146:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802149:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802153:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802156:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80215d:	75 dc                	jne    80213b <free+0x83>
  80215f:	eb 01                	jmp    802162 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802161:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802162:	83 ec 08             	sub    $0x8,%esp
  802165:	ff 75 e0             	pushl  -0x20(%ebp)
  802168:	ff 75 f0             	pushl  -0x10(%ebp)
  80216b:	e8 fb fb ff ff       	call   801d6b <uaddgap>
  802170:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802173:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802176:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80217d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802180:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802183:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80218a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80218d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802194:	74 55                	je     8021eb <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802196:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802199:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021a0:	c1 e8 0c             	shr    $0xc,%eax
  8021a3:	89 c2                	mov    %eax,%edx
  8021a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a8:	01 d0                	add    %edx,%eax
  8021aa:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8021ad:	75 3c                	jne    8021eb <free+0x133>
			usz[cur] += usz[nxt];
  8021af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b2:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8021b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021bc:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021c3:	01 c2                	add    %eax,%edx
  8021c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021c8:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8021cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021d2:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021d9:	00 00 00 00 
			uremgap(nxt);
  8021dd:	83 ec 0c             	sub    $0xc,%esp
  8021e0:	ff 75 dc             	pushl  -0x24(%ebp)
  8021e3:	e8 e7 fa ff ff       	call   801ccf <uremgap>
  8021e8:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021eb:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021f2:	74 5b                	je     80224f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021f4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021fe:	c1 e8 0c             	shr    $0xc,%eax
  802201:	89 c2                	mov    %eax,%edx
  802203:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802206:	01 d0                	add    %edx,%eax
  802208:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80220b:	75 42                	jne    80224f <free+0x197>
			usz[prv] += usz[cur];
  80220d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802210:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802217:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80221a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802221:	01 c2                	add    %eax,%edx
  802223:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802226:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  80222d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802230:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802237:	00 00 00 00 
			uremgap(cur);
  80223b:	83 ec 0c             	sub    $0xc,%esp
  80223e:	ff 75 e0             	pushl  -0x20(%ebp)
  802241:	e8 89 fa ff ff       	call   801ccf <uremgap>
  802246:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80224c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80224f:	83 ec 08             	sub    $0x8,%esp
  802252:	ff 75 e4             	pushl  -0x1c(%ebp)
  802255:	ff 75 ec             	pushl  -0x14(%ebp)
  802258:	e8 b8 07 00 00       	call   802a15 <sys_free_user_mem>
  80225d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802260:	eb 5c                	jmp    8022be <free+0x206>
		uint32 tmp = ULastGap;
  802262:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802267:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80226a:	83 ec 0c             	sub    $0xc,%esp
  80226d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802270:	e8 4a fa ff ff       	call   801cbf <ugetaddr>
  802275:	83 c4 10             	add    $0x10,%esp
  802278:	89 c2                	mov    %eax,%edx
  80227a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80227d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802284:	01 c2                	add    %eax,%edx
  802286:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80228b:	39 c2                	cmp    %eax,%edx
  80228d:	75 40                	jne    8022cf <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80228f:	83 ec 0c             	sub    $0xc,%esp
  802292:	ff 75 d4             	pushl  -0x2c(%ebp)
  802295:	e8 25 fa ff ff       	call   801cbf <ugetaddr>
  80229a:	83 c4 10             	add    $0x10,%esp
  80229d:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8022a2:	83 ec 0c             	sub    $0xc,%esp
  8022a5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022a8:	e8 22 fa ff ff       	call   801ccf <uremgap>
  8022ad:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8022b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022b3:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8022ba:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022be:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022c3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022c8:	75 98                	jne    802262 <free+0x1aa>
  8022ca:	eb 04                	jmp    8022d0 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022cc:	90                   	nop
  8022cd:	eb 01                	jmp    8022d0 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022cf:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022d0:	c9                   	leave  
  8022d1:	c3                   	ret    

008022d2 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022d2:	55                   	push   %ebp
  8022d3:	89 e5                	mov    %esp,%ebp
  8022d5:	83 ec 38             	sub    $0x38,%esp
  8022d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8022db:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022de:	e8 7e f9 ff ff       	call   801c61 <uheap_init>
	if (size == 0) return NULL ;
  8022e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022e7:	75 0a                	jne    8022f3 <smalloc+0x21>
  8022e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ee:	e9 93 00 00 00       	jmp    802386 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022f3:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802300:	01 d0                	add    %edx,%eax
  802302:	48                   	dec    %eax
  802303:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802306:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802309:	ba 00 00 00 00       	mov    $0x0,%edx
  80230e:	f7 75 f4             	divl   -0xc(%ebp)
  802311:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802314:	29 d0                	sub    %edx,%eax
  802316:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802319:	83 ec 0c             	sub    $0xc,%esp
  80231c:	ff 75 ec             	pushl  -0x14(%ebp)
  80231f:	e8 4a fb ff ff       	call   801e6e <malloc>
  802324:	83 c4 10             	add    $0x10,%esp
  802327:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80232a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80232e:	75 07                	jne    802337 <smalloc+0x65>
  802330:	b8 00 00 00 00       	mov    $0x0,%eax
  802335:	eb 4f                	jmp    802386 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802337:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80233b:	ff 75 e8             	pushl  -0x18(%ebp)
  80233e:	50                   	push   %eax
  80233f:	ff 75 0c             	pushl  0xc(%ebp)
  802342:	ff 75 08             	pushl  0x8(%ebp)
  802345:	e8 87 03 00 00       	call   8026d1 <sys_create_shared_object>
  80234a:	83 c4 10             	add    $0x10,%esp
  80234d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802350:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802354:	7f 15                	jg     80236b <smalloc+0x99>
		free(va);
  802356:	83 ec 0c             	sub    $0xc,%esp
  802359:	ff 75 e8             	pushl  -0x18(%ebp)
  80235c:	e8 57 fd ff ff       	call   8020b8 <free>
  802361:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802364:	b8 00 00 00 00       	mov    $0x0,%eax
  802369:	eb 1b                	jmp    802386 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  80236b:	83 ec 0c             	sub    $0xc,%esp
  80236e:	ff 75 e8             	pushl  -0x18(%ebp)
  802371:	e8 2a f9 ff ff       	call   801ca0 <ugetindex>
  802376:	83 c4 10             	add    $0x10,%esp
  802379:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80237c:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802383:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802386:	c9                   	leave  
  802387:	c3                   	ret    

00802388 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802388:	55                   	push   %ebp
  802389:	89 e5                	mov    %esp,%ebp
  80238b:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80238e:	e8 ce f8 ff ff       	call   801c61 <uheap_init>
	//==============================================================
	int size = 0;
  802393:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80239a:	8b 45 08             	mov    0x8(%ebp),%eax
  80239d:	83 ec 04             	sub    $0x4,%esp
  8023a0:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8023a3:	52                   	push   %edx
  8023a4:	ff 75 0c             	pushl  0xc(%ebp)
  8023a7:	50                   	push   %eax
  8023a8:	e8 4e 03 00 00       	call   8026fb <sys_get_share_info>
  8023ad:	83 c4 10             	add    $0x10,%esp
  8023b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8023b3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023b7:	7f 0a                	jg     8023c3 <sget+0x3b>
  8023b9:	b8 00 00 00 00       	mov    $0x0,%eax
  8023be:	e9 91 00 00 00       	jmp    802454 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8023c3:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cd:	89 c2                	mov    %eax,%edx
  8023cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d2:	01 d0                	add    %edx,%eax
  8023d4:	48                   	dec    %eax
  8023d5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023db:	ba 00 00 00 00       	mov    $0x0,%edx
  8023e0:	f7 75 f0             	divl   -0x10(%ebp)
  8023e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023e6:	29 d0                	sub    %edx,%eax
  8023e8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ee:	83 ec 0c             	sub    $0xc,%esp
  8023f1:	50                   	push   %eax
  8023f2:	e8 77 fa ff ff       	call   801e6e <malloc>
  8023f7:	83 c4 10             	add    $0x10,%esp
  8023fa:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023fd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802401:	75 07                	jne    80240a <sget+0x82>
  802403:	b8 00 00 00 00       	mov    $0x0,%eax
  802408:	eb 4a                	jmp    802454 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80240a:	83 ec 08             	sub    $0x8,%esp
  80240d:	ff 75 e8             	pushl  -0x18(%ebp)
  802410:	ff 75 f4             	pushl  -0xc(%ebp)
  802413:	e8 01 03 00 00       	call   802719 <sys_get_shared_object>
  802418:	83 c4 10             	add    $0x10,%esp
  80241b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80241e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802422:	74 15                	je     802439 <sget+0xb1>
		free(va);
  802424:	83 ec 0c             	sub    $0xc,%esp
  802427:	ff 75 e8             	pushl  -0x18(%ebp)
  80242a:	e8 89 fc ff ff       	call   8020b8 <free>
  80242f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802432:	b8 00 00 00 00       	mov    $0x0,%eax
  802437:	eb 1b                	jmp    802454 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802439:	83 ec 0c             	sub    $0xc,%esp
  80243c:	ff 75 e8             	pushl  -0x18(%ebp)
  80243f:	e8 5c f8 ff ff       	call   801ca0 <ugetindex>
  802444:	83 c4 10             	add    $0x10,%esp
  802447:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80244a:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802451:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802454:	c9                   	leave  
  802455:	c3                   	ret    

00802456 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802456:	55                   	push   %ebp
  802457:	89 e5                	mov    %esp,%ebp
  802459:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  80245c:	8b 45 08             	mov    0x8(%ebp),%eax
  80245f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802462:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802465:	85 c0                	test   %eax,%eax
  802467:	79 6b                	jns    8024d4 <sfree+0x7e>
  802469:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80246e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802471:	73 61                	jae    8024d4 <sfree+0x7e>
  802473:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802476:	25 ff 0f 00 00       	and    $0xfff,%eax
  80247b:	85 c0                	test   %eax,%eax
  80247d:	75 55                	jne    8024d4 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80247f:	ff 75 08             	pushl  0x8(%ebp)
  802482:	e8 19 f8 ff ff       	call   801ca0 <ugetindex>
  802487:	83 c4 04             	add    $0x4,%esp
  80248a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  80248d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802490:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802497:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  80249a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80249e:	74 37                	je     8024d7 <sfree+0x81>
  8024a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024a3:	83 ec 08             	sub    $0x8,%esp
  8024a6:	ff 75 08             	pushl  0x8(%ebp)
  8024a9:	50                   	push   %eax
  8024aa:	e8 87 02 00 00       	call   802736 <sys_delete_shared_object>
  8024af:	83 c4 10             	add    $0x10,%esp
  8024b2:	85 c0                	test   %eax,%eax
  8024b4:	75 21                	jne    8024d7 <sfree+0x81>
	Shared_ID[i]=0;
  8024b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b9:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024c0:	00 00 00 00 
	free(virtual_address);
  8024c4:	83 ec 0c             	sub    $0xc,%esp
  8024c7:	ff 75 08             	pushl  0x8(%ebp)
  8024ca:	e8 e9 fb ff ff       	call   8020b8 <free>
  8024cf:	83 c4 10             	add    $0x10,%esp
  8024d2:	eb 04                	jmp    8024d8 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8024d4:	90                   	nop
  8024d5:	eb 01                	jmp    8024d8 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8024d7:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8024d8:	c9                   	leave  
  8024d9:	c3                   	ret    

008024da <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024da:	55                   	push   %ebp
  8024db:	89 e5                	mov    %esp,%ebp
  8024dd:	57                   	push   %edi
  8024de:	56                   	push   %esi
  8024df:	53                   	push   %ebx
  8024e0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8024e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024ef:	8b 7d 18             	mov    0x18(%ebp),%edi
  8024f2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8024f5:	cd 30                	int    $0x30
  8024f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8024fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024fd:	83 c4 10             	add    $0x10,%esp
  802500:	5b                   	pop    %ebx
  802501:	5e                   	pop    %esi
  802502:	5f                   	pop    %edi
  802503:	5d                   	pop    %ebp
  802504:	c3                   	ret    

00802505 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802505:	55                   	push   %ebp
  802506:	89 e5                	mov    %esp,%ebp
  802508:	83 ec 04             	sub    $0x4,%esp
  80250b:	8b 45 10             	mov    0x10(%ebp),%eax
  80250e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802511:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802514:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802518:	8b 45 08             	mov    0x8(%ebp),%eax
  80251b:	6a 00                	push   $0x0
  80251d:	51                   	push   %ecx
  80251e:	52                   	push   %edx
  80251f:	ff 75 0c             	pushl  0xc(%ebp)
  802522:	50                   	push   %eax
  802523:	6a 00                	push   $0x0
  802525:	e8 b0 ff ff ff       	call   8024da <syscall>
  80252a:	83 c4 18             	add    $0x18,%esp
}
  80252d:	90                   	nop
  80252e:	c9                   	leave  
  80252f:	c3                   	ret    

00802530 <sys_cgetc>:

int
sys_cgetc(void)
{
  802530:	55                   	push   %ebp
  802531:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 02                	push   $0x2
  80253f:	e8 96 ff ff ff       	call   8024da <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 03                	push   $0x3
  802558:	e8 7d ff ff ff       	call   8024da <syscall>
  80255d:	83 c4 18             	add    $0x18,%esp
}
  802560:	90                   	nop
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 04                	push   $0x4
  802572:	e8 63 ff ff ff       	call   8024da <syscall>
  802577:	83 c4 18             	add    $0x18,%esp
}
  80257a:	90                   	nop
  80257b:	c9                   	leave  
  80257c:	c3                   	ret    

0080257d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80257d:	55                   	push   %ebp
  80257e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802580:	8b 55 0c             	mov    0xc(%ebp),%edx
  802583:	8b 45 08             	mov    0x8(%ebp),%eax
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	52                   	push   %edx
  80258d:	50                   	push   %eax
  80258e:	6a 08                	push   $0x8
  802590:	e8 45 ff ff ff       	call   8024da <syscall>
  802595:	83 c4 18             	add    $0x18,%esp
}
  802598:	c9                   	leave  
  802599:	c3                   	ret    

0080259a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80259a:	55                   	push   %ebp
  80259b:	89 e5                	mov    %esp,%ebp
  80259d:	56                   	push   %esi
  80259e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80259f:	8b 75 18             	mov    0x18(%ebp),%esi
  8025a2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025a5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ae:	56                   	push   %esi
  8025af:	53                   	push   %ebx
  8025b0:	51                   	push   %ecx
  8025b1:	52                   	push   %edx
  8025b2:	50                   	push   %eax
  8025b3:	6a 09                	push   $0x9
  8025b5:	e8 20 ff ff ff       	call   8024da <syscall>
  8025ba:	83 c4 18             	add    $0x18,%esp
}
  8025bd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025c0:	5b                   	pop    %ebx
  8025c1:	5e                   	pop    %esi
  8025c2:	5d                   	pop    %ebp
  8025c3:	c3                   	ret    

008025c4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025c4:	55                   	push   %ebp
  8025c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025c7:	6a 00                	push   $0x0
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	ff 75 08             	pushl  0x8(%ebp)
  8025d2:	6a 0a                	push   $0xa
  8025d4:	e8 01 ff ff ff       	call   8024da <syscall>
  8025d9:	83 c4 18             	add    $0x18,%esp
}
  8025dc:	c9                   	leave  
  8025dd:	c3                   	ret    

008025de <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8025de:	55                   	push   %ebp
  8025df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	ff 75 0c             	pushl  0xc(%ebp)
  8025ea:	ff 75 08             	pushl  0x8(%ebp)
  8025ed:	6a 0b                	push   $0xb
  8025ef:	e8 e6 fe ff ff       	call   8024da <syscall>
  8025f4:	83 c4 18             	add    $0x18,%esp
}
  8025f7:	c9                   	leave  
  8025f8:	c3                   	ret    

008025f9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8025f9:	55                   	push   %ebp
  8025fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 00                	push   $0x0
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 0c                	push   $0xc
  802608:	e8 cd fe ff ff       	call   8024da <syscall>
  80260d:	83 c4 18             	add    $0x18,%esp
}
  802610:	c9                   	leave  
  802611:	c3                   	ret    

00802612 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802612:	55                   	push   %ebp
  802613:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 0d                	push   $0xd
  802621:	e8 b4 fe ff ff       	call   8024da <syscall>
  802626:	83 c4 18             	add    $0x18,%esp
}
  802629:	c9                   	leave  
  80262a:	c3                   	ret    

0080262b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80262b:	55                   	push   %ebp
  80262c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 0e                	push   $0xe
  80263a:	e8 9b fe ff ff       	call   8024da <syscall>
  80263f:	83 c4 18             	add    $0x18,%esp
}
  802642:	c9                   	leave  
  802643:	c3                   	ret    

00802644 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802644:	55                   	push   %ebp
  802645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802647:	6a 00                	push   $0x0
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 0f                	push   $0xf
  802653:	e8 82 fe ff ff       	call   8024da <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
}
  80265b:	c9                   	leave  
  80265c:	c3                   	ret    

0080265d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80265d:	55                   	push   %ebp
  80265e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802660:	6a 00                	push   $0x0
  802662:	6a 00                	push   $0x0
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	ff 75 08             	pushl  0x8(%ebp)
  80266b:	6a 10                	push   $0x10
  80266d:	e8 68 fe ff ff       	call   8024da <syscall>
  802672:	83 c4 18             	add    $0x18,%esp
}
  802675:	c9                   	leave  
  802676:	c3                   	ret    

00802677 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802677:	55                   	push   %ebp
  802678:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	6a 00                	push   $0x0
  802684:	6a 11                	push   $0x11
  802686:	e8 4f fe ff ff       	call   8024da <syscall>
  80268b:	83 c4 18             	add    $0x18,%esp
}
  80268e:	90                   	nop
  80268f:	c9                   	leave  
  802690:	c3                   	ret    

00802691 <sys_cputc>:

void
sys_cputc(const char c)
{
  802691:	55                   	push   %ebp
  802692:	89 e5                	mov    %esp,%ebp
  802694:	83 ec 04             	sub    $0x4,%esp
  802697:	8b 45 08             	mov    0x8(%ebp),%eax
  80269a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80269d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	50                   	push   %eax
  8026aa:	6a 01                	push   $0x1
  8026ac:	e8 29 fe ff ff       	call   8024da <syscall>
  8026b1:	83 c4 18             	add    $0x18,%esp
}
  8026b4:	90                   	nop
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 14                	push   $0x14
  8026c6:	e8 0f fe ff ff       	call   8024da <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
}
  8026ce:	90                   	nop
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
  8026d4:	83 ec 04             	sub    $0x4,%esp
  8026d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8026da:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8026dd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026e0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e7:	6a 00                	push   $0x0
  8026e9:	51                   	push   %ecx
  8026ea:	52                   	push   %edx
  8026eb:	ff 75 0c             	pushl  0xc(%ebp)
  8026ee:	50                   	push   %eax
  8026ef:	6a 15                	push   $0x15
  8026f1:	e8 e4 fd ff ff       	call   8024da <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8026fe:	8b 55 10             	mov    0x10(%ebp),%edx
  802701:	8b 45 0c             	mov    0xc(%ebp),%eax
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	52                   	push   %edx
  802709:	50                   	push   %eax
  80270a:	ff 75 08             	pushl  0x8(%ebp)
  80270d:	6a 16                	push   $0x16
  80270f:	e8 c6 fd ff ff       	call   8024da <syscall>
  802714:	83 c4 18             	add    $0x18,%esp
}
  802717:	c9                   	leave  
  802718:	c3                   	ret    

00802719 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802719:	55                   	push   %ebp
  80271a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80271c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80271f:	8b 45 08             	mov    0x8(%ebp),%eax
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	52                   	push   %edx
  802729:	50                   	push   %eax
  80272a:	6a 17                	push   $0x17
  80272c:	e8 a9 fd ff ff       	call   8024da <syscall>
  802731:	83 c4 18             	add    $0x18,%esp
}
  802734:	c9                   	leave  
  802735:	c3                   	ret    

00802736 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802736:	55                   	push   %ebp
  802737:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802739:	8b 55 0c             	mov    0xc(%ebp),%edx
  80273c:	8b 45 08             	mov    0x8(%ebp),%eax
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	52                   	push   %edx
  802746:	50                   	push   %eax
  802747:	6a 18                	push   $0x18
  802749:	e8 8c fd ff ff       	call   8024da <syscall>
  80274e:	83 c4 18             	add    $0x18,%esp
}
  802751:	c9                   	leave  
  802752:	c3                   	ret    

00802753 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802753:	55                   	push   %ebp
  802754:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802756:	8b 45 08             	mov    0x8(%ebp),%eax
  802759:	6a 00                	push   $0x0
  80275b:	ff 75 14             	pushl  0x14(%ebp)
  80275e:	ff 75 10             	pushl  0x10(%ebp)
  802761:	ff 75 0c             	pushl  0xc(%ebp)
  802764:	50                   	push   %eax
  802765:	6a 19                	push   $0x19
  802767:	e8 6e fd ff ff       	call   8024da <syscall>
  80276c:	83 c4 18             	add    $0x18,%esp
}
  80276f:	c9                   	leave  
  802770:	c3                   	ret    

00802771 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802771:	55                   	push   %ebp
  802772:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802774:	8b 45 08             	mov    0x8(%ebp),%eax
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	50                   	push   %eax
  802780:	6a 1a                	push   $0x1a
  802782:	e8 53 fd ff ff       	call   8024da <syscall>
  802787:	83 c4 18             	add    $0x18,%esp
}
  80278a:	90                   	nop
  80278b:	c9                   	leave  
  80278c:	c3                   	ret    

0080278d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80278d:	55                   	push   %ebp
  80278e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802790:	8b 45 08             	mov    0x8(%ebp),%eax
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	50                   	push   %eax
  80279c:	6a 1b                	push   $0x1b
  80279e:	e8 37 fd ff ff       	call   8024da <syscall>
  8027a3:	83 c4 18             	add    $0x18,%esp
}
  8027a6:	c9                   	leave  
  8027a7:	c3                   	ret    

008027a8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027a8:	55                   	push   %ebp
  8027a9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 00                	push   $0x0
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 05                	push   $0x5
  8027b7:	e8 1e fd ff ff       	call   8024da <syscall>
  8027bc:	83 c4 18             	add    $0x18,%esp
}
  8027bf:	c9                   	leave  
  8027c0:	c3                   	ret    

008027c1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027c1:	55                   	push   %ebp
  8027c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 00                	push   $0x0
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 06                	push   $0x6
  8027d0:	e8 05 fd ff ff       	call   8024da <syscall>
  8027d5:	83 c4 18             	add    $0x18,%esp
}
  8027d8:	c9                   	leave  
  8027d9:	c3                   	ret    

008027da <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027da:	55                   	push   %ebp
  8027db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 07                	push   $0x7
  8027e9:	e8 ec fc ff ff       	call   8024da <syscall>
  8027ee:	83 c4 18             	add    $0x18,%esp
}
  8027f1:	c9                   	leave  
  8027f2:	c3                   	ret    

008027f3 <sys_exit_env>:


void sys_exit_env(void)
{
  8027f3:	55                   	push   %ebp
  8027f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8027f6:	6a 00                	push   $0x0
  8027f8:	6a 00                	push   $0x0
  8027fa:	6a 00                	push   $0x0
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 1c                	push   $0x1c
  802802:	e8 d3 fc ff ff       	call   8024da <syscall>
  802807:	83 c4 18             	add    $0x18,%esp
}
  80280a:	90                   	nop
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	ff 75 10             	pushl  0x10(%ebp)
  802817:	ff 75 0c             	pushl  0xc(%ebp)
  80281a:	ff 75 08             	pushl  0x8(%ebp)
  80281d:	6a 13                	push   $0x13
  80281f:	e8 b6 fc ff ff       	call   8024da <syscall>
  802824:	83 c4 18             	add    $0x18,%esp
	return ;
  802827:	90                   	nop
}
  802828:	c9                   	leave  
  802829:	c3                   	ret    

0080282a <sys_rcr2>:
uint32 sys_rcr2()
{
  80282a:	55                   	push   %ebp
  80282b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	6a 1e                	push   $0x1e
  802839:	e8 9c fc ff ff       	call   8024da <syscall>
  80283e:	83 c4 18             	add    $0x18,%esp
}
  802841:	c9                   	leave  
  802842:	c3                   	ret    

00802843 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802843:	55                   	push   %ebp
  802844:	89 e5                	mov    %esp,%ebp
  802846:	83 ec 04             	sub    $0x4,%esp
  802849:	8b 45 08             	mov    0x8(%ebp),%eax
  80284c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80284f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	50                   	push   %eax
  80285c:	6a 1f                	push   $0x1f
  80285e:	e8 77 fc ff ff       	call   8024da <syscall>
  802863:	83 c4 18             	add    $0x18,%esp
	return ;
  802866:	90                   	nop
}
  802867:	c9                   	leave  
  802868:	c3                   	ret    

00802869 <rsttst>:
void rsttst()
{
  802869:	55                   	push   %ebp
  80286a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80286c:	6a 00                	push   $0x0
  80286e:	6a 00                	push   $0x0
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	6a 00                	push   $0x0
  802876:	6a 21                	push   $0x21
  802878:	e8 5d fc ff ff       	call   8024da <syscall>
  80287d:	83 c4 18             	add    $0x18,%esp
	return ;
  802880:	90                   	nop
}
  802881:	c9                   	leave  
  802882:	c3                   	ret    

00802883 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802883:	55                   	push   %ebp
  802884:	89 e5                	mov    %esp,%ebp
  802886:	83 ec 04             	sub    $0x4,%esp
  802889:	8b 45 14             	mov    0x14(%ebp),%eax
  80288c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80288f:	8b 55 18             	mov    0x18(%ebp),%edx
  802892:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802896:	52                   	push   %edx
  802897:	50                   	push   %eax
  802898:	ff 75 10             	pushl  0x10(%ebp)
  80289b:	ff 75 0c             	pushl  0xc(%ebp)
  80289e:	ff 75 08             	pushl  0x8(%ebp)
  8028a1:	6a 20                	push   $0x20
  8028a3:	e8 32 fc ff ff       	call   8024da <syscall>
  8028a8:	83 c4 18             	add    $0x18,%esp
	return ;
  8028ab:	90                   	nop
}
  8028ac:	c9                   	leave  
  8028ad:	c3                   	ret    

008028ae <chktst>:
void chktst(uint32 n)
{
  8028ae:	55                   	push   %ebp
  8028af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8028b1:	6a 00                	push   $0x0
  8028b3:	6a 00                	push   $0x0
  8028b5:	6a 00                	push   $0x0
  8028b7:	6a 00                	push   $0x0
  8028b9:	ff 75 08             	pushl  0x8(%ebp)
  8028bc:	6a 22                	push   $0x22
  8028be:	e8 17 fc ff ff       	call   8024da <syscall>
  8028c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8028c6:	90                   	nop
}
  8028c7:	c9                   	leave  
  8028c8:	c3                   	ret    

008028c9 <inctst>:

void inctst()
{
  8028c9:	55                   	push   %ebp
  8028ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028cc:	6a 00                	push   $0x0
  8028ce:	6a 00                	push   $0x0
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 23                	push   $0x23
  8028d8:	e8 fd fb ff ff       	call   8024da <syscall>
  8028dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e0:	90                   	nop
}
  8028e1:	c9                   	leave  
  8028e2:	c3                   	ret    

008028e3 <gettst>:
uint32 gettst()
{
  8028e3:	55                   	push   %ebp
  8028e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8028e6:	6a 00                	push   $0x0
  8028e8:	6a 00                	push   $0x0
  8028ea:	6a 00                	push   $0x0
  8028ec:	6a 00                	push   $0x0
  8028ee:	6a 00                	push   $0x0
  8028f0:	6a 24                	push   $0x24
  8028f2:	e8 e3 fb ff ff       	call   8024da <syscall>
  8028f7:	83 c4 18             	add    $0x18,%esp
}
  8028fa:	c9                   	leave  
  8028fb:	c3                   	ret    

008028fc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8028fc:	55                   	push   %ebp
  8028fd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8028ff:	6a 00                	push   $0x0
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	6a 25                	push   $0x25
  80290b:	e8 ca fb ff ff       	call   8024da <syscall>
  802910:	83 c4 18             	add    $0x18,%esp
  802913:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802918:	a1 48 50 80 00       	mov    0x805048,%eax
}
  80291d:	c9                   	leave  
  80291e:	c3                   	ret    

0080291f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802922:	8b 45 08             	mov    0x8(%ebp),%eax
  802925:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 00                	push   $0x0
  802930:	6a 00                	push   $0x0
  802932:	ff 75 08             	pushl  0x8(%ebp)
  802935:	6a 26                	push   $0x26
  802937:	e8 9e fb ff ff       	call   8024da <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
	return ;
  80293f:	90                   	nop
}
  802940:	c9                   	leave  
  802941:	c3                   	ret    

00802942 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802942:	55                   	push   %ebp
  802943:	89 e5                	mov    %esp,%ebp
  802945:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802946:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802949:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80294c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80294f:	8b 45 08             	mov    0x8(%ebp),%eax
  802952:	6a 00                	push   $0x0
  802954:	53                   	push   %ebx
  802955:	51                   	push   %ecx
  802956:	52                   	push   %edx
  802957:	50                   	push   %eax
  802958:	6a 27                	push   $0x27
  80295a:	e8 7b fb ff ff       	call   8024da <syscall>
  80295f:	83 c4 18             	add    $0x18,%esp
}
  802962:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802965:	c9                   	leave  
  802966:	c3                   	ret    

00802967 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802967:	55                   	push   %ebp
  802968:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80296a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296d:	8b 45 08             	mov    0x8(%ebp),%eax
  802970:	6a 00                	push   $0x0
  802972:	6a 00                	push   $0x0
  802974:	6a 00                	push   $0x0
  802976:	52                   	push   %edx
  802977:	50                   	push   %eax
  802978:	6a 28                	push   $0x28
  80297a:	e8 5b fb ff ff       	call   8024da <syscall>
  80297f:	83 c4 18             	add    $0x18,%esp
}
  802982:	c9                   	leave  
  802983:	c3                   	ret    

00802984 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802984:	55                   	push   %ebp
  802985:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802987:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80298a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80298d:	8b 45 08             	mov    0x8(%ebp),%eax
  802990:	6a 00                	push   $0x0
  802992:	51                   	push   %ecx
  802993:	ff 75 10             	pushl  0x10(%ebp)
  802996:	52                   	push   %edx
  802997:	50                   	push   %eax
  802998:	6a 29                	push   $0x29
  80299a:	e8 3b fb ff ff       	call   8024da <syscall>
  80299f:	83 c4 18             	add    $0x18,%esp
}
  8029a2:	c9                   	leave  
  8029a3:	c3                   	ret    

008029a4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029a4:	55                   	push   %ebp
  8029a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029a7:	6a 00                	push   $0x0
  8029a9:	6a 00                	push   $0x0
  8029ab:	ff 75 10             	pushl  0x10(%ebp)
  8029ae:	ff 75 0c             	pushl  0xc(%ebp)
  8029b1:	ff 75 08             	pushl  0x8(%ebp)
  8029b4:	6a 12                	push   $0x12
  8029b6:	e8 1f fb ff ff       	call   8024da <syscall>
  8029bb:	83 c4 18             	add    $0x18,%esp
	return ;
  8029be:	90                   	nop
}
  8029bf:	c9                   	leave  
  8029c0:	c3                   	ret    

008029c1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029c1:	55                   	push   %ebp
  8029c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	52                   	push   %edx
  8029d1:	50                   	push   %eax
  8029d2:	6a 2a                	push   $0x2a
  8029d4:	e8 01 fb ff ff       	call   8024da <syscall>
  8029d9:	83 c4 18             	add    $0x18,%esp
	return;
  8029dc:	90                   	nop
}
  8029dd:	c9                   	leave  
  8029de:	c3                   	ret    

008029df <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8029df:	55                   	push   %ebp
  8029e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8029e2:	6a 00                	push   $0x0
  8029e4:	6a 00                	push   $0x0
  8029e6:	6a 00                	push   $0x0
  8029e8:	6a 00                	push   $0x0
  8029ea:	6a 00                	push   $0x0
  8029ec:	6a 2b                	push   $0x2b
  8029ee:	e8 e7 fa ff ff       	call   8024da <syscall>
  8029f3:	83 c4 18             	add    $0x18,%esp
}
  8029f6:	c9                   	leave  
  8029f7:	c3                   	ret    

008029f8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8029f8:	55                   	push   %ebp
  8029f9:	89 e5                	mov    %esp,%ebp
  8029fb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8029fe:	83 ec 04             	sub    $0x4,%esp
  802a01:	68 08 41 80 00       	push   $0x804108
  802a06:	68 0a 01 00 00       	push   $0x10a
  802a0b:	68 18 41 80 00       	push   $0x804118
  802a10:	e8 8f 0b 00 00       	call   8035a4 <_panic>

00802a15 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a15:	55                   	push   %ebp
  802a16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a18:	6a 00                	push   $0x0
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 00                	push   $0x0
  802a1e:	ff 75 0c             	pushl  0xc(%ebp)
  802a21:	ff 75 08             	pushl  0x8(%ebp)
  802a24:	6a 33                	push   $0x33
  802a26:	e8 af fa ff ff       	call   8024da <syscall>
  802a2b:	83 c4 18             	add    $0x18,%esp
	return;
  802a2e:	90                   	nop
}
  802a2f:	c9                   	leave  
  802a30:	c3                   	ret    

00802a31 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a31:	55                   	push   %ebp
  802a32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a34:	6a 00                	push   $0x0
  802a36:	6a 00                	push   $0x0
  802a38:	6a 00                	push   $0x0
  802a3a:	ff 75 0c             	pushl  0xc(%ebp)
  802a3d:	ff 75 08             	pushl  0x8(%ebp)
  802a40:	6a 34                	push   $0x34
  802a42:	e8 93 fa ff ff       	call   8024da <syscall>
  802a47:	83 c4 18             	add    $0x18,%esp
	return ;
  802a4a:	90                   	nop
}
  802a4b:	c9                   	leave  
  802a4c:	c3                   	ret    

00802a4d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a4d:	55                   	push   %ebp
  802a4e:	89 e5                	mov    %esp,%ebp
  802a50:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a53:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a5a:	eb 36                	jmp    802a92 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a5c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a5f:	c1 e0 04             	shl    $0x4,%eax
  802a62:	05 60 50 80 00       	add    $0x805060,%eax
  802a67:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a70:	c1 e0 04             	shl    $0x4,%eax
  802a73:	05 64 50 80 00       	add    $0x805064,%eax
  802a78:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a81:	c1 e0 04             	shl    $0x4,%eax
  802a84:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a89:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a8f:	ff 45 fc             	incl   -0x4(%ebp)
  802a92:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a96:	7e c4                	jle    802a5c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a98:	90                   	nop
  802a99:	c9                   	leave  
  802a9a:	c3                   	ret    

00802a9b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802a9b:	55                   	push   %ebp
  802a9c:	89 e5                	mov    %esp,%ebp
  802a9e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802aa1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802aa8:	eb 24                	jmp    802ace <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802aaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aad:	c1 e0 04             	shl    $0x4,%eax
  802ab0:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ab5:	8b 00                	mov    (%eax),%eax
  802ab7:	83 ec 04             	sub    $0x4,%esp
  802aba:	50                   	push   %eax
  802abb:	ff 75 f4             	pushl  -0xc(%ebp)
  802abe:	68 28 41 80 00       	push   $0x804128
  802ac3:	e8 b4 e2 ff ff       	call   800d7c <cprintf>
  802ac8:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802acb:	ff 45 f4             	incl   -0xc(%ebp)
  802ace:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802ad2:	7e d6                	jle    802aaa <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802ad4:	90                   	nop
  802ad5:	c9                   	leave  
  802ad6:	c3                   	ret    

00802ad7 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ad7:	55                   	push   %ebp
  802ad8:	89 e5                	mov    %esp,%ebp
  802ada:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802add:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae0:	83 e8 0a             	sub    $0xa,%eax
  802ae3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802ae6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802aec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aef:	8a 00                	mov    (%eax),%al
  802af1:	0f b6 c0             	movzbl %al,%eax
  802af4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802af7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802afa:	ba 01 00 00 00       	mov    $0x1,%edx
  802aff:	88 c1                	mov    %al,%cl
  802b01:	d3 e2                	shl    %cl,%edx
  802b03:	89 d0                	mov    %edx,%eax

}
  802b05:	c9                   	leave  
  802b06:	c3                   	ret    

00802b07 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b07:	55                   	push   %ebp
  802b08:	89 e5                	mov    %esp,%ebp
  802b0a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b11:	75 0a                	jne    802b1d <alloc_block+0x16>
  802b13:	b8 00 00 00 00       	mov    $0x0,%eax
  802b18:	e9 9e 04 00 00       	jmp    802fbb <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b20:	83 c0 0a             	add    $0xa,%eax
  802b23:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b26:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b2d:	eb 1e                	jmp    802b4d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b32:	ba 01 00 00 00       	mov    $0x1,%edx
  802b37:	88 c1                	mov    %al,%cl
  802b39:	d3 e2                	shl    %cl,%edx
  802b3b:	89 d0                	mov    %edx,%eax
  802b3d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b40:	72 08                	jb     802b4a <alloc_block+0x43>
			level=i;
  802b42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b45:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b48:	eb 09                	jmp    802b53 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b4a:	ff 45 f0             	incl   -0x10(%ebp)
  802b4d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b51:	7e dc                	jle    802b2f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802b53:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b5d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802b60:	eb 23                	jmp    802b85 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802b62:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b65:	c1 e0 04             	shl    $0x4,%eax
  802b68:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b6d:	8b 00                	mov    (%eax),%eax
  802b6f:	85 c0                	test   %eax,%eax
  802b71:	74 0f                	je     802b82 <alloc_block+0x7b>
			found = 1;
  802b73:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b7a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b7d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b80:	eb 09                	jmp    802b8b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b82:	ff 45 e4             	incl   -0x1c(%ebp)
  802b85:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b89:	7e d7                	jle    802b62 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b8b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b8f:	0f 85 4e 03 00 00    	jne    802ee3 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b95:	e8 57 f2 ff ff       	call   801df1 <create_buddy_space>
  802b9a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802b9d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ba1:	75 0a                	jne    802bad <alloc_block+0xa6>
  802ba3:	b8 00 00 00 00       	mov    $0x0,%eax
  802ba8:	e9 0e 04 00 00       	jmp    802fbb <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802bad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bb0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802bb3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bb6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802bb9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bbc:	05 00 08 00 00       	add    $0x800,%eax
  802bc1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802bc4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802bc7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802bca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802bd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd4:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802bd7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bda:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802bde:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802be1:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802be4:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802be8:	75 14                	jne    802bfe <alloc_block+0xf7>
  802bea:	83 ec 04             	sub    $0x4,%esp
  802bed:	68 38 41 80 00       	push   $0x804138
  802bf2:	6a 5a                	push   $0x5a
  802bf4:	68 5b 41 80 00       	push   $0x80415b
  802bf9:	e8 a6 09 00 00       	call   8035a4 <_panic>
  802bfe:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c04:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c07:	89 50 02             	mov    %edx,0x2(%eax)
  802c0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c0d:	8b 40 02             	mov    0x2(%eax),%eax
  802c10:	85 c0                	test   %eax,%eax
  802c12:	74 0d                	je     802c21 <alloc_block+0x11a>
  802c14:	a1 10 51 80 00       	mov    0x805110,%eax
  802c19:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c1c:	89 50 06             	mov    %edx,0x6(%eax)
  802c1f:	eb 08                	jmp    802c29 <alloc_block+0x122>
  802c21:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c24:	a3 14 51 80 00       	mov    %eax,0x805114
  802c29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c2c:	a3 10 51 80 00       	mov    %eax,0x805110
  802c31:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c34:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c3b:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c40:	40                   	inc    %eax
  802c41:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c46:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c4a:	75 14                	jne    802c60 <alloc_block+0x159>
  802c4c:	83 ec 04             	sub    $0x4,%esp
  802c4f:	68 38 41 80 00       	push   $0x804138
  802c54:	6a 5b                	push   $0x5b
  802c56:	68 5b 41 80 00       	push   $0x80415b
  802c5b:	e8 44 09 00 00       	call   8035a4 <_panic>
  802c60:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c66:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c69:	89 50 02             	mov    %edx,0x2(%eax)
  802c6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c6f:	8b 40 02             	mov    0x2(%eax),%eax
  802c72:	85 c0                	test   %eax,%eax
  802c74:	74 0d                	je     802c83 <alloc_block+0x17c>
  802c76:	a1 10 51 80 00       	mov    0x805110,%eax
  802c7b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c7e:	89 50 06             	mov    %edx,0x6(%eax)
  802c81:	eb 08                	jmp    802c8b <alloc_block+0x184>
  802c83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c86:	a3 14 51 80 00       	mov    %eax,0x805114
  802c8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c8e:	a3 10 51 80 00       	mov    %eax,0x805110
  802c93:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c96:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c9d:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ca2:	40                   	inc    %eax
  802ca3:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802ca8:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802caf:	e9 2f 02 00 00       	jmp    802ee3 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802cb4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb7:	c1 e0 04             	shl    $0x4,%eax
  802cba:	05 60 50 80 00       	add    $0x805060,%eax
  802cbf:	8b 00                	mov    (%eax),%eax
  802cc1:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802cc4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cc8:	75 14                	jne    802cde <alloc_block+0x1d7>
  802cca:	83 ec 04             	sub    $0x4,%esp
  802ccd:	68 73 41 80 00       	push   $0x804173
  802cd2:	6a 62                	push   $0x62
  802cd4:	68 5b 41 80 00       	push   $0x80415b
  802cd9:	e8 c6 08 00 00       	call   8035a4 <_panic>
  802cde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce1:	8b 40 02             	mov    0x2(%eax),%eax
  802ce4:	85 c0                	test   %eax,%eax
  802ce6:	74 11                	je     802cf9 <alloc_block+0x1f2>
  802ce8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ceb:	8b 40 02             	mov    0x2(%eax),%eax
  802cee:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cf1:	8b 52 06             	mov    0x6(%edx),%edx
  802cf4:	89 50 06             	mov    %edx,0x6(%eax)
  802cf7:	eb 14                	jmp    802d0d <alloc_block+0x206>
  802cf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfc:	8b 40 06             	mov    0x6(%eax),%eax
  802cff:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d02:	c1 e2 04             	shl    $0x4,%edx
  802d05:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802d0b:	89 02                	mov    %eax,(%edx)
  802d0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d10:	8b 40 06             	mov    0x6(%eax),%eax
  802d13:	85 c0                	test   %eax,%eax
  802d15:	74 11                	je     802d28 <alloc_block+0x221>
  802d17:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d1a:	8b 40 06             	mov    0x6(%eax),%eax
  802d1d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d20:	8b 52 02             	mov    0x2(%edx),%edx
  802d23:	89 50 02             	mov    %edx,0x2(%eax)
  802d26:	eb 14                	jmp    802d3c <alloc_block+0x235>
  802d28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2b:	8b 40 02             	mov    0x2(%eax),%eax
  802d2e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d31:	c1 e2 04             	shl    $0x4,%edx
  802d34:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d3a:	89 02                	mov    %eax,(%edx)
  802d3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d46:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d49:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d50:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d53:	c1 e0 04             	shl    $0x4,%eax
  802d56:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d5b:	8b 00                	mov    (%eax),%eax
  802d5d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d63:	c1 e0 04             	shl    $0x4,%eax
  802d66:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d6b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802d6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d70:	48                   	dec    %eax
  802d71:	ba 01 00 00 00       	mov    $0x1,%edx
  802d76:	88 c1                	mov    %al,%cl
  802d78:	d3 e2                	shl    %cl,%edx
  802d7a:	89 d0                	mov    %edx,%eax
  802d7c:	89 c2                	mov    %eax,%edx
  802d7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d81:	31 d0                	xor    %edx,%eax
  802d83:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d86:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d89:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d92:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d95:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d97:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d9a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802d9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802da5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dae:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802db0:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802db4:	75 14                	jne    802dca <alloc_block+0x2c3>
  802db6:	83 ec 04             	sub    $0x4,%esp
  802db9:	68 38 41 80 00       	push   $0x804138
  802dbe:	6a 69                	push   $0x69
  802dc0:	68 5b 41 80 00       	push   $0x80415b
  802dc5:	e8 da 07 00 00       	call   8035a4 <_panic>
  802dca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dcd:	48                   	dec    %eax
  802dce:	c1 e0 04             	shl    $0x4,%eax
  802dd1:	05 60 50 80 00       	add    $0x805060,%eax
  802dd6:	8b 10                	mov    (%eax),%edx
  802dd8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ddb:	89 50 02             	mov    %edx,0x2(%eax)
  802dde:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802de1:	8b 40 02             	mov    0x2(%eax),%eax
  802de4:	85 c0                	test   %eax,%eax
  802de6:	74 16                	je     802dfe <alloc_block+0x2f7>
  802de8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802deb:	48                   	dec    %eax
  802dec:	c1 e0 04             	shl    $0x4,%eax
  802def:	05 60 50 80 00       	add    $0x805060,%eax
  802df4:	8b 00                	mov    (%eax),%eax
  802df6:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802df9:	89 50 06             	mov    %edx,0x6(%eax)
  802dfc:	eb 12                	jmp    802e10 <alloc_block+0x309>
  802dfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e01:	48                   	dec    %eax
  802e02:	c1 e0 04             	shl    $0x4,%eax
  802e05:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e0b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e0e:	89 02                	mov    %eax,(%edx)
  802e10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e13:	48                   	dec    %eax
  802e14:	c1 e0 04             	shl    $0x4,%eax
  802e17:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e1d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e20:	89 02                	mov    %eax,(%edx)
  802e22:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e25:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e2f:	48                   	dec    %eax
  802e30:	89 c2                	mov    %eax,%edx
  802e32:	c1 e2 04             	shl    $0x4,%edx
  802e35:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e3b:	8b 12                	mov    (%edx),%edx
  802e3d:	42                   	inc    %edx
  802e3e:	c1 e0 04             	shl    $0x4,%eax
  802e41:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e46:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e48:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e4c:	75 14                	jne    802e62 <alloc_block+0x35b>
  802e4e:	83 ec 04             	sub    $0x4,%esp
  802e51:	68 38 41 80 00       	push   $0x804138
  802e56:	6a 6a                	push   $0x6a
  802e58:	68 5b 41 80 00       	push   $0x80415b
  802e5d:	e8 42 07 00 00       	call   8035a4 <_panic>
  802e62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e65:	48                   	dec    %eax
  802e66:	c1 e0 04             	shl    $0x4,%eax
  802e69:	05 60 50 80 00       	add    $0x805060,%eax
  802e6e:	8b 10                	mov    (%eax),%edx
  802e70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e73:	89 50 02             	mov    %edx,0x2(%eax)
  802e76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e79:	8b 40 02             	mov    0x2(%eax),%eax
  802e7c:	85 c0                	test   %eax,%eax
  802e7e:	74 16                	je     802e96 <alloc_block+0x38f>
  802e80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e83:	48                   	dec    %eax
  802e84:	c1 e0 04             	shl    $0x4,%eax
  802e87:	05 60 50 80 00       	add    $0x805060,%eax
  802e8c:	8b 00                	mov    (%eax),%eax
  802e8e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e91:	89 50 06             	mov    %edx,0x6(%eax)
  802e94:	eb 12                	jmp    802ea8 <alloc_block+0x3a1>
  802e96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e99:	48                   	dec    %eax
  802e9a:	c1 e0 04             	shl    $0x4,%eax
  802e9d:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802ea3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea6:	89 02                	mov    %eax,(%edx)
  802ea8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eab:	48                   	dec    %eax
  802eac:	c1 e0 04             	shl    $0x4,%eax
  802eaf:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802eb5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eb8:	89 02                	mov    %eax,(%edx)
  802eba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ebd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ec7:	48                   	dec    %eax
  802ec8:	89 c2                	mov    %eax,%edx
  802eca:	c1 e2 04             	shl    $0x4,%edx
  802ecd:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ed3:	8b 12                	mov    (%edx),%edx
  802ed5:	42                   	inc    %edx
  802ed6:	c1 e0 04             	shl    $0x4,%eax
  802ed9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ede:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802ee0:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ee3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ee6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ee9:	0f 87 c5 fd ff ff    	ja     802cb4 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802eef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ef2:	c1 e0 04             	shl    $0x4,%eax
  802ef5:	05 60 50 80 00       	add    $0x805060,%eax
  802efa:	8b 00                	mov    (%eax),%eax
  802efc:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802eff:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f03:	75 14                	jne    802f19 <alloc_block+0x412>
  802f05:	83 ec 04             	sub    $0x4,%esp
  802f08:	68 73 41 80 00       	push   $0x804173
  802f0d:	6a 6e                	push   $0x6e
  802f0f:	68 5b 41 80 00       	push   $0x80415b
  802f14:	e8 8b 06 00 00       	call   8035a4 <_panic>
  802f19:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f1c:	8b 40 02             	mov    0x2(%eax),%eax
  802f1f:	85 c0                	test   %eax,%eax
  802f21:	74 11                	je     802f34 <alloc_block+0x42d>
  802f23:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f26:	8b 40 02             	mov    0x2(%eax),%eax
  802f29:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f2c:	8b 52 06             	mov    0x6(%edx),%edx
  802f2f:	89 50 06             	mov    %edx,0x6(%eax)
  802f32:	eb 14                	jmp    802f48 <alloc_block+0x441>
  802f34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f37:	8b 40 06             	mov    0x6(%eax),%eax
  802f3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f3d:	c1 e2 04             	shl    $0x4,%edx
  802f40:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f46:	89 02                	mov    %eax,(%edx)
  802f48:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f4b:	8b 40 06             	mov    0x6(%eax),%eax
  802f4e:	85 c0                	test   %eax,%eax
  802f50:	74 11                	je     802f63 <alloc_block+0x45c>
  802f52:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f55:	8b 40 06             	mov    0x6(%eax),%eax
  802f58:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f5b:	8b 52 02             	mov    0x2(%edx),%edx
  802f5e:	89 50 02             	mov    %edx,0x2(%eax)
  802f61:	eb 14                	jmp    802f77 <alloc_block+0x470>
  802f63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f66:	8b 40 02             	mov    0x2(%eax),%eax
  802f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f6c:	c1 e2 04             	shl    $0x4,%edx
  802f6f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f75:	89 02                	mov    %eax,(%edx)
  802f77:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f7a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f81:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8e:	c1 e0 04             	shl    $0x4,%eax
  802f91:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f96:	8b 00                	mov    (%eax),%eax
  802f98:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f9e:	c1 e0 04             	shl    $0x4,%eax
  802fa1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fa6:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802fa8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fab:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802faf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fb2:	83 c0 0a             	add    $0xa,%eax
  802fb5:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802fb8:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802fbb:	c9                   	leave  
  802fbc:	c3                   	ret    

00802fbd <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802fbd:	55                   	push   %ebp
  802fbe:	89 e5                	mov    %esp,%ebp
  802fc0:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc6:	83 e8 0a             	sub    $0xa,%eax
  802fc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802fcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fcf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802fd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fd9:	e9 1a 01 00 00       	jmp    8030f8 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe1:	83 c0 0a             	add    $0xa,%eax
  802fe4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802fe7:	ff 75 ec             	pushl  -0x14(%ebp)
  802fea:	e8 e8 fa ff ff       	call   802ad7 <get_block_size>
  802fef:	83 c4 04             	add    $0x4,%esp
  802ff2:	33 45 f4             	xor    -0xc(%ebp),%eax
  802ff5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802ff8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ffb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802ffe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803001:	8a 40 01             	mov    0x1(%eax),%al
  803004:	3c 01                	cmp    $0x1,%al
  803006:	0f 85 f9 00 00 00    	jne    803105 <free_block+0x148>
  80300c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300f:	8a 10                	mov    (%eax),%dl
  803011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803014:	8a 00                	mov    (%eax),%al
  803016:	38 c2                	cmp    %al,%dl
  803018:	0f 85 e7 00 00 00    	jne    803105 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80301e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803021:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803024:	73 06                	jae    80302c <free_block+0x6f>
  803026:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803029:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80302c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803030:	75 17                	jne    803049 <free_block+0x8c>
  803032:	83 ec 04             	sub    $0x4,%esp
  803035:	68 73 41 80 00       	push   $0x804173
  80303a:	68 83 00 00 00       	push   $0x83
  80303f:	68 5b 41 80 00       	push   $0x80415b
  803044:	e8 5b 05 00 00       	call   8035a4 <_panic>
  803049:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80304c:	8b 40 02             	mov    0x2(%eax),%eax
  80304f:	85 c0                	test   %eax,%eax
  803051:	74 11                	je     803064 <free_block+0xa7>
  803053:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803056:	8b 40 02             	mov    0x2(%eax),%eax
  803059:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80305c:	8b 52 06             	mov    0x6(%edx),%edx
  80305f:	89 50 06             	mov    %edx,0x6(%eax)
  803062:	eb 19                	jmp    80307d <free_block+0xc0>
  803064:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803067:	8a 00                	mov    (%eax),%al
  803069:	0f b6 d0             	movzbl %al,%edx
  80306c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80306f:	8b 40 06             	mov    0x6(%eax),%eax
  803072:	c1 e2 04             	shl    $0x4,%edx
  803075:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80307b:	89 02                	mov    %eax,(%edx)
  80307d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803080:	8b 40 06             	mov    0x6(%eax),%eax
  803083:	85 c0                	test   %eax,%eax
  803085:	74 11                	je     803098 <free_block+0xdb>
  803087:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80308a:	8b 40 06             	mov    0x6(%eax),%eax
  80308d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803090:	8b 52 02             	mov    0x2(%edx),%edx
  803093:	89 50 02             	mov    %edx,0x2(%eax)
  803096:	eb 19                	jmp    8030b1 <free_block+0xf4>
  803098:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80309b:	8a 00                	mov    (%eax),%al
  80309d:	0f b6 d0             	movzbl %al,%edx
  8030a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a3:	8b 40 02             	mov    0x2(%eax),%eax
  8030a6:	c1 e2 04             	shl    $0x4,%edx
  8030a9:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8030af:	89 02                	mov    %eax,(%edx)
  8030b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030be:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c8:	8a 00                	mov    (%eax),%al
  8030ca:	0f b6 c0             	movzbl %al,%eax
  8030cd:	89 c2                	mov    %eax,%edx
  8030cf:	c1 e2 04             	shl    $0x4,%edx
  8030d2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030d8:	8b 12                	mov    (%edx),%edx
  8030da:	4a                   	dec    %edx
  8030db:	c1 e0 04             	shl    $0x4,%eax
  8030de:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030e3:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8030e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8030eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ee:	8a 00                	mov    (%eax),%al
  8030f0:	8d 50 01             	lea    0x1(%eax),%edx
  8030f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f6:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fb:	8a 00                	mov    (%eax),%al
  8030fd:	3c 0b                	cmp    $0xb,%al
  8030ff:	0f 86 d9 fe ff ff    	jbe    802fde <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803105:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803108:	8a 00                	mov    (%eax),%al
  80310a:	3c 0b                	cmp    $0xb,%al
  80310c:	76 1c                	jbe    80312a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80310e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803111:	83 c0 0a             	add    $0xa,%eax
  803114:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803117:	83 ec 0c             	sub    $0xc,%esp
  80311a:	ff 75 e0             	pushl  -0x20(%ebp)
  80311d:	e8 19 ed ff ff       	call   801e3b <delete_buddy_space>
  803122:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803125:	e9 af 00 00 00       	jmp    8031d9 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80312a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80312e:	75 17                	jne    803147 <free_block+0x18a>
  803130:	83 ec 04             	sub    $0x4,%esp
  803133:	68 38 41 80 00       	push   $0x804138
  803138:	68 8d 00 00 00       	push   $0x8d
  80313d:	68 5b 41 80 00       	push   $0x80415b
  803142:	e8 5d 04 00 00       	call   8035a4 <_panic>
  803147:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314a:	8a 00                	mov    (%eax),%al
  80314c:	0f b6 c0             	movzbl %al,%eax
  80314f:	c1 e0 04             	shl    $0x4,%eax
  803152:	05 60 50 80 00       	add    $0x805060,%eax
  803157:	8b 10                	mov    (%eax),%edx
  803159:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315c:	89 50 02             	mov    %edx,0x2(%eax)
  80315f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803162:	8b 40 02             	mov    0x2(%eax),%eax
  803165:	85 c0                	test   %eax,%eax
  803167:	74 1a                	je     803183 <free_block+0x1c6>
  803169:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316c:	8a 00                	mov    (%eax),%al
  80316e:	0f b6 c0             	movzbl %al,%eax
  803171:	c1 e0 04             	shl    $0x4,%eax
  803174:	05 60 50 80 00       	add    $0x805060,%eax
  803179:	8b 00                	mov    (%eax),%eax
  80317b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80317e:	89 50 06             	mov    %edx,0x6(%eax)
  803181:	eb 16                	jmp    803199 <free_block+0x1dc>
  803183:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803186:	8a 00                	mov    (%eax),%al
  803188:	0f b6 c0             	movzbl %al,%eax
  80318b:	c1 e0 04             	shl    $0x4,%eax
  80318e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803194:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803197:	89 02                	mov    %eax,(%edx)
  803199:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319c:	8a 00                	mov    (%eax),%al
  80319e:	0f b6 c0             	movzbl %al,%eax
  8031a1:	c1 e0 04             	shl    $0x4,%eax
  8031a4:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8031aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ad:	89 02                	mov    %eax,(%edx)
  8031af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031bc:	8a 00                	mov    (%eax),%al
  8031be:	0f b6 c0             	movzbl %al,%eax
  8031c1:	89 c2                	mov    %eax,%edx
  8031c3:	c1 e2 04             	shl    $0x4,%edx
  8031c6:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031cc:	8b 12                	mov    (%edx),%edx
  8031ce:	42                   	inc    %edx
  8031cf:	c1 e0 04             	shl    $0x4,%eax
  8031d2:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031d7:	89 10                	mov    %edx,(%eax)
}
  8031d9:	90                   	nop
  8031da:	c9                   	leave  
  8031db:	c3                   	ret    

008031dc <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8031dc:	55                   	push   %ebp
  8031dd:	89 e5                	mov    %esp,%ebp
  8031df:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8031e2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031e6:	75 13                	jne    8031fb <realloc_block+0x1f>
  8031e8:	83 ec 0c             	sub    $0xc,%esp
  8031eb:	ff 75 0c             	pushl  0xc(%ebp)
  8031ee:	e8 14 f9 ff ff       	call   802b07 <alloc_block>
  8031f3:	83 c4 10             	add    $0x10,%esp
  8031f6:	e9 a7 03 00 00       	jmp    8035a2 <realloc_block+0x3c6>
	if(newSize==0){
  8031fb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8031ff:	75 18                	jne    803219 <realloc_block+0x3d>
		free_block(va);
  803201:	83 ec 0c             	sub    $0xc,%esp
  803204:	ff 75 08             	pushl  0x8(%ebp)
  803207:	e8 b1 fd ff ff       	call   802fbd <free_block>
  80320c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80320f:	b8 00 00 00 00       	mov    $0x0,%eax
  803214:	e9 89 03 00 00       	jmp    8035a2 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803219:	8b 45 08             	mov    0x8(%ebp),%eax
  80321c:	83 e8 0a             	sub    $0xa,%eax
  80321f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803222:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803225:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803228:	8b 45 0c             	mov    0xc(%ebp),%eax
  80322b:	83 c0 0a             	add    $0xa,%eax
  80322e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803231:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803238:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80323f:	eb 1e                	jmp    80325f <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803241:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803244:	ba 01 00 00 00       	mov    $0x1,%edx
  803249:	88 c1                	mov    %al,%cl
  80324b:	d3 e2                	shl    %cl,%edx
  80324d:	89 d0                	mov    %edx,%eax
  80324f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803252:	72 08                	jb     80325c <realloc_block+0x80>
			needed_level=i;
  803254:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803257:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80325a:	eb 09                	jmp    803265 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80325c:	ff 45 f0             	incl   -0x10(%ebp)
  80325f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803263:	7e dc                	jle    803241 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803265:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803269:	75 0a                	jne    803275 <realloc_block+0x99>
  80326b:	b8 00 00 00 00       	mov    $0x0,%eax
  803270:	e9 2d 03 00 00       	jmp    8035a2 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803275:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803278:	8a 00                	mov    (%eax),%al
  80327a:	0f b6 c0             	movzbl %al,%eax
  80327d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803280:	0f 8c 0b 01 00 00    	jl     803391 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803286:	e9 ed 00 00 00       	jmp    803378 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80328b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80328e:	8a 00                	mov    (%eax),%al
  803290:	0f b6 c0             	movzbl %al,%eax
  803293:	48                   	dec    %eax
  803294:	ba 01 00 00 00       	mov    $0x1,%edx
  803299:	88 c1                	mov    %al,%cl
  80329b:	d3 e2                	shl    %cl,%edx
  80329d:	89 d0                	mov    %edx,%eax
  80329f:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8032a2:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8032a5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032a8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8032ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032ae:	8a 00                	mov    (%eax),%al
  8032b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b6:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8032b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032bb:	8a 10                	mov    (%eax),%dl
  8032bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c0:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8032c2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8032c9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8032cd:	75 17                	jne    8032e6 <realloc_block+0x10a>
  8032cf:	83 ec 04             	sub    $0x4,%esp
  8032d2:	68 38 41 80 00       	push   $0x804138
  8032d7:	68 b4 00 00 00       	push   $0xb4
  8032dc:	68 5b 41 80 00       	push   $0x80415b
  8032e1:	e8 be 02 00 00       	call   8035a4 <_panic>
  8032e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e9:	8a 00                	mov    (%eax),%al
  8032eb:	0f b6 c0             	movzbl %al,%eax
  8032ee:	c1 e0 04             	shl    $0x4,%eax
  8032f1:	05 60 50 80 00       	add    $0x805060,%eax
  8032f6:	8b 10                	mov    (%eax),%edx
  8032f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032fb:	89 50 02             	mov    %edx,0x2(%eax)
  8032fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803301:	8b 40 02             	mov    0x2(%eax),%eax
  803304:	85 c0                	test   %eax,%eax
  803306:	74 1a                	je     803322 <realloc_block+0x146>
  803308:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80330b:	8a 00                	mov    (%eax),%al
  80330d:	0f b6 c0             	movzbl %al,%eax
  803310:	c1 e0 04             	shl    $0x4,%eax
  803313:	05 60 50 80 00       	add    $0x805060,%eax
  803318:	8b 00                	mov    (%eax),%eax
  80331a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80331d:	89 50 06             	mov    %edx,0x6(%eax)
  803320:	eb 16                	jmp    803338 <realloc_block+0x15c>
  803322:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803325:	8a 00                	mov    (%eax),%al
  803327:	0f b6 c0             	movzbl %al,%eax
  80332a:	c1 e0 04             	shl    $0x4,%eax
  80332d:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803333:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803336:	89 02                	mov    %eax,(%edx)
  803338:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80333b:	8a 00                	mov    (%eax),%al
  80333d:	0f b6 c0             	movzbl %al,%eax
  803340:	c1 e0 04             	shl    $0x4,%eax
  803343:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803349:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80334c:	89 02                	mov    %eax,(%edx)
  80334e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803351:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803358:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80335b:	8a 00                	mov    (%eax),%al
  80335d:	0f b6 c0             	movzbl %al,%eax
  803360:	89 c2                	mov    %eax,%edx
  803362:	c1 e2 04             	shl    $0x4,%edx
  803365:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80336b:	8b 12                	mov    (%edx),%edx
  80336d:	42                   	inc    %edx
  80336e:	c1 e0 04             	shl    $0x4,%eax
  803371:	05 6c 50 80 00       	add    $0x80506c,%eax
  803376:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803378:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80337b:	8a 00                	mov    (%eax),%al
  80337d:	0f b6 c0             	movzbl %al,%eax
  803380:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803383:	0f 8f 02 ff ff ff    	jg     80328b <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803389:	8b 45 08             	mov    0x8(%ebp),%eax
  80338c:	e9 11 02 00 00       	jmp    8035a2 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  803391:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803394:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803397:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80339a:	8a 00                	mov    (%eax),%al
  80339c:	0f b6 c0             	movzbl %al,%eax
  80339f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8033a2:	eb 42                	jmp    8033e6 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8033a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a7:	ba 01 00 00 00       	mov    $0x1,%edx
  8033ac:	88 c1                	mov    %al,%cl
  8033ae:	d3 e2                	shl    %cl,%edx
  8033b0:	89 d0                	mov    %edx,%eax
  8033b2:	33 45 ec             	xor    -0x14(%ebp),%eax
  8033b5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033b8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033bb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8033be:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033c1:	8a 40 01             	mov    0x1(%eax),%al
  8033c4:	3c 01                	cmp    $0x1,%al
  8033c6:	75 26                	jne    8033ee <realloc_block+0x212>
  8033c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033cb:	8a 00                	mov    (%eax),%al
  8033cd:	0f b6 c0             	movzbl %al,%eax
  8033d0:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8033d3:	75 19                	jne    8033ee <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8033d5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033d8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033db:	73 06                	jae    8033e3 <realloc_block+0x207>
  8033dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033e3:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8033e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033ec:	7c b6                	jl     8033a4 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8033ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033f4:	0f 85 56 01 00 00    	jne    803550 <realloc_block+0x374>
		check_address=address;
  8033fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033fd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803400:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803403:	8a 00                	mov    (%eax),%al
  803405:	0f b6 c0             	movzbl %al,%eax
  803408:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80340b:	e9 e4 00 00 00       	jmp    8034f4 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803410:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803413:	ba 01 00 00 00       	mov    $0x1,%edx
  803418:	88 c1                	mov    %al,%cl
  80341a:	d3 e2                	shl    %cl,%edx
  80341c:	89 d0                	mov    %edx,%eax
  80341e:	33 45 ec             	xor    -0x14(%ebp),%eax
  803421:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803424:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803427:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80342a:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80342e:	75 17                	jne    803447 <realloc_block+0x26b>
  803430:	83 ec 04             	sub    $0x4,%esp
  803433:	68 73 41 80 00       	push   $0x804173
  803438:	68 ca 00 00 00       	push   $0xca
  80343d:	68 5b 41 80 00       	push   $0x80415b
  803442:	e8 5d 01 00 00       	call   8035a4 <_panic>
  803447:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80344a:	8b 40 02             	mov    0x2(%eax),%eax
  80344d:	85 c0                	test   %eax,%eax
  80344f:	74 11                	je     803462 <realloc_block+0x286>
  803451:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803454:	8b 40 02             	mov    0x2(%eax),%eax
  803457:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80345a:	8b 52 06             	mov    0x6(%edx),%edx
  80345d:	89 50 06             	mov    %edx,0x6(%eax)
  803460:	eb 19                	jmp    80347b <realloc_block+0x29f>
  803462:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803465:	8a 00                	mov    (%eax),%al
  803467:	0f b6 d0             	movzbl %al,%edx
  80346a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80346d:	8b 40 06             	mov    0x6(%eax),%eax
  803470:	c1 e2 04             	shl    $0x4,%edx
  803473:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803479:	89 02                	mov    %eax,(%edx)
  80347b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80347e:	8b 40 06             	mov    0x6(%eax),%eax
  803481:	85 c0                	test   %eax,%eax
  803483:	74 11                	je     803496 <realloc_block+0x2ba>
  803485:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803488:	8b 40 06             	mov    0x6(%eax),%eax
  80348b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80348e:	8b 52 02             	mov    0x2(%edx),%edx
  803491:	89 50 02             	mov    %edx,0x2(%eax)
  803494:	eb 19                	jmp    8034af <realloc_block+0x2d3>
  803496:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803499:	8a 00                	mov    (%eax),%al
  80349b:	0f b6 d0             	movzbl %al,%edx
  80349e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034a1:	8b 40 02             	mov    0x2(%eax),%eax
  8034a4:	c1 e2 04             	shl    $0x4,%edx
  8034a7:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8034ad:	89 02                	mov    %eax,(%edx)
  8034af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034b2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8034b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034bc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8034c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034c6:	8a 00                	mov    (%eax),%al
  8034c8:	0f b6 c0             	movzbl %al,%eax
  8034cb:	89 c2                	mov    %eax,%edx
  8034cd:	c1 e2 04             	shl    $0x4,%edx
  8034d0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8034d6:	8b 12                	mov    (%edx),%edx
  8034d8:	4a                   	dec    %edx
  8034d9:	c1 e0 04             	shl    $0x4,%eax
  8034dc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8034e1:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8034e3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034e6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034e9:	73 06                	jae    8034f1 <realloc_block+0x315>
  8034eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034ee:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8034f1:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8034f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034fa:	0f 8c 10 ff ff ff    	jl     803410 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803500:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803503:	83 c0 0a             	add    $0xa,%eax
  803506:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803509:	8b 45 08             	mov    0x8(%ebp),%eax
  80350c:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80350f:	74 23                	je     803534 <realloc_block+0x358>
  803511:	83 ec 0c             	sub    $0xc,%esp
  803514:	ff 75 08             	pushl  0x8(%ebp)
  803517:	e8 bb f5 ff ff       	call   802ad7 <get_block_size>
  80351c:	83 c4 10             	add    $0x10,%esp
  80351f:	83 e8 0a             	sub    $0xa,%eax
  803522:	83 ec 04             	sub    $0x4,%esp
  803525:	50                   	push   %eax
  803526:	ff 75 08             	pushl  0x8(%ebp)
  803529:	ff 75 c0             	pushl  -0x40(%ebp)
  80352c:	e8 2d e2 ff ff       	call   80175e <memmove>
  803531:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803534:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803537:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80353a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80353d:	88 c2                	mov    %al,%dl
  80353f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803542:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803544:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803547:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80354b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80354e:	eb 52                	jmp    8035a2 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803550:	83 ec 0c             	sub    $0xc,%esp
  803553:	ff 75 0c             	pushl  0xc(%ebp)
  803556:	e8 ac f5 ff ff       	call   802b07 <alloc_block>
  80355b:	83 c4 10             	add    $0x10,%esp
  80355e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803561:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803565:	74 36                	je     80359d <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803567:	83 ec 0c             	sub    $0xc,%esp
  80356a:	ff 75 08             	pushl  0x8(%ebp)
  80356d:	e8 65 f5 ff ff       	call   802ad7 <get_block_size>
  803572:	83 c4 10             	add    $0x10,%esp
  803575:	83 e8 0a             	sub    $0xa,%eax
  803578:	83 ec 04             	sub    $0x4,%esp
  80357b:	50                   	push   %eax
  80357c:	ff 75 08             	pushl  0x8(%ebp)
  80357f:	ff 75 b8             	pushl  -0x48(%ebp)
  803582:	e8 5f e1 ff ff       	call   8016e6 <memcpy>
  803587:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80358a:	83 ec 0c             	sub    $0xc,%esp
  80358d:	ff 75 08             	pushl  0x8(%ebp)
  803590:	e8 28 fa ff ff       	call   802fbd <free_block>
  803595:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803598:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80359b:	eb 05                	jmp    8035a2 <realloc_block+0x3c6>
	}
	return NULL;
  80359d:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8035a2:	c9                   	leave  
  8035a3:	c3                   	ret    

008035a4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8035a4:	55                   	push   %ebp
  8035a5:	89 e5                	mov    %esp,%ebp
  8035a7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8035aa:	8d 45 10             	lea    0x10(%ebp),%eax
  8035ad:	83 c0 04             	add    $0x4,%eax
  8035b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8035b3:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8035b8:	85 c0                	test   %eax,%eax
  8035ba:	74 16                	je     8035d2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8035bc:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8035c1:	83 ec 08             	sub    $0x8,%esp
  8035c4:	50                   	push   %eax
  8035c5:	68 94 41 80 00       	push   $0x804194
  8035ca:	e8 ad d7 ff ff       	call   800d7c <cprintf>
  8035cf:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8035d2:	a1 04 50 80 00       	mov    0x805004,%eax
  8035d7:	83 ec 0c             	sub    $0xc,%esp
  8035da:	ff 75 0c             	pushl  0xc(%ebp)
  8035dd:	ff 75 08             	pushl  0x8(%ebp)
  8035e0:	50                   	push   %eax
  8035e1:	68 9c 41 80 00       	push   $0x80419c
  8035e6:	6a 74                	push   $0x74
  8035e8:	e8 bc d7 ff ff       	call   800da9 <cprintf_colored>
  8035ed:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8035f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8035f3:	83 ec 08             	sub    $0x8,%esp
  8035f6:	ff 75 f4             	pushl  -0xc(%ebp)
  8035f9:	50                   	push   %eax
  8035fa:	e8 0e d7 ff ff       	call   800d0d <vcprintf>
  8035ff:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803602:	83 ec 08             	sub    $0x8,%esp
  803605:	6a 00                	push   $0x0
  803607:	68 c4 41 80 00       	push   $0x8041c4
  80360c:	e8 fc d6 ff ff       	call   800d0d <vcprintf>
  803611:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803614:	e8 75 d6 ff ff       	call   800c8e <exit>

	// should not return here
	while (1) ;
  803619:	eb fe                	jmp    803619 <_panic+0x75>

0080361b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80361b:	55                   	push   %ebp
  80361c:	89 e5                	mov    %esp,%ebp
  80361e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803621:	a1 20 50 80 00       	mov    0x805020,%eax
  803626:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80362c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80362f:	39 c2                	cmp    %eax,%edx
  803631:	74 14                	je     803647 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803633:	83 ec 04             	sub    $0x4,%esp
  803636:	68 c8 41 80 00       	push   $0x8041c8
  80363b:	6a 26                	push   $0x26
  80363d:	68 14 42 80 00       	push   $0x804214
  803642:	e8 5d ff ff ff       	call   8035a4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803647:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80364e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803655:	e9 c5 00 00 00       	jmp    80371f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80365a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80365d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803664:	8b 45 08             	mov    0x8(%ebp),%eax
  803667:	01 d0                	add    %edx,%eax
  803669:	8b 00                	mov    (%eax),%eax
  80366b:	85 c0                	test   %eax,%eax
  80366d:	75 08                	jne    803677 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80366f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803672:	e9 a5 00 00 00       	jmp    80371c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803677:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80367e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803685:	eb 69                	jmp    8036f0 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803687:	a1 20 50 80 00       	mov    0x805020,%eax
  80368c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803692:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803695:	89 d0                	mov    %edx,%eax
  803697:	01 c0                	add    %eax,%eax
  803699:	01 d0                	add    %edx,%eax
  80369b:	c1 e0 03             	shl    $0x3,%eax
  80369e:	01 c8                	add    %ecx,%eax
  8036a0:	8a 40 04             	mov    0x4(%eax),%al
  8036a3:	84 c0                	test   %al,%al
  8036a5:	75 46                	jne    8036ed <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8036a7:	a1 20 50 80 00       	mov    0x805020,%eax
  8036ac:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8036b2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8036b5:	89 d0                	mov    %edx,%eax
  8036b7:	01 c0                	add    %eax,%eax
  8036b9:	01 d0                	add    %edx,%eax
  8036bb:	c1 e0 03             	shl    $0x3,%eax
  8036be:	01 c8                	add    %ecx,%eax
  8036c0:	8b 00                	mov    (%eax),%eax
  8036c2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8036c5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036c8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8036cd:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8036cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036d2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8036d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8036dc:	01 c8                	add    %ecx,%eax
  8036de:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8036e0:	39 c2                	cmp    %eax,%edx
  8036e2:	75 09                	jne    8036ed <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8036e4:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8036eb:	eb 15                	jmp    803702 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8036ed:	ff 45 e8             	incl   -0x18(%ebp)
  8036f0:	a1 20 50 80 00       	mov    0x805020,%eax
  8036f5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8036fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036fe:	39 c2                	cmp    %eax,%edx
  803700:	77 85                	ja     803687 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803702:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803706:	75 14                	jne    80371c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803708:	83 ec 04             	sub    $0x4,%esp
  80370b:	68 20 42 80 00       	push   $0x804220
  803710:	6a 3a                	push   $0x3a
  803712:	68 14 42 80 00       	push   $0x804214
  803717:	e8 88 fe ff ff       	call   8035a4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80371c:	ff 45 f0             	incl   -0x10(%ebp)
  80371f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803722:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803725:	0f 8c 2f ff ff ff    	jl     80365a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80372b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803732:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803739:	eb 26                	jmp    803761 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80373b:	a1 20 50 80 00       	mov    0x805020,%eax
  803740:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803746:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803749:	89 d0                	mov    %edx,%eax
  80374b:	01 c0                	add    %eax,%eax
  80374d:	01 d0                	add    %edx,%eax
  80374f:	c1 e0 03             	shl    $0x3,%eax
  803752:	01 c8                	add    %ecx,%eax
  803754:	8a 40 04             	mov    0x4(%eax),%al
  803757:	3c 01                	cmp    $0x1,%al
  803759:	75 03                	jne    80375e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80375b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80375e:	ff 45 e0             	incl   -0x20(%ebp)
  803761:	a1 20 50 80 00       	mov    0x805020,%eax
  803766:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80376c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80376f:	39 c2                	cmp    %eax,%edx
  803771:	77 c8                	ja     80373b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803773:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803776:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803779:	74 14                	je     80378f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80377b:	83 ec 04             	sub    $0x4,%esp
  80377e:	68 74 42 80 00       	push   $0x804274
  803783:	6a 44                	push   $0x44
  803785:	68 14 42 80 00       	push   $0x804214
  80378a:	e8 15 fe ff ff       	call   8035a4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80378f:	90                   	nop
  803790:	c9                   	leave  
  803791:	c3                   	ret    
  803792:	66 90                	xchg   %ax,%ax

00803794 <__udivdi3>:
  803794:	55                   	push   %ebp
  803795:	57                   	push   %edi
  803796:	56                   	push   %esi
  803797:	53                   	push   %ebx
  803798:	83 ec 1c             	sub    $0x1c,%esp
  80379b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80379f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8037a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037a7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8037ab:	89 ca                	mov    %ecx,%edx
  8037ad:	89 f8                	mov    %edi,%eax
  8037af:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8037b3:	85 f6                	test   %esi,%esi
  8037b5:	75 2d                	jne    8037e4 <__udivdi3+0x50>
  8037b7:	39 cf                	cmp    %ecx,%edi
  8037b9:	77 65                	ja     803820 <__udivdi3+0x8c>
  8037bb:	89 fd                	mov    %edi,%ebp
  8037bd:	85 ff                	test   %edi,%edi
  8037bf:	75 0b                	jne    8037cc <__udivdi3+0x38>
  8037c1:	b8 01 00 00 00       	mov    $0x1,%eax
  8037c6:	31 d2                	xor    %edx,%edx
  8037c8:	f7 f7                	div    %edi
  8037ca:	89 c5                	mov    %eax,%ebp
  8037cc:	31 d2                	xor    %edx,%edx
  8037ce:	89 c8                	mov    %ecx,%eax
  8037d0:	f7 f5                	div    %ebp
  8037d2:	89 c1                	mov    %eax,%ecx
  8037d4:	89 d8                	mov    %ebx,%eax
  8037d6:	f7 f5                	div    %ebp
  8037d8:	89 cf                	mov    %ecx,%edi
  8037da:	89 fa                	mov    %edi,%edx
  8037dc:	83 c4 1c             	add    $0x1c,%esp
  8037df:	5b                   	pop    %ebx
  8037e0:	5e                   	pop    %esi
  8037e1:	5f                   	pop    %edi
  8037e2:	5d                   	pop    %ebp
  8037e3:	c3                   	ret    
  8037e4:	39 ce                	cmp    %ecx,%esi
  8037e6:	77 28                	ja     803810 <__udivdi3+0x7c>
  8037e8:	0f bd fe             	bsr    %esi,%edi
  8037eb:	83 f7 1f             	xor    $0x1f,%edi
  8037ee:	75 40                	jne    803830 <__udivdi3+0x9c>
  8037f0:	39 ce                	cmp    %ecx,%esi
  8037f2:	72 0a                	jb     8037fe <__udivdi3+0x6a>
  8037f4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8037f8:	0f 87 9e 00 00 00    	ja     80389c <__udivdi3+0x108>
  8037fe:	b8 01 00 00 00       	mov    $0x1,%eax
  803803:	89 fa                	mov    %edi,%edx
  803805:	83 c4 1c             	add    $0x1c,%esp
  803808:	5b                   	pop    %ebx
  803809:	5e                   	pop    %esi
  80380a:	5f                   	pop    %edi
  80380b:	5d                   	pop    %ebp
  80380c:	c3                   	ret    
  80380d:	8d 76 00             	lea    0x0(%esi),%esi
  803810:	31 ff                	xor    %edi,%edi
  803812:	31 c0                	xor    %eax,%eax
  803814:	89 fa                	mov    %edi,%edx
  803816:	83 c4 1c             	add    $0x1c,%esp
  803819:	5b                   	pop    %ebx
  80381a:	5e                   	pop    %esi
  80381b:	5f                   	pop    %edi
  80381c:	5d                   	pop    %ebp
  80381d:	c3                   	ret    
  80381e:	66 90                	xchg   %ax,%ax
  803820:	89 d8                	mov    %ebx,%eax
  803822:	f7 f7                	div    %edi
  803824:	31 ff                	xor    %edi,%edi
  803826:	89 fa                	mov    %edi,%edx
  803828:	83 c4 1c             	add    $0x1c,%esp
  80382b:	5b                   	pop    %ebx
  80382c:	5e                   	pop    %esi
  80382d:	5f                   	pop    %edi
  80382e:	5d                   	pop    %ebp
  80382f:	c3                   	ret    
  803830:	bd 20 00 00 00       	mov    $0x20,%ebp
  803835:	89 eb                	mov    %ebp,%ebx
  803837:	29 fb                	sub    %edi,%ebx
  803839:	89 f9                	mov    %edi,%ecx
  80383b:	d3 e6                	shl    %cl,%esi
  80383d:	89 c5                	mov    %eax,%ebp
  80383f:	88 d9                	mov    %bl,%cl
  803841:	d3 ed                	shr    %cl,%ebp
  803843:	89 e9                	mov    %ebp,%ecx
  803845:	09 f1                	or     %esi,%ecx
  803847:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80384b:	89 f9                	mov    %edi,%ecx
  80384d:	d3 e0                	shl    %cl,%eax
  80384f:	89 c5                	mov    %eax,%ebp
  803851:	89 d6                	mov    %edx,%esi
  803853:	88 d9                	mov    %bl,%cl
  803855:	d3 ee                	shr    %cl,%esi
  803857:	89 f9                	mov    %edi,%ecx
  803859:	d3 e2                	shl    %cl,%edx
  80385b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80385f:	88 d9                	mov    %bl,%cl
  803861:	d3 e8                	shr    %cl,%eax
  803863:	09 c2                	or     %eax,%edx
  803865:	89 d0                	mov    %edx,%eax
  803867:	89 f2                	mov    %esi,%edx
  803869:	f7 74 24 0c          	divl   0xc(%esp)
  80386d:	89 d6                	mov    %edx,%esi
  80386f:	89 c3                	mov    %eax,%ebx
  803871:	f7 e5                	mul    %ebp
  803873:	39 d6                	cmp    %edx,%esi
  803875:	72 19                	jb     803890 <__udivdi3+0xfc>
  803877:	74 0b                	je     803884 <__udivdi3+0xf0>
  803879:	89 d8                	mov    %ebx,%eax
  80387b:	31 ff                	xor    %edi,%edi
  80387d:	e9 58 ff ff ff       	jmp    8037da <__udivdi3+0x46>
  803882:	66 90                	xchg   %ax,%ax
  803884:	8b 54 24 08          	mov    0x8(%esp),%edx
  803888:	89 f9                	mov    %edi,%ecx
  80388a:	d3 e2                	shl    %cl,%edx
  80388c:	39 c2                	cmp    %eax,%edx
  80388e:	73 e9                	jae    803879 <__udivdi3+0xe5>
  803890:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803893:	31 ff                	xor    %edi,%edi
  803895:	e9 40 ff ff ff       	jmp    8037da <__udivdi3+0x46>
  80389a:	66 90                	xchg   %ax,%ax
  80389c:	31 c0                	xor    %eax,%eax
  80389e:	e9 37 ff ff ff       	jmp    8037da <__udivdi3+0x46>
  8038a3:	90                   	nop

008038a4 <__umoddi3>:
  8038a4:	55                   	push   %ebp
  8038a5:	57                   	push   %edi
  8038a6:	56                   	push   %esi
  8038a7:	53                   	push   %ebx
  8038a8:	83 ec 1c             	sub    $0x1c,%esp
  8038ab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8038af:	8b 74 24 34          	mov    0x34(%esp),%esi
  8038b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038b7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8038bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8038bf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8038c3:	89 f3                	mov    %esi,%ebx
  8038c5:	89 fa                	mov    %edi,%edx
  8038c7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038cb:	89 34 24             	mov    %esi,(%esp)
  8038ce:	85 c0                	test   %eax,%eax
  8038d0:	75 1a                	jne    8038ec <__umoddi3+0x48>
  8038d2:	39 f7                	cmp    %esi,%edi
  8038d4:	0f 86 a2 00 00 00    	jbe    80397c <__umoddi3+0xd8>
  8038da:	89 c8                	mov    %ecx,%eax
  8038dc:	89 f2                	mov    %esi,%edx
  8038de:	f7 f7                	div    %edi
  8038e0:	89 d0                	mov    %edx,%eax
  8038e2:	31 d2                	xor    %edx,%edx
  8038e4:	83 c4 1c             	add    $0x1c,%esp
  8038e7:	5b                   	pop    %ebx
  8038e8:	5e                   	pop    %esi
  8038e9:	5f                   	pop    %edi
  8038ea:	5d                   	pop    %ebp
  8038eb:	c3                   	ret    
  8038ec:	39 f0                	cmp    %esi,%eax
  8038ee:	0f 87 ac 00 00 00    	ja     8039a0 <__umoddi3+0xfc>
  8038f4:	0f bd e8             	bsr    %eax,%ebp
  8038f7:	83 f5 1f             	xor    $0x1f,%ebp
  8038fa:	0f 84 ac 00 00 00    	je     8039ac <__umoddi3+0x108>
  803900:	bf 20 00 00 00       	mov    $0x20,%edi
  803905:	29 ef                	sub    %ebp,%edi
  803907:	89 fe                	mov    %edi,%esi
  803909:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80390d:	89 e9                	mov    %ebp,%ecx
  80390f:	d3 e0                	shl    %cl,%eax
  803911:	89 d7                	mov    %edx,%edi
  803913:	89 f1                	mov    %esi,%ecx
  803915:	d3 ef                	shr    %cl,%edi
  803917:	09 c7                	or     %eax,%edi
  803919:	89 e9                	mov    %ebp,%ecx
  80391b:	d3 e2                	shl    %cl,%edx
  80391d:	89 14 24             	mov    %edx,(%esp)
  803920:	89 d8                	mov    %ebx,%eax
  803922:	d3 e0                	shl    %cl,%eax
  803924:	89 c2                	mov    %eax,%edx
  803926:	8b 44 24 08          	mov    0x8(%esp),%eax
  80392a:	d3 e0                	shl    %cl,%eax
  80392c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803930:	8b 44 24 08          	mov    0x8(%esp),%eax
  803934:	89 f1                	mov    %esi,%ecx
  803936:	d3 e8                	shr    %cl,%eax
  803938:	09 d0                	or     %edx,%eax
  80393a:	d3 eb                	shr    %cl,%ebx
  80393c:	89 da                	mov    %ebx,%edx
  80393e:	f7 f7                	div    %edi
  803940:	89 d3                	mov    %edx,%ebx
  803942:	f7 24 24             	mull   (%esp)
  803945:	89 c6                	mov    %eax,%esi
  803947:	89 d1                	mov    %edx,%ecx
  803949:	39 d3                	cmp    %edx,%ebx
  80394b:	0f 82 87 00 00 00    	jb     8039d8 <__umoddi3+0x134>
  803951:	0f 84 91 00 00 00    	je     8039e8 <__umoddi3+0x144>
  803957:	8b 54 24 04          	mov    0x4(%esp),%edx
  80395b:	29 f2                	sub    %esi,%edx
  80395d:	19 cb                	sbb    %ecx,%ebx
  80395f:	89 d8                	mov    %ebx,%eax
  803961:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803965:	d3 e0                	shl    %cl,%eax
  803967:	89 e9                	mov    %ebp,%ecx
  803969:	d3 ea                	shr    %cl,%edx
  80396b:	09 d0                	or     %edx,%eax
  80396d:	89 e9                	mov    %ebp,%ecx
  80396f:	d3 eb                	shr    %cl,%ebx
  803971:	89 da                	mov    %ebx,%edx
  803973:	83 c4 1c             	add    $0x1c,%esp
  803976:	5b                   	pop    %ebx
  803977:	5e                   	pop    %esi
  803978:	5f                   	pop    %edi
  803979:	5d                   	pop    %ebp
  80397a:	c3                   	ret    
  80397b:	90                   	nop
  80397c:	89 fd                	mov    %edi,%ebp
  80397e:	85 ff                	test   %edi,%edi
  803980:	75 0b                	jne    80398d <__umoddi3+0xe9>
  803982:	b8 01 00 00 00       	mov    $0x1,%eax
  803987:	31 d2                	xor    %edx,%edx
  803989:	f7 f7                	div    %edi
  80398b:	89 c5                	mov    %eax,%ebp
  80398d:	89 f0                	mov    %esi,%eax
  80398f:	31 d2                	xor    %edx,%edx
  803991:	f7 f5                	div    %ebp
  803993:	89 c8                	mov    %ecx,%eax
  803995:	f7 f5                	div    %ebp
  803997:	89 d0                	mov    %edx,%eax
  803999:	e9 44 ff ff ff       	jmp    8038e2 <__umoddi3+0x3e>
  80399e:	66 90                	xchg   %ax,%ax
  8039a0:	89 c8                	mov    %ecx,%eax
  8039a2:	89 f2                	mov    %esi,%edx
  8039a4:	83 c4 1c             	add    $0x1c,%esp
  8039a7:	5b                   	pop    %ebx
  8039a8:	5e                   	pop    %esi
  8039a9:	5f                   	pop    %edi
  8039aa:	5d                   	pop    %ebp
  8039ab:	c3                   	ret    
  8039ac:	3b 04 24             	cmp    (%esp),%eax
  8039af:	72 06                	jb     8039b7 <__umoddi3+0x113>
  8039b1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8039b5:	77 0f                	ja     8039c6 <__umoddi3+0x122>
  8039b7:	89 f2                	mov    %esi,%edx
  8039b9:	29 f9                	sub    %edi,%ecx
  8039bb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8039bf:	89 14 24             	mov    %edx,(%esp)
  8039c2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039c6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039ca:	8b 14 24             	mov    (%esp),%edx
  8039cd:	83 c4 1c             	add    $0x1c,%esp
  8039d0:	5b                   	pop    %ebx
  8039d1:	5e                   	pop    %esi
  8039d2:	5f                   	pop    %edi
  8039d3:	5d                   	pop    %ebp
  8039d4:	c3                   	ret    
  8039d5:	8d 76 00             	lea    0x0(%esi),%esi
  8039d8:	2b 04 24             	sub    (%esp),%eax
  8039db:	19 fa                	sbb    %edi,%edx
  8039dd:	89 d1                	mov    %edx,%ecx
  8039df:	89 c6                	mov    %eax,%esi
  8039e1:	e9 71 ff ff ff       	jmp    803957 <__umoddi3+0xb3>
  8039e6:	66 90                	xchg   %ax,%ax
  8039e8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8039ec:	72 ea                	jb     8039d8 <__umoddi3+0x134>
  8039ee:	89 d9                	mov    %ebx,%ecx
  8039f0:	e9 62 ff ff ff       	jmp    803957 <__umoddi3+0xb3>
