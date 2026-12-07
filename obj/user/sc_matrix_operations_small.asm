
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
  800065:	e8 f0 24 00 00       	call   80255a <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 20 3a 80 00       	push   $0x803a20
  800072:	e8 05 0d 00 00       	call   800d7c <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 24 3a 80 00       	push   $0x803a24
  800082:	e8 f5 0c 00 00       	call   800d7c <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 48 3a 80 00       	push   $0x803a48
  800092:	e8 e5 0c 00 00       	call   800d7c <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 24 3a 80 00       	push   $0x803a24
  8000a2:	e8 d5 0c 00 00       	call   800d7c <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 20 3a 80 00       	push   $0x803a20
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
  8000e0:	68 6c 3a 80 00       	push   $0x803a6c
  8000e5:	e8 92 0c 00 00       	call   800d7c <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 8e 3a 80 00       	push   $0x803a8e
  8000f5:	e8 82 0c 00 00       	call   800d7c <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 97 3a 80 00       	push   $0x803a97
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
  800130:	68 a5 3a 80 00       	push   $0x803aa5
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
  800151:	68 b3 3a 80 00       	push   $0x803ab3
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
  800181:	e8 ee 23 00 00       	call   802574 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  800186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800189:	c1 e0 02             	shl    $0x2,%eax
  80018c:	83 ec 0c             	sub    $0xc,%esp
  80018f:	50                   	push   %eax
  800190:	e8 ea 1c 00 00       	call   801e7f <malloc>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	c1 e0 02             	shl    $0x2,%eax
  8001a1:	83 ec 0c             	sub    $0xc,%esp
  8001a4:	50                   	push   %eax
  8001a5:	e8 d5 1c 00 00       	call   801e7f <malloc>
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
  8001d3:	e8 a7 1c 00 00       	call   801e7f <malloc>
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
  8001f7:	e8 83 1c 00 00       	call   801e7f <malloc>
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
  8002b3:	e8 a2 22 00 00       	call   80255a <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 8e 3a 80 00       	push   $0x803a8e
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
  8002e0:	68 c3 3a 80 00       	push   $0x803ac3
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
  800308:	68 d0 3a 80 00       	push   $0x803ad0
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
  800330:	68 dd 3a 80 00       	push   $0x803add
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
  800353:	e8 1c 22 00 00       	call   802574 <sys_unlock_cons>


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
  8003d4:	e8 81 21 00 00       	call   80255a <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 ea 3a 80 00       	push   $0x803aea
  8003e1:	e8 96 09 00 00       	call   800d7c <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 86 21 00 00       	call   802574 <sys_unlock_cons>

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
  80040c:	e8 b8 1c 00 00       	call   8020c9 <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 9b 1c 00 00       	call   8020c9 <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 7e 1c 00 00       	call   8020c9 <free>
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
  80045f:	e8 65 1c 00 00       	call   8020c9 <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 57 1c 00 00       	call   8020c9 <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 49 1c 00 00       	call   8020c9 <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 cf 20 00 00       	call   80255a <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 03 3b 80 00       	push   $0x803b03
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
  8004c8:	e8 a7 20 00 00       	call   802574 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 fe 23 00 00       	call   8028da <inctst>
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
  8004f5:	e8 85 19 00 00       	call   801e7f <malloc>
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
  800523:	e8 57 19 00 00       	call   801e7f <malloc>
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
  800643:	e8 37 18 00 00       	call   801e7f <malloc>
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
  800671:	e8 09 18 00 00       	call   801e7f <malloc>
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
  80071f:	e8 5b 17 00 00       	call   801e7f <malloc>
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
  80074d:	e8 2d 17 00 00       	call   801e7f <malloc>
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
  800936:	68 21 3b 80 00       	push   $0x803b21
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
  800951:	68 28 3b 80 00       	push   $0x803b28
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
  8009a7:	68 2c 3b 80 00       	push   $0x803b2c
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
  8009c2:	68 28 3b 80 00       	push   $0x803b28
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
  8009f1:	e8 ac 1c 00 00       	call   8026a2 <sys_cputc>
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
  800a02:	e8 3a 1b 00 00       	call   802541 <sys_cgetc>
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
  800a2b:	e8 a2 1d 00 00       	call   8027d2 <sys_getenvindex>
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
  800a9c:	bb b3 3c 80 00       	mov    $0x803cb3,%ebx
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
  800ad4:	e8 f9 1e 00 00       	call   8029d2 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 79 1a 00 00       	call   80255a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 50 3b 80 00       	push   $0x803b50
  800ae9:	e8 8e 02 00 00       	call   800d7c <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 f3 1e 00 00       	call   8029f0 <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb 17 3d 80 00       	mov    $0x803d17,%ebx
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
  800b33:	e8 9a 1e 00 00       	call   8029d2 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 78 3b 80 00       	push   $0x803b78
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
  800b6b:	68 9c 3b 80 00       	push   $0x803b9c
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
  800b9c:	68 c8 3b 80 00       	push   $0x803bc8
  800ba1:	e8 d6 01 00 00       	call   800d7c <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 25 3c 80 00       	push   $0x803c25
  800bbd:	e8 ba 01 00 00       	call   800d7c <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 3e 3c 80 00       	push   $0x803c3e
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
  800bf7:	68 5a 3c 80 00       	push   $0x803c5a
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
  800c10:	68 69 3c 80 00       	push   $0x803c69
  800c15:	e8 62 01 00 00       	call   800d7c <cprintf>
  800c1a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c1d:	a1 20 50 80 00       	mov    0x805020,%eax
  800c22:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	50                   	push   %eax
  800c2c:	68 70 3c 80 00       	push   $0x803c70
  800c31:	e8 46 01 00 00       	call   800d7c <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c39:	a1 20 50 80 00       	mov    0x805020,%eax
  800c3e:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	50                   	push   %eax
  800c48:	68 90 3c 80 00       	push   $0x803c90
  800c4d:	e8 2a 01 00 00       	call   800d7c <cprintf>
  800c52:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c55:	83 ec 0c             	sub    $0xc,%esp
  800c58:	68 50 3b 80 00       	push   $0x803b50
  800c5d:	e8 1a 01 00 00       	call   800d7c <cprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c65:	e8 0a 19 00 00       	call   802574 <sys_unlock_cons>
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
  800c83:	e8 16 1b 00 00       	call   80279e <sys_destroy_env>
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
  800c94:	e8 6b 1b 00 00       	call   802804 <sys_exit_env>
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
  800ce7:	e8 2a 18 00 00       	call   802516 <sys_cputs>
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
  800d65:	e8 ac 17 00 00       	call   802516 <sys_cputs>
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
  800df4:	e8 61 17 00 00       	call   80255a <sys_lock_cons>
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
  800e14:	e8 5b 17 00 00       	call   802574 <sys_unlock_cons>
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
  800e5e:	e8 41 29 00 00       	call   8037a4 <__udivdi3>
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
  800eae:	e8 01 2a 00 00       	call   8038b4 <__umoddi3>
  800eb3:	83 c4 10             	add    $0x10,%esp
  800eb6:	05 94 3f 80 00       	add    $0x803f94,%eax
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
  801009:	8b 04 85 b8 3f 80 00 	mov    0x803fb8(,%eax,4),%eax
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
  8010ea:	8b 34 9d 00 3e 80 00 	mov    0x803e00(,%ebx,4),%esi
  8010f1:	85 f6                	test   %esi,%esi
  8010f3:	75 19                	jne    80110e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f5:	53                   	push   %ebx
  8010f6:	68 a5 3f 80 00       	push   $0x803fa5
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
  80110f:	68 ae 3f 80 00       	push   $0x803fae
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
  80113c:	be b1 3f 80 00       	mov    $0x803fb1,%esi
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
  801c70:	e8 e9 0d 00 00       	call   802a5e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c75:	e8 93 0c 00 00       	call   80290d <sys_get_uheap_strategy>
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
  801dff:	e8 7b 00 00 00       	call   801e7f <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801e41:	8b 45 08             	mov    0x8(%ebp),%eax
  801e44:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e4f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801e52:	ff 75 08             	pushl  0x8(%ebp)
  801e55:	e8 46 fe ff ff       	call   801ca0 <ugetindex>
  801e5a:	83 c4 04             	add    $0x4,%esp
  801e5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801e60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e63:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801e6a:	00 00 00 00 
	free(va);
  801e6e:	83 ec 0c             	sub    $0xc,%esp
  801e71:	ff 75 08             	pushl  0x8(%ebp)
  801e74:	e8 50 02 00 00       	call   8020c9 <free>
  801e79:	83 c4 10             	add    $0x10,%esp
}
  801e7c:	90                   	nop
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
  801e82:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e85:	e8 d7 fd ff ff       	call   801c61 <uheap_init>
	if (size == 0) return NULL ;
  801e8a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e8e:	75 0a                	jne    801e9a <malloc+0x1b>
  801e90:	b8 00 00 00 00       	mov    $0x0,%eax
  801e95:	e9 2d 02 00 00       	jmp    8020c7 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9d:	83 c0 0a             	add    $0xa,%eax
  801ea0:	3d 00 08 00 00       	cmp    $0x800,%eax
  801ea5:	77 13                	ja     801eba <malloc+0x3b>
  801ea7:	83 ec 0c             	sub    $0xc,%esp
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	e8 66 0c 00 00       	call   802b18 <alloc_block>
  801eb2:	83 c4 10             	add    $0x10,%esp
  801eb5:	e9 0d 02 00 00       	jmp    8020c7 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801eba:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801ec1:	8b 55 08             	mov    0x8(%ebp),%edx
  801ec4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ec7:	01 d0                	add    %edx,%eax
  801ec9:	48                   	dec    %eax
  801eca:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ecd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed0:	ba 00 00 00 00       	mov    $0x0,%edx
  801ed5:	f7 75 ec             	divl   -0x14(%ebp)
  801ed8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801edb:	29 d0                	sub    %edx,%eax
  801edd:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ee0:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ee7:	76 0a                	jbe    801ef3 <malloc+0x74>
  801ee9:	b8 00 00 00 00       	mov    $0x0,%eax
  801eee:	e9 d4 01 00 00       	jmp    8020c7 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801ef3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801efa:	a1 08 50 80 00       	mov    0x805008,%eax
  801eff:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f02:	eb 4b                	jmp    801f4f <malloc+0xd0>
	{
		if(usz[cur] == size){
  801f04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f07:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f0e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f11:	75 08                	jne    801f1b <malloc+0x9c>
			mx = cur;
  801f13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f16:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801f19:	eb 3d                	jmp    801f58 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801f1b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f22:	74 18                	je     801f3c <malloc+0xbd>
  801f24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f27:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801f2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f31:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f38:	39 c2                	cmp    %eax,%edx
  801f3a:	73 06                	jae    801f42 <malloc+0xc3>
  801f3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f45:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f4f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f56:	75 ac                	jne    801f04 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f58:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f5f:	0f 84 a3 00 00 00    	je     802008 <malloc+0x189>
  801f65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f68:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f6f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f72:	0f 86 90 00 00 00    	jbe    802008 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801f78:	83 ec 0c             	sub    $0xc,%esp
  801f7b:	ff 75 f0             	pushl  -0x10(%ebp)
  801f7e:	e8 3c fd ff ff       	call   801cbf <ugetaddr>
  801f83:	83 c4 10             	add    $0x10,%esp
  801f86:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f93:	2b 45 08             	sub    0x8(%ebp),%eax
  801f96:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f99:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9c:	c1 e8 0c             	shr    $0xc,%eax
  801f9f:	89 c2                	mov    %eax,%edx
  801fa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa4:	01 d0                	add    %edx,%eax
  801fa6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801fa9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fac:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801fb3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801fb6:	83 ec 0c             	sub    $0xc,%esp
  801fb9:	ff 75 f0             	pushl  -0x10(%ebp)
  801fbc:	e8 0e fd ff ff       	call   801ccf <uremgap>
  801fc1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc7:	8b 55 08             	mov    0x8(%ebp),%edx
  801fca:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801fd1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fd4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fd7:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801fde:	83 ec 08             	sub    $0x8,%esp
  801fe1:	ff 75 dc             	pushl  -0x24(%ebp)
  801fe4:	ff 75 d8             	pushl  -0x28(%ebp)
  801fe7:	e8 7f fd ff ff       	call   801d6b <uaddgap>
  801fec:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fef:	83 ec 08             	sub    $0x8,%esp
  801ff2:	ff 75 08             	pushl  0x8(%ebp)
  801ff5:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ff8:	e8 45 0a 00 00       	call   802a42 <sys_allocate_user_mem>
  801ffd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802000:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802003:	e9 bf 00 00 00       	jmp    8020c7 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802008:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80200f:	74 51                	je     802062 <malloc+0x1e3>
  802011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802014:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80201b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80201e:	75 42                	jne    802062 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  802020:	83 ec 0c             	sub    $0xc,%esp
  802023:	ff 75 f0             	pushl  -0x10(%ebp)
  802026:	e8 94 fc ff ff       	call   801cbf <ugetaddr>
  80202b:	83 c4 10             	add    $0x10,%esp
  80202e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802031:	83 ec 0c             	sub    $0xc,%esp
  802034:	ff 75 f0             	pushl  -0x10(%ebp)
  802037:	e8 93 fc ff ff       	call   801ccf <uremgap>
  80203c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80203f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802042:	8b 55 08             	mov    0x8(%ebp),%edx
  802045:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80204c:	83 ec 08             	sub    $0x8,%esp
  80204f:	ff 75 08             	pushl  0x8(%ebp)
  802052:	ff 75 d4             	pushl  -0x2c(%ebp)
  802055:	e8 e8 09 00 00       	call   802a42 <sys_allocate_user_mem>
  80205a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80205d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802060:	eb 65                	jmp    8020c7 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802062:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802067:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80206c:	29 c2                	sub    %eax,%edx
  80206e:	89 d0                	mov    %edx,%eax
  802070:	3b 45 08             	cmp    0x8(%ebp),%eax
  802073:	73 07                	jae    80207c <malloc+0x1fd>
  802075:	b8 00 00 00 00       	mov    $0x0,%eax
  80207a:	eb 4b                	jmp    8020c7 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  80207c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802081:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802084:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802087:	83 ec 0c             	sub    $0xc,%esp
  80208a:	50                   	push   %eax
  80208b:	e8 10 fc ff ff       	call   801ca0 <ugetindex>
  802090:	83 c4 10             	add    $0x10,%esp
  802093:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802096:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802099:	8b 55 08             	mov    0x8(%ebp),%edx
  80209c:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  8020a3:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8020a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ac:	01 d0                	add    %edx,%eax
  8020ae:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8020b3:	83 ec 08             	sub    $0x8,%esp
  8020b6:	ff 75 08             	pushl  0x8(%ebp)
  8020b9:	ff 75 d0             	pushl  -0x30(%ebp)
  8020bc:	e8 81 09 00 00       	call   802a42 <sys_allocate_user_mem>
  8020c1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8020c4:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8020c7:	c9                   	leave  
  8020c8:	c3                   	ret    

008020c9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8020c9:	55                   	push   %ebp
  8020ca:	89 e5                	mov    %esp,%ebp
  8020cc:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020d8:	85 c0                	test   %eax,%eax
  8020da:	0f 89 fd 01 00 00    	jns    8022dd <free+0x214>
  8020e0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020e5:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020e8:	0f 83 ef 01 00 00    	jae    8022dd <free+0x214>
  8020ee:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020f2:	0f 84 e5 01 00 00    	je     8022dd <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020fb:	50                   	push   %eax
  8020fc:	e8 9f fb ff ff       	call   801ca0 <ugetindex>
  802101:	83 c4 04             	add    $0x4,%esp
  802104:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802107:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80210a:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802111:	85 c0                	test   %eax,%eax
  802113:	74 13                	je     802128 <free+0x5f>
		free_block(virtual_address);
  802115:	83 ec 0c             	sub    $0xc,%esp
  802118:	ff 75 08             	pushl  0x8(%ebp)
  80211b:	e8 ae 0e 00 00       	call   802fce <free_block>
  802120:	83 c4 10             	add    $0x10,%esp
		return;
  802123:	e9 b9 01 00 00       	jmp    8022e1 <free+0x218>
	}
	uint32 size = usz[index];
  802128:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80212b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802132:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802135:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802138:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80213b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802142:	a1 08 50 80 00       	mov    0x805008,%eax
  802147:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80214a:	eb 1b                	jmp    802167 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80214c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802152:	73 1e                	jae    802172 <free+0xa9>
  802154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802157:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80215a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802164:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802167:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80216e:	75 dc                	jne    80214c <free+0x83>
  802170:	eb 01                	jmp    802173 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802172:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802173:	83 ec 08             	sub    $0x8,%esp
  802176:	ff 75 e0             	pushl  -0x20(%ebp)
  802179:	ff 75 f0             	pushl  -0x10(%ebp)
  80217c:	e8 ea fb ff ff       	call   801d6b <uaddgap>
  802181:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802184:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802187:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80218e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802191:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802194:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80219b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80219e:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8021a5:	74 55                	je     8021fc <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8021a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021aa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021b1:	c1 e8 0c             	shr    $0xc,%eax
  8021b4:	89 c2                	mov    %eax,%edx
  8021b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b9:	01 d0                	add    %edx,%eax
  8021bb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8021be:	75 3c                	jne    8021fc <free+0x133>
			usz[cur] += usz[nxt];
  8021c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021c3:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8021ca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021cd:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021d4:	01 c2                	add    %eax,%edx
  8021d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021d9:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8021e0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021e3:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021ea:	00 00 00 00 
			uremgap(nxt);
  8021ee:	83 ec 0c             	sub    $0xc,%esp
  8021f1:	ff 75 dc             	pushl  -0x24(%ebp)
  8021f4:	e8 d6 fa ff ff       	call   801ccf <uremgap>
  8021f9:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021fc:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802203:	74 5b                	je     802260 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802205:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802208:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80220f:	c1 e8 0c             	shr    $0xc,%eax
  802212:	89 c2                	mov    %eax,%edx
  802214:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802217:	01 d0                	add    %edx,%eax
  802219:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80221c:	75 42                	jne    802260 <free+0x197>
			usz[prv] += usz[cur];
  80221e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802221:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802228:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80222b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802232:	01 c2                	add    %eax,%edx
  802234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802237:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  80223e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802241:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802248:	00 00 00 00 
			uremgap(cur);
  80224c:	83 ec 0c             	sub    $0xc,%esp
  80224f:	ff 75 e0             	pushl  -0x20(%ebp)
  802252:	e8 78 fa ff ff       	call   801ccf <uremgap>
  802257:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80225a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80225d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802260:	83 ec 08             	sub    $0x8,%esp
  802263:	ff 75 e4             	pushl  -0x1c(%ebp)
  802266:	ff 75 ec             	pushl  -0x14(%ebp)
  802269:	e8 b8 07 00 00       	call   802a26 <sys_free_user_mem>
  80226e:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802271:	eb 5c                	jmp    8022cf <free+0x206>
		uint32 tmp = ULastGap;
  802273:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802278:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80227b:	83 ec 0c             	sub    $0xc,%esp
  80227e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802281:	e8 39 fa ff ff       	call   801cbf <ugetaddr>
  802286:	83 c4 10             	add    $0x10,%esp
  802289:	89 c2                	mov    %eax,%edx
  80228b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80228e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802295:	01 c2                	add    %eax,%edx
  802297:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80229c:	39 c2                	cmp    %eax,%edx
  80229e:	75 40                	jne    8022e0 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8022a0:	83 ec 0c             	sub    $0xc,%esp
  8022a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022a6:	e8 14 fa ff ff       	call   801cbf <ugetaddr>
  8022ab:	83 c4 10             	add    $0x10,%esp
  8022ae:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8022b3:	83 ec 0c             	sub    $0xc,%esp
  8022b6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022b9:	e8 11 fa ff ff       	call   801ccf <uremgap>
  8022be:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8022c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022c4:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8022cb:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022cf:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022d4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022d9:	75 98                	jne    802273 <free+0x1aa>
  8022db:	eb 04                	jmp    8022e1 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022dd:	90                   	nop
  8022de:	eb 01                	jmp    8022e1 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022e0:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022e1:	c9                   	leave  
  8022e2:	c3                   	ret    

008022e3 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022e3:	55                   	push   %ebp
  8022e4:	89 e5                	mov    %esp,%ebp
  8022e6:	83 ec 38             	sub    $0x38,%esp
  8022e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8022ec:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022ef:	e8 6d f9 ff ff       	call   801c61 <uheap_init>
	if (size == 0) return NULL ;
  8022f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022f8:	75 0a                	jne    802304 <smalloc+0x21>
  8022fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ff:	e9 93 00 00 00       	jmp    802397 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802304:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80230b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	01 d0                	add    %edx,%eax
  802313:	48                   	dec    %eax
  802314:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802317:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80231a:	ba 00 00 00 00       	mov    $0x0,%edx
  80231f:	f7 75 f4             	divl   -0xc(%ebp)
  802322:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802325:	29 d0                	sub    %edx,%eax
  802327:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80232a:	83 ec 0c             	sub    $0xc,%esp
  80232d:	ff 75 ec             	pushl  -0x14(%ebp)
  802330:	e8 4a fb ff ff       	call   801e7f <malloc>
  802335:	83 c4 10             	add    $0x10,%esp
  802338:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80233b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80233f:	75 07                	jne    802348 <smalloc+0x65>
  802341:	b8 00 00 00 00       	mov    $0x0,%eax
  802346:	eb 4f                	jmp    802397 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802348:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80234c:	ff 75 e8             	pushl  -0x18(%ebp)
  80234f:	50                   	push   %eax
  802350:	ff 75 0c             	pushl  0xc(%ebp)
  802353:	ff 75 08             	pushl  0x8(%ebp)
  802356:	e8 87 03 00 00       	call   8026e2 <sys_create_shared_object>
  80235b:	83 c4 10             	add    $0x10,%esp
  80235e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802361:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802365:	7f 15                	jg     80237c <smalloc+0x99>
		free(va);
  802367:	83 ec 0c             	sub    $0xc,%esp
  80236a:	ff 75 e8             	pushl  -0x18(%ebp)
  80236d:	e8 57 fd ff ff       	call   8020c9 <free>
  802372:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802375:	b8 00 00 00 00       	mov    $0x0,%eax
  80237a:	eb 1b                	jmp    802397 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  80237c:	83 ec 0c             	sub    $0xc,%esp
  80237f:	ff 75 e8             	pushl  -0x18(%ebp)
  802382:	e8 19 f9 ff ff       	call   801ca0 <ugetindex>
  802387:	83 c4 10             	add    $0x10,%esp
  80238a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80238d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802394:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802397:	c9                   	leave  
  802398:	c3                   	ret    

00802399 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802399:	55                   	push   %ebp
  80239a:	89 e5                	mov    %esp,%ebp
  80239c:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80239f:	e8 bd f8 ff ff       	call   801c61 <uheap_init>
	//==============================================================
	int size = 0;
  8023a4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8023ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ae:	83 ec 04             	sub    $0x4,%esp
  8023b1:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8023b4:	52                   	push   %edx
  8023b5:	ff 75 0c             	pushl  0xc(%ebp)
  8023b8:	50                   	push   %eax
  8023b9:	e8 4e 03 00 00       	call   80270c <sys_get_share_info>
  8023be:	83 c4 10             	add    $0x10,%esp
  8023c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8023c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023c8:	7f 0a                	jg     8023d4 <sget+0x3b>
  8023ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8023cf:	e9 91 00 00 00       	jmp    802465 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8023d4:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023de:	89 c2                	mov    %eax,%edx
  8023e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e3:	01 d0                	add    %edx,%eax
  8023e5:	48                   	dec    %eax
  8023e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8023f1:	f7 75 f0             	divl   -0x10(%ebp)
  8023f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023f7:	29 d0                	sub    %edx,%eax
  8023f9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ff:	83 ec 0c             	sub    $0xc,%esp
  802402:	50                   	push   %eax
  802403:	e8 77 fa ff ff       	call   801e7f <malloc>
  802408:	83 c4 10             	add    $0x10,%esp
  80240b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80240e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802412:	75 07                	jne    80241b <sget+0x82>
  802414:	b8 00 00 00 00       	mov    $0x0,%eax
  802419:	eb 4a                	jmp    802465 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80241b:	83 ec 08             	sub    $0x8,%esp
  80241e:	ff 75 e8             	pushl  -0x18(%ebp)
  802421:	ff 75 f4             	pushl  -0xc(%ebp)
  802424:	e8 01 03 00 00       	call   80272a <sys_get_shared_object>
  802429:	83 c4 10             	add    $0x10,%esp
  80242c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80242f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802433:	74 15                	je     80244a <sget+0xb1>
		free(va);
  802435:	83 ec 0c             	sub    $0xc,%esp
  802438:	ff 75 e8             	pushl  -0x18(%ebp)
  80243b:	e8 89 fc ff ff       	call   8020c9 <free>
  802440:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802443:	b8 00 00 00 00       	mov    $0x0,%eax
  802448:	eb 1b                	jmp    802465 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80244a:	83 ec 0c             	sub    $0xc,%esp
  80244d:	ff 75 e8             	pushl  -0x18(%ebp)
  802450:	e8 4b f8 ff ff       	call   801ca0 <ugetindex>
  802455:	83 c4 10             	add    $0x10,%esp
  802458:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80245b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802462:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802465:	c9                   	leave  
  802466:	c3                   	ret    

00802467 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802467:	55                   	push   %ebp
  802468:	89 e5                	mov    %esp,%ebp
  80246a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  80246d:	8b 45 08             	mov    0x8(%ebp),%eax
  802470:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802473:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802476:	85 c0                	test   %eax,%eax
  802478:	79 6b                	jns    8024e5 <sfree+0x7e>
  80247a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80247f:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802482:	73 61                	jae    8024e5 <sfree+0x7e>
  802484:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802487:	25 ff 0f 00 00       	and    $0xfff,%eax
  80248c:	85 c0                	test   %eax,%eax
  80248e:	75 55                	jne    8024e5 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802490:	ff 75 08             	pushl  0x8(%ebp)
  802493:	e8 08 f8 ff ff       	call   801ca0 <ugetindex>
  802498:	83 c4 04             	add    $0x4,%esp
  80249b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  80249e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8024a8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8024ab:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8024af:	74 37                	je     8024e8 <sfree+0x81>
  8024b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024b4:	83 ec 08             	sub    $0x8,%esp
  8024b7:	ff 75 08             	pushl  0x8(%ebp)
  8024ba:	50                   	push   %eax
  8024bb:	e8 87 02 00 00       	call   802747 <sys_delete_shared_object>
  8024c0:	83 c4 10             	add    $0x10,%esp
  8024c3:	85 c0                	test   %eax,%eax
  8024c5:	75 21                	jne    8024e8 <sfree+0x81>
	Shared_ID[i]=0;
  8024c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ca:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024d1:	00 00 00 00 
	free(virtual_address);
  8024d5:	83 ec 0c             	sub    $0xc,%esp
  8024d8:	ff 75 08             	pushl  0x8(%ebp)
  8024db:	e8 e9 fb ff ff       	call   8020c9 <free>
  8024e0:	83 c4 10             	add    $0x10,%esp
  8024e3:	eb 04                	jmp    8024e9 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8024e5:	90                   	nop
  8024e6:	eb 01                	jmp    8024e9 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8024e8:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8024e9:	c9                   	leave  
  8024ea:	c3                   	ret    

008024eb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024eb:	55                   	push   %ebp
  8024ec:	89 e5                	mov    %esp,%ebp
  8024ee:	57                   	push   %edi
  8024ef:	56                   	push   %esi
  8024f0:	53                   	push   %ebx
  8024f1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8024f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024fd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802500:	8b 7d 18             	mov    0x18(%ebp),%edi
  802503:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802506:	cd 30                	int    $0x30
  802508:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80250b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80250e:	83 c4 10             	add    $0x10,%esp
  802511:	5b                   	pop    %ebx
  802512:	5e                   	pop    %esi
  802513:	5f                   	pop    %edi
  802514:	5d                   	pop    %ebp
  802515:	c3                   	ret    

00802516 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802516:	55                   	push   %ebp
  802517:	89 e5                	mov    %esp,%ebp
  802519:	83 ec 04             	sub    $0x4,%esp
  80251c:	8b 45 10             	mov    0x10(%ebp),%eax
  80251f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802522:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802525:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802529:	8b 45 08             	mov    0x8(%ebp),%eax
  80252c:	6a 00                	push   $0x0
  80252e:	51                   	push   %ecx
  80252f:	52                   	push   %edx
  802530:	ff 75 0c             	pushl  0xc(%ebp)
  802533:	50                   	push   %eax
  802534:	6a 00                	push   $0x0
  802536:	e8 b0 ff ff ff       	call   8024eb <syscall>
  80253b:	83 c4 18             	add    $0x18,%esp
}
  80253e:	90                   	nop
  80253f:	c9                   	leave  
  802540:	c3                   	ret    

00802541 <sys_cgetc>:

int
sys_cgetc(void)
{
  802541:	55                   	push   %ebp
  802542:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802544:	6a 00                	push   $0x0
  802546:	6a 00                	push   $0x0
  802548:	6a 00                	push   $0x0
  80254a:	6a 00                	push   $0x0
  80254c:	6a 00                	push   $0x0
  80254e:	6a 02                	push   $0x2
  802550:	e8 96 ff ff ff       	call   8024eb <syscall>
  802555:	83 c4 18             	add    $0x18,%esp
}
  802558:	c9                   	leave  
  802559:	c3                   	ret    

0080255a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80255a:	55                   	push   %ebp
  80255b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	6a 00                	push   $0x0
  802565:	6a 00                	push   $0x0
  802567:	6a 03                	push   $0x3
  802569:	e8 7d ff ff ff       	call   8024eb <syscall>
  80256e:	83 c4 18             	add    $0x18,%esp
}
  802571:	90                   	nop
  802572:	c9                   	leave  
  802573:	c3                   	ret    

00802574 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802574:	55                   	push   %ebp
  802575:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 04                	push   $0x4
  802583:	e8 63 ff ff ff       	call   8024eb <syscall>
  802588:	83 c4 18             	add    $0x18,%esp
}
  80258b:	90                   	nop
  80258c:	c9                   	leave  
  80258d:	c3                   	ret    

0080258e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80258e:	55                   	push   %ebp
  80258f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802591:	8b 55 0c             	mov    0xc(%ebp),%edx
  802594:	8b 45 08             	mov    0x8(%ebp),%eax
  802597:	6a 00                	push   $0x0
  802599:	6a 00                	push   $0x0
  80259b:	6a 00                	push   $0x0
  80259d:	52                   	push   %edx
  80259e:	50                   	push   %eax
  80259f:	6a 08                	push   $0x8
  8025a1:	e8 45 ff ff ff       	call   8024eb <syscall>
  8025a6:	83 c4 18             	add    $0x18,%esp
}
  8025a9:	c9                   	leave  
  8025aa:	c3                   	ret    

008025ab <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025ab:	55                   	push   %ebp
  8025ac:	89 e5                	mov    %esp,%ebp
  8025ae:	56                   	push   %esi
  8025af:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025b0:	8b 75 18             	mov    0x18(%ebp),%esi
  8025b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bf:	56                   	push   %esi
  8025c0:	53                   	push   %ebx
  8025c1:	51                   	push   %ecx
  8025c2:	52                   	push   %edx
  8025c3:	50                   	push   %eax
  8025c4:	6a 09                	push   $0x9
  8025c6:	e8 20 ff ff ff       	call   8024eb <syscall>
  8025cb:	83 c4 18             	add    $0x18,%esp
}
  8025ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025d1:	5b                   	pop    %ebx
  8025d2:	5e                   	pop    %esi
  8025d3:	5d                   	pop    %ebp
  8025d4:	c3                   	ret    

008025d5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025d5:	55                   	push   %ebp
  8025d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	ff 75 08             	pushl  0x8(%ebp)
  8025e3:	6a 0a                	push   $0xa
  8025e5:	e8 01 ff ff ff       	call   8024eb <syscall>
  8025ea:	83 c4 18             	add    $0x18,%esp
}
  8025ed:	c9                   	leave  
  8025ee:	c3                   	ret    

008025ef <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	ff 75 0c             	pushl  0xc(%ebp)
  8025fb:	ff 75 08             	pushl  0x8(%ebp)
  8025fe:	6a 0b                	push   $0xb
  802600:	e8 e6 fe ff ff       	call   8024eb <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 0c                	push   $0xc
  802619:	e8 cd fe ff ff       	call   8024eb <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 0d                	push   $0xd
  802632:	e8 b4 fe ff ff       	call   8024eb <syscall>
  802637:	83 c4 18             	add    $0x18,%esp
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 0e                	push   $0xe
  80264b:	e8 9b fe ff ff       	call   8024eb <syscall>
  802650:	83 c4 18             	add    $0x18,%esp
}
  802653:	c9                   	leave  
  802654:	c3                   	ret    

00802655 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802655:	55                   	push   %ebp
  802656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 0f                	push   $0xf
  802664:	e8 82 fe ff ff       	call   8024eb <syscall>
  802669:	83 c4 18             	add    $0x18,%esp
}
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802671:	6a 00                	push   $0x0
  802673:	6a 00                	push   $0x0
  802675:	6a 00                	push   $0x0
  802677:	6a 00                	push   $0x0
  802679:	ff 75 08             	pushl  0x8(%ebp)
  80267c:	6a 10                	push   $0x10
  80267e:	e8 68 fe ff ff       	call   8024eb <syscall>
  802683:	83 c4 18             	add    $0x18,%esp
}
  802686:	c9                   	leave  
  802687:	c3                   	ret    

00802688 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802688:	55                   	push   %ebp
  802689:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	6a 11                	push   $0x11
  802697:	e8 4f fe ff ff       	call   8024eb <syscall>
  80269c:	83 c4 18             	add    $0x18,%esp
}
  80269f:	90                   	nop
  8026a0:	c9                   	leave  
  8026a1:	c3                   	ret    

008026a2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8026a2:	55                   	push   %ebp
  8026a3:	89 e5                	mov    %esp,%ebp
  8026a5:	83 ec 04             	sub    $0x4,%esp
  8026a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	50                   	push   %eax
  8026bb:	6a 01                	push   $0x1
  8026bd:	e8 29 fe ff ff       	call   8024eb <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	90                   	nop
  8026c6:	c9                   	leave  
  8026c7:	c3                   	ret    

008026c8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026c8:	55                   	push   %ebp
  8026c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026cb:	6a 00                	push   $0x0
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 00                	push   $0x0
  8026d5:	6a 14                	push   $0x14
  8026d7:	e8 0f fe ff ff       	call   8024eb <syscall>
  8026dc:	83 c4 18             	add    $0x18,%esp
}
  8026df:	90                   	nop
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
  8026e5:	83 ec 04             	sub    $0x4,%esp
  8026e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8026eb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8026ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026f1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f8:	6a 00                	push   $0x0
  8026fa:	51                   	push   %ecx
  8026fb:	52                   	push   %edx
  8026fc:	ff 75 0c             	pushl  0xc(%ebp)
  8026ff:	50                   	push   %eax
  802700:	6a 15                	push   $0x15
  802702:	e8 e4 fd ff ff       	call   8024eb <syscall>
  802707:	83 c4 18             	add    $0x18,%esp
}
  80270a:	c9                   	leave  
  80270b:	c3                   	ret    

0080270c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80270c:	55                   	push   %ebp
  80270d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80270f:	8b 55 10             	mov    0x10(%ebp),%edx
  802712:	8b 45 0c             	mov    0xc(%ebp),%eax
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	52                   	push   %edx
  80271a:	50                   	push   %eax
  80271b:	ff 75 08             	pushl  0x8(%ebp)
  80271e:	6a 16                	push   $0x16
  802720:	e8 c6 fd ff ff       	call   8024eb <syscall>
  802725:	83 c4 18             	add    $0x18,%esp
}
  802728:	c9                   	leave  
  802729:	c3                   	ret    

0080272a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80272a:	55                   	push   %ebp
  80272b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80272d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802730:	8b 45 08             	mov    0x8(%ebp),%eax
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	6a 00                	push   $0x0
  802739:	52                   	push   %edx
  80273a:	50                   	push   %eax
  80273b:	6a 17                	push   $0x17
  80273d:	e8 a9 fd ff ff       	call   8024eb <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80274a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80274d:	8b 45 08             	mov    0x8(%ebp),%eax
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	52                   	push   %edx
  802757:	50                   	push   %eax
  802758:	6a 18                	push   $0x18
  80275a:	e8 8c fd ff ff       	call   8024eb <syscall>
  80275f:	83 c4 18             	add    $0x18,%esp
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802767:	8b 45 08             	mov    0x8(%ebp),%eax
  80276a:	6a 00                	push   $0x0
  80276c:	ff 75 14             	pushl  0x14(%ebp)
  80276f:	ff 75 10             	pushl  0x10(%ebp)
  802772:	ff 75 0c             	pushl  0xc(%ebp)
  802775:	50                   	push   %eax
  802776:	6a 19                	push   $0x19
  802778:	e8 6e fd ff ff       	call   8024eb <syscall>
  80277d:	83 c4 18             	add    $0x18,%esp
}
  802780:	c9                   	leave  
  802781:	c3                   	ret    

00802782 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802782:	55                   	push   %ebp
  802783:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802785:	8b 45 08             	mov    0x8(%ebp),%eax
  802788:	6a 00                	push   $0x0
  80278a:	6a 00                	push   $0x0
  80278c:	6a 00                	push   $0x0
  80278e:	6a 00                	push   $0x0
  802790:	50                   	push   %eax
  802791:	6a 1a                	push   $0x1a
  802793:	e8 53 fd ff ff       	call   8024eb <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
}
  80279b:	90                   	nop
  80279c:	c9                   	leave  
  80279d:	c3                   	ret    

0080279e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80279e:	55                   	push   %ebp
  80279f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8027a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a4:	6a 00                	push   $0x0
  8027a6:	6a 00                	push   $0x0
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 00                	push   $0x0
  8027ac:	50                   	push   %eax
  8027ad:	6a 1b                	push   $0x1b
  8027af:	e8 37 fd ff ff       	call   8024eb <syscall>
  8027b4:	83 c4 18             	add    $0x18,%esp
}
  8027b7:	c9                   	leave  
  8027b8:	c3                   	ret    

008027b9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027b9:	55                   	push   %ebp
  8027ba:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8027bc:	6a 00                	push   $0x0
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 00                	push   $0x0
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 05                	push   $0x5
  8027c8:	e8 1e fd ff ff       	call   8024eb <syscall>
  8027cd:	83 c4 18             	add    $0x18,%esp
}
  8027d0:	c9                   	leave  
  8027d1:	c3                   	ret    

008027d2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027d2:	55                   	push   %ebp
  8027d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027d5:	6a 00                	push   $0x0
  8027d7:	6a 00                	push   $0x0
  8027d9:	6a 00                	push   $0x0
  8027db:	6a 00                	push   $0x0
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 06                	push   $0x6
  8027e1:	e8 05 fd ff ff       	call   8024eb <syscall>
  8027e6:	83 c4 18             	add    $0x18,%esp
}
  8027e9:	c9                   	leave  
  8027ea:	c3                   	ret    

008027eb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027eb:	55                   	push   %ebp
  8027ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	6a 00                	push   $0x0
  8027f6:	6a 00                	push   $0x0
  8027f8:	6a 07                	push   $0x7
  8027fa:	e8 ec fc ff ff       	call   8024eb <syscall>
  8027ff:	83 c4 18             	add    $0x18,%esp
}
  802802:	c9                   	leave  
  802803:	c3                   	ret    

00802804 <sys_exit_env>:


void sys_exit_env(void)
{
  802804:	55                   	push   %ebp
  802805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 1c                	push   $0x1c
  802813:	e8 d3 fc ff ff       	call   8024eb <syscall>
  802818:	83 c4 18             	add    $0x18,%esp
}
  80281b:	90                   	nop
  80281c:	c9                   	leave  
  80281d:	c3                   	ret    

0080281e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80281e:	55                   	push   %ebp
  80281f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	ff 75 10             	pushl  0x10(%ebp)
  802828:	ff 75 0c             	pushl  0xc(%ebp)
  80282b:	ff 75 08             	pushl  0x8(%ebp)
  80282e:	6a 13                	push   $0x13
  802830:	e8 b6 fc ff ff       	call   8024eb <syscall>
  802835:	83 c4 18             	add    $0x18,%esp
	return ;
  802838:	90                   	nop
}
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <sys_rcr2>:
uint32 sys_rcr2()
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	6a 1e                	push   $0x1e
  80284a:	e8 9c fc ff ff       	call   8024eb <syscall>
  80284f:	83 c4 18             	add    $0x18,%esp
}
  802852:	c9                   	leave  
  802853:	c3                   	ret    

00802854 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802854:	55                   	push   %ebp
  802855:	89 e5                	mov    %esp,%ebp
  802857:	83 ec 04             	sub    $0x4,%esp
  80285a:	8b 45 08             	mov    0x8(%ebp),%eax
  80285d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802860:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802864:	6a 00                	push   $0x0
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	50                   	push   %eax
  80286d:	6a 1f                	push   $0x1f
  80286f:	e8 77 fc ff ff       	call   8024eb <syscall>
  802874:	83 c4 18             	add    $0x18,%esp
	return ;
  802877:	90                   	nop
}
  802878:	c9                   	leave  
  802879:	c3                   	ret    

0080287a <rsttst>:
void rsttst()
{
  80287a:	55                   	push   %ebp
  80287b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	6a 21                	push   $0x21
  802889:	e8 5d fc ff ff       	call   8024eb <syscall>
  80288e:	83 c4 18             	add    $0x18,%esp
	return ;
  802891:	90                   	nop
}
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
  802897:	83 ec 04             	sub    $0x4,%esp
  80289a:	8b 45 14             	mov    0x14(%ebp),%eax
  80289d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8028a0:	8b 55 18             	mov    0x18(%ebp),%edx
  8028a3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028a7:	52                   	push   %edx
  8028a8:	50                   	push   %eax
  8028a9:	ff 75 10             	pushl  0x10(%ebp)
  8028ac:	ff 75 0c             	pushl  0xc(%ebp)
  8028af:	ff 75 08             	pushl  0x8(%ebp)
  8028b2:	6a 20                	push   $0x20
  8028b4:	e8 32 fc ff ff       	call   8024eb <syscall>
  8028b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8028bc:	90                   	nop
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <chktst>:
void chktst(uint32 n)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8028c2:	6a 00                	push   $0x0
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	ff 75 08             	pushl  0x8(%ebp)
  8028cd:	6a 22                	push   $0x22
  8028cf:	e8 17 fc ff ff       	call   8024eb <syscall>
  8028d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8028d7:	90                   	nop
}
  8028d8:	c9                   	leave  
  8028d9:	c3                   	ret    

008028da <inctst>:

void inctst()
{
  8028da:	55                   	push   %ebp
  8028db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 00                	push   $0x0
  8028e7:	6a 23                	push   $0x23
  8028e9:	e8 fd fb ff ff       	call   8024eb <syscall>
  8028ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f1:	90                   	nop
}
  8028f2:	c9                   	leave  
  8028f3:	c3                   	ret    

008028f4 <gettst>:
uint32 gettst()
{
  8028f4:	55                   	push   %ebp
  8028f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 00                	push   $0x0
  8028fd:	6a 00                	push   $0x0
  8028ff:	6a 00                	push   $0x0
  802901:	6a 24                	push   $0x24
  802903:	e8 e3 fb ff ff       	call   8024eb <syscall>
  802908:	83 c4 18             	add    $0x18,%esp
}
  80290b:	c9                   	leave  
  80290c:	c3                   	ret    

0080290d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80290d:	55                   	push   %ebp
  80290e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 00                	push   $0x0
  802918:	6a 00                	push   $0x0
  80291a:	6a 25                	push   $0x25
  80291c:	e8 ca fb ff ff       	call   8024eb <syscall>
  802921:	83 c4 18             	add    $0x18,%esp
  802924:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802929:	a1 48 50 80 00       	mov    0x805048,%eax
}
  80292e:	c9                   	leave  
  80292f:	c3                   	ret    

00802930 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802930:	55                   	push   %ebp
  802931:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802933:	8b 45 08             	mov    0x8(%ebp),%eax
  802936:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80293b:	6a 00                	push   $0x0
  80293d:	6a 00                	push   $0x0
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	ff 75 08             	pushl  0x8(%ebp)
  802946:	6a 26                	push   $0x26
  802948:	e8 9e fb ff ff       	call   8024eb <syscall>
  80294d:	83 c4 18             	add    $0x18,%esp
	return ;
  802950:	90                   	nop
}
  802951:	c9                   	leave  
  802952:	c3                   	ret    

00802953 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802953:	55                   	push   %ebp
  802954:	89 e5                	mov    %esp,%ebp
  802956:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802957:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80295a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80295d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802960:	8b 45 08             	mov    0x8(%ebp),%eax
  802963:	6a 00                	push   $0x0
  802965:	53                   	push   %ebx
  802966:	51                   	push   %ecx
  802967:	52                   	push   %edx
  802968:	50                   	push   %eax
  802969:	6a 27                	push   $0x27
  80296b:	e8 7b fb ff ff       	call   8024eb <syscall>
  802970:	83 c4 18             	add    $0x18,%esp
}
  802973:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802976:	c9                   	leave  
  802977:	c3                   	ret    

00802978 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802978:	55                   	push   %ebp
  802979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80297b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80297e:	8b 45 08             	mov    0x8(%ebp),%eax
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	6a 00                	push   $0x0
  802987:	52                   	push   %edx
  802988:	50                   	push   %eax
  802989:	6a 28                	push   $0x28
  80298b:	e8 5b fb ff ff       	call   8024eb <syscall>
  802990:	83 c4 18             	add    $0x18,%esp
}
  802993:	c9                   	leave  
  802994:	c3                   	ret    

00802995 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802995:	55                   	push   %ebp
  802996:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802998:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80299b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80299e:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a1:	6a 00                	push   $0x0
  8029a3:	51                   	push   %ecx
  8029a4:	ff 75 10             	pushl  0x10(%ebp)
  8029a7:	52                   	push   %edx
  8029a8:	50                   	push   %eax
  8029a9:	6a 29                	push   $0x29
  8029ab:	e8 3b fb ff ff       	call   8024eb <syscall>
  8029b0:	83 c4 18             	add    $0x18,%esp
}
  8029b3:	c9                   	leave  
  8029b4:	c3                   	ret    

008029b5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029b5:	55                   	push   %ebp
  8029b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 00                	push   $0x0
  8029bc:	ff 75 10             	pushl  0x10(%ebp)
  8029bf:	ff 75 0c             	pushl  0xc(%ebp)
  8029c2:	ff 75 08             	pushl  0x8(%ebp)
  8029c5:	6a 12                	push   $0x12
  8029c7:	e8 1f fb ff ff       	call   8024eb <syscall>
  8029cc:	83 c4 18             	add    $0x18,%esp
	return ;
  8029cf:	90                   	nop
}
  8029d0:	c9                   	leave  
  8029d1:	c3                   	ret    

008029d2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029d2:	55                   	push   %ebp
  8029d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029db:	6a 00                	push   $0x0
  8029dd:	6a 00                	push   $0x0
  8029df:	6a 00                	push   $0x0
  8029e1:	52                   	push   %edx
  8029e2:	50                   	push   %eax
  8029e3:	6a 2a                	push   $0x2a
  8029e5:	e8 01 fb ff ff       	call   8024eb <syscall>
  8029ea:	83 c4 18             	add    $0x18,%esp
	return;
  8029ed:	90                   	nop
}
  8029ee:	c9                   	leave  
  8029ef:	c3                   	ret    

008029f0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8029f0:	55                   	push   %ebp
  8029f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8029f3:	6a 00                	push   $0x0
  8029f5:	6a 00                	push   $0x0
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	6a 00                	push   $0x0
  8029fd:	6a 2b                	push   $0x2b
  8029ff:	e8 e7 fa ff ff       	call   8024eb <syscall>
  802a04:	83 c4 18             	add    $0x18,%esp
}
  802a07:	c9                   	leave  
  802a08:	c3                   	ret    

00802a09 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a09:	55                   	push   %ebp
  802a0a:	89 e5                	mov    %esp,%ebp
  802a0c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a0f:	83 ec 04             	sub    $0x4,%esp
  802a12:	68 28 41 80 00       	push   $0x804128
  802a17:	68 0a 01 00 00       	push   $0x10a
  802a1c:	68 38 41 80 00       	push   $0x804138
  802a21:	e8 8f 0b 00 00       	call   8035b5 <_panic>

00802a26 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a26:	55                   	push   %ebp
  802a27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a29:	6a 00                	push   $0x0
  802a2b:	6a 00                	push   $0x0
  802a2d:	6a 00                	push   $0x0
  802a2f:	ff 75 0c             	pushl  0xc(%ebp)
  802a32:	ff 75 08             	pushl  0x8(%ebp)
  802a35:	6a 33                	push   $0x33
  802a37:	e8 af fa ff ff       	call   8024eb <syscall>
  802a3c:	83 c4 18             	add    $0x18,%esp
	return;
  802a3f:	90                   	nop
}
  802a40:	c9                   	leave  
  802a41:	c3                   	ret    

00802a42 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a42:	55                   	push   %ebp
  802a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a45:	6a 00                	push   $0x0
  802a47:	6a 00                	push   $0x0
  802a49:	6a 00                	push   $0x0
  802a4b:	ff 75 0c             	pushl  0xc(%ebp)
  802a4e:	ff 75 08             	pushl  0x8(%ebp)
  802a51:	6a 34                	push   $0x34
  802a53:	e8 93 fa ff ff       	call   8024eb <syscall>
  802a58:	83 c4 18             	add    $0x18,%esp
	return ;
  802a5b:	90                   	nop
}
  802a5c:	c9                   	leave  
  802a5d:	c3                   	ret    

00802a5e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a5e:	55                   	push   %ebp
  802a5f:	89 e5                	mov    %esp,%ebp
  802a61:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a64:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a6b:	eb 36                	jmp    802aa3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a70:	c1 e0 04             	shl    $0x4,%eax
  802a73:	05 60 50 80 00       	add    $0x805060,%eax
  802a78:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a81:	c1 e0 04             	shl    $0x4,%eax
  802a84:	05 64 50 80 00       	add    $0x805064,%eax
  802a89:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a92:	c1 e0 04             	shl    $0x4,%eax
  802a95:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a9a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802aa0:	ff 45 fc             	incl   -0x4(%ebp)
  802aa3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802aa7:	7e c4                	jle    802a6d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802aa9:	90                   	nop
  802aaa:	c9                   	leave  
  802aab:	c3                   	ret    

00802aac <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802aac:	55                   	push   %ebp
  802aad:	89 e5                	mov    %esp,%ebp
  802aaf:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ab2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802ab9:	eb 24                	jmp    802adf <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802abb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802abe:	c1 e0 04             	shl    $0x4,%eax
  802ac1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ac6:	8b 00                	mov    (%eax),%eax
  802ac8:	83 ec 04             	sub    $0x4,%esp
  802acb:	50                   	push   %eax
  802acc:	ff 75 f4             	pushl  -0xc(%ebp)
  802acf:	68 48 41 80 00       	push   $0x804148
  802ad4:	e8 a3 e2 ff ff       	call   800d7c <cprintf>
  802ad9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802adc:	ff 45 f4             	incl   -0xc(%ebp)
  802adf:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802ae3:	7e d6                	jle    802abb <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802ae5:	90                   	nop
  802ae6:	c9                   	leave  
  802ae7:	c3                   	ret    

00802ae8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ae8:	55                   	push   %ebp
  802ae9:	89 e5                	mov    %esp,%ebp
  802aeb:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802aee:	8b 45 08             	mov    0x8(%ebp),%eax
  802af1:	83 e8 0a             	sub    $0xa,%eax
  802af4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802af7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802afa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802afd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b00:	8a 00                	mov    (%eax),%al
  802b02:	0f b6 c0             	movzbl %al,%eax
  802b05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802b08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b0b:	ba 01 00 00 00       	mov    $0x1,%edx
  802b10:	88 c1                	mov    %al,%cl
  802b12:	d3 e2                	shl    %cl,%edx
  802b14:	89 d0                	mov    %edx,%eax

}
  802b16:	c9                   	leave  
  802b17:	c3                   	ret    

00802b18 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b18:	55                   	push   %ebp
  802b19:	89 e5                	mov    %esp,%ebp
  802b1b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b1e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b22:	75 0a                	jne    802b2e <alloc_block+0x16>
  802b24:	b8 00 00 00 00       	mov    $0x0,%eax
  802b29:	e9 9e 04 00 00       	jmp    802fcc <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b31:	83 c0 0a             	add    $0xa,%eax
  802b34:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b37:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b3e:	eb 1e                	jmp    802b5e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b43:	ba 01 00 00 00       	mov    $0x1,%edx
  802b48:	88 c1                	mov    %al,%cl
  802b4a:	d3 e2                	shl    %cl,%edx
  802b4c:	89 d0                	mov    %edx,%eax
  802b4e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b51:	72 08                	jb     802b5b <alloc_block+0x43>
			level=i;
  802b53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b56:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b59:	eb 09                	jmp    802b64 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b5b:	ff 45 f0             	incl   -0x10(%ebp)
  802b5e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b62:	7e dc                	jle    802b40 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802b64:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b6e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802b71:	eb 23                	jmp    802b96 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802b73:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b76:	c1 e0 04             	shl    $0x4,%eax
  802b79:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b7e:	8b 00                	mov    (%eax),%eax
  802b80:	85 c0                	test   %eax,%eax
  802b82:	74 0f                	je     802b93 <alloc_block+0x7b>
			found = 1;
  802b84:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b8e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b91:	eb 09                	jmp    802b9c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b93:	ff 45 e4             	incl   -0x1c(%ebp)
  802b96:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b9a:	7e d7                	jle    802b73 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b9c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ba0:	0f 85 4e 03 00 00    	jne    802ef4 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ba6:	e8 46 f2 ff ff       	call   801df1 <create_buddy_space>
  802bab:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802bae:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802bb2:	75 0a                	jne    802bbe <alloc_block+0xa6>
  802bb4:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb9:	e9 0e 04 00 00       	jmp    802fcc <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802bbe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bc1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802bc4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bc7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802bca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bcd:	05 00 08 00 00       	add    $0x800,%eax
  802bd2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802bd5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802bd8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802bdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bde:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802be2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be5:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802be8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802beb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802bef:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bf2:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802bf5:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802bf9:	75 14                	jne    802c0f <alloc_block+0xf7>
  802bfb:	83 ec 04             	sub    $0x4,%esp
  802bfe:	68 58 41 80 00       	push   $0x804158
  802c03:	6a 5a                	push   $0x5a
  802c05:	68 7b 41 80 00       	push   $0x80417b
  802c0a:	e8 a6 09 00 00       	call   8035b5 <_panic>
  802c0f:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c15:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c18:	89 50 02             	mov    %edx,0x2(%eax)
  802c1b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c1e:	8b 40 02             	mov    0x2(%eax),%eax
  802c21:	85 c0                	test   %eax,%eax
  802c23:	74 0d                	je     802c32 <alloc_block+0x11a>
  802c25:	a1 10 51 80 00       	mov    0x805110,%eax
  802c2a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c2d:	89 50 06             	mov    %edx,0x6(%eax)
  802c30:	eb 08                	jmp    802c3a <alloc_block+0x122>
  802c32:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c35:	a3 14 51 80 00       	mov    %eax,0x805114
  802c3a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c3d:	a3 10 51 80 00       	mov    %eax,0x805110
  802c42:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c45:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c4c:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c51:	40                   	inc    %eax
  802c52:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c57:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c5b:	75 14                	jne    802c71 <alloc_block+0x159>
  802c5d:	83 ec 04             	sub    $0x4,%esp
  802c60:	68 58 41 80 00       	push   $0x804158
  802c65:	6a 5b                	push   $0x5b
  802c67:	68 7b 41 80 00       	push   $0x80417b
  802c6c:	e8 44 09 00 00       	call   8035b5 <_panic>
  802c71:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c77:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c7a:	89 50 02             	mov    %edx,0x2(%eax)
  802c7d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c80:	8b 40 02             	mov    0x2(%eax),%eax
  802c83:	85 c0                	test   %eax,%eax
  802c85:	74 0d                	je     802c94 <alloc_block+0x17c>
  802c87:	a1 10 51 80 00       	mov    0x805110,%eax
  802c8c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c8f:	89 50 06             	mov    %edx,0x6(%eax)
  802c92:	eb 08                	jmp    802c9c <alloc_block+0x184>
  802c94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c97:	a3 14 51 80 00       	mov    %eax,0x805114
  802c9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9f:	a3 10 51 80 00       	mov    %eax,0x805110
  802ca4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cae:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802cb3:	40                   	inc    %eax
  802cb4:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802cb9:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802cc0:	e9 2f 02 00 00       	jmp    802ef4 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802cc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc8:	c1 e0 04             	shl    $0x4,%eax
  802ccb:	05 60 50 80 00       	add    $0x805060,%eax
  802cd0:	8b 00                	mov    (%eax),%eax
  802cd2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802cd5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cd9:	75 14                	jne    802cef <alloc_block+0x1d7>
  802cdb:	83 ec 04             	sub    $0x4,%esp
  802cde:	68 93 41 80 00       	push   $0x804193
  802ce3:	6a 62                	push   $0x62
  802ce5:	68 7b 41 80 00       	push   $0x80417b
  802cea:	e8 c6 08 00 00       	call   8035b5 <_panic>
  802cef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf2:	8b 40 02             	mov    0x2(%eax),%eax
  802cf5:	85 c0                	test   %eax,%eax
  802cf7:	74 11                	je     802d0a <alloc_block+0x1f2>
  802cf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfc:	8b 40 02             	mov    0x2(%eax),%eax
  802cff:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d02:	8b 52 06             	mov    0x6(%edx),%edx
  802d05:	89 50 06             	mov    %edx,0x6(%eax)
  802d08:	eb 14                	jmp    802d1e <alloc_block+0x206>
  802d0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0d:	8b 40 06             	mov    0x6(%eax),%eax
  802d10:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d13:	c1 e2 04             	shl    $0x4,%edx
  802d16:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802d1c:	89 02                	mov    %eax,(%edx)
  802d1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d21:	8b 40 06             	mov    0x6(%eax),%eax
  802d24:	85 c0                	test   %eax,%eax
  802d26:	74 11                	je     802d39 <alloc_block+0x221>
  802d28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2b:	8b 40 06             	mov    0x6(%eax),%eax
  802d2e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d31:	8b 52 02             	mov    0x2(%edx),%edx
  802d34:	89 50 02             	mov    %edx,0x2(%eax)
  802d37:	eb 14                	jmp    802d4d <alloc_block+0x235>
  802d39:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3c:	8b 40 02             	mov    0x2(%eax),%eax
  802d3f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d42:	c1 e2 04             	shl    $0x4,%edx
  802d45:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d4b:	89 02                	mov    %eax,(%edx)
  802d4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d50:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d5a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d64:	c1 e0 04             	shl    $0x4,%eax
  802d67:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d6c:	8b 00                	mov    (%eax),%eax
  802d6e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d74:	c1 e0 04             	shl    $0x4,%eax
  802d77:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d7c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802d7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d81:	48                   	dec    %eax
  802d82:	ba 01 00 00 00       	mov    $0x1,%edx
  802d87:	88 c1                	mov    %al,%cl
  802d89:	d3 e2                	shl    %cl,%edx
  802d8b:	89 d0                	mov    %edx,%eax
  802d8d:	89 c2                	mov    %eax,%edx
  802d8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d92:	31 d0                	xor    %edx,%eax
  802d94:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d97:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d9a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802da3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802da6:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802da8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dab:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802daf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802db6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dbc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dbf:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802dc1:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802dc5:	75 14                	jne    802ddb <alloc_block+0x2c3>
  802dc7:	83 ec 04             	sub    $0x4,%esp
  802dca:	68 58 41 80 00       	push   $0x804158
  802dcf:	6a 69                	push   $0x69
  802dd1:	68 7b 41 80 00       	push   $0x80417b
  802dd6:	e8 da 07 00 00       	call   8035b5 <_panic>
  802ddb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dde:	48                   	dec    %eax
  802ddf:	c1 e0 04             	shl    $0x4,%eax
  802de2:	05 60 50 80 00       	add    $0x805060,%eax
  802de7:	8b 10                	mov    (%eax),%edx
  802de9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dec:	89 50 02             	mov    %edx,0x2(%eax)
  802def:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802df2:	8b 40 02             	mov    0x2(%eax),%eax
  802df5:	85 c0                	test   %eax,%eax
  802df7:	74 16                	je     802e0f <alloc_block+0x2f7>
  802df9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dfc:	48                   	dec    %eax
  802dfd:	c1 e0 04             	shl    $0x4,%eax
  802e00:	05 60 50 80 00       	add    $0x805060,%eax
  802e05:	8b 00                	mov    (%eax),%eax
  802e07:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e0a:	89 50 06             	mov    %edx,0x6(%eax)
  802e0d:	eb 12                	jmp    802e21 <alloc_block+0x309>
  802e0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e12:	48                   	dec    %eax
  802e13:	c1 e0 04             	shl    $0x4,%eax
  802e16:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e1c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e1f:	89 02                	mov    %eax,(%edx)
  802e21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e24:	48                   	dec    %eax
  802e25:	c1 e0 04             	shl    $0x4,%eax
  802e28:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e31:	89 02                	mov    %eax,(%edx)
  802e33:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e36:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e40:	48                   	dec    %eax
  802e41:	89 c2                	mov    %eax,%edx
  802e43:	c1 e2 04             	shl    $0x4,%edx
  802e46:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e4c:	8b 12                	mov    (%edx),%edx
  802e4e:	42                   	inc    %edx
  802e4f:	c1 e0 04             	shl    $0x4,%eax
  802e52:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e57:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e59:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e5d:	75 14                	jne    802e73 <alloc_block+0x35b>
  802e5f:	83 ec 04             	sub    $0x4,%esp
  802e62:	68 58 41 80 00       	push   $0x804158
  802e67:	6a 6a                	push   $0x6a
  802e69:	68 7b 41 80 00       	push   $0x80417b
  802e6e:	e8 42 07 00 00       	call   8035b5 <_panic>
  802e73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e76:	48                   	dec    %eax
  802e77:	c1 e0 04             	shl    $0x4,%eax
  802e7a:	05 60 50 80 00       	add    $0x805060,%eax
  802e7f:	8b 10                	mov    (%eax),%edx
  802e81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e84:	89 50 02             	mov    %edx,0x2(%eax)
  802e87:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e8a:	8b 40 02             	mov    0x2(%eax),%eax
  802e8d:	85 c0                	test   %eax,%eax
  802e8f:	74 16                	je     802ea7 <alloc_block+0x38f>
  802e91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e94:	48                   	dec    %eax
  802e95:	c1 e0 04             	shl    $0x4,%eax
  802e98:	05 60 50 80 00       	add    $0x805060,%eax
  802e9d:	8b 00                	mov    (%eax),%eax
  802e9f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ea2:	89 50 06             	mov    %edx,0x6(%eax)
  802ea5:	eb 12                	jmp    802eb9 <alloc_block+0x3a1>
  802ea7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eaa:	48                   	dec    %eax
  802eab:	c1 e0 04             	shl    $0x4,%eax
  802eae:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802eb4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eb7:	89 02                	mov    %eax,(%edx)
  802eb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ebc:	48                   	dec    %eax
  802ebd:	c1 e0 04             	shl    $0x4,%eax
  802ec0:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802ec6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec9:	89 02                	mov    %eax,(%edx)
  802ecb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ece:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ed5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed8:	48                   	dec    %eax
  802ed9:	89 c2                	mov    %eax,%edx
  802edb:	c1 e2 04             	shl    $0x4,%edx
  802ede:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ee4:	8b 12                	mov    (%edx),%edx
  802ee6:	42                   	inc    %edx
  802ee7:	c1 e0 04             	shl    $0x4,%eax
  802eea:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eef:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802ef1:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ef4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802efa:	0f 87 c5 fd ff ff    	ja     802cc5 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802f00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f03:	c1 e0 04             	shl    $0x4,%eax
  802f06:	05 60 50 80 00       	add    $0x805060,%eax
  802f0b:	8b 00                	mov    (%eax),%eax
  802f0d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f10:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f14:	75 14                	jne    802f2a <alloc_block+0x412>
  802f16:	83 ec 04             	sub    $0x4,%esp
  802f19:	68 93 41 80 00       	push   $0x804193
  802f1e:	6a 6e                	push   $0x6e
  802f20:	68 7b 41 80 00       	push   $0x80417b
  802f25:	e8 8b 06 00 00       	call   8035b5 <_panic>
  802f2a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f2d:	8b 40 02             	mov    0x2(%eax),%eax
  802f30:	85 c0                	test   %eax,%eax
  802f32:	74 11                	je     802f45 <alloc_block+0x42d>
  802f34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f37:	8b 40 02             	mov    0x2(%eax),%eax
  802f3a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f3d:	8b 52 06             	mov    0x6(%edx),%edx
  802f40:	89 50 06             	mov    %edx,0x6(%eax)
  802f43:	eb 14                	jmp    802f59 <alloc_block+0x441>
  802f45:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f48:	8b 40 06             	mov    0x6(%eax),%eax
  802f4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f4e:	c1 e2 04             	shl    $0x4,%edx
  802f51:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f57:	89 02                	mov    %eax,(%edx)
  802f59:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f5c:	8b 40 06             	mov    0x6(%eax),%eax
  802f5f:	85 c0                	test   %eax,%eax
  802f61:	74 11                	je     802f74 <alloc_block+0x45c>
  802f63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f66:	8b 40 06             	mov    0x6(%eax),%eax
  802f69:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f6c:	8b 52 02             	mov    0x2(%edx),%edx
  802f6f:	89 50 02             	mov    %edx,0x2(%eax)
  802f72:	eb 14                	jmp    802f88 <alloc_block+0x470>
  802f74:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f77:	8b 40 02             	mov    0x2(%eax),%eax
  802f7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f7d:	c1 e2 04             	shl    $0x4,%edx
  802f80:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f86:	89 02                	mov    %eax,(%edx)
  802f88:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f8b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f92:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f95:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f9f:	c1 e0 04             	shl    $0x4,%eax
  802fa2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fa7:	8b 00                	mov    (%eax),%eax
  802fa9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802faf:	c1 e0 04             	shl    $0x4,%eax
  802fb2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fb7:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802fb9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fbc:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802fc0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fc3:	83 c0 0a             	add    $0xa,%eax
  802fc6:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802fc9:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802fcc:	c9                   	leave  
  802fcd:	c3                   	ret    

00802fce <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802fce:	55                   	push   %ebp
  802fcf:	89 e5                	mov    %esp,%ebp
  802fd1:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd7:	83 e8 0a             	sub    $0xa,%eax
  802fda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802fdd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802fe3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fea:	e9 1a 01 00 00       	jmp    803109 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff2:	83 c0 0a             	add    $0xa,%eax
  802ff5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ff8:	ff 75 ec             	pushl  -0x14(%ebp)
  802ffb:	e8 e8 fa ff ff       	call   802ae8 <get_block_size>
  803000:	83 c4 04             	add    $0x4,%esp
  803003:	33 45 f4             	xor    -0xc(%ebp),%eax
  803006:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803009:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80300c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80300f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803012:	8a 40 01             	mov    0x1(%eax),%al
  803015:	3c 01                	cmp    $0x1,%al
  803017:	0f 85 f9 00 00 00    	jne    803116 <free_block+0x148>
  80301d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803020:	8a 10                	mov    (%eax),%dl
  803022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803025:	8a 00                	mov    (%eax),%al
  803027:	38 c2                	cmp    %al,%dl
  803029:	0f 85 e7 00 00 00    	jne    803116 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80302f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803032:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803035:	73 06                	jae    80303d <free_block+0x6f>
  803037:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80303a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80303d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803041:	75 17                	jne    80305a <free_block+0x8c>
  803043:	83 ec 04             	sub    $0x4,%esp
  803046:	68 93 41 80 00       	push   $0x804193
  80304b:	68 83 00 00 00       	push   $0x83
  803050:	68 7b 41 80 00       	push   $0x80417b
  803055:	e8 5b 05 00 00       	call   8035b5 <_panic>
  80305a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80305d:	8b 40 02             	mov    0x2(%eax),%eax
  803060:	85 c0                	test   %eax,%eax
  803062:	74 11                	je     803075 <free_block+0xa7>
  803064:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803067:	8b 40 02             	mov    0x2(%eax),%eax
  80306a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80306d:	8b 52 06             	mov    0x6(%edx),%edx
  803070:	89 50 06             	mov    %edx,0x6(%eax)
  803073:	eb 19                	jmp    80308e <free_block+0xc0>
  803075:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803078:	8a 00                	mov    (%eax),%al
  80307a:	0f b6 d0             	movzbl %al,%edx
  80307d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803080:	8b 40 06             	mov    0x6(%eax),%eax
  803083:	c1 e2 04             	shl    $0x4,%edx
  803086:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80308c:	89 02                	mov    %eax,(%edx)
  80308e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803091:	8b 40 06             	mov    0x6(%eax),%eax
  803094:	85 c0                	test   %eax,%eax
  803096:	74 11                	je     8030a9 <free_block+0xdb>
  803098:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80309b:	8b 40 06             	mov    0x6(%eax),%eax
  80309e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030a1:	8b 52 02             	mov    0x2(%edx),%edx
  8030a4:	89 50 02             	mov    %edx,0x2(%eax)
  8030a7:	eb 19                	jmp    8030c2 <free_block+0xf4>
  8030a9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ac:	8a 00                	mov    (%eax),%al
  8030ae:	0f b6 d0             	movzbl %al,%edx
  8030b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b4:	8b 40 02             	mov    0x2(%eax),%eax
  8030b7:	c1 e2 04             	shl    $0x4,%edx
  8030ba:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8030c0:	89 02                	mov    %eax,(%edx)
  8030c2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030d9:	8a 00                	mov    (%eax),%al
  8030db:	0f b6 c0             	movzbl %al,%eax
  8030de:	89 c2                	mov    %eax,%edx
  8030e0:	c1 e2 04             	shl    $0x4,%edx
  8030e3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030e9:	8b 12                	mov    (%edx),%edx
  8030eb:	4a                   	dec    %edx
  8030ec:	c1 e0 04             	shl    $0x4,%eax
  8030ef:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030f4:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8030f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8030fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ff:	8a 00                	mov    (%eax),%al
  803101:	8d 50 01             	lea    0x1(%eax),%edx
  803104:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803107:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803109:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310c:	8a 00                	mov    (%eax),%al
  80310e:	3c 0b                	cmp    $0xb,%al
  803110:	0f 86 d9 fe ff ff    	jbe    802fef <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803116:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803119:	8a 00                	mov    (%eax),%al
  80311b:	3c 0b                	cmp    $0xb,%al
  80311d:	76 1c                	jbe    80313b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80311f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803122:	83 c0 0a             	add    $0xa,%eax
  803125:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803128:	83 ec 0c             	sub    $0xc,%esp
  80312b:	ff 75 e0             	pushl  -0x20(%ebp)
  80312e:	e8 08 ed ff ff       	call   801e3b <delete_buddy_space>
  803133:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803136:	e9 af 00 00 00       	jmp    8031ea <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80313b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80313f:	75 17                	jne    803158 <free_block+0x18a>
  803141:	83 ec 04             	sub    $0x4,%esp
  803144:	68 58 41 80 00       	push   $0x804158
  803149:	68 8d 00 00 00       	push   $0x8d
  80314e:	68 7b 41 80 00       	push   $0x80417b
  803153:	e8 5d 04 00 00       	call   8035b5 <_panic>
  803158:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315b:	8a 00                	mov    (%eax),%al
  80315d:	0f b6 c0             	movzbl %al,%eax
  803160:	c1 e0 04             	shl    $0x4,%eax
  803163:	05 60 50 80 00       	add    $0x805060,%eax
  803168:	8b 10                	mov    (%eax),%edx
  80316a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316d:	89 50 02             	mov    %edx,0x2(%eax)
  803170:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803173:	8b 40 02             	mov    0x2(%eax),%eax
  803176:	85 c0                	test   %eax,%eax
  803178:	74 1a                	je     803194 <free_block+0x1c6>
  80317a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317d:	8a 00                	mov    (%eax),%al
  80317f:	0f b6 c0             	movzbl %al,%eax
  803182:	c1 e0 04             	shl    $0x4,%eax
  803185:	05 60 50 80 00       	add    $0x805060,%eax
  80318a:	8b 00                	mov    (%eax),%eax
  80318c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80318f:	89 50 06             	mov    %edx,0x6(%eax)
  803192:	eb 16                	jmp    8031aa <free_block+0x1dc>
  803194:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803197:	8a 00                	mov    (%eax),%al
  803199:	0f b6 c0             	movzbl %al,%eax
  80319c:	c1 e0 04             	shl    $0x4,%eax
  80319f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8031a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a8:	89 02                	mov    %eax,(%edx)
  8031aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ad:	8a 00                	mov    (%eax),%al
  8031af:	0f b6 c0             	movzbl %al,%eax
  8031b2:	c1 e0 04             	shl    $0x4,%eax
  8031b5:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8031bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031be:	89 02                	mov    %eax,(%edx)
  8031c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031cd:	8a 00                	mov    (%eax),%al
  8031cf:	0f b6 c0             	movzbl %al,%eax
  8031d2:	89 c2                	mov    %eax,%edx
  8031d4:	c1 e2 04             	shl    $0x4,%edx
  8031d7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031dd:	8b 12                	mov    (%edx),%edx
  8031df:	42                   	inc    %edx
  8031e0:	c1 e0 04             	shl    $0x4,%eax
  8031e3:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031e8:	89 10                	mov    %edx,(%eax)
}
  8031ea:	90                   	nop
  8031eb:	c9                   	leave  
  8031ec:	c3                   	ret    

008031ed <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8031ed:	55                   	push   %ebp
  8031ee:	89 e5                	mov    %esp,%ebp
  8031f0:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8031f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031f7:	75 13                	jne    80320c <realloc_block+0x1f>
  8031f9:	83 ec 0c             	sub    $0xc,%esp
  8031fc:	ff 75 0c             	pushl  0xc(%ebp)
  8031ff:	e8 14 f9 ff ff       	call   802b18 <alloc_block>
  803204:	83 c4 10             	add    $0x10,%esp
  803207:	e9 a7 03 00 00       	jmp    8035b3 <realloc_block+0x3c6>
	if(newSize==0){
  80320c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803210:	75 18                	jne    80322a <realloc_block+0x3d>
		free_block(va);
  803212:	83 ec 0c             	sub    $0xc,%esp
  803215:	ff 75 08             	pushl  0x8(%ebp)
  803218:	e8 b1 fd ff ff       	call   802fce <free_block>
  80321d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803220:	b8 00 00 00 00       	mov    $0x0,%eax
  803225:	e9 89 03 00 00       	jmp    8035b3 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80322a:	8b 45 08             	mov    0x8(%ebp),%eax
  80322d:	83 e8 0a             	sub    $0xa,%eax
  803230:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803233:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803236:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803239:	8b 45 0c             	mov    0xc(%ebp),%eax
  80323c:	83 c0 0a             	add    $0xa,%eax
  80323f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803242:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803249:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803250:	eb 1e                	jmp    803270 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803252:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803255:	ba 01 00 00 00       	mov    $0x1,%edx
  80325a:	88 c1                	mov    %al,%cl
  80325c:	d3 e2                	shl    %cl,%edx
  80325e:	89 d0                	mov    %edx,%eax
  803260:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803263:	72 08                	jb     80326d <realloc_block+0x80>
			needed_level=i;
  803265:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803268:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80326b:	eb 09                	jmp    803276 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80326d:	ff 45 f0             	incl   -0x10(%ebp)
  803270:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803274:	7e dc                	jle    803252 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803276:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80327a:	75 0a                	jne    803286 <realloc_block+0x99>
  80327c:	b8 00 00 00 00       	mov    $0x0,%eax
  803281:	e9 2d 03 00 00       	jmp    8035b3 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803286:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803289:	8a 00                	mov    (%eax),%al
  80328b:	0f b6 c0             	movzbl %al,%eax
  80328e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803291:	0f 8c 0b 01 00 00    	jl     8033a2 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803297:	e9 ed 00 00 00       	jmp    803389 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80329c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329f:	8a 00                	mov    (%eax),%al
  8032a1:	0f b6 c0             	movzbl %al,%eax
  8032a4:	48                   	dec    %eax
  8032a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8032aa:	88 c1                	mov    %al,%cl
  8032ac:	d3 e2                	shl    %cl,%edx
  8032ae:	89 d0                	mov    %edx,%eax
  8032b0:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8032b3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8032b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032b9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8032bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032bf:	8a 00                	mov    (%eax),%al
  8032c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032c7:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8032c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032cc:	8a 10                	mov    (%eax),%dl
  8032ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032d1:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8032d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032d6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8032da:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8032de:	75 17                	jne    8032f7 <realloc_block+0x10a>
  8032e0:	83 ec 04             	sub    $0x4,%esp
  8032e3:	68 58 41 80 00       	push   $0x804158
  8032e8:	68 b4 00 00 00       	push   $0xb4
  8032ed:	68 7b 41 80 00       	push   $0x80417b
  8032f2:	e8 be 02 00 00       	call   8035b5 <_panic>
  8032f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032fa:	8a 00                	mov    (%eax),%al
  8032fc:	0f b6 c0             	movzbl %al,%eax
  8032ff:	c1 e0 04             	shl    $0x4,%eax
  803302:	05 60 50 80 00       	add    $0x805060,%eax
  803307:	8b 10                	mov    (%eax),%edx
  803309:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80330c:	89 50 02             	mov    %edx,0x2(%eax)
  80330f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803312:	8b 40 02             	mov    0x2(%eax),%eax
  803315:	85 c0                	test   %eax,%eax
  803317:	74 1a                	je     803333 <realloc_block+0x146>
  803319:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80331c:	8a 00                	mov    (%eax),%al
  80331e:	0f b6 c0             	movzbl %al,%eax
  803321:	c1 e0 04             	shl    $0x4,%eax
  803324:	05 60 50 80 00       	add    $0x805060,%eax
  803329:	8b 00                	mov    (%eax),%eax
  80332b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80332e:	89 50 06             	mov    %edx,0x6(%eax)
  803331:	eb 16                	jmp    803349 <realloc_block+0x15c>
  803333:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803336:	8a 00                	mov    (%eax),%al
  803338:	0f b6 c0             	movzbl %al,%eax
  80333b:	c1 e0 04             	shl    $0x4,%eax
  80333e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803344:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803347:	89 02                	mov    %eax,(%edx)
  803349:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80334c:	8a 00                	mov    (%eax),%al
  80334e:	0f b6 c0             	movzbl %al,%eax
  803351:	c1 e0 04             	shl    $0x4,%eax
  803354:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80335a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80335d:	89 02                	mov    %eax,(%edx)
  80335f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803362:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803369:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80336c:	8a 00                	mov    (%eax),%al
  80336e:	0f b6 c0             	movzbl %al,%eax
  803371:	89 c2                	mov    %eax,%edx
  803373:	c1 e2 04             	shl    $0x4,%edx
  803376:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80337c:	8b 12                	mov    (%edx),%edx
  80337e:	42                   	inc    %edx
  80337f:	c1 e0 04             	shl    $0x4,%eax
  803382:	05 6c 50 80 00       	add    $0x80506c,%eax
  803387:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803389:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80338c:	8a 00                	mov    (%eax),%al
  80338e:	0f b6 c0             	movzbl %al,%eax
  803391:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803394:	0f 8f 02 ff ff ff    	jg     80329c <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80339a:	8b 45 08             	mov    0x8(%ebp),%eax
  80339d:	e9 11 02 00 00       	jmp    8035b3 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8033a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8033a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ab:	8a 00                	mov    (%eax),%al
  8033ad:	0f b6 c0             	movzbl %al,%eax
  8033b0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8033b3:	eb 42                	jmp    8033f7 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8033b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033b8:	ba 01 00 00 00       	mov    $0x1,%edx
  8033bd:	88 c1                	mov    %al,%cl
  8033bf:	d3 e2                	shl    %cl,%edx
  8033c1:	89 d0                	mov    %edx,%eax
  8033c3:	33 45 ec             	xor    -0x14(%ebp),%eax
  8033c6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033c9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033cc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8033cf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033d2:	8a 40 01             	mov    0x1(%eax),%al
  8033d5:	3c 01                	cmp    $0x1,%al
  8033d7:	75 26                	jne    8033ff <realloc_block+0x212>
  8033d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033dc:	8a 00                	mov    (%eax),%al
  8033de:	0f b6 c0             	movzbl %al,%eax
  8033e1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8033e4:	75 19                	jne    8033ff <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8033e6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033e9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033ec:	73 06                	jae    8033f4 <realloc_block+0x207>
  8033ee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033f4:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8033f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033fd:	7c b6                	jl     8033b5 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8033ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803402:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803405:	0f 85 56 01 00 00    	jne    803561 <realloc_block+0x374>
		check_address=address;
  80340b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80340e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803414:	8a 00                	mov    (%eax),%al
  803416:	0f b6 c0             	movzbl %al,%eax
  803419:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80341c:	e9 e4 00 00 00       	jmp    803505 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803421:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803424:	ba 01 00 00 00       	mov    $0x1,%edx
  803429:	88 c1                	mov    %al,%cl
  80342b:	d3 e2                	shl    %cl,%edx
  80342d:	89 d0                	mov    %edx,%eax
  80342f:	33 45 ec             	xor    -0x14(%ebp),%eax
  803432:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803435:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803438:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80343b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80343f:	75 17                	jne    803458 <realloc_block+0x26b>
  803441:	83 ec 04             	sub    $0x4,%esp
  803444:	68 93 41 80 00       	push   $0x804193
  803449:	68 ca 00 00 00       	push   $0xca
  80344e:	68 7b 41 80 00       	push   $0x80417b
  803453:	e8 5d 01 00 00       	call   8035b5 <_panic>
  803458:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80345b:	8b 40 02             	mov    0x2(%eax),%eax
  80345e:	85 c0                	test   %eax,%eax
  803460:	74 11                	je     803473 <realloc_block+0x286>
  803462:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803465:	8b 40 02             	mov    0x2(%eax),%eax
  803468:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80346b:	8b 52 06             	mov    0x6(%edx),%edx
  80346e:	89 50 06             	mov    %edx,0x6(%eax)
  803471:	eb 19                	jmp    80348c <realloc_block+0x29f>
  803473:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803476:	8a 00                	mov    (%eax),%al
  803478:	0f b6 d0             	movzbl %al,%edx
  80347b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80347e:	8b 40 06             	mov    0x6(%eax),%eax
  803481:	c1 e2 04             	shl    $0x4,%edx
  803484:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80348a:	89 02                	mov    %eax,(%edx)
  80348c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80348f:	8b 40 06             	mov    0x6(%eax),%eax
  803492:	85 c0                	test   %eax,%eax
  803494:	74 11                	je     8034a7 <realloc_block+0x2ba>
  803496:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803499:	8b 40 06             	mov    0x6(%eax),%eax
  80349c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80349f:	8b 52 02             	mov    0x2(%edx),%edx
  8034a2:	89 50 02             	mov    %edx,0x2(%eax)
  8034a5:	eb 19                	jmp    8034c0 <realloc_block+0x2d3>
  8034a7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034aa:	8a 00                	mov    (%eax),%al
  8034ac:	0f b6 d0             	movzbl %al,%edx
  8034af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034b2:	8b 40 02             	mov    0x2(%eax),%eax
  8034b5:	c1 e2 04             	shl    $0x4,%edx
  8034b8:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8034be:	89 02                	mov    %eax,(%edx)
  8034c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034c3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8034ca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8034d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034d7:	8a 00                	mov    (%eax),%al
  8034d9:	0f b6 c0             	movzbl %al,%eax
  8034dc:	89 c2                	mov    %eax,%edx
  8034de:	c1 e2 04             	shl    $0x4,%edx
  8034e1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8034e7:	8b 12                	mov    (%edx),%edx
  8034e9:	4a                   	dec    %edx
  8034ea:	c1 e0 04             	shl    $0x4,%eax
  8034ed:	05 6c 50 80 00       	add    $0x80506c,%eax
  8034f2:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8034f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034f7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034fa:	73 06                	jae    803502 <realloc_block+0x315>
  8034fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803502:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803505:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803508:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80350b:	0f 8c 10 ff ff ff    	jl     803421 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803511:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803514:	83 c0 0a             	add    $0xa,%eax
  803517:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80351a:	8b 45 08             	mov    0x8(%ebp),%eax
  80351d:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803520:	74 23                	je     803545 <realloc_block+0x358>
  803522:	83 ec 0c             	sub    $0xc,%esp
  803525:	ff 75 08             	pushl  0x8(%ebp)
  803528:	e8 bb f5 ff ff       	call   802ae8 <get_block_size>
  80352d:	83 c4 10             	add    $0x10,%esp
  803530:	83 e8 0a             	sub    $0xa,%eax
  803533:	83 ec 04             	sub    $0x4,%esp
  803536:	50                   	push   %eax
  803537:	ff 75 08             	pushl  0x8(%ebp)
  80353a:	ff 75 c0             	pushl  -0x40(%ebp)
  80353d:	e8 1c e2 ff ff       	call   80175e <memmove>
  803542:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803545:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803548:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80354b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80354e:	88 c2                	mov    %al,%dl
  803550:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803553:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803555:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803558:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80355c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80355f:	eb 52                	jmp    8035b3 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803561:	83 ec 0c             	sub    $0xc,%esp
  803564:	ff 75 0c             	pushl  0xc(%ebp)
  803567:	e8 ac f5 ff ff       	call   802b18 <alloc_block>
  80356c:	83 c4 10             	add    $0x10,%esp
  80356f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803572:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803576:	74 36                	je     8035ae <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803578:	83 ec 0c             	sub    $0xc,%esp
  80357b:	ff 75 08             	pushl  0x8(%ebp)
  80357e:	e8 65 f5 ff ff       	call   802ae8 <get_block_size>
  803583:	83 c4 10             	add    $0x10,%esp
  803586:	83 e8 0a             	sub    $0xa,%eax
  803589:	83 ec 04             	sub    $0x4,%esp
  80358c:	50                   	push   %eax
  80358d:	ff 75 08             	pushl  0x8(%ebp)
  803590:	ff 75 b8             	pushl  -0x48(%ebp)
  803593:	e8 4e e1 ff ff       	call   8016e6 <memcpy>
  803598:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80359b:	83 ec 0c             	sub    $0xc,%esp
  80359e:	ff 75 08             	pushl  0x8(%ebp)
  8035a1:	e8 28 fa ff ff       	call   802fce <free_block>
  8035a6:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8035a9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8035ac:	eb 05                	jmp    8035b3 <realloc_block+0x3c6>
	}
	return NULL;
  8035ae:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8035b3:	c9                   	leave  
  8035b4:	c3                   	ret    

008035b5 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8035b5:	55                   	push   %ebp
  8035b6:	89 e5                	mov    %esp,%ebp
  8035b8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8035bb:	8d 45 10             	lea    0x10(%ebp),%eax
  8035be:	83 c0 04             	add    $0x4,%eax
  8035c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8035c4:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8035c9:	85 c0                	test   %eax,%eax
  8035cb:	74 16                	je     8035e3 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8035cd:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8035d2:	83 ec 08             	sub    $0x8,%esp
  8035d5:	50                   	push   %eax
  8035d6:	68 b4 41 80 00       	push   $0x8041b4
  8035db:	e8 9c d7 ff ff       	call   800d7c <cprintf>
  8035e0:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8035e3:	a1 04 50 80 00       	mov    0x805004,%eax
  8035e8:	83 ec 0c             	sub    $0xc,%esp
  8035eb:	ff 75 0c             	pushl  0xc(%ebp)
  8035ee:	ff 75 08             	pushl  0x8(%ebp)
  8035f1:	50                   	push   %eax
  8035f2:	68 bc 41 80 00       	push   $0x8041bc
  8035f7:	6a 74                	push   $0x74
  8035f9:	e8 ab d7 ff ff       	call   800da9 <cprintf_colored>
  8035fe:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803601:	8b 45 10             	mov    0x10(%ebp),%eax
  803604:	83 ec 08             	sub    $0x8,%esp
  803607:	ff 75 f4             	pushl  -0xc(%ebp)
  80360a:	50                   	push   %eax
  80360b:	e8 fd d6 ff ff       	call   800d0d <vcprintf>
  803610:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803613:	83 ec 08             	sub    $0x8,%esp
  803616:	6a 00                	push   $0x0
  803618:	68 e4 41 80 00       	push   $0x8041e4
  80361d:	e8 eb d6 ff ff       	call   800d0d <vcprintf>
  803622:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803625:	e8 64 d6 ff ff       	call   800c8e <exit>

	// should not return here
	while (1) ;
  80362a:	eb fe                	jmp    80362a <_panic+0x75>

0080362c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80362c:	55                   	push   %ebp
  80362d:	89 e5                	mov    %esp,%ebp
  80362f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803632:	a1 20 50 80 00       	mov    0x805020,%eax
  803637:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80363d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803640:	39 c2                	cmp    %eax,%edx
  803642:	74 14                	je     803658 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803644:	83 ec 04             	sub    $0x4,%esp
  803647:	68 e8 41 80 00       	push   $0x8041e8
  80364c:	6a 26                	push   $0x26
  80364e:	68 34 42 80 00       	push   $0x804234
  803653:	e8 5d ff ff ff       	call   8035b5 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803658:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80365f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803666:	e9 c5 00 00 00       	jmp    803730 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80366b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80366e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803675:	8b 45 08             	mov    0x8(%ebp),%eax
  803678:	01 d0                	add    %edx,%eax
  80367a:	8b 00                	mov    (%eax),%eax
  80367c:	85 c0                	test   %eax,%eax
  80367e:	75 08                	jne    803688 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803680:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803683:	e9 a5 00 00 00       	jmp    80372d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803688:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80368f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803696:	eb 69                	jmp    803701 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803698:	a1 20 50 80 00       	mov    0x805020,%eax
  80369d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8036a3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8036a6:	89 d0                	mov    %edx,%eax
  8036a8:	01 c0                	add    %eax,%eax
  8036aa:	01 d0                	add    %edx,%eax
  8036ac:	c1 e0 03             	shl    $0x3,%eax
  8036af:	01 c8                	add    %ecx,%eax
  8036b1:	8a 40 04             	mov    0x4(%eax),%al
  8036b4:	84 c0                	test   %al,%al
  8036b6:	75 46                	jne    8036fe <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8036b8:	a1 20 50 80 00       	mov    0x805020,%eax
  8036bd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8036c3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8036c6:	89 d0                	mov    %edx,%eax
  8036c8:	01 c0                	add    %eax,%eax
  8036ca:	01 d0                	add    %edx,%eax
  8036cc:	c1 e0 03             	shl    $0x3,%eax
  8036cf:	01 c8                	add    %ecx,%eax
  8036d1:	8b 00                	mov    (%eax),%eax
  8036d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8036d6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036d9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8036de:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8036e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036e3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8036ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ed:	01 c8                	add    %ecx,%eax
  8036ef:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8036f1:	39 c2                	cmp    %eax,%edx
  8036f3:	75 09                	jne    8036fe <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8036f5:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8036fc:	eb 15                	jmp    803713 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8036fe:	ff 45 e8             	incl   -0x18(%ebp)
  803701:	a1 20 50 80 00       	mov    0x805020,%eax
  803706:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80370c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80370f:	39 c2                	cmp    %eax,%edx
  803711:	77 85                	ja     803698 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803713:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803717:	75 14                	jne    80372d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803719:	83 ec 04             	sub    $0x4,%esp
  80371c:	68 40 42 80 00       	push   $0x804240
  803721:	6a 3a                	push   $0x3a
  803723:	68 34 42 80 00       	push   $0x804234
  803728:	e8 88 fe ff ff       	call   8035b5 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80372d:	ff 45 f0             	incl   -0x10(%ebp)
  803730:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803733:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803736:	0f 8c 2f ff ff ff    	jl     80366b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80373c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803743:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80374a:	eb 26                	jmp    803772 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80374c:	a1 20 50 80 00       	mov    0x805020,%eax
  803751:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803757:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80375a:	89 d0                	mov    %edx,%eax
  80375c:	01 c0                	add    %eax,%eax
  80375e:	01 d0                	add    %edx,%eax
  803760:	c1 e0 03             	shl    $0x3,%eax
  803763:	01 c8                	add    %ecx,%eax
  803765:	8a 40 04             	mov    0x4(%eax),%al
  803768:	3c 01                	cmp    $0x1,%al
  80376a:	75 03                	jne    80376f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80376c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80376f:	ff 45 e0             	incl   -0x20(%ebp)
  803772:	a1 20 50 80 00       	mov    0x805020,%eax
  803777:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80377d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803780:	39 c2                	cmp    %eax,%edx
  803782:	77 c8                	ja     80374c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803784:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803787:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80378a:	74 14                	je     8037a0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80378c:	83 ec 04             	sub    $0x4,%esp
  80378f:	68 94 42 80 00       	push   $0x804294
  803794:	6a 44                	push   $0x44
  803796:	68 34 42 80 00       	push   $0x804234
  80379b:	e8 15 fe ff ff       	call   8035b5 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8037a0:	90                   	nop
  8037a1:	c9                   	leave  
  8037a2:	c3                   	ret    
  8037a3:	90                   	nop

008037a4 <__udivdi3>:
  8037a4:	55                   	push   %ebp
  8037a5:	57                   	push   %edi
  8037a6:	56                   	push   %esi
  8037a7:	53                   	push   %ebx
  8037a8:	83 ec 1c             	sub    $0x1c,%esp
  8037ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8037af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8037b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8037bb:	89 ca                	mov    %ecx,%edx
  8037bd:	89 f8                	mov    %edi,%eax
  8037bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8037c3:	85 f6                	test   %esi,%esi
  8037c5:	75 2d                	jne    8037f4 <__udivdi3+0x50>
  8037c7:	39 cf                	cmp    %ecx,%edi
  8037c9:	77 65                	ja     803830 <__udivdi3+0x8c>
  8037cb:	89 fd                	mov    %edi,%ebp
  8037cd:	85 ff                	test   %edi,%edi
  8037cf:	75 0b                	jne    8037dc <__udivdi3+0x38>
  8037d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8037d6:	31 d2                	xor    %edx,%edx
  8037d8:	f7 f7                	div    %edi
  8037da:	89 c5                	mov    %eax,%ebp
  8037dc:	31 d2                	xor    %edx,%edx
  8037de:	89 c8                	mov    %ecx,%eax
  8037e0:	f7 f5                	div    %ebp
  8037e2:	89 c1                	mov    %eax,%ecx
  8037e4:	89 d8                	mov    %ebx,%eax
  8037e6:	f7 f5                	div    %ebp
  8037e8:	89 cf                	mov    %ecx,%edi
  8037ea:	89 fa                	mov    %edi,%edx
  8037ec:	83 c4 1c             	add    $0x1c,%esp
  8037ef:	5b                   	pop    %ebx
  8037f0:	5e                   	pop    %esi
  8037f1:	5f                   	pop    %edi
  8037f2:	5d                   	pop    %ebp
  8037f3:	c3                   	ret    
  8037f4:	39 ce                	cmp    %ecx,%esi
  8037f6:	77 28                	ja     803820 <__udivdi3+0x7c>
  8037f8:	0f bd fe             	bsr    %esi,%edi
  8037fb:	83 f7 1f             	xor    $0x1f,%edi
  8037fe:	75 40                	jne    803840 <__udivdi3+0x9c>
  803800:	39 ce                	cmp    %ecx,%esi
  803802:	72 0a                	jb     80380e <__udivdi3+0x6a>
  803804:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803808:	0f 87 9e 00 00 00    	ja     8038ac <__udivdi3+0x108>
  80380e:	b8 01 00 00 00       	mov    $0x1,%eax
  803813:	89 fa                	mov    %edi,%edx
  803815:	83 c4 1c             	add    $0x1c,%esp
  803818:	5b                   	pop    %ebx
  803819:	5e                   	pop    %esi
  80381a:	5f                   	pop    %edi
  80381b:	5d                   	pop    %ebp
  80381c:	c3                   	ret    
  80381d:	8d 76 00             	lea    0x0(%esi),%esi
  803820:	31 ff                	xor    %edi,%edi
  803822:	31 c0                	xor    %eax,%eax
  803824:	89 fa                	mov    %edi,%edx
  803826:	83 c4 1c             	add    $0x1c,%esp
  803829:	5b                   	pop    %ebx
  80382a:	5e                   	pop    %esi
  80382b:	5f                   	pop    %edi
  80382c:	5d                   	pop    %ebp
  80382d:	c3                   	ret    
  80382e:	66 90                	xchg   %ax,%ax
  803830:	89 d8                	mov    %ebx,%eax
  803832:	f7 f7                	div    %edi
  803834:	31 ff                	xor    %edi,%edi
  803836:	89 fa                	mov    %edi,%edx
  803838:	83 c4 1c             	add    $0x1c,%esp
  80383b:	5b                   	pop    %ebx
  80383c:	5e                   	pop    %esi
  80383d:	5f                   	pop    %edi
  80383e:	5d                   	pop    %ebp
  80383f:	c3                   	ret    
  803840:	bd 20 00 00 00       	mov    $0x20,%ebp
  803845:	89 eb                	mov    %ebp,%ebx
  803847:	29 fb                	sub    %edi,%ebx
  803849:	89 f9                	mov    %edi,%ecx
  80384b:	d3 e6                	shl    %cl,%esi
  80384d:	89 c5                	mov    %eax,%ebp
  80384f:	88 d9                	mov    %bl,%cl
  803851:	d3 ed                	shr    %cl,%ebp
  803853:	89 e9                	mov    %ebp,%ecx
  803855:	09 f1                	or     %esi,%ecx
  803857:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80385b:	89 f9                	mov    %edi,%ecx
  80385d:	d3 e0                	shl    %cl,%eax
  80385f:	89 c5                	mov    %eax,%ebp
  803861:	89 d6                	mov    %edx,%esi
  803863:	88 d9                	mov    %bl,%cl
  803865:	d3 ee                	shr    %cl,%esi
  803867:	89 f9                	mov    %edi,%ecx
  803869:	d3 e2                	shl    %cl,%edx
  80386b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80386f:	88 d9                	mov    %bl,%cl
  803871:	d3 e8                	shr    %cl,%eax
  803873:	09 c2                	or     %eax,%edx
  803875:	89 d0                	mov    %edx,%eax
  803877:	89 f2                	mov    %esi,%edx
  803879:	f7 74 24 0c          	divl   0xc(%esp)
  80387d:	89 d6                	mov    %edx,%esi
  80387f:	89 c3                	mov    %eax,%ebx
  803881:	f7 e5                	mul    %ebp
  803883:	39 d6                	cmp    %edx,%esi
  803885:	72 19                	jb     8038a0 <__udivdi3+0xfc>
  803887:	74 0b                	je     803894 <__udivdi3+0xf0>
  803889:	89 d8                	mov    %ebx,%eax
  80388b:	31 ff                	xor    %edi,%edi
  80388d:	e9 58 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  803892:	66 90                	xchg   %ax,%ax
  803894:	8b 54 24 08          	mov    0x8(%esp),%edx
  803898:	89 f9                	mov    %edi,%ecx
  80389a:	d3 e2                	shl    %cl,%edx
  80389c:	39 c2                	cmp    %eax,%edx
  80389e:	73 e9                	jae    803889 <__udivdi3+0xe5>
  8038a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8038a3:	31 ff                	xor    %edi,%edi
  8038a5:	e9 40 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  8038aa:	66 90                	xchg   %ax,%ax
  8038ac:	31 c0                	xor    %eax,%eax
  8038ae:	e9 37 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  8038b3:	90                   	nop

008038b4 <__umoddi3>:
  8038b4:	55                   	push   %ebp
  8038b5:	57                   	push   %edi
  8038b6:	56                   	push   %esi
  8038b7:	53                   	push   %ebx
  8038b8:	83 ec 1c             	sub    $0x1c,%esp
  8038bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8038bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8038c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8038cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8038cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8038d3:	89 f3                	mov    %esi,%ebx
  8038d5:	89 fa                	mov    %edi,%edx
  8038d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038db:	89 34 24             	mov    %esi,(%esp)
  8038de:	85 c0                	test   %eax,%eax
  8038e0:	75 1a                	jne    8038fc <__umoddi3+0x48>
  8038e2:	39 f7                	cmp    %esi,%edi
  8038e4:	0f 86 a2 00 00 00    	jbe    80398c <__umoddi3+0xd8>
  8038ea:	89 c8                	mov    %ecx,%eax
  8038ec:	89 f2                	mov    %esi,%edx
  8038ee:	f7 f7                	div    %edi
  8038f0:	89 d0                	mov    %edx,%eax
  8038f2:	31 d2                	xor    %edx,%edx
  8038f4:	83 c4 1c             	add    $0x1c,%esp
  8038f7:	5b                   	pop    %ebx
  8038f8:	5e                   	pop    %esi
  8038f9:	5f                   	pop    %edi
  8038fa:	5d                   	pop    %ebp
  8038fb:	c3                   	ret    
  8038fc:	39 f0                	cmp    %esi,%eax
  8038fe:	0f 87 ac 00 00 00    	ja     8039b0 <__umoddi3+0xfc>
  803904:	0f bd e8             	bsr    %eax,%ebp
  803907:	83 f5 1f             	xor    $0x1f,%ebp
  80390a:	0f 84 ac 00 00 00    	je     8039bc <__umoddi3+0x108>
  803910:	bf 20 00 00 00       	mov    $0x20,%edi
  803915:	29 ef                	sub    %ebp,%edi
  803917:	89 fe                	mov    %edi,%esi
  803919:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80391d:	89 e9                	mov    %ebp,%ecx
  80391f:	d3 e0                	shl    %cl,%eax
  803921:	89 d7                	mov    %edx,%edi
  803923:	89 f1                	mov    %esi,%ecx
  803925:	d3 ef                	shr    %cl,%edi
  803927:	09 c7                	or     %eax,%edi
  803929:	89 e9                	mov    %ebp,%ecx
  80392b:	d3 e2                	shl    %cl,%edx
  80392d:	89 14 24             	mov    %edx,(%esp)
  803930:	89 d8                	mov    %ebx,%eax
  803932:	d3 e0                	shl    %cl,%eax
  803934:	89 c2                	mov    %eax,%edx
  803936:	8b 44 24 08          	mov    0x8(%esp),%eax
  80393a:	d3 e0                	shl    %cl,%eax
  80393c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803940:	8b 44 24 08          	mov    0x8(%esp),%eax
  803944:	89 f1                	mov    %esi,%ecx
  803946:	d3 e8                	shr    %cl,%eax
  803948:	09 d0                	or     %edx,%eax
  80394a:	d3 eb                	shr    %cl,%ebx
  80394c:	89 da                	mov    %ebx,%edx
  80394e:	f7 f7                	div    %edi
  803950:	89 d3                	mov    %edx,%ebx
  803952:	f7 24 24             	mull   (%esp)
  803955:	89 c6                	mov    %eax,%esi
  803957:	89 d1                	mov    %edx,%ecx
  803959:	39 d3                	cmp    %edx,%ebx
  80395b:	0f 82 87 00 00 00    	jb     8039e8 <__umoddi3+0x134>
  803961:	0f 84 91 00 00 00    	je     8039f8 <__umoddi3+0x144>
  803967:	8b 54 24 04          	mov    0x4(%esp),%edx
  80396b:	29 f2                	sub    %esi,%edx
  80396d:	19 cb                	sbb    %ecx,%ebx
  80396f:	89 d8                	mov    %ebx,%eax
  803971:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803975:	d3 e0                	shl    %cl,%eax
  803977:	89 e9                	mov    %ebp,%ecx
  803979:	d3 ea                	shr    %cl,%edx
  80397b:	09 d0                	or     %edx,%eax
  80397d:	89 e9                	mov    %ebp,%ecx
  80397f:	d3 eb                	shr    %cl,%ebx
  803981:	89 da                	mov    %ebx,%edx
  803983:	83 c4 1c             	add    $0x1c,%esp
  803986:	5b                   	pop    %ebx
  803987:	5e                   	pop    %esi
  803988:	5f                   	pop    %edi
  803989:	5d                   	pop    %ebp
  80398a:	c3                   	ret    
  80398b:	90                   	nop
  80398c:	89 fd                	mov    %edi,%ebp
  80398e:	85 ff                	test   %edi,%edi
  803990:	75 0b                	jne    80399d <__umoddi3+0xe9>
  803992:	b8 01 00 00 00       	mov    $0x1,%eax
  803997:	31 d2                	xor    %edx,%edx
  803999:	f7 f7                	div    %edi
  80399b:	89 c5                	mov    %eax,%ebp
  80399d:	89 f0                	mov    %esi,%eax
  80399f:	31 d2                	xor    %edx,%edx
  8039a1:	f7 f5                	div    %ebp
  8039a3:	89 c8                	mov    %ecx,%eax
  8039a5:	f7 f5                	div    %ebp
  8039a7:	89 d0                	mov    %edx,%eax
  8039a9:	e9 44 ff ff ff       	jmp    8038f2 <__umoddi3+0x3e>
  8039ae:	66 90                	xchg   %ax,%ax
  8039b0:	89 c8                	mov    %ecx,%eax
  8039b2:	89 f2                	mov    %esi,%edx
  8039b4:	83 c4 1c             	add    $0x1c,%esp
  8039b7:	5b                   	pop    %ebx
  8039b8:	5e                   	pop    %esi
  8039b9:	5f                   	pop    %edi
  8039ba:	5d                   	pop    %ebp
  8039bb:	c3                   	ret    
  8039bc:	3b 04 24             	cmp    (%esp),%eax
  8039bf:	72 06                	jb     8039c7 <__umoddi3+0x113>
  8039c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8039c5:	77 0f                	ja     8039d6 <__umoddi3+0x122>
  8039c7:	89 f2                	mov    %esi,%edx
  8039c9:	29 f9                	sub    %edi,%ecx
  8039cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8039cf:	89 14 24             	mov    %edx,(%esp)
  8039d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039da:	8b 14 24             	mov    (%esp),%edx
  8039dd:	83 c4 1c             	add    $0x1c,%esp
  8039e0:	5b                   	pop    %ebx
  8039e1:	5e                   	pop    %esi
  8039e2:	5f                   	pop    %edi
  8039e3:	5d                   	pop    %ebp
  8039e4:	c3                   	ret    
  8039e5:	8d 76 00             	lea    0x0(%esi),%esi
  8039e8:	2b 04 24             	sub    (%esp),%eax
  8039eb:	19 fa                	sbb    %edi,%edx
  8039ed:	89 d1                	mov    %edx,%ecx
  8039ef:	89 c6                	mov    %eax,%esi
  8039f1:	e9 71 ff ff ff       	jmp    803967 <__umoddi3+0xb3>
  8039f6:	66 90                	xchg   %ax,%ax
  8039f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8039fc:	72 ea                	jb     8039e8 <__umoddi3+0x134>
  8039fe:	89 d9                	mov    %ebx,%ecx
  803a00:	e9 62 ff ff ff       	jmp    803967 <__umoddi3+0xb3>
