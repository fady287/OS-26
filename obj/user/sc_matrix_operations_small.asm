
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
  800065:	e8 23 24 00 00       	call   80248d <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 a0 35 80 00       	push   $0x8035a0
  800072:	e8 e9 0c 00 00       	call   800d60 <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 a4 35 80 00       	push   $0x8035a4
  800082:	e8 d9 0c 00 00       	call   800d60 <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 c8 35 80 00       	push   $0x8035c8
  800092:	e8 c9 0c 00 00       	call   800d60 <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 a4 35 80 00       	push   $0x8035a4
  8000a2:	e8 b9 0c 00 00       	call   800d60 <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 a0 35 80 00       	push   $0x8035a0
  8000b2:	e8 a9 0c 00 00       	call   800d60 <cprintf>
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
  8000e0:	68 ec 35 80 00       	push   $0x8035ec
  8000e5:	e8 76 0c 00 00       	call   800d60 <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 0e 36 80 00       	push   $0x80360e
  8000f5:	e8 66 0c 00 00       	call   800d60 <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 17 36 80 00       	push   $0x803617
  800114:	e8 47 0c 00 00       	call   800d60 <cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	eb 40                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  80011e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800121:	83 e8 03             	sub    $0x3,%eax
  800124:	83 f8 02             	cmp    $0x2,%eax
  800127:	77 16                	ja     80013f <_main+0x107>
  800129:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	68 25 36 80 00       	push   $0x803625
  800135:	e8 26 0c 00 00       	call   800d60 <cprintf>
  80013a:	83 c4 10             	add    $0x10,%esp
  80013d:	eb 1f                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  80013f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800142:	83 e8 06             	sub    $0x6,%eax
  800145:	83 f8 02             	cmp    $0x2,%eax
  800148:	77 14                	ja     80015e <_main+0x126>
  80014a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	68 33 36 80 00       	push   $0x803633
  800156:	e8 05 0c 00 00       	call   800d60 <cprintf>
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
  800181:	e8 21 23 00 00       	call   8024a7 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  800186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800189:	c1 e0 02             	shl    $0x2,%eax
  80018c:	83 ec 0c             	sub    $0xc,%esp
  80018f:	50                   	push   %eax
  800190:	e8 bd 1c 00 00       	call   801e52 <malloc>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	c1 e0 02             	shl    $0x2,%eax
  8001a1:	83 ec 0c             	sub    $0xc,%esp
  8001a4:	50                   	push   %eax
  8001a5:	e8 a8 1c 00 00       	call   801e52 <malloc>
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
  8001d3:	e8 7a 1c 00 00       	call   801e52 <malloc>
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
  8001f7:	e8 56 1c 00 00       	call   801e52 <malloc>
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
  8002b3:	e8 d5 21 00 00       	call   80248d <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 0e 36 80 00       	push   $0x80360e
  8002c0:	e8 9b 0a 00 00       	call   800d60 <cprintf>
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
  8002e0:	68 43 36 80 00       	push   $0x803643
  8002e5:	e8 76 0a 00 00       	call   800d60 <cprintf>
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
  800308:	68 50 36 80 00       	push   $0x803650
  80030d:	e8 4e 0a 00 00       	call   800d60 <cprintf>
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
  800330:	68 5d 36 80 00       	push   $0x80365d
  800335:	e8 26 0a 00 00       	call   800d60 <cprintf>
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
  800353:	e8 4f 21 00 00       	call   8024a7 <sys_unlock_cons>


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
  8003d4:	e8 b4 20 00 00       	call   80248d <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 6a 36 80 00       	push   $0x80366a
  8003e1:	e8 7a 09 00 00       	call   800d60 <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 b9 20 00 00       	call   8024a7 <sys_unlock_cons>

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
  80040c:	e8 87 1c 00 00       	call   802098 <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 6a 1c 00 00       	call   802098 <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 4d 1c 00 00       	call   802098 <free>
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
  80045f:	e8 34 1c 00 00       	call   802098 <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 26 1c 00 00       	call   802098 <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 18 1c 00 00       	call   802098 <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 02 20 00 00       	call   80248d <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 83 36 80 00       	push   $0x803683
  800493:	e8 c8 08 00 00       	call   800d60 <cprintf>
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
  8004c8:	e8 da 1f 00 00       	call   8024a7 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 31 23 00 00       	call   80280d <inctst>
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
  8004f5:	e8 58 19 00 00       	call   801e52 <malloc>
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
  800523:	e8 2a 19 00 00       	call   801e52 <malloc>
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
  800643:	e8 0a 18 00 00       	call   801e52 <malloc>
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
  800671:	e8 dc 17 00 00       	call   801e52 <malloc>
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
  80071f:	e8 2e 17 00 00       	call   801e52 <malloc>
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
  80074d:	e8 00 17 00 00       	call   801e52 <malloc>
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
  800936:	68 a1 36 80 00       	push   $0x8036a1
  80093b:	e8 20 04 00 00       	call   800d60 <cprintf>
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
  800951:	68 a8 36 80 00       	push   $0x8036a8
  800956:	e8 05 04 00 00       	call   800d60 <cprintf>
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
  8009a7:	68 ac 36 80 00       	push   $0x8036ac
  8009ac:	e8 af 03 00 00       	call   800d60 <cprintf>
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
  8009c2:	68 a8 36 80 00       	push   $0x8036a8
  8009c7:	e8 94 03 00 00       	call   800d60 <cprintf>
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
  8009f1:	e8 df 1b 00 00       	call   8025d5 <sys_cputc>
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
  800a02:	e8 6d 1a 00 00       	call   802474 <sys_cgetc>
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
  800a2b:	e8 d5 1c 00 00       	call   802705 <sys_getenvindex>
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
  800a4a:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4f:	a1 20 40 80 00       	mov    0x804020,%eax
  800a54:	8a 40 18             	mov    0x18(%eax),%al
  800a57:	84 c0                	test   %al,%al
  800a59:	74 0d                	je     800a68 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a5b:	a1 20 40 80 00       	mov    0x804020,%eax
  800a60:	83 c0 18             	add    $0x18,%eax
  800a63:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a68:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a6c:	7e 0a                	jle    800a78 <libmain+0x59>
		binaryname = argv[0];
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 0c             	pushl  0xc(%ebp)
  800a7e:	ff 75 08             	pushl  0x8(%ebp)
  800a81:	e8 b2 f5 ff ff       	call   800038 <_main>
  800a86:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a89:	a1 00 40 80 00       	mov    0x804000,%eax
  800a8e:	85 c0                	test   %eax,%eax
  800a90:	0f 84 b8 01 00 00    	je     800c4e <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a96:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a9c:	bb f4 37 80 00       	mov    $0x8037f4,%ebx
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
  800ad4:	e8 2c 1e 00 00       	call   802905 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 ac 19 00 00       	call   80248d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 d0 36 80 00       	push   $0x8036d0
  800ae9:	e8 72 02 00 00       	call   800d60 <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 26 1e 00 00       	call   802923 <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb 58 38 80 00       	mov    $0x803858,%ebx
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
  800b33:	e8 cd 1d 00 00       	call   802905 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 f8 36 80 00       	push   $0x8036f8
  800b46:	e8 15 02 00 00       	call   800d60 <cprintf>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	eb 59                	jmp    800ba9 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b50:	a1 20 40 80 00       	mov    0x804020,%eax
  800b55:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b5b:	a1 20 40 80 00       	mov    0x804020,%eax
  800b60:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b66:	83 ec 04             	sub    $0x4,%esp
  800b69:	52                   	push   %edx
  800b6a:	50                   	push   %eax
  800b6b:	68 1c 37 80 00       	push   $0x80371c
  800b70:	e8 eb 01 00 00       	call   800d60 <cprintf>
  800b75:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b78:	a1 20 40 80 00       	mov    0x804020,%eax
  800b7d:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b83:	a1 20 40 80 00       	mov    0x804020,%eax
  800b88:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800b8e:	a1 20 40 80 00       	mov    0x804020,%eax
  800b93:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b99:	51                   	push   %ecx
  800b9a:	52                   	push   %edx
  800b9b:	50                   	push   %eax
  800b9c:	68 44 37 80 00       	push   $0x803744
  800ba1:	e8 ba 01 00 00       	call   800d60 <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 40 80 00       	mov    0x804020,%eax
  800bae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 9c 37 80 00       	push   $0x80379c
  800bbd:	e8 9e 01 00 00       	call   800d60 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 b0 37 80 00       	push   $0x8037b0
  800bcd:	e8 8e 01 00 00       	call   800d60 <cprintf>
  800bd2:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bdc:	eb 29                	jmp    800c07 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bde:	a1 20 40 80 00       	mov    0x804020,%eax
  800be3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be6:	81 c2 74 04 00 00    	add    $0x474,%edx
  800bec:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800bf0:	83 ec 04             	sub    $0x4,%esp
  800bf3:	50                   	push   %eax
  800bf4:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf7:	68 c7 37 80 00       	push   $0x8037c7
  800bfc:	e8 5f 01 00 00       	call   800d60 <cprintf>
  800c01:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c04:	ff 45 e4             	incl   -0x1c(%ebp)
  800c07:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c0b:	7e d1                	jle    800bde <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c0d:	83 ec 0c             	sub    $0xc,%esp
  800c10:	68 d6 37 80 00       	push   $0x8037d6
  800c15:	e8 46 01 00 00       	call   800d60 <cprintf>
  800c1a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c1d:	a1 20 40 80 00       	mov    0x804020,%eax
  800c22:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	50                   	push   %eax
  800c2c:	68 da 37 80 00       	push   $0x8037da
  800c31:	e8 2a 01 00 00       	call   800d60 <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c39:	83 ec 0c             	sub    $0xc,%esp
  800c3c:	68 d0 36 80 00       	push   $0x8036d0
  800c41:	e8 1a 01 00 00       	call   800d60 <cprintf>
  800c46:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c49:	e8 59 18 00 00       	call   8024a7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c4e:	e8 1f 00 00 00       	call   800c72 <exit>
}
  800c53:	90                   	nop
  800c54:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c57:	5b                   	pop    %ebx
  800c58:	5e                   	pop    %esi
  800c59:	5f                   	pop    %edi
  800c5a:	5d                   	pop    %ebp
  800c5b:	c3                   	ret    

00800c5c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c5c:	55                   	push   %ebp
  800c5d:	89 e5                	mov    %esp,%ebp
  800c5f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c62:	83 ec 0c             	sub    $0xc,%esp
  800c65:	6a 00                	push   $0x0
  800c67:	e8 65 1a 00 00       	call   8026d1 <sys_destroy_env>
  800c6c:	83 c4 10             	add    $0x10,%esp
}
  800c6f:	90                   	nop
  800c70:	c9                   	leave  
  800c71:	c3                   	ret    

00800c72 <exit>:

void
exit(void)
{
  800c72:	55                   	push   %ebp
  800c73:	89 e5                	mov    %esp,%ebp
  800c75:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c78:	e8 ba 1a 00 00       	call   802737 <sys_exit_env>
}
  800c7d:	90                   	nop
  800c7e:	c9                   	leave  
  800c7f:	c3                   	ret    

00800c80 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c80:	55                   	push   %ebp
  800c81:	89 e5                	mov    %esp,%ebp
  800c83:	53                   	push   %ebx
  800c84:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8a:	8b 00                	mov    (%eax),%eax
  800c8c:	8d 48 01             	lea    0x1(%eax),%ecx
  800c8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c92:	89 0a                	mov    %ecx,(%edx)
  800c94:	8b 55 08             	mov    0x8(%ebp),%edx
  800c97:	88 d1                	mov    %dl,%cl
  800c99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c9c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ca0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca3:	8b 00                	mov    (%eax),%eax
  800ca5:	3d ff 00 00 00       	cmp    $0xff,%eax
  800caa:	75 30                	jne    800cdc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cac:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800cb2:	a0 40 40 80 00       	mov    0x804040,%al
  800cb7:	0f b6 c0             	movzbl %al,%eax
  800cba:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cbd:	8b 09                	mov    (%ecx),%ecx
  800cbf:	89 cb                	mov    %ecx,%ebx
  800cc1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cc4:	83 c1 08             	add    $0x8,%ecx
  800cc7:	52                   	push   %edx
  800cc8:	50                   	push   %eax
  800cc9:	53                   	push   %ebx
  800cca:	51                   	push   %ecx
  800ccb:	e8 79 17 00 00       	call   802449 <sys_cputs>
  800cd0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdf:	8b 40 04             	mov    0x4(%eax),%eax
  800ce2:	8d 50 01             	lea    0x1(%eax),%edx
  800ce5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce8:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ceb:	90                   	nop
  800cec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cef:	c9                   	leave  
  800cf0:	c3                   	ret    

00800cf1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
  800cf4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cfa:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d01:	00 00 00 
	b.cnt = 0;
  800d04:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d0b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d0e:	ff 75 0c             	pushl  0xc(%ebp)
  800d11:	ff 75 08             	pushl  0x8(%ebp)
  800d14:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d1a:	50                   	push   %eax
  800d1b:	68 80 0c 80 00       	push   $0x800c80
  800d20:	e8 5a 02 00 00       	call   800f7f <vprintfmt>
  800d25:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d28:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800d2e:	a0 40 40 80 00       	mov    0x804040,%al
  800d33:	0f b6 c0             	movzbl %al,%eax
  800d36:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d3c:	52                   	push   %edx
  800d3d:	50                   	push   %eax
  800d3e:	51                   	push   %ecx
  800d3f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d45:	83 c0 08             	add    $0x8,%eax
  800d48:	50                   	push   %eax
  800d49:	e8 fb 16 00 00       	call   802449 <sys_cputs>
  800d4e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d51:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d58:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d5e:	c9                   	leave  
  800d5f:	c3                   	ret    

00800d60 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d60:	55                   	push   %ebp
  800d61:	89 e5                	mov    %esp,%ebp
  800d63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d66:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800d6d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d70:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d73:	8b 45 08             	mov    0x8(%ebp),%eax
  800d76:	83 ec 08             	sub    $0x8,%esp
  800d79:	ff 75 f4             	pushl  -0xc(%ebp)
  800d7c:	50                   	push   %eax
  800d7d:	e8 6f ff ff ff       	call   800cf1 <vcprintf>
  800d82:	83 c4 10             	add    $0x10,%esp
  800d85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8b:	c9                   	leave  
  800d8c:	c3                   	ret    

00800d8d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d8d:	55                   	push   %ebp
  800d8e:	89 e5                	mov    %esp,%ebp
  800d90:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d93:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9d:	c1 e0 08             	shl    $0x8,%eax
  800da0:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  800da5:	8d 45 0c             	lea    0xc(%ebp),%eax
  800da8:	83 c0 04             	add    $0x4,%eax
  800dab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db1:	83 ec 08             	sub    $0x8,%esp
  800db4:	ff 75 f4             	pushl  -0xc(%ebp)
  800db7:	50                   	push   %eax
  800db8:	e8 34 ff ff ff       	call   800cf1 <vcprintf>
  800dbd:	83 c4 10             	add    $0x10,%esp
  800dc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dc3:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  800dca:	07 00 00 

	return cnt;
  800dcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dd0:	c9                   	leave  
  800dd1:	c3                   	ret    

00800dd2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800dd2:	55                   	push   %ebp
  800dd3:	89 e5                	mov    %esp,%ebp
  800dd5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800dd8:	e8 b0 16 00 00       	call   80248d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ddd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800de0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800de3:	8b 45 08             	mov    0x8(%ebp),%eax
  800de6:	83 ec 08             	sub    $0x8,%esp
  800de9:	ff 75 f4             	pushl  -0xc(%ebp)
  800dec:	50                   	push   %eax
  800ded:	e8 ff fe ff ff       	call   800cf1 <vcprintf>
  800df2:	83 c4 10             	add    $0x10,%esp
  800df5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800df8:	e8 aa 16 00 00       	call   8024a7 <sys_unlock_cons>
	return cnt;
  800dfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e00:	c9                   	leave  
  800e01:	c3                   	ret    

00800e02 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e02:	55                   	push   %ebp
  800e03:	89 e5                	mov    %esp,%ebp
  800e05:	53                   	push   %ebx
  800e06:	83 ec 14             	sub    $0x14,%esp
  800e09:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800e12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e15:	8b 45 18             	mov    0x18(%ebp),%eax
  800e18:	ba 00 00 00 00       	mov    $0x0,%edx
  800e1d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e20:	77 55                	ja     800e77 <printnum+0x75>
  800e22:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e25:	72 05                	jb     800e2c <printnum+0x2a>
  800e27:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e2a:	77 4b                	ja     800e77 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e2c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e2f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e32:	8b 45 18             	mov    0x18(%ebp),%eax
  800e35:	ba 00 00 00 00       	mov    $0x0,%edx
  800e3a:	52                   	push   %edx
  800e3b:	50                   	push   %eax
  800e3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800e3f:	ff 75 f0             	pushl  -0x10(%ebp)
  800e42:	e8 e5 24 00 00       	call   80332c <__udivdi3>
  800e47:	83 c4 10             	add    $0x10,%esp
  800e4a:	83 ec 04             	sub    $0x4,%esp
  800e4d:	ff 75 20             	pushl  0x20(%ebp)
  800e50:	53                   	push   %ebx
  800e51:	ff 75 18             	pushl  0x18(%ebp)
  800e54:	52                   	push   %edx
  800e55:	50                   	push   %eax
  800e56:	ff 75 0c             	pushl  0xc(%ebp)
  800e59:	ff 75 08             	pushl  0x8(%ebp)
  800e5c:	e8 a1 ff ff ff       	call   800e02 <printnum>
  800e61:	83 c4 20             	add    $0x20,%esp
  800e64:	eb 1a                	jmp    800e80 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e66:	83 ec 08             	sub    $0x8,%esp
  800e69:	ff 75 0c             	pushl  0xc(%ebp)
  800e6c:	ff 75 20             	pushl  0x20(%ebp)
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	ff d0                	call   *%eax
  800e74:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e77:	ff 4d 1c             	decl   0x1c(%ebp)
  800e7a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e7e:	7f e6                	jg     800e66 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e80:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e83:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e8e:	53                   	push   %ebx
  800e8f:	51                   	push   %ecx
  800e90:	52                   	push   %edx
  800e91:	50                   	push   %eax
  800e92:	e8 a5 25 00 00       	call   80343c <__umoddi3>
  800e97:	83 c4 10             	add    $0x10,%esp
  800e9a:	05 d4 3a 80 00       	add    $0x803ad4,%eax
  800e9f:	8a 00                	mov    (%eax),%al
  800ea1:	0f be c0             	movsbl %al,%eax
  800ea4:	83 ec 08             	sub    $0x8,%esp
  800ea7:	ff 75 0c             	pushl  0xc(%ebp)
  800eaa:	50                   	push   %eax
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	ff d0                	call   *%eax
  800eb0:	83 c4 10             	add    $0x10,%esp
}
  800eb3:	90                   	nop
  800eb4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eb7:	c9                   	leave  
  800eb8:	c3                   	ret    

00800eb9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800eb9:	55                   	push   %ebp
  800eba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ebc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ec0:	7e 1c                	jle    800ede <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	8b 00                	mov    (%eax),%eax
  800ec7:	8d 50 08             	lea    0x8(%eax),%edx
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	89 10                	mov    %edx,(%eax)
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	8b 00                	mov    (%eax),%eax
  800ed4:	83 e8 08             	sub    $0x8,%eax
  800ed7:	8b 50 04             	mov    0x4(%eax),%edx
  800eda:	8b 00                	mov    (%eax),%eax
  800edc:	eb 40                	jmp    800f1e <getuint+0x65>
	else if (lflag)
  800ede:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ee2:	74 1e                	je     800f02 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ee4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee7:	8b 00                	mov    (%eax),%eax
  800ee9:	8d 50 04             	lea    0x4(%eax),%edx
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	89 10                	mov    %edx,(%eax)
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8b 00                	mov    (%eax),%eax
  800ef6:	83 e8 04             	sub    $0x4,%eax
  800ef9:	8b 00                	mov    (%eax),%eax
  800efb:	ba 00 00 00 00       	mov    $0x0,%edx
  800f00:	eb 1c                	jmp    800f1e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8b 00                	mov    (%eax),%eax
  800f07:	8d 50 04             	lea    0x4(%eax),%edx
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	89 10                	mov    %edx,(%eax)
  800f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f12:	8b 00                	mov    (%eax),%eax
  800f14:	83 e8 04             	sub    $0x4,%eax
  800f17:	8b 00                	mov    (%eax),%eax
  800f19:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f1e:	5d                   	pop    %ebp
  800f1f:	c3                   	ret    

00800f20 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f20:	55                   	push   %ebp
  800f21:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f23:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f27:	7e 1c                	jle    800f45 <getint+0x25>
		return va_arg(*ap, long long);
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	8b 00                	mov    (%eax),%eax
  800f2e:	8d 50 08             	lea    0x8(%eax),%edx
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	89 10                	mov    %edx,(%eax)
  800f36:	8b 45 08             	mov    0x8(%ebp),%eax
  800f39:	8b 00                	mov    (%eax),%eax
  800f3b:	83 e8 08             	sub    $0x8,%eax
  800f3e:	8b 50 04             	mov    0x4(%eax),%edx
  800f41:	8b 00                	mov    (%eax),%eax
  800f43:	eb 38                	jmp    800f7d <getint+0x5d>
	else if (lflag)
  800f45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f49:	74 1a                	je     800f65 <getint+0x45>
		return va_arg(*ap, long);
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8b 00                	mov    (%eax),%eax
  800f50:	8d 50 04             	lea    0x4(%eax),%edx
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	89 10                	mov    %edx,(%eax)
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	8b 00                	mov    (%eax),%eax
  800f5d:	83 e8 04             	sub    $0x4,%eax
  800f60:	8b 00                	mov    (%eax),%eax
  800f62:	99                   	cltd   
  800f63:	eb 18                	jmp    800f7d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	8b 00                	mov    (%eax),%eax
  800f6a:	8d 50 04             	lea    0x4(%eax),%edx
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	89 10                	mov    %edx,(%eax)
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8b 00                	mov    (%eax),%eax
  800f77:	83 e8 04             	sub    $0x4,%eax
  800f7a:	8b 00                	mov    (%eax),%eax
  800f7c:	99                   	cltd   
}
  800f7d:	5d                   	pop    %ebp
  800f7e:	c3                   	ret    

00800f7f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f7f:	55                   	push   %ebp
  800f80:	89 e5                	mov    %esp,%ebp
  800f82:	56                   	push   %esi
  800f83:	53                   	push   %ebx
  800f84:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f87:	eb 17                	jmp    800fa0 <vprintfmt+0x21>
			if (ch == '\0')
  800f89:	85 db                	test   %ebx,%ebx
  800f8b:	0f 84 c1 03 00 00    	je     801352 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f91:	83 ec 08             	sub    $0x8,%esp
  800f94:	ff 75 0c             	pushl  0xc(%ebp)
  800f97:	53                   	push   %ebx
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	ff d0                	call   *%eax
  800f9d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fa0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa3:	8d 50 01             	lea    0x1(%eax),%edx
  800fa6:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	0f b6 d8             	movzbl %al,%ebx
  800fae:	83 fb 25             	cmp    $0x25,%ebx
  800fb1:	75 d6                	jne    800f89 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fb3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fb7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fbe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fc5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fcc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fd3:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd6:	8d 50 01             	lea    0x1(%eax),%edx
  800fd9:	89 55 10             	mov    %edx,0x10(%ebp)
  800fdc:	8a 00                	mov    (%eax),%al
  800fde:	0f b6 d8             	movzbl %al,%ebx
  800fe1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fe4:	83 f8 5b             	cmp    $0x5b,%eax
  800fe7:	0f 87 3d 03 00 00    	ja     80132a <vprintfmt+0x3ab>
  800fed:	8b 04 85 f8 3a 80 00 	mov    0x803af8(,%eax,4),%eax
  800ff4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ff6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ffa:	eb d7                	jmp    800fd3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ffc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801000:	eb d1                	jmp    800fd3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801002:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801009:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80100c:	89 d0                	mov    %edx,%eax
  80100e:	c1 e0 02             	shl    $0x2,%eax
  801011:	01 d0                	add    %edx,%eax
  801013:	01 c0                	add    %eax,%eax
  801015:	01 d8                	add    %ebx,%eax
  801017:	83 e8 30             	sub    $0x30,%eax
  80101a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80101d:	8b 45 10             	mov    0x10(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801025:	83 fb 2f             	cmp    $0x2f,%ebx
  801028:	7e 3e                	jle    801068 <vprintfmt+0xe9>
  80102a:	83 fb 39             	cmp    $0x39,%ebx
  80102d:	7f 39                	jg     801068 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80102f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801032:	eb d5                	jmp    801009 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  801034:	8b 45 14             	mov    0x14(%ebp),%eax
  801037:	83 c0 04             	add    $0x4,%eax
  80103a:	89 45 14             	mov    %eax,0x14(%ebp)
  80103d:	8b 45 14             	mov    0x14(%ebp),%eax
  801040:	83 e8 04             	sub    $0x4,%eax
  801043:	8b 00                	mov    (%eax),%eax
  801045:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801048:	eb 1f                	jmp    801069 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80104a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80104e:	79 83                	jns    800fd3 <vprintfmt+0x54>
				width = 0;
  801050:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801057:	e9 77 ff ff ff       	jmp    800fd3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80105c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801063:	e9 6b ff ff ff       	jmp    800fd3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801068:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801069:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106d:	0f 89 60 ff ff ff    	jns    800fd3 <vprintfmt+0x54>
				width = precision, precision = -1;
  801073:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801076:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801079:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801080:	e9 4e ff ff ff       	jmp    800fd3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801085:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801088:	e9 46 ff ff ff       	jmp    800fd3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80108d:	8b 45 14             	mov    0x14(%ebp),%eax
  801090:	83 c0 04             	add    $0x4,%eax
  801093:	89 45 14             	mov    %eax,0x14(%ebp)
  801096:	8b 45 14             	mov    0x14(%ebp),%eax
  801099:	83 e8 04             	sub    $0x4,%eax
  80109c:	8b 00                	mov    (%eax),%eax
  80109e:	83 ec 08             	sub    $0x8,%esp
  8010a1:	ff 75 0c             	pushl  0xc(%ebp)
  8010a4:	50                   	push   %eax
  8010a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a8:	ff d0                	call   *%eax
  8010aa:	83 c4 10             	add    $0x10,%esp
			break;
  8010ad:	e9 9b 02 00 00       	jmp    80134d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b5:	83 c0 04             	add    $0x4,%eax
  8010b8:	89 45 14             	mov    %eax,0x14(%ebp)
  8010bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8010be:	83 e8 04             	sub    $0x4,%eax
  8010c1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010c3:	85 db                	test   %ebx,%ebx
  8010c5:	79 02                	jns    8010c9 <vprintfmt+0x14a>
				err = -err;
  8010c7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010c9:	83 fb 64             	cmp    $0x64,%ebx
  8010cc:	7f 0b                	jg     8010d9 <vprintfmt+0x15a>
  8010ce:	8b 34 9d 40 39 80 00 	mov    0x803940(,%ebx,4),%esi
  8010d5:	85 f6                	test   %esi,%esi
  8010d7:	75 19                	jne    8010f2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010d9:	53                   	push   %ebx
  8010da:	68 e5 3a 80 00       	push   $0x803ae5
  8010df:	ff 75 0c             	pushl  0xc(%ebp)
  8010e2:	ff 75 08             	pushl  0x8(%ebp)
  8010e5:	e8 70 02 00 00       	call   80135a <printfmt>
  8010ea:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8010ed:	e9 5b 02 00 00       	jmp    80134d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010f2:	56                   	push   %esi
  8010f3:	68 ee 3a 80 00       	push   $0x803aee
  8010f8:	ff 75 0c             	pushl  0xc(%ebp)
  8010fb:	ff 75 08             	pushl  0x8(%ebp)
  8010fe:	e8 57 02 00 00       	call   80135a <printfmt>
  801103:	83 c4 10             	add    $0x10,%esp
			break;
  801106:	e9 42 02 00 00       	jmp    80134d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80110b:	8b 45 14             	mov    0x14(%ebp),%eax
  80110e:	83 c0 04             	add    $0x4,%eax
  801111:	89 45 14             	mov    %eax,0x14(%ebp)
  801114:	8b 45 14             	mov    0x14(%ebp),%eax
  801117:	83 e8 04             	sub    $0x4,%eax
  80111a:	8b 30                	mov    (%eax),%esi
  80111c:	85 f6                	test   %esi,%esi
  80111e:	75 05                	jne    801125 <vprintfmt+0x1a6>
				p = "(null)";
  801120:	be f1 3a 80 00       	mov    $0x803af1,%esi
			if (width > 0 && padc != '-')
  801125:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801129:	7e 6d                	jle    801198 <vprintfmt+0x219>
  80112b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80112f:	74 67                	je     801198 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801131:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801134:	83 ec 08             	sub    $0x8,%esp
  801137:	50                   	push   %eax
  801138:	56                   	push   %esi
  801139:	e8 1e 03 00 00       	call   80145c <strnlen>
  80113e:	83 c4 10             	add    $0x10,%esp
  801141:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801144:	eb 16                	jmp    80115c <vprintfmt+0x1dd>
					putch(padc, putdat);
  801146:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	ff 75 0c             	pushl  0xc(%ebp)
  801150:	50                   	push   %eax
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	ff d0                	call   *%eax
  801156:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801159:	ff 4d e4             	decl   -0x1c(%ebp)
  80115c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801160:	7f e4                	jg     801146 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801162:	eb 34                	jmp    801198 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801164:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801168:	74 1c                	je     801186 <vprintfmt+0x207>
  80116a:	83 fb 1f             	cmp    $0x1f,%ebx
  80116d:	7e 05                	jle    801174 <vprintfmt+0x1f5>
  80116f:	83 fb 7e             	cmp    $0x7e,%ebx
  801172:	7e 12                	jle    801186 <vprintfmt+0x207>
					putch('?', putdat);
  801174:	83 ec 08             	sub    $0x8,%esp
  801177:	ff 75 0c             	pushl  0xc(%ebp)
  80117a:	6a 3f                	push   $0x3f
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	ff d0                	call   *%eax
  801181:	83 c4 10             	add    $0x10,%esp
  801184:	eb 0f                	jmp    801195 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801186:	83 ec 08             	sub    $0x8,%esp
  801189:	ff 75 0c             	pushl  0xc(%ebp)
  80118c:	53                   	push   %ebx
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	ff d0                	call   *%eax
  801192:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801195:	ff 4d e4             	decl   -0x1c(%ebp)
  801198:	89 f0                	mov    %esi,%eax
  80119a:	8d 70 01             	lea    0x1(%eax),%esi
  80119d:	8a 00                	mov    (%eax),%al
  80119f:	0f be d8             	movsbl %al,%ebx
  8011a2:	85 db                	test   %ebx,%ebx
  8011a4:	74 24                	je     8011ca <vprintfmt+0x24b>
  8011a6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011aa:	78 b8                	js     801164 <vprintfmt+0x1e5>
  8011ac:	ff 4d e0             	decl   -0x20(%ebp)
  8011af:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011b3:	79 af                	jns    801164 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011b5:	eb 13                	jmp    8011ca <vprintfmt+0x24b>
				putch(' ', putdat);
  8011b7:	83 ec 08             	sub    $0x8,%esp
  8011ba:	ff 75 0c             	pushl  0xc(%ebp)
  8011bd:	6a 20                	push   $0x20
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	ff d0                	call   *%eax
  8011c4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011c7:	ff 4d e4             	decl   -0x1c(%ebp)
  8011ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011ce:	7f e7                	jg     8011b7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011d0:	e9 78 01 00 00       	jmp    80134d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011d5:	83 ec 08             	sub    $0x8,%esp
  8011d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8011db:	8d 45 14             	lea    0x14(%ebp),%eax
  8011de:	50                   	push   %eax
  8011df:	e8 3c fd ff ff       	call   800f20 <getint>
  8011e4:	83 c4 10             	add    $0x10,%esp
  8011e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8011ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011f3:	85 d2                	test   %edx,%edx
  8011f5:	79 23                	jns    80121a <vprintfmt+0x29b>
				putch('-', putdat);
  8011f7:	83 ec 08             	sub    $0x8,%esp
  8011fa:	ff 75 0c             	pushl  0xc(%ebp)
  8011fd:	6a 2d                	push   $0x2d
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	ff d0                	call   *%eax
  801204:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801207:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80120d:	f7 d8                	neg    %eax
  80120f:	83 d2 00             	adc    $0x0,%edx
  801212:	f7 da                	neg    %edx
  801214:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801217:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80121a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801221:	e9 bc 00 00 00       	jmp    8012e2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801226:	83 ec 08             	sub    $0x8,%esp
  801229:	ff 75 e8             	pushl  -0x18(%ebp)
  80122c:	8d 45 14             	lea    0x14(%ebp),%eax
  80122f:	50                   	push   %eax
  801230:	e8 84 fc ff ff       	call   800eb9 <getuint>
  801235:	83 c4 10             	add    $0x10,%esp
  801238:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80123b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80123e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801245:	e9 98 00 00 00       	jmp    8012e2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80124a:	83 ec 08             	sub    $0x8,%esp
  80124d:	ff 75 0c             	pushl  0xc(%ebp)
  801250:	6a 58                	push   $0x58
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	ff d0                	call   *%eax
  801257:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80125a:	83 ec 08             	sub    $0x8,%esp
  80125d:	ff 75 0c             	pushl  0xc(%ebp)
  801260:	6a 58                	push   $0x58
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	ff d0                	call   *%eax
  801267:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80126a:	83 ec 08             	sub    $0x8,%esp
  80126d:	ff 75 0c             	pushl  0xc(%ebp)
  801270:	6a 58                	push   $0x58
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	ff d0                	call   *%eax
  801277:	83 c4 10             	add    $0x10,%esp
			break;
  80127a:	e9 ce 00 00 00       	jmp    80134d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80127f:	83 ec 08             	sub    $0x8,%esp
  801282:	ff 75 0c             	pushl  0xc(%ebp)
  801285:	6a 30                	push   $0x30
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	ff d0                	call   *%eax
  80128c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80128f:	83 ec 08             	sub    $0x8,%esp
  801292:	ff 75 0c             	pushl  0xc(%ebp)
  801295:	6a 78                	push   $0x78
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	ff d0                	call   *%eax
  80129c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80129f:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a2:	83 c0 04             	add    $0x4,%eax
  8012a5:	89 45 14             	mov    %eax,0x14(%ebp)
  8012a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8012ab:	83 e8 04             	sub    $0x4,%eax
  8012ae:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012b3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012ba:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012c1:	eb 1f                	jmp    8012e2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012c3:	83 ec 08             	sub    $0x8,%esp
  8012c6:	ff 75 e8             	pushl  -0x18(%ebp)
  8012c9:	8d 45 14             	lea    0x14(%ebp),%eax
  8012cc:	50                   	push   %eax
  8012cd:	e8 e7 fb ff ff       	call   800eb9 <getuint>
  8012d2:	83 c4 10             	add    $0x10,%esp
  8012d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012db:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012e2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012e9:	83 ec 04             	sub    $0x4,%esp
  8012ec:	52                   	push   %edx
  8012ed:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012f0:	50                   	push   %eax
  8012f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8012f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8012f7:	ff 75 0c             	pushl  0xc(%ebp)
  8012fa:	ff 75 08             	pushl  0x8(%ebp)
  8012fd:	e8 00 fb ff ff       	call   800e02 <printnum>
  801302:	83 c4 20             	add    $0x20,%esp
			break;
  801305:	eb 46                	jmp    80134d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801307:	83 ec 08             	sub    $0x8,%esp
  80130a:	ff 75 0c             	pushl  0xc(%ebp)
  80130d:	53                   	push   %ebx
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	ff d0                	call   *%eax
  801313:	83 c4 10             	add    $0x10,%esp
			break;
  801316:	eb 35                	jmp    80134d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801318:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80131f:	eb 2c                	jmp    80134d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801321:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801328:	eb 23                	jmp    80134d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80132a:	83 ec 08             	sub    $0x8,%esp
  80132d:	ff 75 0c             	pushl  0xc(%ebp)
  801330:	6a 25                	push   $0x25
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	ff d0                	call   *%eax
  801337:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80133a:	ff 4d 10             	decl   0x10(%ebp)
  80133d:	eb 03                	jmp    801342 <vprintfmt+0x3c3>
  80133f:	ff 4d 10             	decl   0x10(%ebp)
  801342:	8b 45 10             	mov    0x10(%ebp),%eax
  801345:	48                   	dec    %eax
  801346:	8a 00                	mov    (%eax),%al
  801348:	3c 25                	cmp    $0x25,%al
  80134a:	75 f3                	jne    80133f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80134c:	90                   	nop
		}
	}
  80134d:	e9 35 fc ff ff       	jmp    800f87 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801352:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801353:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801356:	5b                   	pop    %ebx
  801357:	5e                   	pop    %esi
  801358:	5d                   	pop    %ebp
  801359:	c3                   	ret    

0080135a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80135a:	55                   	push   %ebp
  80135b:	89 e5                	mov    %esp,%ebp
  80135d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801360:	8d 45 10             	lea    0x10(%ebp),%eax
  801363:	83 c0 04             	add    $0x4,%eax
  801366:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801369:	8b 45 10             	mov    0x10(%ebp),%eax
  80136c:	ff 75 f4             	pushl  -0xc(%ebp)
  80136f:	50                   	push   %eax
  801370:	ff 75 0c             	pushl  0xc(%ebp)
  801373:	ff 75 08             	pushl  0x8(%ebp)
  801376:	e8 04 fc ff ff       	call   800f7f <vprintfmt>
  80137b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80137e:	90                   	nop
  80137f:	c9                   	leave  
  801380:	c3                   	ret    

00801381 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801384:	8b 45 0c             	mov    0xc(%ebp),%eax
  801387:	8b 40 08             	mov    0x8(%eax),%eax
  80138a:	8d 50 01             	lea    0x1(%eax),%edx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801393:	8b 45 0c             	mov    0xc(%ebp),%eax
  801396:	8b 10                	mov    (%eax),%edx
  801398:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139b:	8b 40 04             	mov    0x4(%eax),%eax
  80139e:	39 c2                	cmp    %eax,%edx
  8013a0:	73 12                	jae    8013b4 <sprintputch+0x33>
		*b->buf++ = ch;
  8013a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a5:	8b 00                	mov    (%eax),%eax
  8013a7:	8d 48 01             	lea    0x1(%eax),%ecx
  8013aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ad:	89 0a                	mov    %ecx,(%edx)
  8013af:	8b 55 08             	mov    0x8(%ebp),%edx
  8013b2:	88 10                	mov    %dl,(%eax)
}
  8013b4:	90                   	nop
  8013b5:	5d                   	pop    %ebp
  8013b6:	c3                   	ret    

008013b7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013b7:	55                   	push   %ebp
  8013b8:	89 e5                	mov    %esp,%ebp
  8013ba:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	01 d0                	add    %edx,%eax
  8013ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013d1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013dc:	74 06                	je     8013e4 <vsnprintf+0x2d>
  8013de:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e2:	7f 07                	jg     8013eb <vsnprintf+0x34>
		return -E_INVAL;
  8013e4:	b8 03 00 00 00       	mov    $0x3,%eax
  8013e9:	eb 20                	jmp    80140b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8013eb:	ff 75 14             	pushl  0x14(%ebp)
  8013ee:	ff 75 10             	pushl  0x10(%ebp)
  8013f1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013f4:	50                   	push   %eax
  8013f5:	68 81 13 80 00       	push   $0x801381
  8013fa:	e8 80 fb ff ff       	call   800f7f <vprintfmt>
  8013ff:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801402:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801405:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801408:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80140b:	c9                   	leave  
  80140c:	c3                   	ret    

0080140d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80140d:	55                   	push   %ebp
  80140e:	89 e5                	mov    %esp,%ebp
  801410:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801413:	8d 45 10             	lea    0x10(%ebp),%eax
  801416:	83 c0 04             	add    $0x4,%eax
  801419:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80141c:	8b 45 10             	mov    0x10(%ebp),%eax
  80141f:	ff 75 f4             	pushl  -0xc(%ebp)
  801422:	50                   	push   %eax
  801423:	ff 75 0c             	pushl  0xc(%ebp)
  801426:	ff 75 08             	pushl  0x8(%ebp)
  801429:	e8 89 ff ff ff       	call   8013b7 <vsnprintf>
  80142e:	83 c4 10             	add    $0x10,%esp
  801431:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801434:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801437:	c9                   	leave  
  801438:	c3                   	ret    

00801439 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801439:	55                   	push   %ebp
  80143a:	89 e5                	mov    %esp,%ebp
  80143c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80143f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801446:	eb 06                	jmp    80144e <strlen+0x15>
		n++;
  801448:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80144b:	ff 45 08             	incl   0x8(%ebp)
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	8a 00                	mov    (%eax),%al
  801453:	84 c0                	test   %al,%al
  801455:	75 f1                	jne    801448 <strlen+0xf>
		n++;
	return n;
  801457:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
  80145f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801462:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801469:	eb 09                	jmp    801474 <strnlen+0x18>
		n++;
  80146b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80146e:	ff 45 08             	incl   0x8(%ebp)
  801471:	ff 4d 0c             	decl   0xc(%ebp)
  801474:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801478:	74 09                	je     801483 <strnlen+0x27>
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8a 00                	mov    (%eax),%al
  80147f:	84 c0                	test   %al,%al
  801481:	75 e8                	jne    80146b <strnlen+0xf>
		n++;
	return n;
  801483:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801486:	c9                   	leave  
  801487:	c3                   	ret    

00801488 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801488:	55                   	push   %ebp
  801489:	89 e5                	mov    %esp,%ebp
  80148b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80148e:	8b 45 08             	mov    0x8(%ebp),%eax
  801491:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801494:	90                   	nop
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8d 50 01             	lea    0x1(%eax),%edx
  80149b:	89 55 08             	mov    %edx,0x8(%ebp)
  80149e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014a4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014a7:	8a 12                	mov    (%edx),%dl
  8014a9:	88 10                	mov    %dl,(%eax)
  8014ab:	8a 00                	mov    (%eax),%al
  8014ad:	84 c0                	test   %al,%al
  8014af:	75 e4                	jne    801495 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014b4:	c9                   	leave  
  8014b5:	c3                   	ret    

008014b6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014b6:	55                   	push   %ebp
  8014b7:	89 e5                	mov    %esp,%ebp
  8014b9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c9:	eb 1f                	jmp    8014ea <strncpy+0x34>
		*dst++ = *src;
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8d 50 01             	lea    0x1(%eax),%edx
  8014d1:	89 55 08             	mov    %edx,0x8(%ebp)
  8014d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d7:	8a 12                	mov    (%edx),%dl
  8014d9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014de:	8a 00                	mov    (%eax),%al
  8014e0:	84 c0                	test   %al,%al
  8014e2:	74 03                	je     8014e7 <strncpy+0x31>
			src++;
  8014e4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014e7:	ff 45 fc             	incl   -0x4(%ebp)
  8014ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014f0:	72 d9                	jb     8014cb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014f5:	c9                   	leave  
  8014f6:	c3                   	ret    

008014f7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014f7:	55                   	push   %ebp
  8014f8:	89 e5                	mov    %esp,%ebp
  8014fa:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801503:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801507:	74 30                	je     801539 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801509:	eb 16                	jmp    801521 <strlcpy+0x2a>
			*dst++ = *src++;
  80150b:	8b 45 08             	mov    0x8(%ebp),%eax
  80150e:	8d 50 01             	lea    0x1(%eax),%edx
  801511:	89 55 08             	mov    %edx,0x8(%ebp)
  801514:	8b 55 0c             	mov    0xc(%ebp),%edx
  801517:	8d 4a 01             	lea    0x1(%edx),%ecx
  80151a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80151d:	8a 12                	mov    (%edx),%dl
  80151f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801521:	ff 4d 10             	decl   0x10(%ebp)
  801524:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801528:	74 09                	je     801533 <strlcpy+0x3c>
  80152a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152d:	8a 00                	mov    (%eax),%al
  80152f:	84 c0                	test   %al,%al
  801531:	75 d8                	jne    80150b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801539:	8b 55 08             	mov    0x8(%ebp),%edx
  80153c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153f:	29 c2                	sub    %eax,%edx
  801541:	89 d0                	mov    %edx,%eax
}
  801543:	c9                   	leave  
  801544:	c3                   	ret    

00801545 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801545:	55                   	push   %ebp
  801546:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801548:	eb 06                	jmp    801550 <strcmp+0xb>
		p++, q++;
  80154a:	ff 45 08             	incl   0x8(%ebp)
  80154d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	8a 00                	mov    (%eax),%al
  801555:	84 c0                	test   %al,%al
  801557:	74 0e                	je     801567 <strcmp+0x22>
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	8a 10                	mov    (%eax),%dl
  80155e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801561:	8a 00                	mov    (%eax),%al
  801563:	38 c2                	cmp    %al,%dl
  801565:	74 e3                	je     80154a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	8a 00                	mov    (%eax),%al
  80156c:	0f b6 d0             	movzbl %al,%edx
  80156f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801572:	8a 00                	mov    (%eax),%al
  801574:	0f b6 c0             	movzbl %al,%eax
  801577:	29 c2                	sub    %eax,%edx
  801579:	89 d0                	mov    %edx,%eax
}
  80157b:	5d                   	pop    %ebp
  80157c:	c3                   	ret    

0080157d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80157d:	55                   	push   %ebp
  80157e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801580:	eb 09                	jmp    80158b <strncmp+0xe>
		n--, p++, q++;
  801582:	ff 4d 10             	decl   0x10(%ebp)
  801585:	ff 45 08             	incl   0x8(%ebp)
  801588:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80158b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80158f:	74 17                	je     8015a8 <strncmp+0x2b>
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	8a 00                	mov    (%eax),%al
  801596:	84 c0                	test   %al,%al
  801598:	74 0e                	je     8015a8 <strncmp+0x2b>
  80159a:	8b 45 08             	mov    0x8(%ebp),%eax
  80159d:	8a 10                	mov    (%eax),%dl
  80159f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a2:	8a 00                	mov    (%eax),%al
  8015a4:	38 c2                	cmp    %al,%dl
  8015a6:	74 da                	je     801582 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015a8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015ac:	75 07                	jne    8015b5 <strncmp+0x38>
		return 0;
  8015ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b3:	eb 14                	jmp    8015c9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b8:	8a 00                	mov    (%eax),%al
  8015ba:	0f b6 d0             	movzbl %al,%edx
  8015bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c0:	8a 00                	mov    (%eax),%al
  8015c2:	0f b6 c0             	movzbl %al,%eax
  8015c5:	29 c2                	sub    %eax,%edx
  8015c7:	89 d0                	mov    %edx,%eax
}
  8015c9:	5d                   	pop    %ebp
  8015ca:	c3                   	ret    

008015cb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015cb:	55                   	push   %ebp
  8015cc:	89 e5                	mov    %esp,%ebp
  8015ce:	83 ec 04             	sub    $0x4,%esp
  8015d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015d7:	eb 12                	jmp    8015eb <strchr+0x20>
		if (*s == c)
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015e1:	75 05                	jne    8015e8 <strchr+0x1d>
			return (char *) s;
  8015e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e6:	eb 11                	jmp    8015f9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015e8:	ff 45 08             	incl   0x8(%ebp)
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ee:	8a 00                	mov    (%eax),%al
  8015f0:	84 c0                	test   %al,%al
  8015f2:	75 e5                	jne    8015d9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015f4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015f9:	c9                   	leave  
  8015fa:	c3                   	ret    

008015fb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015fb:	55                   	push   %ebp
  8015fc:	89 e5                	mov    %esp,%ebp
  8015fe:	83 ec 04             	sub    $0x4,%esp
  801601:	8b 45 0c             	mov    0xc(%ebp),%eax
  801604:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801607:	eb 0d                	jmp    801616 <strfind+0x1b>
		if (*s == c)
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	8a 00                	mov    (%eax),%al
  80160e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801611:	74 0e                	je     801621 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801613:	ff 45 08             	incl   0x8(%ebp)
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	8a 00                	mov    (%eax),%al
  80161b:	84 c0                	test   %al,%al
  80161d:	75 ea                	jne    801609 <strfind+0xe>
  80161f:	eb 01                	jmp    801622 <strfind+0x27>
		if (*s == c)
			break;
  801621:	90                   	nop
	return (char *) s;
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801625:	c9                   	leave  
  801626:	c3                   	ret    

00801627 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
  80162a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80162d:	8b 45 08             	mov    0x8(%ebp),%eax
  801630:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801633:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801637:	76 63                	jbe    80169c <memset+0x75>
		uint64 data_block = c;
  801639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80163c:	99                   	cltd   
  80163d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801640:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801643:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801646:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801649:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80164d:	c1 e0 08             	shl    $0x8,%eax
  801650:	09 45 f0             	or     %eax,-0x10(%ebp)
  801653:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801656:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801659:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80165c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801660:	c1 e0 10             	shl    $0x10,%eax
  801663:	09 45 f0             	or     %eax,-0x10(%ebp)
  801666:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801669:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80166c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80166f:	89 c2                	mov    %eax,%edx
  801671:	b8 00 00 00 00       	mov    $0x0,%eax
  801676:	09 45 f0             	or     %eax,-0x10(%ebp)
  801679:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80167c:	eb 18                	jmp    801696 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80167e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801681:	8d 41 08             	lea    0x8(%ecx),%eax
  801684:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801687:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80168d:	89 01                	mov    %eax,(%ecx)
  80168f:	89 51 04             	mov    %edx,0x4(%ecx)
  801692:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801696:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80169a:	77 e2                	ja     80167e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80169c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a0:	74 23                	je     8016c5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016a8:	eb 0e                	jmp    8016b8 <memset+0x91>
			*p8++ = (uint8)c;
  8016aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ad:	8d 50 01             	lea    0x1(%eax),%edx
  8016b0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016be:	89 55 10             	mov    %edx,0x10(%ebp)
  8016c1:	85 c0                	test   %eax,%eax
  8016c3:	75 e5                	jne    8016aa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016c8:	c9                   	leave  
  8016c9:	c3                   	ret    

008016ca <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
  8016cd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016dc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016e0:	76 24                	jbe    801706 <memcpy+0x3c>
		while(n >= 8){
  8016e2:	eb 1c                	jmp    801700 <memcpy+0x36>
			*d64 = *s64;
  8016e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016e7:	8b 50 04             	mov    0x4(%eax),%edx
  8016ea:	8b 00                	mov    (%eax),%eax
  8016ec:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016ef:	89 01                	mov    %eax,(%ecx)
  8016f1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016f4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016f8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016fc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801700:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801704:	77 de                	ja     8016e4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801706:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170a:	74 31                	je     80173d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80170c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801712:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801715:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801718:	eb 16                	jmp    801730 <memcpy+0x66>
			*d8++ = *s8++;
  80171a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80171d:	8d 50 01             	lea    0x1(%eax),%edx
  801720:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801723:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801726:	8d 4a 01             	lea    0x1(%edx),%ecx
  801729:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80172c:	8a 12                	mov    (%edx),%dl
  80172e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801730:	8b 45 10             	mov    0x10(%ebp),%eax
  801733:	8d 50 ff             	lea    -0x1(%eax),%edx
  801736:	89 55 10             	mov    %edx,0x10(%ebp)
  801739:	85 c0                	test   %eax,%eax
  80173b:	75 dd                	jne    80171a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80173d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801740:	c9                   	leave  
  801741:	c3                   	ret    

00801742 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801742:	55                   	push   %ebp
  801743:	89 e5                	mov    %esp,%ebp
  801745:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801754:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801757:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175a:	73 50                	jae    8017ac <memmove+0x6a>
  80175c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80175f:	8b 45 10             	mov    0x10(%ebp),%eax
  801762:	01 d0                	add    %edx,%eax
  801764:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801767:	76 43                	jbe    8017ac <memmove+0x6a>
		s += n;
  801769:	8b 45 10             	mov    0x10(%ebp),%eax
  80176c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80176f:	8b 45 10             	mov    0x10(%ebp),%eax
  801772:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801775:	eb 10                	jmp    801787 <memmove+0x45>
			*--d = *--s;
  801777:	ff 4d f8             	decl   -0x8(%ebp)
  80177a:	ff 4d fc             	decl   -0x4(%ebp)
  80177d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801780:	8a 10                	mov    (%eax),%dl
  801782:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801785:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801787:	8b 45 10             	mov    0x10(%ebp),%eax
  80178a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80178d:	89 55 10             	mov    %edx,0x10(%ebp)
  801790:	85 c0                	test   %eax,%eax
  801792:	75 e3                	jne    801777 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801794:	eb 23                	jmp    8017b9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801796:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801799:	8d 50 01             	lea    0x1(%eax),%edx
  80179c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80179f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017a5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017a8:	8a 12                	mov    (%edx),%dl
  8017aa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8017af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8017b5:	85 c0                	test   %eax,%eax
  8017b7:	75 dd                	jne    801796 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017bc:	c9                   	leave  
  8017bd:	c3                   	ret    

008017be <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017be:	55                   	push   %ebp
  8017bf:	89 e5                	mov    %esp,%ebp
  8017c1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017cd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017d0:	eb 2a                	jmp    8017fc <memcmp+0x3e>
		if (*s1 != *s2)
  8017d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d5:	8a 10                	mov    (%eax),%dl
  8017d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017da:	8a 00                	mov    (%eax),%al
  8017dc:	38 c2                	cmp    %al,%dl
  8017de:	74 16                	je     8017f6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017e3:	8a 00                	mov    (%eax),%al
  8017e5:	0f b6 d0             	movzbl %al,%edx
  8017e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017eb:	8a 00                	mov    (%eax),%al
  8017ed:	0f b6 c0             	movzbl %al,%eax
  8017f0:	29 c2                	sub    %eax,%edx
  8017f2:	89 d0                	mov    %edx,%eax
  8017f4:	eb 18                	jmp    80180e <memcmp+0x50>
		s1++, s2++;
  8017f6:	ff 45 fc             	incl   -0x4(%ebp)
  8017f9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  801802:	89 55 10             	mov    %edx,0x10(%ebp)
  801805:	85 c0                	test   %eax,%eax
  801807:	75 c9                	jne    8017d2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801809:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80180e:	c9                   	leave  
  80180f:	c3                   	ret    

00801810 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801810:	55                   	push   %ebp
  801811:	89 e5                	mov    %esp,%ebp
  801813:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801816:	8b 55 08             	mov    0x8(%ebp),%edx
  801819:	8b 45 10             	mov    0x10(%ebp),%eax
  80181c:	01 d0                	add    %edx,%eax
  80181e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801821:	eb 15                	jmp    801838 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801823:	8b 45 08             	mov    0x8(%ebp),%eax
  801826:	8a 00                	mov    (%eax),%al
  801828:	0f b6 d0             	movzbl %al,%edx
  80182b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182e:	0f b6 c0             	movzbl %al,%eax
  801831:	39 c2                	cmp    %eax,%edx
  801833:	74 0d                	je     801842 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801835:	ff 45 08             	incl   0x8(%ebp)
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80183e:	72 e3                	jb     801823 <memfind+0x13>
  801840:	eb 01                	jmp    801843 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801842:	90                   	nop
	return (void *) s;
  801843:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801846:	c9                   	leave  
  801847:	c3                   	ret    

00801848 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801848:	55                   	push   %ebp
  801849:	89 e5                	mov    %esp,%ebp
  80184b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80184e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801855:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80185c:	eb 03                	jmp    801861 <strtol+0x19>
		s++;
  80185e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801861:	8b 45 08             	mov    0x8(%ebp),%eax
  801864:	8a 00                	mov    (%eax),%al
  801866:	3c 20                	cmp    $0x20,%al
  801868:	74 f4                	je     80185e <strtol+0x16>
  80186a:	8b 45 08             	mov    0x8(%ebp),%eax
  80186d:	8a 00                	mov    (%eax),%al
  80186f:	3c 09                	cmp    $0x9,%al
  801871:	74 eb                	je     80185e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801873:	8b 45 08             	mov    0x8(%ebp),%eax
  801876:	8a 00                	mov    (%eax),%al
  801878:	3c 2b                	cmp    $0x2b,%al
  80187a:	75 05                	jne    801881 <strtol+0x39>
		s++;
  80187c:	ff 45 08             	incl   0x8(%ebp)
  80187f:	eb 13                	jmp    801894 <strtol+0x4c>
	else if (*s == '-')
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 2d                	cmp    $0x2d,%al
  801888:	75 0a                	jne    801894 <strtol+0x4c>
		s++, neg = 1;
  80188a:	ff 45 08             	incl   0x8(%ebp)
  80188d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801894:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801898:	74 06                	je     8018a0 <strtol+0x58>
  80189a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80189e:	75 20                	jne    8018c0 <strtol+0x78>
  8018a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	3c 30                	cmp    $0x30,%al
  8018a7:	75 17                	jne    8018c0 <strtol+0x78>
  8018a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ac:	40                   	inc    %eax
  8018ad:	8a 00                	mov    (%eax),%al
  8018af:	3c 78                	cmp    $0x78,%al
  8018b1:	75 0d                	jne    8018c0 <strtol+0x78>
		s += 2, base = 16;
  8018b3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018b7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018be:	eb 28                	jmp    8018e8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018c0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c4:	75 15                	jne    8018db <strtol+0x93>
  8018c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c9:	8a 00                	mov    (%eax),%al
  8018cb:	3c 30                	cmp    $0x30,%al
  8018cd:	75 0c                	jne    8018db <strtol+0x93>
		s++, base = 8;
  8018cf:	ff 45 08             	incl   0x8(%ebp)
  8018d2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018d9:	eb 0d                	jmp    8018e8 <strtol+0xa0>
	else if (base == 0)
  8018db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018df:	75 07                	jne    8018e8 <strtol+0xa0>
		base = 10;
  8018e1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	8a 00                	mov    (%eax),%al
  8018ed:	3c 2f                	cmp    $0x2f,%al
  8018ef:	7e 19                	jle    80190a <strtol+0xc2>
  8018f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f4:	8a 00                	mov    (%eax),%al
  8018f6:	3c 39                	cmp    $0x39,%al
  8018f8:	7f 10                	jg     80190a <strtol+0xc2>
			dig = *s - '0';
  8018fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fd:	8a 00                	mov    (%eax),%al
  8018ff:	0f be c0             	movsbl %al,%eax
  801902:	83 e8 30             	sub    $0x30,%eax
  801905:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801908:	eb 42                	jmp    80194c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80190a:	8b 45 08             	mov    0x8(%ebp),%eax
  80190d:	8a 00                	mov    (%eax),%al
  80190f:	3c 60                	cmp    $0x60,%al
  801911:	7e 19                	jle    80192c <strtol+0xe4>
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
  801916:	8a 00                	mov    (%eax),%al
  801918:	3c 7a                	cmp    $0x7a,%al
  80191a:	7f 10                	jg     80192c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80191c:	8b 45 08             	mov    0x8(%ebp),%eax
  80191f:	8a 00                	mov    (%eax),%al
  801921:	0f be c0             	movsbl %al,%eax
  801924:	83 e8 57             	sub    $0x57,%eax
  801927:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80192a:	eb 20                	jmp    80194c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80192c:	8b 45 08             	mov    0x8(%ebp),%eax
  80192f:	8a 00                	mov    (%eax),%al
  801931:	3c 40                	cmp    $0x40,%al
  801933:	7e 39                	jle    80196e <strtol+0x126>
  801935:	8b 45 08             	mov    0x8(%ebp),%eax
  801938:	8a 00                	mov    (%eax),%al
  80193a:	3c 5a                	cmp    $0x5a,%al
  80193c:	7f 30                	jg     80196e <strtol+0x126>
			dig = *s - 'A' + 10;
  80193e:	8b 45 08             	mov    0x8(%ebp),%eax
  801941:	8a 00                	mov    (%eax),%al
  801943:	0f be c0             	movsbl %al,%eax
  801946:	83 e8 37             	sub    $0x37,%eax
  801949:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80194c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801952:	7d 19                	jge    80196d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801954:	ff 45 08             	incl   0x8(%ebp)
  801957:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80195e:	89 c2                	mov    %eax,%edx
  801960:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801963:	01 d0                	add    %edx,%eax
  801965:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801968:	e9 7b ff ff ff       	jmp    8018e8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80196d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80196e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801972:	74 08                	je     80197c <strtol+0x134>
		*endptr = (char *) s;
  801974:	8b 45 0c             	mov    0xc(%ebp),%eax
  801977:	8b 55 08             	mov    0x8(%ebp),%edx
  80197a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80197c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801980:	74 07                	je     801989 <strtol+0x141>
  801982:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801985:	f7 d8                	neg    %eax
  801987:	eb 03                	jmp    80198c <strtol+0x144>
  801989:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80198c:	c9                   	leave  
  80198d:	c3                   	ret    

0080198e <ltostr>:

void
ltostr(long value, char *str)
{
  80198e:	55                   	push   %ebp
  80198f:	89 e5                	mov    %esp,%ebp
  801991:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801994:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80199b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019a6:	79 13                	jns    8019bb <ltostr+0x2d>
	{
		neg = 1;
  8019a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019b5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019b8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019be:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019c3:	99                   	cltd   
  8019c4:	f7 f9                	idiv   %ecx
  8019c6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019cc:	8d 50 01             	lea    0x1(%eax),%edx
  8019cf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019d2:	89 c2                	mov    %eax,%edx
  8019d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d7:	01 d0                	add    %edx,%eax
  8019d9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019dc:	83 c2 30             	add    $0x30,%edx
  8019df:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019e1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019e4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019e9:	f7 e9                	imul   %ecx
  8019eb:	c1 fa 02             	sar    $0x2,%edx
  8019ee:	89 c8                	mov    %ecx,%eax
  8019f0:	c1 f8 1f             	sar    $0x1f,%eax
  8019f3:	29 c2                	sub    %eax,%edx
  8019f5:	89 d0                	mov    %edx,%eax
  8019f7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019fe:	75 bb                	jne    8019bb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a00:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a07:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0a:	48                   	dec    %eax
  801a0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a0e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a12:	74 3d                	je     801a51 <ltostr+0xc3>
		start = 1 ;
  801a14:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a1b:	eb 34                	jmp    801a51 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a1d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a23:	01 d0                	add    %edx,%eax
  801a25:	8a 00                	mov    (%eax),%al
  801a27:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a2a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a30:	01 c2                	add    %eax,%edx
  801a32:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a38:	01 c8                	add    %ecx,%eax
  801a3a:	8a 00                	mov    (%eax),%al
  801a3c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a3e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a41:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a44:	01 c2                	add    %eax,%edx
  801a46:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a49:	88 02                	mov    %al,(%edx)
		start++ ;
  801a4b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a4e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a54:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a57:	7c c4                	jl     801a1d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a59:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a5f:	01 d0                	add    %edx,%eax
  801a61:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a64:	90                   	nop
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
  801a6a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a6d:	ff 75 08             	pushl  0x8(%ebp)
  801a70:	e8 c4 f9 ff ff       	call   801439 <strlen>
  801a75:	83 c4 04             	add    $0x4,%esp
  801a78:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a7b:	ff 75 0c             	pushl  0xc(%ebp)
  801a7e:	e8 b6 f9 ff ff       	call   801439 <strlen>
  801a83:	83 c4 04             	add    $0x4,%esp
  801a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a89:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a90:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a97:	eb 17                	jmp    801ab0 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a99:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a9c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a9f:	01 c2                	add    %eax,%edx
  801aa1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa7:	01 c8                	add    %ecx,%eax
  801aa9:	8a 00                	mov    (%eax),%al
  801aab:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801aad:	ff 45 fc             	incl   -0x4(%ebp)
  801ab0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ab6:	7c e1                	jl     801a99 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801ab8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801abf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ac6:	eb 1f                	jmp    801ae7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ac8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801acb:	8d 50 01             	lea    0x1(%eax),%edx
  801ace:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ad1:	89 c2                	mov    %eax,%edx
  801ad3:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad6:	01 c2                	add    %eax,%edx
  801ad8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801adb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ade:	01 c8                	add    %ecx,%eax
  801ae0:	8a 00                	mov    (%eax),%al
  801ae2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ae4:	ff 45 f8             	incl   -0x8(%ebp)
  801ae7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801aea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801aed:	7c d9                	jl     801ac8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801aef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af2:	8b 45 10             	mov    0x10(%ebp),%eax
  801af5:	01 d0                	add    %edx,%eax
  801af7:	c6 00 00             	movb   $0x0,(%eax)
}
  801afa:	90                   	nop
  801afb:	c9                   	leave  
  801afc:	c3                   	ret    

00801afd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801afd:	55                   	push   %ebp
  801afe:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b00:	8b 45 14             	mov    0x14(%ebp),%eax
  801b03:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b09:	8b 45 14             	mov    0x14(%ebp),%eax
  801b0c:	8b 00                	mov    (%eax),%eax
  801b0e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b15:	8b 45 10             	mov    0x10(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b20:	eb 0c                	jmp    801b2e <strsplit+0x31>
			*string++ = 0;
  801b22:	8b 45 08             	mov    0x8(%ebp),%eax
  801b25:	8d 50 01             	lea    0x1(%eax),%edx
  801b28:	89 55 08             	mov    %edx,0x8(%ebp)
  801b2b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	8a 00                	mov    (%eax),%al
  801b33:	84 c0                	test   %al,%al
  801b35:	74 18                	je     801b4f <strsplit+0x52>
  801b37:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	0f be c0             	movsbl %al,%eax
  801b3f:	50                   	push   %eax
  801b40:	ff 75 0c             	pushl  0xc(%ebp)
  801b43:	e8 83 fa ff ff       	call   8015cb <strchr>
  801b48:	83 c4 08             	add    $0x8,%esp
  801b4b:	85 c0                	test   %eax,%eax
  801b4d:	75 d3                	jne    801b22 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b52:	8a 00                	mov    (%eax),%al
  801b54:	84 c0                	test   %al,%al
  801b56:	74 5a                	je     801bb2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b58:	8b 45 14             	mov    0x14(%ebp),%eax
  801b5b:	8b 00                	mov    (%eax),%eax
  801b5d:	83 f8 0f             	cmp    $0xf,%eax
  801b60:	75 07                	jne    801b69 <strsplit+0x6c>
		{
			return 0;
  801b62:	b8 00 00 00 00       	mov    $0x0,%eax
  801b67:	eb 66                	jmp    801bcf <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b69:	8b 45 14             	mov    0x14(%ebp),%eax
  801b6c:	8b 00                	mov    (%eax),%eax
  801b6e:	8d 48 01             	lea    0x1(%eax),%ecx
  801b71:	8b 55 14             	mov    0x14(%ebp),%edx
  801b74:	89 0a                	mov    %ecx,(%edx)
  801b76:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b7d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b80:	01 c2                	add    %eax,%edx
  801b82:	8b 45 08             	mov    0x8(%ebp),%eax
  801b85:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b87:	eb 03                	jmp    801b8c <strsplit+0x8f>
			string++;
  801b89:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8f:	8a 00                	mov    (%eax),%al
  801b91:	84 c0                	test   %al,%al
  801b93:	74 8b                	je     801b20 <strsplit+0x23>
  801b95:	8b 45 08             	mov    0x8(%ebp),%eax
  801b98:	8a 00                	mov    (%eax),%al
  801b9a:	0f be c0             	movsbl %al,%eax
  801b9d:	50                   	push   %eax
  801b9e:	ff 75 0c             	pushl  0xc(%ebp)
  801ba1:	e8 25 fa ff ff       	call   8015cb <strchr>
  801ba6:	83 c4 08             	add    $0x8,%esp
  801ba9:	85 c0                	test   %eax,%eax
  801bab:	74 dc                	je     801b89 <strsplit+0x8c>
			string++;
	}
  801bad:	e9 6e ff ff ff       	jmp    801b20 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bb2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bb3:	8b 45 14             	mov    0x14(%ebp),%eax
  801bb6:	8b 00                	mov    (%eax),%eax
  801bb8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bbf:	8b 45 10             	mov    0x10(%ebp),%eax
  801bc2:	01 d0                	add    %edx,%eax
  801bc4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bca:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bcf:	c9                   	leave  
  801bd0:	c3                   	ret    

00801bd1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bd1:	55                   	push   %ebp
  801bd2:	89 e5                	mov    %esp,%ebp
  801bd4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bda:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801be4:	eb 4a                	jmp    801c30 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801be6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bec:	01 c2                	add    %eax,%edx
  801bee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf4:	01 c8                	add    %ecx,%eax
  801bf6:	8a 00                	mov    (%eax),%al
  801bf8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bfa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c00:	01 d0                	add    %edx,%eax
  801c02:	8a 00                	mov    (%eax),%al
  801c04:	3c 40                	cmp    $0x40,%al
  801c06:	7e 25                	jle    801c2d <str2lower+0x5c>
  801c08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0e:	01 d0                	add    %edx,%eax
  801c10:	8a 00                	mov    (%eax),%al
  801c12:	3c 5a                	cmp    $0x5a,%al
  801c14:	7f 17                	jg     801c2d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c19:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1c:	01 d0                	add    %edx,%eax
  801c1e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c21:	8b 55 08             	mov    0x8(%ebp),%edx
  801c24:	01 ca                	add    %ecx,%edx
  801c26:	8a 12                	mov    (%edx),%dl
  801c28:	83 c2 20             	add    $0x20,%edx
  801c2b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c2d:	ff 45 fc             	incl   -0x4(%ebp)
  801c30:	ff 75 0c             	pushl  0xc(%ebp)
  801c33:	e8 01 f8 ff ff       	call   801439 <strlen>
  801c38:	83 c4 04             	add    $0x4,%esp
  801c3b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c3e:	7f a6                	jg     801be6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c40:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c43:	c9                   	leave  
  801c44:	c3                   	ret    

00801c45 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c45:	55                   	push   %ebp
  801c46:	89 e5                	mov    %esp,%ebp
  801c48:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c4b:	a1 10 40 80 00       	mov    0x804010,%eax
  801c50:	85 c0                	test   %eax,%eax
  801c52:	74 2d                	je     801c81 <uheap_init+0x3c>
	{
		buddy_init();
  801c54:	e8 38 0d 00 00       	call   802991 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c59:	e8 e2 0b 00 00       	call   802840 <sys_get_uheap_strategy>
  801c5e:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801c63:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801c6a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c6d:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801c74:	00 00 80 
		__firstTimeFlag = 0;
  801c77:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801c7e:	00 00 00 
	}
}
  801c81:	90                   	nop
  801c82:	c9                   	leave  
  801c83:	c3                   	ret    

00801c84 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c84:	55                   	push   %ebp
  801c85:	89 e5                	mov    %esp,%ebp
  801c87:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c93:	05 00 00 00 80       	add    $0x80000000,%eax
  801c98:	c1 e8 0c             	shr    $0xc,%eax
  801c9b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ca1:	c9                   	leave  
  801ca2:	c3                   	ret    

00801ca3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ca3:	55                   	push   %ebp
  801ca4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca9:	05 00 00 08 00       	add    $0x80000,%eax
  801cae:	c1 e0 0c             	shl    $0xc,%eax
}
  801cb1:	5d                   	pop    %ebp
  801cb2:	c3                   	ret    

00801cb3 <uremgap>:

void uremgap(uint32 curgap)
{
  801cb3:	55                   	push   %ebp
  801cb4:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cc0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cc5:	74 1d                	je     801ce4 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cca:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cd1:	8b 55 08             	mov    0x8(%ebp),%edx
  801cd4:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801cdb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801ce2:	eb 0f                	jmp    801cf3 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce7:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cee:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cfd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d02:	74 1d                	je     801d21 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801d04:	8b 45 08             	mov    0x8(%ebp),%eax
  801d07:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801d0e:	8b 55 08             	mov    0x8(%ebp),%edx
  801d11:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801d18:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801d1f:	eb 0f                	jmp    801d30 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d21:	8b 45 08             	mov    0x8(%ebp),%eax
  801d24:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d2b:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801d30:	8b 45 08             	mov    0x8(%ebp),%eax
  801d33:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801d3a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d41:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801d48:	00 00 00 a0 
}
  801d4c:	90                   	nop
  801d4d:	5d                   	pop    %ebp
  801d4e:	c3                   	ret    

00801d4f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d4f:	55                   	push   %ebp
  801d50:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d55:	8b 55 08             	mov    0x8(%ebp),%edx
  801d58:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d5f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d66:	75 1a                	jne    801d82 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d68:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801d6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d71:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801d78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d7b:	a3 08 40 80 00       	mov    %eax,0x804008
  801d80:	eb 21                	jmp    801da3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d82:	8b 45 08             	mov    0x8(%ebp),%eax
  801d85:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801d8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8f:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801d96:	8b 45 08             	mov    0x8(%ebp),%eax
  801d99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d9c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801da3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801dad:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801db2:	74 16                	je     801dca <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801db4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db7:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801dbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dc1:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801dc8:	eb 08                	jmp    801dd2 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dcd:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801dd2:	90                   	nop
  801dd3:	5d                   	pop    %ebp
  801dd4:	c3                   	ret    

00801dd5 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801dd5:	55                   	push   %ebp
  801dd6:	89 e5                	mov    %esp,%ebp
  801dd8:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801ddb:	83 ec 0c             	sub    $0xc,%esp
  801dde:	68 00 10 00 00       	push   $0x1000
  801de3:	e8 6a 00 00 00       	call   801e52 <malloc>
  801de8:	83 c4 10             	add    $0x10,%esp
  801deb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801dee:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801df2:	75 07                	jne    801dfb <create_buddy_space+0x26>
  801df4:	b8 00 00 00 00       	mov    $0x0,%eax
  801df9:	eb 22                	jmp    801e1d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801dfb:	83 ec 0c             	sub    $0xc,%esp
  801dfe:	ff 75 f4             	pushl  -0xc(%ebp)
  801e01:	e8 7e fe ff ff       	call   801c84 <ugetindex>
  801e06:	83 c4 10             	add    $0x10,%esp
  801e09:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801e0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0f:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801e16:	01 00 00 00 
	return va;
  801e1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e1d:	c9                   	leave  
  801e1e:	c3                   	ret    

00801e1f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e1f:	55                   	push   %ebp
  801e20:	89 e5                	mov    %esp,%ebp
  801e22:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e25:	ff 75 08             	pushl  0x8(%ebp)
  801e28:	e8 57 fe ff ff       	call   801c84 <ugetindex>
  801e2d:	83 c4 04             	add    $0x4,%esp
  801e30:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e36:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801e3d:	00 00 00 00 
	free(va);
  801e41:	83 ec 0c             	sub    $0xc,%esp
  801e44:	ff 75 08             	pushl  0x8(%ebp)
  801e47:	e8 4c 02 00 00       	call   802098 <free>
  801e4c:	83 c4 10             	add    $0x10,%esp
}
  801e4f:	90                   	nop
  801e50:	c9                   	leave  
  801e51:	c3                   	ret    

00801e52 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e52:	55                   	push   %ebp
  801e53:	89 e5                	mov    %esp,%ebp
  801e55:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e58:	e8 e8 fd ff ff       	call   801c45 <uheap_init>
	if (size == 0) return NULL ;
  801e5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e61:	75 0a                	jne    801e6d <malloc+0x1b>
  801e63:	b8 00 00 00 00       	mov    $0x0,%eax
  801e68:	e9 29 02 00 00       	jmp    802096 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e6d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e74:	77 13                	ja     801e89 <malloc+0x37>
  801e76:	83 ec 0c             	sub    $0xc,%esp
  801e79:	ff 75 08             	pushl  0x8(%ebp)
  801e7c:	e8 ca 0b 00 00       	call   802a4b <alloc_block>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	e9 0d 02 00 00       	jmp    802096 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e89:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e90:	76 0a                	jbe    801e9c <malloc+0x4a>
  801e92:	b8 00 00 00 00       	mov    $0x0,%eax
  801e97:	e9 fa 01 00 00       	jmp    802096 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e9c:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801ea3:	8b 55 08             	mov    0x8(%ebp),%edx
  801ea6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ea9:	01 d0                	add    %edx,%eax
  801eab:	48                   	dec    %eax
  801eac:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801eaf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb2:	ba 00 00 00 00       	mov    $0x0,%edx
  801eb7:	f7 75 ec             	divl   -0x14(%ebp)
  801eba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebd:	29 d0                	sub    %edx,%eax
  801ebf:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801ec2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ec9:	a1 08 40 80 00       	mov    0x804008,%eax
  801ece:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ed1:	eb 4b                	jmp    801f1e <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ed3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801edd:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ee0:	75 08                	jne    801eea <malloc+0x98>
			mx = cur;
  801ee2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ee8:	eb 3d                	jmp    801f27 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801eea:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ef1:	74 18                	je     801f0b <malloc+0xb9>
  801ef3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef6:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801efd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f00:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f07:	39 c2                	cmp    %eax,%edx
  801f09:	73 06                	jae    801f11 <malloc+0xbf>
  801f0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f14:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f1e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f25:	75 ac                	jne    801ed3 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f27:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f2e:	0f 84 a3 00 00 00    	je     801fd7 <malloc+0x185>
  801f34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f37:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f3e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f41:	0f 86 90 00 00 00    	jbe    801fd7 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f47:	83 ec 0c             	sub    $0xc,%esp
  801f4a:	ff 75 f0             	pushl  -0x10(%ebp)
  801f4d:	e8 51 fd ff ff       	call   801ca3 <ugetaddr>
  801f52:	83 c4 10             	add    $0x10,%esp
  801f55:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f5b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f62:	2b 45 08             	sub    0x8(%ebp),%eax
  801f65:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f68:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6b:	c1 e8 0c             	shr    $0xc,%eax
  801f6e:	89 c2                	mov    %eax,%edx
  801f70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f73:	01 d0                	add    %edx,%eax
  801f75:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f82:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f85:	83 ec 0c             	sub    $0xc,%esp
  801f88:	ff 75 f0             	pushl  -0x10(%ebp)
  801f8b:	e8 23 fd ff ff       	call   801cb3 <uremgap>
  801f90:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f96:	8b 55 08             	mov    0x8(%ebp),%edx
  801f99:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801fa0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fa3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fa6:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801fad:	83 ec 08             	sub    $0x8,%esp
  801fb0:	ff 75 dc             	pushl  -0x24(%ebp)
  801fb3:	ff 75 d8             	pushl  -0x28(%ebp)
  801fb6:	e8 94 fd ff ff       	call   801d4f <uaddgap>
  801fbb:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fbe:	83 ec 08             	sub    $0x8,%esp
  801fc1:	ff 75 08             	pushl  0x8(%ebp)
  801fc4:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fc7:	e8 a9 09 00 00       	call   802975 <sys_allocate_user_mem>
  801fcc:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fcf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fd2:	e9 bf 00 00 00       	jmp    802096 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fd7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fde:	74 51                	je     802031 <malloc+0x1df>
  801fe0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fea:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fed:	75 42                	jne    802031 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fef:	83 ec 0c             	sub    $0xc,%esp
  801ff2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ff5:	e8 a9 fc ff ff       	call   801ca3 <ugetaddr>
  801ffa:	83 c4 10             	add    $0x10,%esp
  801ffd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802000:	83 ec 0c             	sub    $0xc,%esp
  802003:	ff 75 f0             	pushl  -0x10(%ebp)
  802006:	e8 a8 fc ff ff       	call   801cb3 <uremgap>
  80200b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80200e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802011:	8b 55 08             	mov    0x8(%ebp),%edx
  802014:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80201b:	83 ec 08             	sub    $0x8,%esp
  80201e:	ff 75 08             	pushl  0x8(%ebp)
  802021:	ff 75 d4             	pushl  -0x2c(%ebp)
  802024:	e8 4c 09 00 00       	call   802975 <sys_allocate_user_mem>
  802029:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80202c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80202f:	eb 65                	jmp    802096 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802031:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802036:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80203b:	29 c2                	sub    %eax,%edx
  80203d:	89 d0                	mov    %edx,%eax
  80203f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802042:	73 07                	jae    80204b <malloc+0x1f9>
  802044:	b8 00 00 00 00       	mov    $0x0,%eax
  802049:	eb 4b                	jmp    802096 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80204b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802050:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802053:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802056:	83 ec 0c             	sub    $0xc,%esp
  802059:	50                   	push   %eax
  80205a:	e8 25 fc ff ff       	call   801c84 <ugetindex>
  80205f:	83 c4 10             	add    $0x10,%esp
  802062:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802065:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802068:	8b 55 08             	mov    0x8(%ebp),%edx
  80206b:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  802072:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802078:	8b 45 08             	mov    0x8(%ebp),%eax
  80207b:	01 d0                	add    %edx,%eax
  80207d:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  802082:	83 ec 08             	sub    $0x8,%esp
  802085:	ff 75 08             	pushl  0x8(%ebp)
  802088:	ff 75 d0             	pushl  -0x30(%ebp)
  80208b:	e8 e5 08 00 00       	call   802975 <sys_allocate_user_mem>
  802090:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802093:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802096:	c9                   	leave  
  802097:	c3                   	ret    

00802098 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802098:	55                   	push   %ebp
  802099:	89 e5                	mov    %esp,%ebp
  80209b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80209e:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020a4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020a7:	85 c0                	test   %eax,%eax
  8020a9:	0f 89 fd 01 00 00    	jns    8022ac <free+0x214>
  8020af:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8020b4:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020b7:	0f 83 ef 01 00 00    	jae    8022ac <free+0x214>
  8020bd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020c1:	0f 84 e5 01 00 00    	je     8022ac <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ca:	50                   	push   %eax
  8020cb:	e8 b4 fb ff ff       	call   801c84 <ugetindex>
  8020d0:	83 c4 04             	add    $0x4,%esp
  8020d3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d9:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8020e0:	85 c0                	test   %eax,%eax
  8020e2:	74 13                	je     8020f7 <free+0x5f>
		free_block(virtual_address);
  8020e4:	83 ec 0c             	sub    $0xc,%esp
  8020e7:	ff 75 08             	pushl  0x8(%ebp)
  8020ea:	e8 12 0e 00 00       	call   802f01 <free_block>
  8020ef:	83 c4 10             	add    $0x10,%esp
		return;
  8020f2:	e9 b9 01 00 00       	jmp    8022b0 <free+0x218>
	}
	uint32 size = usz[index];
  8020f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020fa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802101:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802104:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802107:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80210a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802111:	a1 08 40 80 00       	mov    0x804008,%eax
  802116:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802119:	eb 1b                	jmp    802136 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80211b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802121:	73 1e                	jae    802141 <free+0xa9>
  802123:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802126:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802129:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802133:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802136:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80213d:	75 dc                	jne    80211b <free+0x83>
  80213f:	eb 01                	jmp    802142 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802141:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802142:	83 ec 08             	sub    $0x8,%esp
  802145:	ff 75 e0             	pushl  -0x20(%ebp)
  802148:	ff 75 f0             	pushl  -0x10(%ebp)
  80214b:	e8 ff fb ff ff       	call   801d4f <uaddgap>
  802150:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802153:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802156:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80215d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802160:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802163:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80216a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80216d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802174:	74 55                	je     8021cb <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802176:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802179:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802180:	c1 e8 0c             	shr    $0xc,%eax
  802183:	89 c2                	mov    %eax,%edx
  802185:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802188:	01 d0                	add    %edx,%eax
  80218a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80218d:	75 3c                	jne    8021cb <free+0x133>
			usz[cur] += usz[nxt];
  80218f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802192:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80219c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021a3:	01 c2                	add    %eax,%edx
  8021a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a8:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8021af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021b2:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021b9:	00 00 00 00 
			uremgap(nxt);
  8021bd:	83 ec 0c             	sub    $0xc,%esp
  8021c0:	ff 75 dc             	pushl  -0x24(%ebp)
  8021c3:	e8 eb fa ff ff       	call   801cb3 <uremgap>
  8021c8:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021cb:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021d2:	74 5b                	je     80222f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021d4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021d7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021de:	c1 e8 0c             	shr    $0xc,%eax
  8021e1:	89 c2                	mov    %eax,%edx
  8021e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e6:	01 d0                	add    %edx,%eax
  8021e8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021eb:	75 42                	jne    80222f <free+0x197>
			usz[prv] += usz[cur];
  8021ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f0:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8021f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021fa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802201:	01 c2                	add    %eax,%edx
  802203:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802206:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  80220d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802210:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802217:	00 00 00 00 
			uremgap(cur);
  80221b:	83 ec 0c             	sub    $0xc,%esp
  80221e:	ff 75 e0             	pushl  -0x20(%ebp)
  802221:	e8 8d fa ff ff       	call   801cb3 <uremgap>
  802226:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802229:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80222c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80222f:	83 ec 08             	sub    $0x8,%esp
  802232:	ff 75 e4             	pushl  -0x1c(%ebp)
  802235:	ff 75 ec             	pushl  -0x14(%ebp)
  802238:	e8 1c 07 00 00       	call   802959 <sys_free_user_mem>
  80223d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802240:	eb 5c                	jmp    80229e <free+0x206>
		uint32 tmp = ULastGap;
  802242:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802247:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80224a:	83 ec 0c             	sub    $0xc,%esp
  80224d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802250:	e8 4e fa ff ff       	call   801ca3 <ugetaddr>
  802255:	83 c4 10             	add    $0x10,%esp
  802258:	89 c2                	mov    %eax,%edx
  80225a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80225d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802264:	01 c2                	add    %eax,%edx
  802266:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80226b:	39 c2                	cmp    %eax,%edx
  80226d:	75 40                	jne    8022af <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80226f:	83 ec 0c             	sub    $0xc,%esp
  802272:	ff 75 d4             	pushl  -0x2c(%ebp)
  802275:	e8 29 fa ff ff       	call   801ca3 <ugetaddr>
  80227a:	83 c4 10             	add    $0x10,%esp
  80227d:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  802282:	83 ec 0c             	sub    $0xc,%esp
  802285:	ff 75 d4             	pushl  -0x2c(%ebp)
  802288:	e8 26 fa ff ff       	call   801cb3 <uremgap>
  80228d:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802290:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802293:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80229a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80229e:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8022a3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022a8:	75 98                	jne    802242 <free+0x1aa>
  8022aa:	eb 04                	jmp    8022b0 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022ac:	90                   	nop
  8022ad:	eb 01                	jmp    8022b0 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022af:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
  8022b5:	83 ec 38             	sub    $0x38,%esp
  8022b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8022bb:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022be:	e8 82 f9 ff ff       	call   801c45 <uheap_init>
	if (size == 0) return NULL ;
  8022c3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022c7:	75 0a                	jne    8022d3 <smalloc+0x21>
  8022c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ce:	e9 87 00 00 00       	jmp    80235a <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022d3:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e0:	01 d0                	add    %edx,%eax
  8022e2:	48                   	dec    %eax
  8022e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8022ee:	f7 75 f4             	divl   -0xc(%ebp)
  8022f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f4:	29 d0                	sub    %edx,%eax
  8022f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022f9:	83 ec 0c             	sub    $0xc,%esp
  8022fc:	ff 75 ec             	pushl  -0x14(%ebp)
  8022ff:	e8 4e fb ff ff       	call   801e52 <malloc>
  802304:	83 c4 10             	add    $0x10,%esp
  802307:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80230a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80230e:	75 07                	jne    802317 <smalloc+0x65>
  802310:	b8 00 00 00 00       	mov    $0x0,%eax
  802315:	eb 43                	jmp    80235a <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802317:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80231b:	ff 75 e8             	pushl  -0x18(%ebp)
  80231e:	50                   	push   %eax
  80231f:	ff 75 0c             	pushl  0xc(%ebp)
  802322:	ff 75 08             	pushl  0x8(%ebp)
  802325:	e8 eb 02 00 00       	call   802615 <sys_create_shared_object>
  80232a:	83 c4 10             	add    $0x10,%esp
  80232d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802330:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802334:	74 0c                	je     802342 <smalloc+0x90>
  802336:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80233a:	74 06                	je     802342 <smalloc+0x90>
  80233c:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802340:	75 15                	jne    802357 <smalloc+0xa5>
		free(va);
  802342:	83 ec 0c             	sub    $0xc,%esp
  802345:	ff 75 e8             	pushl  -0x18(%ebp)
  802348:	e8 4b fd ff ff       	call   802098 <free>
  80234d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802350:	b8 00 00 00 00       	mov    $0x0,%eax
  802355:	eb 03                	jmp    80235a <smalloc+0xa8>
	}
	return va;
  802357:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80235a:	c9                   	leave  
  80235b:	c3                   	ret    

0080235c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80235c:	55                   	push   %ebp
  80235d:	89 e5                	mov    %esp,%ebp
  80235f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802362:	e8 de f8 ff ff       	call   801c45 <uheap_init>
	//==============================================================
	int size = 0;
  802367:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80236e:	8b 45 08             	mov    0x8(%ebp),%eax
  802371:	83 ec 04             	sub    $0x4,%esp
  802374:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802377:	52                   	push   %edx
  802378:	ff 75 0c             	pushl  0xc(%ebp)
  80237b:	50                   	push   %eax
  80237c:	e8 be 02 00 00       	call   80263f <sys_get_share_info>
  802381:	83 c4 10             	add    $0x10,%esp
  802384:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802387:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80238b:	75 07                	jne    802394 <sget+0x38>
  80238d:	b8 00 00 00 00       	mov    $0x0,%eax
  802392:	eb 6b                	jmp    8023ff <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802394:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80239b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239e:	89 c2                	mov    %eax,%edx
  8023a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023a3:	01 d0                	add    %edx,%eax
  8023a5:	48                   	dec    %eax
  8023a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8023b1:	f7 75 f0             	divl   -0x10(%ebp)
  8023b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b7:	29 d0                	sub    %edx,%eax
  8023b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023bf:	83 ec 0c             	sub    $0xc,%esp
  8023c2:	50                   	push   %eax
  8023c3:	e8 8a fa ff ff       	call   801e52 <malloc>
  8023c8:	83 c4 10             	add    $0x10,%esp
  8023cb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023ce:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023d2:	75 07                	jne    8023db <sget+0x7f>
  8023d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d9:	eb 24                	jmp    8023ff <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023db:	83 ec 08             	sub    $0x8,%esp
  8023de:	ff 75 e8             	pushl  -0x18(%ebp)
  8023e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8023e4:	e8 74 02 00 00       	call   80265d <sys_get_shared_object>
  8023e9:	83 c4 10             	add    $0x10,%esp
  8023ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f3:	75 05                	jne    8023fa <sget+0x9e>
  8023f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f8:	eb 05                	jmp    8023ff <sget+0xa3>
	else return NULL;
  8023fa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023ff:	c9                   	leave  
  802400:	c3                   	ret    

00802401 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802401:	55                   	push   %ebp
  802402:	89 e5                	mov    %esp,%ebp
  802404:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802407:	83 ec 04             	sub    $0x4,%esp
  80240a:	68 68 3c 80 00       	push   $0x803c68
  80240f:	68 0b 01 00 00       	push   $0x10b
  802414:	68 8c 3c 80 00       	push   $0x803c8c
  802419:	e8 1f 0d 00 00       	call   80313d <_panic>

0080241e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80241e:	55                   	push   %ebp
  80241f:	89 e5                	mov    %esp,%ebp
  802421:	57                   	push   %edi
  802422:	56                   	push   %esi
  802423:	53                   	push   %ebx
  802424:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802427:	8b 45 08             	mov    0x8(%ebp),%eax
  80242a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80242d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802430:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802433:	8b 7d 18             	mov    0x18(%ebp),%edi
  802436:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802439:	cd 30                	int    $0x30
  80243b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80243e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802441:	83 c4 10             	add    $0x10,%esp
  802444:	5b                   	pop    %ebx
  802445:	5e                   	pop    %esi
  802446:	5f                   	pop    %edi
  802447:	5d                   	pop    %ebp
  802448:	c3                   	ret    

00802449 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802449:	55                   	push   %ebp
  80244a:	89 e5                	mov    %esp,%ebp
  80244c:	83 ec 04             	sub    $0x4,%esp
  80244f:	8b 45 10             	mov    0x10(%ebp),%eax
  802452:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802455:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802458:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80245c:	8b 45 08             	mov    0x8(%ebp),%eax
  80245f:	6a 00                	push   $0x0
  802461:	51                   	push   %ecx
  802462:	52                   	push   %edx
  802463:	ff 75 0c             	pushl  0xc(%ebp)
  802466:	50                   	push   %eax
  802467:	6a 00                	push   $0x0
  802469:	e8 b0 ff ff ff       	call   80241e <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	90                   	nop
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_cgetc>:

int
sys_cgetc(void)
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 02                	push   $0x2
  802483:	e8 96 ff ff ff       	call   80241e <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_lock_cons>:

void sys_lock_cons(void)
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 03                	push   $0x3
  80249c:	e8 7d ff ff ff       	call   80241e <syscall>
  8024a1:	83 c4 18             	add    $0x18,%esp
}
  8024a4:	90                   	nop
  8024a5:	c9                   	leave  
  8024a6:	c3                   	ret    

008024a7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8024a7:	55                   	push   %ebp
  8024a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024aa:	6a 00                	push   $0x0
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 00                	push   $0x0
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 04                	push   $0x4
  8024b6:	e8 63 ff ff ff       	call   80241e <syscall>
  8024bb:	83 c4 18             	add    $0x18,%esp
}
  8024be:	90                   	nop
  8024bf:	c9                   	leave  
  8024c0:	c3                   	ret    

008024c1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024c1:	55                   	push   %ebp
  8024c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ca:	6a 00                	push   $0x0
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	52                   	push   %edx
  8024d1:	50                   	push   %eax
  8024d2:	6a 08                	push   $0x8
  8024d4:	e8 45 ff ff ff       	call   80241e <syscall>
  8024d9:	83 c4 18             	add    $0x18,%esp
}
  8024dc:	c9                   	leave  
  8024dd:	c3                   	ret    

008024de <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024de:	55                   	push   %ebp
  8024df:	89 e5                	mov    %esp,%ebp
  8024e1:	56                   	push   %esi
  8024e2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024e3:	8b 75 18             	mov    0x18(%ebp),%esi
  8024e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f2:	56                   	push   %esi
  8024f3:	53                   	push   %ebx
  8024f4:	51                   	push   %ecx
  8024f5:	52                   	push   %edx
  8024f6:	50                   	push   %eax
  8024f7:	6a 09                	push   $0x9
  8024f9:	e8 20 ff ff ff       	call   80241e <syscall>
  8024fe:	83 c4 18             	add    $0x18,%esp
}
  802501:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802504:	5b                   	pop    %ebx
  802505:	5e                   	pop    %esi
  802506:	5d                   	pop    %ebp
  802507:	c3                   	ret    

00802508 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802508:	55                   	push   %ebp
  802509:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	ff 75 08             	pushl  0x8(%ebp)
  802516:	6a 0a                	push   $0xa
  802518:	e8 01 ff ff ff       	call   80241e <syscall>
  80251d:	83 c4 18             	add    $0x18,%esp
}
  802520:	c9                   	leave  
  802521:	c3                   	ret    

00802522 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802522:	55                   	push   %ebp
  802523:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802525:	6a 00                	push   $0x0
  802527:	6a 00                	push   $0x0
  802529:	6a 00                	push   $0x0
  80252b:	ff 75 0c             	pushl  0xc(%ebp)
  80252e:	ff 75 08             	pushl  0x8(%ebp)
  802531:	6a 0b                	push   $0xb
  802533:	e8 e6 fe ff ff       	call   80241e <syscall>
  802538:	83 c4 18             	add    $0x18,%esp
}
  80253b:	c9                   	leave  
  80253c:	c3                   	ret    

0080253d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80253d:	55                   	push   %ebp
  80253e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802540:	6a 00                	push   $0x0
  802542:	6a 00                	push   $0x0
  802544:	6a 00                	push   $0x0
  802546:	6a 00                	push   $0x0
  802548:	6a 00                	push   $0x0
  80254a:	6a 0c                	push   $0xc
  80254c:	e8 cd fe ff ff       	call   80241e <syscall>
  802551:	83 c4 18             	add    $0x18,%esp
}
  802554:	c9                   	leave  
  802555:	c3                   	ret    

00802556 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802556:	55                   	push   %ebp
  802557:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802559:	6a 00                	push   $0x0
  80255b:	6a 00                	push   $0x0
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	6a 0d                	push   $0xd
  802565:	e8 b4 fe ff ff       	call   80241e <syscall>
  80256a:	83 c4 18             	add    $0x18,%esp
}
  80256d:	c9                   	leave  
  80256e:	c3                   	ret    

0080256f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80256f:	55                   	push   %ebp
  802570:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802572:	6a 00                	push   $0x0
  802574:	6a 00                	push   $0x0
  802576:	6a 00                	push   $0x0
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 0e                	push   $0xe
  80257e:	e8 9b fe ff ff       	call   80241e <syscall>
  802583:	83 c4 18             	add    $0x18,%esp
}
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 0f                	push   $0xf
  802597:	e8 82 fe ff ff       	call   80241e <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	ff 75 08             	pushl  0x8(%ebp)
  8025af:	6a 10                	push   $0x10
  8025b1:	e8 68 fe ff ff       	call   80241e <syscall>
  8025b6:	83 c4 18             	add    $0x18,%esp
}
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 11                	push   $0x11
  8025ca:	e8 4f fe ff ff       	call   80241e <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
}
  8025d2:	90                   	nop
  8025d3:	c9                   	leave  
  8025d4:	c3                   	ret    

008025d5 <sys_cputc>:

void
sys_cputc(const char c)
{
  8025d5:	55                   	push   %ebp
  8025d6:	89 e5                	mov    %esp,%ebp
  8025d8:	83 ec 04             	sub    $0x4,%esp
  8025db:	8b 45 08             	mov    0x8(%ebp),%eax
  8025de:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025e1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 00                	push   $0x0
  8025eb:	6a 00                	push   $0x0
  8025ed:	50                   	push   %eax
  8025ee:	6a 01                	push   $0x1
  8025f0:	e8 29 fe ff ff       	call   80241e <syscall>
  8025f5:	83 c4 18             	add    $0x18,%esp
}
  8025f8:	90                   	nop
  8025f9:	c9                   	leave  
  8025fa:	c3                   	ret    

008025fb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025fb:	55                   	push   %ebp
  8025fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025fe:	6a 00                	push   $0x0
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 14                	push   $0x14
  80260a:	e8 0f fe ff ff       	call   80241e <syscall>
  80260f:	83 c4 18             	add    $0x18,%esp
}
  802612:	90                   	nop
  802613:	c9                   	leave  
  802614:	c3                   	ret    

00802615 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802615:	55                   	push   %ebp
  802616:	89 e5                	mov    %esp,%ebp
  802618:	83 ec 04             	sub    $0x4,%esp
  80261b:	8b 45 10             	mov    0x10(%ebp),%eax
  80261e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802621:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802624:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802628:	8b 45 08             	mov    0x8(%ebp),%eax
  80262b:	6a 00                	push   $0x0
  80262d:	51                   	push   %ecx
  80262e:	52                   	push   %edx
  80262f:	ff 75 0c             	pushl  0xc(%ebp)
  802632:	50                   	push   %eax
  802633:	6a 15                	push   $0x15
  802635:	e8 e4 fd ff ff       	call   80241e <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
}
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802642:	8b 55 10             	mov    0x10(%ebp),%edx
  802645:	8b 45 0c             	mov    0xc(%ebp),%eax
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	52                   	push   %edx
  80264d:	50                   	push   %eax
  80264e:	ff 75 08             	pushl  0x8(%ebp)
  802651:	6a 16                	push   $0x16
  802653:	e8 c6 fd ff ff       	call   80241e <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
}
  80265b:	c9                   	leave  
  80265c:	c3                   	ret    

0080265d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80265d:	55                   	push   %ebp
  80265e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802660:	8b 55 0c             	mov    0xc(%ebp),%edx
  802663:	8b 45 08             	mov    0x8(%ebp),%eax
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	52                   	push   %edx
  80266d:	50                   	push   %eax
  80266e:	6a 17                	push   $0x17
  802670:	e8 a9 fd ff ff       	call   80241e <syscall>
  802675:	83 c4 18             	add    $0x18,%esp
}
  802678:	c9                   	leave  
  802679:	c3                   	ret    

0080267a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80267a:	55                   	push   %ebp
  80267b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80267d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802680:	8b 45 08             	mov    0x8(%ebp),%eax
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	52                   	push   %edx
  80268a:	50                   	push   %eax
  80268b:	6a 18                	push   $0x18
  80268d:	e8 8c fd ff ff       	call   80241e <syscall>
  802692:	83 c4 18             	add    $0x18,%esp
}
  802695:	c9                   	leave  
  802696:	c3                   	ret    

00802697 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802697:	55                   	push   %ebp
  802698:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80269a:	8b 45 08             	mov    0x8(%ebp),%eax
  80269d:	6a 00                	push   $0x0
  80269f:	ff 75 14             	pushl  0x14(%ebp)
  8026a2:	ff 75 10             	pushl  0x10(%ebp)
  8026a5:	ff 75 0c             	pushl  0xc(%ebp)
  8026a8:	50                   	push   %eax
  8026a9:	6a 19                	push   $0x19
  8026ab:	e8 6e fd ff ff       	call   80241e <syscall>
  8026b0:	83 c4 18             	add    $0x18,%esp
}
  8026b3:	c9                   	leave  
  8026b4:	c3                   	ret    

008026b5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bb:	6a 00                	push   $0x0
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 00                	push   $0x0
  8026c1:	6a 00                	push   $0x0
  8026c3:	50                   	push   %eax
  8026c4:	6a 1a                	push   $0x1a
  8026c6:	e8 53 fd ff ff       	call   80241e <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
}
  8026ce:	90                   	nop
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	50                   	push   %eax
  8026e0:	6a 1b                	push   $0x1b
  8026e2:	e8 37 fd ff ff       	call   80241e <syscall>
  8026e7:	83 c4 18             	add    $0x18,%esp
}
  8026ea:	c9                   	leave  
  8026eb:	c3                   	ret    

008026ec <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026ec:	55                   	push   %ebp
  8026ed:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026ef:	6a 00                	push   $0x0
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 05                	push   $0x5
  8026fb:	e8 1e fd ff ff       	call   80241e <syscall>
  802700:	83 c4 18             	add    $0x18,%esp
}
  802703:	c9                   	leave  
  802704:	c3                   	ret    

00802705 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802705:	55                   	push   %ebp
  802706:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802708:	6a 00                	push   $0x0
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 06                	push   $0x6
  802714:	e8 05 fd ff ff       	call   80241e <syscall>
  802719:	83 c4 18             	add    $0x18,%esp
}
  80271c:	c9                   	leave  
  80271d:	c3                   	ret    

0080271e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80271e:	55                   	push   %ebp
  80271f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 07                	push   $0x7
  80272d:	e8 ec fc ff ff       	call   80241e <syscall>
  802732:	83 c4 18             	add    $0x18,%esp
}
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <sys_exit_env>:


void sys_exit_env(void)
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 1c                	push   $0x1c
  802746:	e8 d3 fc ff ff       	call   80241e <syscall>
  80274b:	83 c4 18             	add    $0x18,%esp
}
  80274e:	90                   	nop
  80274f:	c9                   	leave  
  802750:	c3                   	ret    

00802751 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802751:	55                   	push   %ebp
  802752:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	ff 75 10             	pushl  0x10(%ebp)
  80275b:	ff 75 0c             	pushl  0xc(%ebp)
  80275e:	ff 75 08             	pushl  0x8(%ebp)
  802761:	6a 13                	push   $0x13
  802763:	e8 b6 fc ff ff       	call   80241e <syscall>
  802768:	83 c4 18             	add    $0x18,%esp
	return ;
  80276b:	90                   	nop
}
  80276c:	c9                   	leave  
  80276d:	c3                   	ret    

0080276e <sys_rcr2>:
uint32 sys_rcr2()
{
  80276e:	55                   	push   %ebp
  80276f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	6a 00                	push   $0x0
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 1e                	push   $0x1e
  80277d:	e8 9c fc ff ff       	call   80241e <syscall>
  802782:	83 c4 18             	add    $0x18,%esp
}
  802785:	c9                   	leave  
  802786:	c3                   	ret    

00802787 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802787:	55                   	push   %ebp
  802788:	89 e5                	mov    %esp,%ebp
  80278a:	83 ec 04             	sub    $0x4,%esp
  80278d:	8b 45 08             	mov    0x8(%ebp),%eax
  802790:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802793:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	50                   	push   %eax
  8027a0:	6a 1f                	push   $0x1f
  8027a2:	e8 77 fc ff ff       	call   80241e <syscall>
  8027a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027aa:	90                   	nop
}
  8027ab:	c9                   	leave  
  8027ac:	c3                   	ret    

008027ad <rsttst>:
void rsttst()
{
  8027ad:	55                   	push   %ebp
  8027ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 21                	push   $0x21
  8027bc:	e8 5d fc ff ff       	call   80241e <syscall>
  8027c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c4:	90                   	nop
}
  8027c5:	c9                   	leave  
  8027c6:	c3                   	ret    

008027c7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
  8027ca:	83 ec 04             	sub    $0x4,%esp
  8027cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8027d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027d3:	8b 55 18             	mov    0x18(%ebp),%edx
  8027d6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027da:	52                   	push   %edx
  8027db:	50                   	push   %eax
  8027dc:	ff 75 10             	pushl  0x10(%ebp)
  8027df:	ff 75 0c             	pushl  0xc(%ebp)
  8027e2:	ff 75 08             	pushl  0x8(%ebp)
  8027e5:	6a 20                	push   $0x20
  8027e7:	e8 32 fc ff ff       	call   80241e <syscall>
  8027ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ef:	90                   	nop
}
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <chktst>:
void chktst(uint32 n)
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027f5:	6a 00                	push   $0x0
  8027f7:	6a 00                	push   $0x0
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	ff 75 08             	pushl  0x8(%ebp)
  802800:	6a 22                	push   $0x22
  802802:	e8 17 fc ff ff       	call   80241e <syscall>
  802807:	83 c4 18             	add    $0x18,%esp
	return ;
  80280a:	90                   	nop
}
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <inctst>:

void inctst()
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 23                	push   $0x23
  80281c:	e8 fd fb ff ff       	call   80241e <syscall>
  802821:	83 c4 18             	add    $0x18,%esp
	return ;
  802824:	90                   	nop
}
  802825:	c9                   	leave  
  802826:	c3                   	ret    

00802827 <gettst>:
uint32 gettst()
{
  802827:	55                   	push   %ebp
  802828:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80282a:	6a 00                	push   $0x0
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 24                	push   $0x24
  802836:	e8 e3 fb ff ff       	call   80241e <syscall>
  80283b:	83 c4 18             	add    $0x18,%esp
}
  80283e:	c9                   	leave  
  80283f:	c3                   	ret    

00802840 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802840:	55                   	push   %ebp
  802841:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802843:	6a 00                	push   $0x0
  802845:	6a 00                	push   $0x0
  802847:	6a 00                	push   $0x0
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 25                	push   $0x25
  80284f:	e8 ca fb ff ff       	call   80241e <syscall>
  802854:	83 c4 18             	add    $0x18,%esp
  802857:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80285c:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802861:	c9                   	leave  
  802862:	c3                   	ret    

00802863 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802863:	55                   	push   %ebp
  802864:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802866:	8b 45 08             	mov    0x8(%ebp),%eax
  802869:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80286e:	6a 00                	push   $0x0
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	6a 00                	push   $0x0
  802876:	ff 75 08             	pushl  0x8(%ebp)
  802879:	6a 26                	push   $0x26
  80287b:	e8 9e fb ff ff       	call   80241e <syscall>
  802880:	83 c4 18             	add    $0x18,%esp
	return ;
  802883:	90                   	nop
}
  802884:	c9                   	leave  
  802885:	c3                   	ret    

00802886 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802886:	55                   	push   %ebp
  802887:	89 e5                	mov    %esp,%ebp
  802889:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80288a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80288d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802890:	8b 55 0c             	mov    0xc(%ebp),%edx
  802893:	8b 45 08             	mov    0x8(%ebp),%eax
  802896:	6a 00                	push   $0x0
  802898:	53                   	push   %ebx
  802899:	51                   	push   %ecx
  80289a:	52                   	push   %edx
  80289b:	50                   	push   %eax
  80289c:	6a 27                	push   $0x27
  80289e:	e8 7b fb ff ff       	call   80241e <syscall>
  8028a3:	83 c4 18             	add    $0x18,%esp
}
  8028a6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028a9:	c9                   	leave  
  8028aa:	c3                   	ret    

008028ab <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028ab:	55                   	push   %ebp
  8028ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	6a 00                	push   $0x0
  8028ba:	52                   	push   %edx
  8028bb:	50                   	push   %eax
  8028bc:	6a 28                	push   $0x28
  8028be:	e8 5b fb ff ff       	call   80241e <syscall>
  8028c3:	83 c4 18             	add    $0x18,%esp
}
  8028c6:	c9                   	leave  
  8028c7:	c3                   	ret    

008028c8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028c8:	55                   	push   %ebp
  8028c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028cb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d4:	6a 00                	push   $0x0
  8028d6:	51                   	push   %ecx
  8028d7:	ff 75 10             	pushl  0x10(%ebp)
  8028da:	52                   	push   %edx
  8028db:	50                   	push   %eax
  8028dc:	6a 29                	push   $0x29
  8028de:	e8 3b fb ff ff       	call   80241e <syscall>
  8028e3:	83 c4 18             	add    $0x18,%esp
}
  8028e6:	c9                   	leave  
  8028e7:	c3                   	ret    

008028e8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028e8:	55                   	push   %ebp
  8028e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	ff 75 10             	pushl  0x10(%ebp)
  8028f2:	ff 75 0c             	pushl  0xc(%ebp)
  8028f5:	ff 75 08             	pushl  0x8(%ebp)
  8028f8:	6a 12                	push   $0x12
  8028fa:	e8 1f fb ff ff       	call   80241e <syscall>
  8028ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802902:	90                   	nop
}
  802903:	c9                   	leave  
  802904:	c3                   	ret    

00802905 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802905:	55                   	push   %ebp
  802906:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802908:	8b 55 0c             	mov    0xc(%ebp),%edx
  80290b:	8b 45 08             	mov    0x8(%ebp),%eax
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	52                   	push   %edx
  802915:	50                   	push   %eax
  802916:	6a 2a                	push   $0x2a
  802918:	e8 01 fb ff ff       	call   80241e <syscall>
  80291d:	83 c4 18             	add    $0x18,%esp
	return;
  802920:	90                   	nop
}
  802921:	c9                   	leave  
  802922:	c3                   	ret    

00802923 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802923:	55                   	push   %ebp
  802924:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 00                	push   $0x0
  802930:	6a 2b                	push   $0x2b
  802932:	e8 e7 fa ff ff       	call   80241e <syscall>
  802937:	83 c4 18             	add    $0x18,%esp
}
  80293a:	c9                   	leave  
  80293b:	c3                   	ret    

0080293c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80293c:	55                   	push   %ebp
  80293d:	89 e5                	mov    %esp,%ebp
  80293f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802942:	83 ec 04             	sub    $0x4,%esp
  802945:	68 98 3c 80 00       	push   $0x803c98
  80294a:	68 0a 01 00 00       	push   $0x10a
  80294f:	68 a8 3c 80 00       	push   $0x803ca8
  802954:	e8 e4 07 00 00       	call   80313d <_panic>

00802959 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802959:	55                   	push   %ebp
  80295a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80295c:	6a 00                	push   $0x0
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	ff 75 0c             	pushl  0xc(%ebp)
  802965:	ff 75 08             	pushl  0x8(%ebp)
  802968:	6a 33                	push   $0x33
  80296a:	e8 af fa ff ff       	call   80241e <syscall>
  80296f:	83 c4 18             	add    $0x18,%esp
	return;
  802972:	90                   	nop
}
  802973:	c9                   	leave  
  802974:	c3                   	ret    

00802975 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802975:	55                   	push   %ebp
  802976:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	ff 75 0c             	pushl  0xc(%ebp)
  802981:	ff 75 08             	pushl  0x8(%ebp)
  802984:	6a 34                	push   $0x34
  802986:	e8 93 fa ff ff       	call   80241e <syscall>
  80298b:	83 c4 18             	add    $0x18,%esp
	return ;
  80298e:	90                   	nop
}
  80298f:	c9                   	leave  
  802990:	c3                   	ret    

00802991 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802991:	55                   	push   %ebp
  802992:	89 e5                	mov    %esp,%ebp
  802994:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802997:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80299e:	eb 36                	jmp    8029d6 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8029a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a3:	c1 e0 04             	shl    $0x4,%eax
  8029a6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029b4:	c1 e0 04             	shl    $0x4,%eax
  8029b7:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8029bc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c5:	c1 e0 04             	shl    $0x4,%eax
  8029c8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029cd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029d3:	ff 45 fc             	incl   -0x4(%ebp)
  8029d6:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029da:	7e c4                	jle    8029a0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029dc:	90                   	nop
  8029dd:	c9                   	leave  
  8029de:	c3                   	ret    

008029df <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029df:	55                   	push   %ebp
  8029e0:	89 e5                	mov    %esp,%ebp
  8029e2:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029e5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029ec:	eb 24                	jmp    802a12 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f1:	c1 e0 04             	shl    $0x4,%eax
  8029f4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029f9:	8b 00                	mov    (%eax),%eax
  8029fb:	83 ec 04             	sub    $0x4,%esp
  8029fe:	50                   	push   %eax
  8029ff:	ff 75 f4             	pushl  -0xc(%ebp)
  802a02:	68 b8 3c 80 00       	push   $0x803cb8
  802a07:	e8 54 e3 ff ff       	call   800d60 <cprintf>
  802a0c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a0f:	ff 45 f4             	incl   -0xc(%ebp)
  802a12:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a16:	7e d6                	jle    8029ee <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a18:	90                   	nop
  802a19:	c9                   	leave  
  802a1a:	c3                   	ret    

00802a1b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a1b:	55                   	push   %ebp
  802a1c:	89 e5                	mov    %esp,%ebp
  802a1e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a21:	8b 45 08             	mov    0x8(%ebp),%eax
  802a24:	83 e8 0a             	sub    $0xa,%eax
  802a27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a2d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a30:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a33:	8a 00                	mov    (%eax),%al
  802a35:	0f b6 c0             	movzbl %al,%eax
  802a38:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a3e:	ba 01 00 00 00       	mov    $0x1,%edx
  802a43:	88 c1                	mov    %al,%cl
  802a45:	d3 e2                	shl    %cl,%edx
  802a47:	89 d0                	mov    %edx,%eax

}
  802a49:	c9                   	leave  
  802a4a:	c3                   	ret    

00802a4b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a4b:	55                   	push   %ebp
  802a4c:	89 e5                	mov    %esp,%ebp
  802a4e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a51:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a55:	75 0a                	jne    802a61 <alloc_block+0x16>
  802a57:	b8 00 00 00 00       	mov    $0x0,%eax
  802a5c:	e9 9e 04 00 00       	jmp    802eff <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a61:	8b 45 08             	mov    0x8(%ebp),%eax
  802a64:	83 c0 0a             	add    $0xa,%eax
  802a67:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a6a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a71:	eb 1e                	jmp    802a91 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a76:	ba 01 00 00 00       	mov    $0x1,%edx
  802a7b:	88 c1                	mov    %al,%cl
  802a7d:	d3 e2                	shl    %cl,%edx
  802a7f:	89 d0                	mov    %edx,%eax
  802a81:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a84:	72 08                	jb     802a8e <alloc_block+0x43>
			level=i;
  802a86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a89:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a8c:	eb 09                	jmp    802a97 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a8e:	ff 45 f0             	incl   -0x10(%ebp)
  802a91:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a95:	7e dc                	jle    802a73 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a97:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802aa4:	eb 23                	jmp    802ac9 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802aa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa9:	c1 e0 04             	shl    $0x4,%eax
  802aac:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab1:	8b 00                	mov    (%eax),%eax
  802ab3:	85 c0                	test   %eax,%eax
  802ab5:	74 0f                	je     802ac6 <alloc_block+0x7b>
			found = 1;
  802ab7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802abe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802ac4:	eb 09                	jmp    802acf <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ac6:	ff 45 e4             	incl   -0x1c(%ebp)
  802ac9:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802acd:	7e d7                	jle    802aa6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802acf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ad3:	0f 85 4e 03 00 00    	jne    802e27 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ad9:	e8 f7 f2 ff ff       	call   801dd5 <create_buddy_space>
  802ade:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ae1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ae5:	75 0a                	jne    802af1 <alloc_block+0xa6>
  802ae7:	b8 00 00 00 00       	mov    $0x0,%eax
  802aec:	e9 0e 04 00 00       	jmp    802eff <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802af1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af4:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802af7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802afa:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802afd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b00:	05 00 08 00 00       	add    $0x800,%eax
  802b05:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802b08:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b0b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b0e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b11:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b15:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b18:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b1b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b22:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b25:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b28:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b2c:	75 14                	jne    802b42 <alloc_block+0xf7>
  802b2e:	83 ec 04             	sub    $0x4,%esp
  802b31:	68 c8 3c 80 00       	push   $0x803cc8
  802b36:	6a 5a                	push   $0x5a
  802b38:	68 eb 3c 80 00       	push   $0x803ceb
  802b3d:	e8 fb 05 00 00       	call   80313d <_panic>
  802b42:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b48:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b4b:	89 50 02             	mov    %edx,0x2(%eax)
  802b4e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b51:	8b 40 02             	mov    0x2(%eax),%eax
  802b54:	85 c0                	test   %eax,%eax
  802b56:	74 0d                	je     802b65 <alloc_block+0x11a>
  802b58:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b5d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b60:	89 50 06             	mov    %edx,0x6(%eax)
  802b63:	eb 08                	jmp    802b6d <alloc_block+0x122>
  802b65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b68:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b6d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b70:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b78:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b7f:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b84:	40                   	inc    %eax
  802b85:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b8a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b8e:	75 14                	jne    802ba4 <alloc_block+0x159>
  802b90:	83 ec 04             	sub    $0x4,%esp
  802b93:	68 c8 3c 80 00       	push   $0x803cc8
  802b98:	6a 5b                	push   $0x5b
  802b9a:	68 eb 3c 80 00       	push   $0x803ceb
  802b9f:	e8 99 05 00 00       	call   80313d <_panic>
  802ba4:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802baa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bad:	89 50 02             	mov    %edx,0x2(%eax)
  802bb0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb3:	8b 40 02             	mov    0x2(%eax),%eax
  802bb6:	85 c0                	test   %eax,%eax
  802bb8:	74 0d                	je     802bc7 <alloc_block+0x17c>
  802bba:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802bbf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bc2:	89 50 06             	mov    %edx,0x6(%eax)
  802bc5:	eb 08                	jmp    802bcf <alloc_block+0x184>
  802bc7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bca:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802bcf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd2:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802bd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bda:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be1:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802be6:	40                   	inc    %eax
  802be7:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bec:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bf3:	e9 2f 02 00 00       	jmp    802e27 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bf8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c03:	8b 00                	mov    (%eax),%eax
  802c05:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802c08:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c0c:	75 14                	jne    802c22 <alloc_block+0x1d7>
  802c0e:	83 ec 04             	sub    $0x4,%esp
  802c11:	68 03 3d 80 00       	push   $0x803d03
  802c16:	6a 62                	push   $0x62
  802c18:	68 eb 3c 80 00       	push   $0x803ceb
  802c1d:	e8 1b 05 00 00       	call   80313d <_panic>
  802c22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c25:	8b 40 02             	mov    0x2(%eax),%eax
  802c28:	85 c0                	test   %eax,%eax
  802c2a:	74 11                	je     802c3d <alloc_block+0x1f2>
  802c2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2f:	8b 40 02             	mov    0x2(%eax),%eax
  802c32:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c35:	8b 52 06             	mov    0x6(%edx),%edx
  802c38:	89 50 06             	mov    %edx,0x6(%eax)
  802c3b:	eb 14                	jmp    802c51 <alloc_block+0x206>
  802c3d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c40:	8b 40 06             	mov    0x6(%eax),%eax
  802c43:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c46:	c1 e2 04             	shl    $0x4,%edx
  802c49:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c4f:	89 02                	mov    %eax,(%edx)
  802c51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c54:	8b 40 06             	mov    0x6(%eax),%eax
  802c57:	85 c0                	test   %eax,%eax
  802c59:	74 11                	je     802c6c <alloc_block+0x221>
  802c5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5e:	8b 40 06             	mov    0x6(%eax),%eax
  802c61:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c64:	8b 52 02             	mov    0x2(%edx),%edx
  802c67:	89 50 02             	mov    %edx,0x2(%eax)
  802c6a:	eb 14                	jmp    802c80 <alloc_block+0x235>
  802c6c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c6f:	8b 40 02             	mov    0x2(%eax),%eax
  802c72:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c75:	c1 e2 04             	shl    $0x4,%edx
  802c78:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c7e:	89 02                	mov    %eax,(%edx)
  802c80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c83:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c97:	c1 e0 04             	shl    $0x4,%eax
  802c9a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c9f:	8b 00                	mov    (%eax),%eax
  802ca1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca7:	c1 e0 04             	shl    $0x4,%eax
  802caa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802caf:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802cb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb4:	48                   	dec    %eax
  802cb5:	ba 01 00 00 00       	mov    $0x1,%edx
  802cba:	88 c1                	mov    %al,%cl
  802cbc:	d3 e2                	shl    %cl,%edx
  802cbe:	89 d0                	mov    %edx,%eax
  802cc0:	89 c2                	mov    %eax,%edx
  802cc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc5:	31 d0                	xor    %edx,%eax
  802cc7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ccd:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd9:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cde:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ce2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ce9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cec:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf2:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cf4:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cf8:	75 14                	jne    802d0e <alloc_block+0x2c3>
  802cfa:	83 ec 04             	sub    $0x4,%esp
  802cfd:	68 c8 3c 80 00       	push   $0x803cc8
  802d02:	6a 69                	push   $0x69
  802d04:	68 eb 3c 80 00       	push   $0x803ceb
  802d09:	e8 2f 04 00 00       	call   80313d <_panic>
  802d0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d11:	48                   	dec    %eax
  802d12:	c1 e0 04             	shl    $0x4,%eax
  802d15:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d1a:	8b 10                	mov    (%eax),%edx
  802d1c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d1f:	89 50 02             	mov    %edx,0x2(%eax)
  802d22:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d25:	8b 40 02             	mov    0x2(%eax),%eax
  802d28:	85 c0                	test   %eax,%eax
  802d2a:	74 16                	je     802d42 <alloc_block+0x2f7>
  802d2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2f:	48                   	dec    %eax
  802d30:	c1 e0 04             	shl    $0x4,%eax
  802d33:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d38:	8b 00                	mov    (%eax),%eax
  802d3a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d3d:	89 50 06             	mov    %edx,0x6(%eax)
  802d40:	eb 12                	jmp    802d54 <alloc_block+0x309>
  802d42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d45:	48                   	dec    %eax
  802d46:	c1 e0 04             	shl    $0x4,%eax
  802d49:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d52:	89 02                	mov    %eax,(%edx)
  802d54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d57:	48                   	dec    %eax
  802d58:	c1 e0 04             	shl    $0x4,%eax
  802d5b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d61:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d64:	89 02                	mov    %eax,(%edx)
  802d66:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d69:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d73:	48                   	dec    %eax
  802d74:	89 c2                	mov    %eax,%edx
  802d76:	c1 e2 04             	shl    $0x4,%edx
  802d79:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d7f:	8b 12                	mov    (%edx),%edx
  802d81:	42                   	inc    %edx
  802d82:	c1 e0 04             	shl    $0x4,%eax
  802d85:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d8a:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d8c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d90:	75 14                	jne    802da6 <alloc_block+0x35b>
  802d92:	83 ec 04             	sub    $0x4,%esp
  802d95:	68 c8 3c 80 00       	push   $0x803cc8
  802d9a:	6a 6a                	push   $0x6a
  802d9c:	68 eb 3c 80 00       	push   $0x803ceb
  802da1:	e8 97 03 00 00       	call   80313d <_panic>
  802da6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da9:	48                   	dec    %eax
  802daa:	c1 e0 04             	shl    $0x4,%eax
  802dad:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802db2:	8b 10                	mov    (%eax),%edx
  802db4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db7:	89 50 02             	mov    %edx,0x2(%eax)
  802dba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dbd:	8b 40 02             	mov    0x2(%eax),%eax
  802dc0:	85 c0                	test   %eax,%eax
  802dc2:	74 16                	je     802dda <alloc_block+0x38f>
  802dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc7:	48                   	dec    %eax
  802dc8:	c1 e0 04             	shl    $0x4,%eax
  802dcb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802dd0:	8b 00                	mov    (%eax),%eax
  802dd2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dd5:	89 50 06             	mov    %edx,0x6(%eax)
  802dd8:	eb 12                	jmp    802dec <alloc_block+0x3a1>
  802dda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ddd:	48                   	dec    %eax
  802dde:	c1 e0 04             	shl    $0x4,%eax
  802de1:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802de7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dea:	89 02                	mov    %eax,(%edx)
  802dec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802def:	48                   	dec    %eax
  802df0:	c1 e0 04             	shl    $0x4,%eax
  802df3:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802df9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dfc:	89 02                	mov    %eax,(%edx)
  802dfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e01:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e0b:	48                   	dec    %eax
  802e0c:	89 c2                	mov    %eax,%edx
  802e0e:	c1 e2 04             	shl    $0x4,%edx
  802e11:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e17:	8b 12                	mov    (%edx),%edx
  802e19:	42                   	inc    %edx
  802e1a:	c1 e0 04             	shl    $0x4,%eax
  802e1d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e22:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e24:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e2a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e2d:	0f 87 c5 fd ff ff    	ja     802bf8 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e36:	c1 e0 04             	shl    $0x4,%eax
  802e39:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e3e:	8b 00                	mov    (%eax),%eax
  802e40:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e43:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e47:	75 14                	jne    802e5d <alloc_block+0x412>
  802e49:	83 ec 04             	sub    $0x4,%esp
  802e4c:	68 03 3d 80 00       	push   $0x803d03
  802e51:	6a 6e                	push   $0x6e
  802e53:	68 eb 3c 80 00       	push   $0x803ceb
  802e58:	e8 e0 02 00 00       	call   80313d <_panic>
  802e5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e60:	8b 40 02             	mov    0x2(%eax),%eax
  802e63:	85 c0                	test   %eax,%eax
  802e65:	74 11                	je     802e78 <alloc_block+0x42d>
  802e67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e6a:	8b 40 02             	mov    0x2(%eax),%eax
  802e6d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e70:	8b 52 06             	mov    0x6(%edx),%edx
  802e73:	89 50 06             	mov    %edx,0x6(%eax)
  802e76:	eb 14                	jmp    802e8c <alloc_block+0x441>
  802e78:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e7b:	8b 40 06             	mov    0x6(%eax),%eax
  802e7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e81:	c1 e2 04             	shl    $0x4,%edx
  802e84:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e8a:	89 02                	mov    %eax,(%edx)
  802e8c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8f:	8b 40 06             	mov    0x6(%eax),%eax
  802e92:	85 c0                	test   %eax,%eax
  802e94:	74 11                	je     802ea7 <alloc_block+0x45c>
  802e96:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e99:	8b 40 06             	mov    0x6(%eax),%eax
  802e9c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e9f:	8b 52 02             	mov    0x2(%edx),%edx
  802ea2:	89 50 02             	mov    %edx,0x2(%eax)
  802ea5:	eb 14                	jmp    802ebb <alloc_block+0x470>
  802ea7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eaa:	8b 40 02             	mov    0x2(%eax),%eax
  802ead:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eb0:	c1 e2 04             	shl    $0x4,%edx
  802eb3:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802eb9:	89 02                	mov    %eax,(%edx)
  802ebb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ec5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ecf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed2:	c1 e0 04             	shl    $0x4,%eax
  802ed5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802eda:	8b 00                	mov    (%eax),%eax
  802edc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802edf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee2:	c1 e0 04             	shl    $0x4,%eax
  802ee5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802eea:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802eec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eef:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ef3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef6:	83 c0 0a             	add    $0xa,%eax
  802ef9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802efc:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802eff:	c9                   	leave  
  802f00:	c3                   	ret    

00802f01 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802f01:	55                   	push   %ebp
  802f02:	89 e5                	mov    %esp,%ebp
  802f04:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802f07:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0a:	83 e8 0a             	sub    $0xa,%eax
  802f0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f13:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f19:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f1d:	e9 1a 01 00 00       	jmp    80303c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f25:	83 c0 0a             	add    $0xa,%eax
  802f28:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f2b:	ff 75 ec             	pushl  -0x14(%ebp)
  802f2e:	e8 e8 fa ff ff       	call   802a1b <get_block_size>
  802f33:	83 c4 04             	add    $0x4,%esp
  802f36:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f39:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f3f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f45:	8a 40 01             	mov    0x1(%eax),%al
  802f48:	3c 01                	cmp    $0x1,%al
  802f4a:	0f 85 f9 00 00 00    	jne    803049 <free_block+0x148>
  802f50:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f53:	8a 10                	mov    (%eax),%dl
  802f55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f58:	8a 00                	mov    (%eax),%al
  802f5a:	38 c2                	cmp    %al,%dl
  802f5c:	0f 85 e7 00 00 00    	jne    803049 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f65:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f68:	73 06                	jae    802f70 <free_block+0x6f>
  802f6a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f70:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f74:	75 17                	jne    802f8d <free_block+0x8c>
  802f76:	83 ec 04             	sub    $0x4,%esp
  802f79:	68 03 3d 80 00       	push   $0x803d03
  802f7e:	68 83 00 00 00       	push   $0x83
  802f83:	68 eb 3c 80 00       	push   $0x803ceb
  802f88:	e8 b0 01 00 00       	call   80313d <_panic>
  802f8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f90:	8b 40 02             	mov    0x2(%eax),%eax
  802f93:	85 c0                	test   %eax,%eax
  802f95:	74 11                	je     802fa8 <free_block+0xa7>
  802f97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9a:	8b 40 02             	mov    0x2(%eax),%eax
  802f9d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fa0:	8b 52 06             	mov    0x6(%edx),%edx
  802fa3:	89 50 06             	mov    %edx,0x6(%eax)
  802fa6:	eb 19                	jmp    802fc1 <free_block+0xc0>
  802fa8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fab:	8a 00                	mov    (%eax),%al
  802fad:	0f b6 d0             	movzbl %al,%edx
  802fb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb3:	8b 40 06             	mov    0x6(%eax),%eax
  802fb6:	c1 e2 04             	shl    $0x4,%edx
  802fb9:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802fbf:	89 02                	mov    %eax,(%edx)
  802fc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc4:	8b 40 06             	mov    0x6(%eax),%eax
  802fc7:	85 c0                	test   %eax,%eax
  802fc9:	74 11                	je     802fdc <free_block+0xdb>
  802fcb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fce:	8b 40 06             	mov    0x6(%eax),%eax
  802fd1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fd4:	8b 52 02             	mov    0x2(%edx),%edx
  802fd7:	89 50 02             	mov    %edx,0x2(%eax)
  802fda:	eb 19                	jmp    802ff5 <free_block+0xf4>
  802fdc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdf:	8a 00                	mov    (%eax),%al
  802fe1:	0f b6 d0             	movzbl %al,%edx
  802fe4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe7:	8b 40 02             	mov    0x2(%eax),%eax
  802fea:	c1 e2 04             	shl    $0x4,%edx
  802fed:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ff3:	89 02                	mov    %eax,(%edx)
  802ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803002:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803009:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300c:	8a 00                	mov    (%eax),%al
  80300e:	0f b6 c0             	movzbl %al,%eax
  803011:	89 c2                	mov    %eax,%edx
  803013:	c1 e2 04             	shl    $0x4,%edx
  803016:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80301c:	8b 12                	mov    (%edx),%edx
  80301e:	4a                   	dec    %edx
  80301f:	c1 e0 04             	shl    $0x4,%eax
  803022:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803027:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80302f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803032:	8a 00                	mov    (%eax),%al
  803034:	8d 50 01             	lea    0x1(%eax),%edx
  803037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80303c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303f:	8a 00                	mov    (%eax),%al
  803041:	3c 0b                	cmp    $0xb,%al
  803043:	0f 86 d9 fe ff ff    	jbe    802f22 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803049:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304c:	8a 00                	mov    (%eax),%al
  80304e:	3c 0b                	cmp    $0xb,%al
  803050:	76 1c                	jbe    80306e <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803055:	83 c0 0a             	add    $0xa,%eax
  803058:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80305b:	83 ec 0c             	sub    $0xc,%esp
  80305e:	ff 75 e0             	pushl  -0x20(%ebp)
  803061:	e8 b9 ed ff ff       	call   801e1f <delete_buddy_space>
  803066:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803069:	e9 af 00 00 00       	jmp    80311d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80306e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803072:	75 17                	jne    80308b <free_block+0x18a>
  803074:	83 ec 04             	sub    $0x4,%esp
  803077:	68 c8 3c 80 00       	push   $0x803cc8
  80307c:	68 8d 00 00 00       	push   $0x8d
  803081:	68 eb 3c 80 00       	push   $0x803ceb
  803086:	e8 b2 00 00 00       	call   80313d <_panic>
  80308b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308e:	8a 00                	mov    (%eax),%al
  803090:	0f b6 c0             	movzbl %al,%eax
  803093:	c1 e0 04             	shl    $0x4,%eax
  803096:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80309b:	8b 10                	mov    (%eax),%edx
  80309d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a0:	89 50 02             	mov    %edx,0x2(%eax)
  8030a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a6:	8b 40 02             	mov    0x2(%eax),%eax
  8030a9:	85 c0                	test   %eax,%eax
  8030ab:	74 1a                	je     8030c7 <free_block+0x1c6>
  8030ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b0:	8a 00                	mov    (%eax),%al
  8030b2:	0f b6 c0             	movzbl %al,%eax
  8030b5:	c1 e0 04             	shl    $0x4,%eax
  8030b8:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8030bd:	8b 00                	mov    (%eax),%eax
  8030bf:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030c2:	89 50 06             	mov    %edx,0x6(%eax)
  8030c5:	eb 16                	jmp    8030dd <free_block+0x1dc>
  8030c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ca:	8a 00                	mov    (%eax),%al
  8030cc:	0f b6 c0             	movzbl %al,%eax
  8030cf:	c1 e0 04             	shl    $0x4,%eax
  8030d2:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8030d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030db:	89 02                	mov    %eax,(%edx)
  8030dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e0:	8a 00                	mov    (%eax),%al
  8030e2:	0f b6 c0             	movzbl %al,%eax
  8030e5:	c1 e0 04             	shl    $0x4,%eax
  8030e8:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8030ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f1:	89 02                	mov    %eax,(%edx)
  8030f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803100:	8a 00                	mov    (%eax),%al
  803102:	0f b6 c0             	movzbl %al,%eax
  803105:	89 c2                	mov    %eax,%edx
  803107:	c1 e2 04             	shl    $0x4,%edx
  80310a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803110:	8b 12                	mov    (%edx),%edx
  803112:	42                   	inc    %edx
  803113:	c1 e0 04             	shl    $0x4,%eax
  803116:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80311b:	89 10                	mov    %edx,(%eax)
}
  80311d:	90                   	nop
  80311e:	c9                   	leave  
  80311f:	c3                   	ret    

00803120 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803120:	55                   	push   %ebp
  803121:	89 e5                	mov    %esp,%ebp
  803123:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803126:	83 ec 04             	sub    $0x4,%esp
  803129:	68 24 3d 80 00       	push   $0x803d24
  80312e:	68 9c 00 00 00       	push   $0x9c
  803133:	68 eb 3c 80 00       	push   $0x803ceb
  803138:	e8 00 00 00 00       	call   80313d <_panic>

0080313d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80313d:	55                   	push   %ebp
  80313e:	89 e5                	mov    %esp,%ebp
  803140:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803143:	8d 45 10             	lea    0x10(%ebp),%eax
  803146:	83 c0 04             	add    $0x4,%eax
  803149:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80314c:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  803151:	85 c0                	test   %eax,%eax
  803153:	74 16                	je     80316b <_panic+0x2e>
		cprintf("%s: ", argv0);
  803155:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  80315a:	83 ec 08             	sub    $0x8,%esp
  80315d:	50                   	push   %eax
  80315e:	68 48 3d 80 00       	push   $0x803d48
  803163:	e8 f8 db ff ff       	call   800d60 <cprintf>
  803168:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80316b:	a1 04 40 80 00       	mov    0x804004,%eax
  803170:	83 ec 0c             	sub    $0xc,%esp
  803173:	ff 75 0c             	pushl  0xc(%ebp)
  803176:	ff 75 08             	pushl  0x8(%ebp)
  803179:	50                   	push   %eax
  80317a:	68 50 3d 80 00       	push   $0x803d50
  80317f:	6a 74                	push   $0x74
  803181:	e8 07 dc ff ff       	call   800d8d <cprintf_colored>
  803186:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803189:	8b 45 10             	mov    0x10(%ebp),%eax
  80318c:	83 ec 08             	sub    $0x8,%esp
  80318f:	ff 75 f4             	pushl  -0xc(%ebp)
  803192:	50                   	push   %eax
  803193:	e8 59 db ff ff       	call   800cf1 <vcprintf>
  803198:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80319b:	83 ec 08             	sub    $0x8,%esp
  80319e:	6a 00                	push   $0x0
  8031a0:	68 78 3d 80 00       	push   $0x803d78
  8031a5:	e8 47 db ff ff       	call   800cf1 <vcprintf>
  8031aa:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8031ad:	e8 c0 da ff ff       	call   800c72 <exit>

	// should not return here
	while (1) ;
  8031b2:	eb fe                	jmp    8031b2 <_panic+0x75>

008031b4 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8031b4:	55                   	push   %ebp
  8031b5:	89 e5                	mov    %esp,%ebp
  8031b7:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8031ba:	a1 20 40 80 00       	mov    0x804020,%eax
  8031bf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8031c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031c8:	39 c2                	cmp    %eax,%edx
  8031ca:	74 14                	je     8031e0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8031cc:	83 ec 04             	sub    $0x4,%esp
  8031cf:	68 7c 3d 80 00       	push   $0x803d7c
  8031d4:	6a 26                	push   $0x26
  8031d6:	68 c8 3d 80 00       	push   $0x803dc8
  8031db:	e8 5d ff ff ff       	call   80313d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8031e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8031e7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8031ee:	e9 c5 00 00 00       	jmp    8032b8 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8031f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8031fd:	8b 45 08             	mov    0x8(%ebp),%eax
  803200:	01 d0                	add    %edx,%eax
  803202:	8b 00                	mov    (%eax),%eax
  803204:	85 c0                	test   %eax,%eax
  803206:	75 08                	jne    803210 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803208:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80320b:	e9 a5 00 00 00       	jmp    8032b5 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803210:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803217:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80321e:	eb 69                	jmp    803289 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803220:	a1 20 40 80 00       	mov    0x804020,%eax
  803225:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80322b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80322e:	89 d0                	mov    %edx,%eax
  803230:	01 c0                	add    %eax,%eax
  803232:	01 d0                	add    %edx,%eax
  803234:	c1 e0 03             	shl    $0x3,%eax
  803237:	01 c8                	add    %ecx,%eax
  803239:	8a 40 04             	mov    0x4(%eax),%al
  80323c:	84 c0                	test   %al,%al
  80323e:	75 46                	jne    803286 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803240:	a1 20 40 80 00       	mov    0x804020,%eax
  803245:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80324b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80324e:	89 d0                	mov    %edx,%eax
  803250:	01 c0                	add    %eax,%eax
  803252:	01 d0                	add    %edx,%eax
  803254:	c1 e0 03             	shl    $0x3,%eax
  803257:	01 c8                	add    %ecx,%eax
  803259:	8b 00                	mov    (%eax),%eax
  80325b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80325e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803261:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803266:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803268:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80326b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803272:	8b 45 08             	mov    0x8(%ebp),%eax
  803275:	01 c8                	add    %ecx,%eax
  803277:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803279:	39 c2                	cmp    %eax,%edx
  80327b:	75 09                	jne    803286 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80327d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803284:	eb 15                	jmp    80329b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803286:	ff 45 e8             	incl   -0x18(%ebp)
  803289:	a1 20 40 80 00       	mov    0x804020,%eax
  80328e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803294:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803297:	39 c2                	cmp    %eax,%edx
  803299:	77 85                	ja     803220 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80329b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80329f:	75 14                	jne    8032b5 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8032a1:	83 ec 04             	sub    $0x4,%esp
  8032a4:	68 d4 3d 80 00       	push   $0x803dd4
  8032a9:	6a 3a                	push   $0x3a
  8032ab:	68 c8 3d 80 00       	push   $0x803dc8
  8032b0:	e8 88 fe ff ff       	call   80313d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8032b5:	ff 45 f0             	incl   -0x10(%ebp)
  8032b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032bb:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8032be:	0f 8c 2f ff ff ff    	jl     8031f3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8032c4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8032cb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8032d2:	eb 26                	jmp    8032fa <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8032d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8032d9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8032df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8032e2:	89 d0                	mov    %edx,%eax
  8032e4:	01 c0                	add    %eax,%eax
  8032e6:	01 d0                	add    %edx,%eax
  8032e8:	c1 e0 03             	shl    $0x3,%eax
  8032eb:	01 c8                	add    %ecx,%eax
  8032ed:	8a 40 04             	mov    0x4(%eax),%al
  8032f0:	3c 01                	cmp    $0x1,%al
  8032f2:	75 03                	jne    8032f7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8032f4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8032f7:	ff 45 e0             	incl   -0x20(%ebp)
  8032fa:	a1 20 40 80 00       	mov    0x804020,%eax
  8032ff:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803305:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803308:	39 c2                	cmp    %eax,%edx
  80330a:	77 c8                	ja     8032d4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80330c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80330f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803312:	74 14                	je     803328 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803314:	83 ec 04             	sub    $0x4,%esp
  803317:	68 28 3e 80 00       	push   $0x803e28
  80331c:	6a 44                	push   $0x44
  80331e:	68 c8 3d 80 00       	push   $0x803dc8
  803323:	e8 15 fe ff ff       	call   80313d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803328:	90                   	nop
  803329:	c9                   	leave  
  80332a:	c3                   	ret    
  80332b:	90                   	nop

0080332c <__udivdi3>:
  80332c:	55                   	push   %ebp
  80332d:	57                   	push   %edi
  80332e:	56                   	push   %esi
  80332f:	53                   	push   %ebx
  803330:	83 ec 1c             	sub    $0x1c,%esp
  803333:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803337:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80333b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80333f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803343:	89 ca                	mov    %ecx,%edx
  803345:	89 f8                	mov    %edi,%eax
  803347:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80334b:	85 f6                	test   %esi,%esi
  80334d:	75 2d                	jne    80337c <__udivdi3+0x50>
  80334f:	39 cf                	cmp    %ecx,%edi
  803351:	77 65                	ja     8033b8 <__udivdi3+0x8c>
  803353:	89 fd                	mov    %edi,%ebp
  803355:	85 ff                	test   %edi,%edi
  803357:	75 0b                	jne    803364 <__udivdi3+0x38>
  803359:	b8 01 00 00 00       	mov    $0x1,%eax
  80335e:	31 d2                	xor    %edx,%edx
  803360:	f7 f7                	div    %edi
  803362:	89 c5                	mov    %eax,%ebp
  803364:	31 d2                	xor    %edx,%edx
  803366:	89 c8                	mov    %ecx,%eax
  803368:	f7 f5                	div    %ebp
  80336a:	89 c1                	mov    %eax,%ecx
  80336c:	89 d8                	mov    %ebx,%eax
  80336e:	f7 f5                	div    %ebp
  803370:	89 cf                	mov    %ecx,%edi
  803372:	89 fa                	mov    %edi,%edx
  803374:	83 c4 1c             	add    $0x1c,%esp
  803377:	5b                   	pop    %ebx
  803378:	5e                   	pop    %esi
  803379:	5f                   	pop    %edi
  80337a:	5d                   	pop    %ebp
  80337b:	c3                   	ret    
  80337c:	39 ce                	cmp    %ecx,%esi
  80337e:	77 28                	ja     8033a8 <__udivdi3+0x7c>
  803380:	0f bd fe             	bsr    %esi,%edi
  803383:	83 f7 1f             	xor    $0x1f,%edi
  803386:	75 40                	jne    8033c8 <__udivdi3+0x9c>
  803388:	39 ce                	cmp    %ecx,%esi
  80338a:	72 0a                	jb     803396 <__udivdi3+0x6a>
  80338c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803390:	0f 87 9e 00 00 00    	ja     803434 <__udivdi3+0x108>
  803396:	b8 01 00 00 00       	mov    $0x1,%eax
  80339b:	89 fa                	mov    %edi,%edx
  80339d:	83 c4 1c             	add    $0x1c,%esp
  8033a0:	5b                   	pop    %ebx
  8033a1:	5e                   	pop    %esi
  8033a2:	5f                   	pop    %edi
  8033a3:	5d                   	pop    %ebp
  8033a4:	c3                   	ret    
  8033a5:	8d 76 00             	lea    0x0(%esi),%esi
  8033a8:	31 ff                	xor    %edi,%edi
  8033aa:	31 c0                	xor    %eax,%eax
  8033ac:	89 fa                	mov    %edi,%edx
  8033ae:	83 c4 1c             	add    $0x1c,%esp
  8033b1:	5b                   	pop    %ebx
  8033b2:	5e                   	pop    %esi
  8033b3:	5f                   	pop    %edi
  8033b4:	5d                   	pop    %ebp
  8033b5:	c3                   	ret    
  8033b6:	66 90                	xchg   %ax,%ax
  8033b8:	89 d8                	mov    %ebx,%eax
  8033ba:	f7 f7                	div    %edi
  8033bc:	31 ff                	xor    %edi,%edi
  8033be:	89 fa                	mov    %edi,%edx
  8033c0:	83 c4 1c             	add    $0x1c,%esp
  8033c3:	5b                   	pop    %ebx
  8033c4:	5e                   	pop    %esi
  8033c5:	5f                   	pop    %edi
  8033c6:	5d                   	pop    %ebp
  8033c7:	c3                   	ret    
  8033c8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8033cd:	89 eb                	mov    %ebp,%ebx
  8033cf:	29 fb                	sub    %edi,%ebx
  8033d1:	89 f9                	mov    %edi,%ecx
  8033d3:	d3 e6                	shl    %cl,%esi
  8033d5:	89 c5                	mov    %eax,%ebp
  8033d7:	88 d9                	mov    %bl,%cl
  8033d9:	d3 ed                	shr    %cl,%ebp
  8033db:	89 e9                	mov    %ebp,%ecx
  8033dd:	09 f1                	or     %esi,%ecx
  8033df:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8033e3:	89 f9                	mov    %edi,%ecx
  8033e5:	d3 e0                	shl    %cl,%eax
  8033e7:	89 c5                	mov    %eax,%ebp
  8033e9:	89 d6                	mov    %edx,%esi
  8033eb:	88 d9                	mov    %bl,%cl
  8033ed:	d3 ee                	shr    %cl,%esi
  8033ef:	89 f9                	mov    %edi,%ecx
  8033f1:	d3 e2                	shl    %cl,%edx
  8033f3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033f7:	88 d9                	mov    %bl,%cl
  8033f9:	d3 e8                	shr    %cl,%eax
  8033fb:	09 c2                	or     %eax,%edx
  8033fd:	89 d0                	mov    %edx,%eax
  8033ff:	89 f2                	mov    %esi,%edx
  803401:	f7 74 24 0c          	divl   0xc(%esp)
  803405:	89 d6                	mov    %edx,%esi
  803407:	89 c3                	mov    %eax,%ebx
  803409:	f7 e5                	mul    %ebp
  80340b:	39 d6                	cmp    %edx,%esi
  80340d:	72 19                	jb     803428 <__udivdi3+0xfc>
  80340f:	74 0b                	je     80341c <__udivdi3+0xf0>
  803411:	89 d8                	mov    %ebx,%eax
  803413:	31 ff                	xor    %edi,%edi
  803415:	e9 58 ff ff ff       	jmp    803372 <__udivdi3+0x46>
  80341a:	66 90                	xchg   %ax,%ax
  80341c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803420:	89 f9                	mov    %edi,%ecx
  803422:	d3 e2                	shl    %cl,%edx
  803424:	39 c2                	cmp    %eax,%edx
  803426:	73 e9                	jae    803411 <__udivdi3+0xe5>
  803428:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80342b:	31 ff                	xor    %edi,%edi
  80342d:	e9 40 ff ff ff       	jmp    803372 <__udivdi3+0x46>
  803432:	66 90                	xchg   %ax,%ax
  803434:	31 c0                	xor    %eax,%eax
  803436:	e9 37 ff ff ff       	jmp    803372 <__udivdi3+0x46>
  80343b:	90                   	nop

0080343c <__umoddi3>:
  80343c:	55                   	push   %ebp
  80343d:	57                   	push   %edi
  80343e:	56                   	push   %esi
  80343f:	53                   	push   %ebx
  803440:	83 ec 1c             	sub    $0x1c,%esp
  803443:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803447:	8b 74 24 34          	mov    0x34(%esp),%esi
  80344b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80344f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803453:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803457:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80345b:	89 f3                	mov    %esi,%ebx
  80345d:	89 fa                	mov    %edi,%edx
  80345f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803463:	89 34 24             	mov    %esi,(%esp)
  803466:	85 c0                	test   %eax,%eax
  803468:	75 1a                	jne    803484 <__umoddi3+0x48>
  80346a:	39 f7                	cmp    %esi,%edi
  80346c:	0f 86 a2 00 00 00    	jbe    803514 <__umoddi3+0xd8>
  803472:	89 c8                	mov    %ecx,%eax
  803474:	89 f2                	mov    %esi,%edx
  803476:	f7 f7                	div    %edi
  803478:	89 d0                	mov    %edx,%eax
  80347a:	31 d2                	xor    %edx,%edx
  80347c:	83 c4 1c             	add    $0x1c,%esp
  80347f:	5b                   	pop    %ebx
  803480:	5e                   	pop    %esi
  803481:	5f                   	pop    %edi
  803482:	5d                   	pop    %ebp
  803483:	c3                   	ret    
  803484:	39 f0                	cmp    %esi,%eax
  803486:	0f 87 ac 00 00 00    	ja     803538 <__umoddi3+0xfc>
  80348c:	0f bd e8             	bsr    %eax,%ebp
  80348f:	83 f5 1f             	xor    $0x1f,%ebp
  803492:	0f 84 ac 00 00 00    	je     803544 <__umoddi3+0x108>
  803498:	bf 20 00 00 00       	mov    $0x20,%edi
  80349d:	29 ef                	sub    %ebp,%edi
  80349f:	89 fe                	mov    %edi,%esi
  8034a1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8034a5:	89 e9                	mov    %ebp,%ecx
  8034a7:	d3 e0                	shl    %cl,%eax
  8034a9:	89 d7                	mov    %edx,%edi
  8034ab:	89 f1                	mov    %esi,%ecx
  8034ad:	d3 ef                	shr    %cl,%edi
  8034af:	09 c7                	or     %eax,%edi
  8034b1:	89 e9                	mov    %ebp,%ecx
  8034b3:	d3 e2                	shl    %cl,%edx
  8034b5:	89 14 24             	mov    %edx,(%esp)
  8034b8:	89 d8                	mov    %ebx,%eax
  8034ba:	d3 e0                	shl    %cl,%eax
  8034bc:	89 c2                	mov    %eax,%edx
  8034be:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034c2:	d3 e0                	shl    %cl,%eax
  8034c4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8034c8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034cc:	89 f1                	mov    %esi,%ecx
  8034ce:	d3 e8                	shr    %cl,%eax
  8034d0:	09 d0                	or     %edx,%eax
  8034d2:	d3 eb                	shr    %cl,%ebx
  8034d4:	89 da                	mov    %ebx,%edx
  8034d6:	f7 f7                	div    %edi
  8034d8:	89 d3                	mov    %edx,%ebx
  8034da:	f7 24 24             	mull   (%esp)
  8034dd:	89 c6                	mov    %eax,%esi
  8034df:	89 d1                	mov    %edx,%ecx
  8034e1:	39 d3                	cmp    %edx,%ebx
  8034e3:	0f 82 87 00 00 00    	jb     803570 <__umoddi3+0x134>
  8034e9:	0f 84 91 00 00 00    	je     803580 <__umoddi3+0x144>
  8034ef:	8b 54 24 04          	mov    0x4(%esp),%edx
  8034f3:	29 f2                	sub    %esi,%edx
  8034f5:	19 cb                	sbb    %ecx,%ebx
  8034f7:	89 d8                	mov    %ebx,%eax
  8034f9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8034fd:	d3 e0                	shl    %cl,%eax
  8034ff:	89 e9                	mov    %ebp,%ecx
  803501:	d3 ea                	shr    %cl,%edx
  803503:	09 d0                	or     %edx,%eax
  803505:	89 e9                	mov    %ebp,%ecx
  803507:	d3 eb                	shr    %cl,%ebx
  803509:	89 da                	mov    %ebx,%edx
  80350b:	83 c4 1c             	add    $0x1c,%esp
  80350e:	5b                   	pop    %ebx
  80350f:	5e                   	pop    %esi
  803510:	5f                   	pop    %edi
  803511:	5d                   	pop    %ebp
  803512:	c3                   	ret    
  803513:	90                   	nop
  803514:	89 fd                	mov    %edi,%ebp
  803516:	85 ff                	test   %edi,%edi
  803518:	75 0b                	jne    803525 <__umoddi3+0xe9>
  80351a:	b8 01 00 00 00       	mov    $0x1,%eax
  80351f:	31 d2                	xor    %edx,%edx
  803521:	f7 f7                	div    %edi
  803523:	89 c5                	mov    %eax,%ebp
  803525:	89 f0                	mov    %esi,%eax
  803527:	31 d2                	xor    %edx,%edx
  803529:	f7 f5                	div    %ebp
  80352b:	89 c8                	mov    %ecx,%eax
  80352d:	f7 f5                	div    %ebp
  80352f:	89 d0                	mov    %edx,%eax
  803531:	e9 44 ff ff ff       	jmp    80347a <__umoddi3+0x3e>
  803536:	66 90                	xchg   %ax,%ax
  803538:	89 c8                	mov    %ecx,%eax
  80353a:	89 f2                	mov    %esi,%edx
  80353c:	83 c4 1c             	add    $0x1c,%esp
  80353f:	5b                   	pop    %ebx
  803540:	5e                   	pop    %esi
  803541:	5f                   	pop    %edi
  803542:	5d                   	pop    %ebp
  803543:	c3                   	ret    
  803544:	3b 04 24             	cmp    (%esp),%eax
  803547:	72 06                	jb     80354f <__umoddi3+0x113>
  803549:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80354d:	77 0f                	ja     80355e <__umoddi3+0x122>
  80354f:	89 f2                	mov    %esi,%edx
  803551:	29 f9                	sub    %edi,%ecx
  803553:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803557:	89 14 24             	mov    %edx,(%esp)
  80355a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80355e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803562:	8b 14 24             	mov    (%esp),%edx
  803565:	83 c4 1c             	add    $0x1c,%esp
  803568:	5b                   	pop    %ebx
  803569:	5e                   	pop    %esi
  80356a:	5f                   	pop    %edi
  80356b:	5d                   	pop    %ebp
  80356c:	c3                   	ret    
  80356d:	8d 76 00             	lea    0x0(%esi),%esi
  803570:	2b 04 24             	sub    (%esp),%eax
  803573:	19 fa                	sbb    %edi,%edx
  803575:	89 d1                	mov    %edx,%ecx
  803577:	89 c6                	mov    %eax,%esi
  803579:	e9 71 ff ff ff       	jmp    8034ef <__umoddi3+0xb3>
  80357e:	66 90                	xchg   %ax,%ax
  803580:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803584:	72 ea                	jb     803570 <__umoddi3+0x134>
  803586:	89 d9                	mov    %ebx,%ecx
  803588:	e9 62 ff ff ff       	jmp    8034ef <__umoddi3+0xb3>
