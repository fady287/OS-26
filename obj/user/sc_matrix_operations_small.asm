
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
  800065:	e8 3f 24 00 00       	call   8024a9 <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 20 39 80 00       	push   $0x803920
  800072:	e8 05 0d 00 00       	call   800d7c <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 24 39 80 00       	push   $0x803924
  800082:	e8 f5 0c 00 00       	call   800d7c <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 48 39 80 00       	push   $0x803948
  800092:	e8 e5 0c 00 00       	call   800d7c <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 24 39 80 00       	push   $0x803924
  8000a2:	e8 d5 0c 00 00       	call   800d7c <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 20 39 80 00       	push   $0x803920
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
  8000e0:	68 6c 39 80 00       	push   $0x80396c
  8000e5:	e8 92 0c 00 00       	call   800d7c <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 8e 39 80 00       	push   $0x80398e
  8000f5:	e8 82 0c 00 00       	call   800d7c <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 97 39 80 00       	push   $0x803997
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
  800130:	68 a5 39 80 00       	push   $0x8039a5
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
  800151:	68 b3 39 80 00       	push   $0x8039b3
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
  800181:	e8 3d 23 00 00       	call   8024c3 <sys_unlock_cons>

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
  8002b3:	e8 f1 21 00 00       	call   8024a9 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 8e 39 80 00       	push   $0x80398e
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
  8002e0:	68 c3 39 80 00       	push   $0x8039c3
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
  800308:	68 d0 39 80 00       	push   $0x8039d0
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
  800330:	68 dd 39 80 00       	push   $0x8039dd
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
  800353:	e8 6b 21 00 00       	call   8024c3 <sys_unlock_cons>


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
  8003d4:	e8 d0 20 00 00       	call   8024a9 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 ea 39 80 00       	push   $0x8039ea
  8003e1:	e8 96 09 00 00       	call   800d7c <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 d5 20 00 00       	call   8024c3 <sys_unlock_cons>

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
  80040c:	e8 a3 1c 00 00       	call   8020b4 <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 86 1c 00 00       	call   8020b4 <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 69 1c 00 00       	call   8020b4 <free>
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
  80045f:	e8 50 1c 00 00       	call   8020b4 <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 42 1c 00 00       	call   8020b4 <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 34 1c 00 00       	call   8020b4 <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 1e 20 00 00       	call   8024a9 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 03 3a 80 00       	push   $0x803a03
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
  8004c8:	e8 f6 1f 00 00       	call   8024c3 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 4d 23 00 00       	call   802829 <inctst>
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
  800936:	68 21 3a 80 00       	push   $0x803a21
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
  800951:	68 28 3a 80 00       	push   $0x803a28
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
  8009a7:	68 2c 3a 80 00       	push   $0x803a2c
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
  8009c2:	68 28 3a 80 00       	push   $0x803a28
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
  8009f1:	e8 fb 1b 00 00       	call   8025f1 <sys_cputc>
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
  800a02:	e8 89 1a 00 00       	call   802490 <sys_cgetc>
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
  800a2b:	e8 f1 1c 00 00       	call   802721 <sys_getenvindex>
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
  800a9c:	bb b3 3b 80 00       	mov    $0x803bb3,%ebx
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
  800ad4:	e8 48 1e 00 00       	call   802921 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 c8 19 00 00       	call   8024a9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 50 3a 80 00       	push   $0x803a50
  800ae9:	e8 8e 02 00 00       	call   800d7c <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 42 1e 00 00       	call   80293f <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb 17 3c 80 00       	mov    $0x803c17,%ebx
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
  800b33:	e8 e9 1d 00 00       	call   802921 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 78 3a 80 00       	push   $0x803a78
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
  800b6b:	68 9c 3a 80 00       	push   $0x803a9c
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
  800b9c:	68 c8 3a 80 00       	push   $0x803ac8
  800ba1:	e8 d6 01 00 00       	call   800d7c <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 25 3b 80 00       	push   $0x803b25
  800bbd:	e8 ba 01 00 00       	call   800d7c <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 3e 3b 80 00       	push   $0x803b3e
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
  800bf7:	68 5a 3b 80 00       	push   $0x803b5a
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
  800c10:	68 69 3b 80 00       	push   $0x803b69
  800c15:	e8 62 01 00 00       	call   800d7c <cprintf>
  800c1a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c1d:	a1 20 50 80 00       	mov    0x805020,%eax
  800c22:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	50                   	push   %eax
  800c2c:	68 70 3b 80 00       	push   $0x803b70
  800c31:	e8 46 01 00 00       	call   800d7c <cprintf>
  800c36:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c39:	a1 20 50 80 00       	mov    0x805020,%eax
  800c3e:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	50                   	push   %eax
  800c48:	68 90 3b 80 00       	push   $0x803b90
  800c4d:	e8 2a 01 00 00       	call   800d7c <cprintf>
  800c52:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c55:	83 ec 0c             	sub    $0xc,%esp
  800c58:	68 50 3a 80 00       	push   $0x803a50
  800c5d:	e8 1a 01 00 00       	call   800d7c <cprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c65:	e8 59 18 00 00       	call   8024c3 <sys_unlock_cons>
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
  800c83:	e8 65 1a 00 00       	call   8026ed <sys_destroy_env>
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
  800c94:	e8 ba 1a 00 00       	call   802753 <sys_exit_env>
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
  800ce7:	e8 79 17 00 00       	call   802465 <sys_cputs>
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
  800d65:	e8 fb 16 00 00       	call   802465 <sys_cputs>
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
  800df4:	e8 b0 16 00 00       	call   8024a9 <sys_lock_cons>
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
  800e14:	e8 aa 16 00 00       	call   8024c3 <sys_unlock_cons>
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
  800e5e:	e8 41 28 00 00       	call   8036a4 <__udivdi3>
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
  800eae:	e8 01 29 00 00       	call   8037b4 <__umoddi3>
  800eb3:	83 c4 10             	add    $0x10,%esp
  800eb6:	05 94 3e 80 00       	add    $0x803e94,%eax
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
  801009:	8b 04 85 b8 3e 80 00 	mov    0x803eb8(,%eax,4),%eax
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
  8010ea:	8b 34 9d 00 3d 80 00 	mov    0x803d00(,%ebx,4),%esi
  8010f1:	85 f6                	test   %esi,%esi
  8010f3:	75 19                	jne    80110e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f5:	53                   	push   %ebx
  8010f6:	68 a5 3e 80 00       	push   $0x803ea5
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
  80110f:	68 ae 3e 80 00       	push   $0x803eae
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
  80113c:	be b1 3e 80 00       	mov    $0x803eb1,%esi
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
  801c70:	e8 38 0d 00 00       	call   8029ad <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c75:	e8 e2 0b 00 00       	call   80285c <sys_get_uheap_strategy>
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
  801cd5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cdc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ce1:	74 1d                	je     801d00 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ced:	8b 55 08             	mov    0x8(%ebp),%edx
  801cf0:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801cf7:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801cfe:	eb 0f                	jmp    801d0f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801d00:	8b 45 08             	mov    0x8(%ebp),%eax
  801d03:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d0a:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d12:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d19:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d1e:	74 1d                	je     801d3d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801d20:	8b 45 08             	mov    0x8(%ebp),%eax
  801d23:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801d2d:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801d34:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801d3b:	eb 0f                	jmp    801d4c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d40:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d47:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4f:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801d56:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5d:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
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
  801d74:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801d7b:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d82:	75 1a                	jne    801d9e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d84:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8d:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801d94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d97:	a3 08 50 80 00       	mov    %eax,0x805008
  801d9c:	eb 21                	jmp    801dbf <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801da1:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dab:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801db2:	8b 45 08             	mov    0x8(%ebp),%eax
  801db5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db8:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801dc9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801dce:	74 16                	je     801de6 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801dda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ddd:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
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
  801e2b:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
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
  801e52:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801e59:	00 00 00 00 
	free(va);
  801e5d:	83 ec 0c             	sub    $0xc,%esp
  801e60:	ff 75 08             	pushl  0x8(%ebp)
  801e63:	e8 4c 02 00 00       	call   8020b4 <free>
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
  801e84:	e9 29 02 00 00       	jmp    8020b2 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e89:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e90:	77 13                	ja     801ea5 <malloc+0x37>
  801e92:	83 ec 0c             	sub    $0xc,%esp
  801e95:	ff 75 08             	pushl  0x8(%ebp)
  801e98:	e8 ca 0b 00 00       	call   802a67 <alloc_block>
  801e9d:	83 c4 10             	add    $0x10,%esp
  801ea0:	e9 0d 02 00 00       	jmp    8020b2 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ea5:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801eac:	76 0a                	jbe    801eb8 <malloc+0x4a>
  801eae:	b8 00 00 00 00       	mov    $0x0,%eax
  801eb3:	e9 fa 01 00 00       	jmp    8020b2 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801eb8:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801ebf:	8b 55 08             	mov    0x8(%ebp),%edx
  801ec2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ec5:	01 d0                	add    %edx,%eax
  801ec7:	48                   	dec    %eax
  801ec8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ecb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ece:	ba 00 00 00 00       	mov    $0x0,%edx
  801ed3:	f7 75 ec             	divl   -0x14(%ebp)
  801ed6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed9:	29 d0                	sub    %edx,%eax
  801edb:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801ede:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ee5:	a1 08 50 80 00       	mov    0x805008,%eax
  801eea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eed:	eb 4b                	jmp    801f3a <malloc+0xcc>
	{
		if(usz[cur] == size){
  801eef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ef9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801efc:	75 08                	jne    801f06 <malloc+0x98>
			mx = cur;
  801efe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f01:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801f04:	eb 3d                	jmp    801f43 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801f06:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f0d:	74 18                	je     801f27 <malloc+0xb9>
  801f0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f12:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801f19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f23:	39 c2                	cmp    %eax,%edx
  801f25:	73 06                	jae    801f2d <malloc+0xbf>
  801f27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f30:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f37:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f3a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f41:	75 ac                	jne    801eef <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f43:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f4a:	0f 84 a3 00 00 00    	je     801ff3 <malloc+0x185>
  801f50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f53:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f5a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f5d:	0f 86 90 00 00 00    	jbe    801ff3 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f63:	83 ec 0c             	sub    $0xc,%esp
  801f66:	ff 75 f0             	pushl  -0x10(%ebp)
  801f69:	e8 51 fd ff ff       	call   801cbf <ugetaddr>
  801f6e:	83 c4 10             	add    $0x10,%esp
  801f71:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f77:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f7e:	2b 45 08             	sub    0x8(%ebp),%eax
  801f81:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f84:	8b 45 08             	mov    0x8(%ebp),%eax
  801f87:	c1 e8 0c             	shr    $0xc,%eax
  801f8a:	89 c2                	mov    %eax,%edx
  801f8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8f:	01 d0                	add    %edx,%eax
  801f91:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f97:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f9e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801fa1:	83 ec 0c             	sub    $0xc,%esp
  801fa4:	ff 75 f0             	pushl  -0x10(%ebp)
  801fa7:	e8 23 fd ff ff       	call   801ccf <uremgap>
  801fac:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fb2:	8b 55 08             	mov    0x8(%ebp),%edx
  801fb5:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801fbc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fbf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fc2:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801fc9:	83 ec 08             	sub    $0x8,%esp
  801fcc:	ff 75 dc             	pushl  -0x24(%ebp)
  801fcf:	ff 75 d8             	pushl  -0x28(%ebp)
  801fd2:	e8 94 fd ff ff       	call   801d6b <uaddgap>
  801fd7:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fda:	83 ec 08             	sub    $0x8,%esp
  801fdd:	ff 75 08             	pushl  0x8(%ebp)
  801fe0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fe3:	e8 a9 09 00 00       	call   802991 <sys_allocate_user_mem>
  801fe8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801feb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fee:	e9 bf 00 00 00       	jmp    8020b2 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ff3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ffa:	74 51                	je     80204d <malloc+0x1df>
  801ffc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fff:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802006:	3b 45 08             	cmp    0x8(%ebp),%eax
  802009:	75 42                	jne    80204d <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80200b:	83 ec 0c             	sub    $0xc,%esp
  80200e:	ff 75 f0             	pushl  -0x10(%ebp)
  802011:	e8 a9 fc ff ff       	call   801cbf <ugetaddr>
  802016:	83 c4 10             	add    $0x10,%esp
  802019:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80201c:	83 ec 0c             	sub    $0xc,%esp
  80201f:	ff 75 f0             	pushl  -0x10(%ebp)
  802022:	e8 a8 fc ff ff       	call   801ccf <uremgap>
  802027:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80202a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80202d:	8b 55 08             	mov    0x8(%ebp),%edx
  802030:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802037:	83 ec 08             	sub    $0x8,%esp
  80203a:	ff 75 08             	pushl  0x8(%ebp)
  80203d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802040:	e8 4c 09 00 00       	call   802991 <sys_allocate_user_mem>
  802045:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802048:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204b:	eb 65                	jmp    8020b2 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80204d:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802052:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802057:	29 c2                	sub    %eax,%edx
  802059:	89 d0                	mov    %edx,%eax
  80205b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80205e:	73 07                	jae    802067 <malloc+0x1f9>
  802060:	b8 00 00 00 00       	mov    $0x0,%eax
  802065:	eb 4b                	jmp    8020b2 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802067:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80206c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80206f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802072:	83 ec 0c             	sub    $0xc,%esp
  802075:	50                   	push   %eax
  802076:	e8 25 fc ff ff       	call   801ca0 <ugetindex>
  80207b:	83 c4 10             	add    $0x10,%esp
  80207e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802081:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802084:	8b 55 08             	mov    0x8(%ebp),%edx
  802087:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  80208e:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802094:	8b 45 08             	mov    0x8(%ebp),%eax
  802097:	01 d0                	add    %edx,%eax
  802099:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80209e:	83 ec 08             	sub    $0x8,%esp
  8020a1:	ff 75 08             	pushl  0x8(%ebp)
  8020a4:	ff 75 d0             	pushl  -0x30(%ebp)
  8020a7:	e8 e5 08 00 00       	call   802991 <sys_allocate_user_mem>
  8020ac:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8020af:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8020b4:	55                   	push   %ebp
  8020b5:	89 e5                	mov    %esp,%ebp
  8020b7:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bd:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020c3:	85 c0                	test   %eax,%eax
  8020c5:	0f 89 fd 01 00 00    	jns    8022c8 <free+0x214>
  8020cb:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020d0:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020d3:	0f 83 ef 01 00 00    	jae    8022c8 <free+0x214>
  8020d9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020dd:	0f 84 e5 01 00 00    	je     8022c8 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020e6:	50                   	push   %eax
  8020e7:	e8 b4 fb ff ff       	call   801ca0 <ugetindex>
  8020ec:	83 c4 04             	add    $0x4,%esp
  8020ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f5:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020fc:	85 c0                	test   %eax,%eax
  8020fe:	74 13                	je     802113 <free+0x5f>
		free_block(virtual_address);
  802100:	83 ec 0c             	sub    $0xc,%esp
  802103:	ff 75 08             	pushl  0x8(%ebp)
  802106:	e8 12 0e 00 00       	call   802f1d <free_block>
  80210b:	83 c4 10             	add    $0x10,%esp
		return;
  80210e:	e9 b9 01 00 00       	jmp    8022cc <free+0x218>
	}
	uint32 size = usz[index];
  802113:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802116:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80211d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802120:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802123:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802126:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80212d:	a1 08 50 80 00       	mov    0x805008,%eax
  802132:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802135:	eb 1b                	jmp    802152 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802137:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80213d:	73 1e                	jae    80215d <free+0xa9>
  80213f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802142:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802145:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802148:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80214f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802152:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802159:	75 dc                	jne    802137 <free+0x83>
  80215b:	eb 01                	jmp    80215e <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80215d:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80215e:	83 ec 08             	sub    $0x8,%esp
  802161:	ff 75 e0             	pushl  -0x20(%ebp)
  802164:	ff 75 f0             	pushl  -0x10(%ebp)
  802167:	e8 ff fb ff ff       	call   801d6b <uaddgap>
  80216c:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80216f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802172:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802179:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80217c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80217f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802186:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802189:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802190:	74 55                	je     8021e7 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802192:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802195:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80219c:	c1 e8 0c             	shr    $0xc,%eax
  80219f:	89 c2                	mov    %eax,%edx
  8021a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a4:	01 d0                	add    %edx,%eax
  8021a6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8021a9:	75 3c                	jne    8021e7 <free+0x133>
			usz[cur] += usz[nxt];
  8021ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ae:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8021b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021b8:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021bf:	01 c2                	add    %eax,%edx
  8021c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021c4:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  8021cb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021ce:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8021d5:	00 00 00 00 
			uremgap(nxt);
  8021d9:	83 ec 0c             	sub    $0xc,%esp
  8021dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8021df:	e8 eb fa ff ff       	call   801ccf <uremgap>
  8021e4:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021e7:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021ee:	74 5b                	je     80224b <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f3:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021fa:	c1 e8 0c             	shr    $0xc,%eax
  8021fd:	89 c2                	mov    %eax,%edx
  8021ff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802202:	01 d0                	add    %edx,%eax
  802204:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802207:	75 42                	jne    80224b <free+0x197>
			usz[prv] += usz[cur];
  802209:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80220c:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802213:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802216:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80221d:	01 c2                	add    %eax,%edx
  80221f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802222:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802229:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80222c:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802233:	00 00 00 00 
			uremgap(cur);
  802237:	83 ec 0c             	sub    $0xc,%esp
  80223a:	ff 75 e0             	pushl  -0x20(%ebp)
  80223d:	e8 8d fa ff ff       	call   801ccf <uremgap>
  802242:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802245:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802248:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80224b:	83 ec 08             	sub    $0x8,%esp
  80224e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802251:	ff 75 ec             	pushl  -0x14(%ebp)
  802254:	e8 1c 07 00 00       	call   802975 <sys_free_user_mem>
  802259:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80225c:	eb 5c                	jmp    8022ba <free+0x206>
		uint32 tmp = ULastGap;
  80225e:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802263:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802266:	83 ec 0c             	sub    $0xc,%esp
  802269:	ff 75 d4             	pushl  -0x2c(%ebp)
  80226c:	e8 4e fa ff ff       	call   801cbf <ugetaddr>
  802271:	83 c4 10             	add    $0x10,%esp
  802274:	89 c2                	mov    %eax,%edx
  802276:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802279:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802280:	01 c2                	add    %eax,%edx
  802282:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802287:	39 c2                	cmp    %eax,%edx
  802289:	75 40                	jne    8022cb <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80228b:	83 ec 0c             	sub    $0xc,%esp
  80228e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802291:	e8 29 fa ff ff       	call   801cbf <ugetaddr>
  802296:	83 c4 10             	add    $0x10,%esp
  802299:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80229e:	83 ec 0c             	sub    $0xc,%esp
  8022a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022a4:	e8 26 fa ff ff       	call   801ccf <uremgap>
  8022a9:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8022ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022af:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8022b6:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022ba:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022bf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022c4:	75 98                	jne    80225e <free+0x1aa>
  8022c6:	eb 04                	jmp    8022cc <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022c8:	90                   	nop
  8022c9:	eb 01                	jmp    8022cc <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022cb:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022cc:	c9                   	leave  
  8022cd:	c3                   	ret    

008022ce <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022ce:	55                   	push   %ebp
  8022cf:	89 e5                	mov    %esp,%ebp
  8022d1:	83 ec 38             	sub    $0x38,%esp
  8022d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8022d7:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022da:	e8 82 f9 ff ff       	call   801c61 <uheap_init>
	if (size == 0) return NULL ;
  8022df:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022e3:	75 0a                	jne    8022ef <smalloc+0x21>
  8022e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ea:	e9 87 00 00 00       	jmp    802376 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022ef:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022fc:	01 d0                	add    %edx,%eax
  8022fe:	48                   	dec    %eax
  8022ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802302:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802305:	ba 00 00 00 00       	mov    $0x0,%edx
  80230a:	f7 75 f4             	divl   -0xc(%ebp)
  80230d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802310:	29 d0                	sub    %edx,%eax
  802312:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802315:	83 ec 0c             	sub    $0xc,%esp
  802318:	ff 75 ec             	pushl  -0x14(%ebp)
  80231b:	e8 4e fb ff ff       	call   801e6e <malloc>
  802320:	83 c4 10             	add    $0x10,%esp
  802323:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802326:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80232a:	75 07                	jne    802333 <smalloc+0x65>
  80232c:	b8 00 00 00 00       	mov    $0x0,%eax
  802331:	eb 43                	jmp    802376 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802333:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802337:	ff 75 e8             	pushl  -0x18(%ebp)
  80233a:	50                   	push   %eax
  80233b:	ff 75 0c             	pushl  0xc(%ebp)
  80233e:	ff 75 08             	pushl  0x8(%ebp)
  802341:	e8 eb 02 00 00       	call   802631 <sys_create_shared_object>
  802346:	83 c4 10             	add    $0x10,%esp
  802349:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80234c:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802350:	74 0c                	je     80235e <smalloc+0x90>
  802352:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802356:	74 06                	je     80235e <smalloc+0x90>
  802358:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80235c:	75 15                	jne    802373 <smalloc+0xa5>
		free(va);
  80235e:	83 ec 0c             	sub    $0xc,%esp
  802361:	ff 75 e8             	pushl  -0x18(%ebp)
  802364:	e8 4b fd ff ff       	call   8020b4 <free>
  802369:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80236c:	b8 00 00 00 00       	mov    $0x0,%eax
  802371:	eb 03                	jmp    802376 <smalloc+0xa8>
	}
	return va;
  802373:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802376:	c9                   	leave  
  802377:	c3                   	ret    

00802378 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802378:	55                   	push   %ebp
  802379:	89 e5                	mov    %esp,%ebp
  80237b:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80237e:	e8 de f8 ff ff       	call   801c61 <uheap_init>
	//==============================================================
	int size = 0;
  802383:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80238a:	8b 45 08             	mov    0x8(%ebp),%eax
  80238d:	83 ec 04             	sub    $0x4,%esp
  802390:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802393:	52                   	push   %edx
  802394:	ff 75 0c             	pushl  0xc(%ebp)
  802397:	50                   	push   %eax
  802398:	e8 be 02 00 00       	call   80265b <sys_get_share_info>
  80239d:	83 c4 10             	add    $0x10,%esp
  8023a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8023a3:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8023a7:	75 07                	jne    8023b0 <sget+0x38>
  8023a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8023ae:	eb 6b                	jmp    80241b <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8023b0:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ba:	89 c2                	mov    %eax,%edx
  8023bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023bf:	01 d0                	add    %edx,%eax
  8023c1:	48                   	dec    %eax
  8023c2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8023cd:	f7 75 f0             	divl   -0x10(%ebp)
  8023d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d3:	29 d0                	sub    %edx,%eax
  8023d5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023db:	83 ec 0c             	sub    $0xc,%esp
  8023de:	50                   	push   %eax
  8023df:	e8 8a fa ff ff       	call   801e6e <malloc>
  8023e4:	83 c4 10             	add    $0x10,%esp
  8023e7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023ea:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ee:	75 07                	jne    8023f7 <sget+0x7f>
  8023f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8023f5:	eb 24                	jmp    80241b <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023f7:	83 ec 08             	sub    $0x8,%esp
  8023fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8023fd:	ff 75 f4             	pushl  -0xc(%ebp)
  802400:	e8 74 02 00 00       	call   802679 <sys_get_shared_object>
  802405:	83 c4 10             	add    $0x10,%esp
  802408:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80240b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80240f:	75 05                	jne    802416 <sget+0x9e>
  802411:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802414:	eb 05                	jmp    80241b <sget+0xa3>
	else return NULL;
  802416:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80241b:	c9                   	leave  
  80241c:	c3                   	ret    

0080241d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80241d:	55                   	push   %ebp
  80241e:	89 e5                	mov    %esp,%ebp
  802420:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802423:	83 ec 04             	sub    $0x4,%esp
  802426:	68 28 40 80 00       	push   $0x804028
  80242b:	68 0f 01 00 00       	push   $0x10f
  802430:	68 4c 40 80 00       	push   $0x80404c
  802435:	e8 7c 10 00 00       	call   8034b6 <_panic>

0080243a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80243a:	55                   	push   %ebp
  80243b:	89 e5                	mov    %esp,%ebp
  80243d:	57                   	push   %edi
  80243e:	56                   	push   %esi
  80243f:	53                   	push   %ebx
  802440:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802443:	8b 45 08             	mov    0x8(%ebp),%eax
  802446:	8b 55 0c             	mov    0xc(%ebp),%edx
  802449:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80244c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80244f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802452:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802455:	cd 30                	int    $0x30
  802457:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80245a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80245d:	83 c4 10             	add    $0x10,%esp
  802460:	5b                   	pop    %ebx
  802461:	5e                   	pop    %esi
  802462:	5f                   	pop    %edi
  802463:	5d                   	pop    %ebp
  802464:	c3                   	ret    

00802465 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802465:	55                   	push   %ebp
  802466:	89 e5                	mov    %esp,%ebp
  802468:	83 ec 04             	sub    $0x4,%esp
  80246b:	8b 45 10             	mov    0x10(%ebp),%eax
  80246e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802471:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802474:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802478:	8b 45 08             	mov    0x8(%ebp),%eax
  80247b:	6a 00                	push   $0x0
  80247d:	51                   	push   %ecx
  80247e:	52                   	push   %edx
  80247f:	ff 75 0c             	pushl  0xc(%ebp)
  802482:	50                   	push   %eax
  802483:	6a 00                	push   $0x0
  802485:	e8 b0 ff ff ff       	call   80243a <syscall>
  80248a:	83 c4 18             	add    $0x18,%esp
}
  80248d:	90                   	nop
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_cgetc>:

int
sys_cgetc(void)
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 02                	push   $0x2
  80249f:	e8 96 ff ff ff       	call   80243a <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 00                	push   $0x0
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 03                	push   $0x3
  8024b8:	e8 7d ff ff ff       	call   80243a <syscall>
  8024bd:	83 c4 18             	add    $0x18,%esp
}
  8024c0:	90                   	nop
  8024c1:	c9                   	leave  
  8024c2:	c3                   	ret    

008024c3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8024c3:	55                   	push   %ebp
  8024c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024c6:	6a 00                	push   $0x0
  8024c8:	6a 00                	push   $0x0
  8024ca:	6a 00                	push   $0x0
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 04                	push   $0x4
  8024d2:	e8 63 ff ff ff       	call   80243a <syscall>
  8024d7:	83 c4 18             	add    $0x18,%esp
}
  8024da:	90                   	nop
  8024db:	c9                   	leave  
  8024dc:	c3                   	ret    

008024dd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024dd:	55                   	push   %ebp
  8024de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	52                   	push   %edx
  8024ed:	50                   	push   %eax
  8024ee:	6a 08                	push   $0x8
  8024f0:	e8 45 ff ff ff       	call   80243a <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	c9                   	leave  
  8024f9:	c3                   	ret    

008024fa <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024fa:	55                   	push   %ebp
  8024fb:	89 e5                	mov    %esp,%ebp
  8024fd:	56                   	push   %esi
  8024fe:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024ff:	8b 75 18             	mov    0x18(%ebp),%esi
  802502:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802505:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802508:	8b 55 0c             	mov    0xc(%ebp),%edx
  80250b:	8b 45 08             	mov    0x8(%ebp),%eax
  80250e:	56                   	push   %esi
  80250f:	53                   	push   %ebx
  802510:	51                   	push   %ecx
  802511:	52                   	push   %edx
  802512:	50                   	push   %eax
  802513:	6a 09                	push   $0x9
  802515:	e8 20 ff ff ff       	call   80243a <syscall>
  80251a:	83 c4 18             	add    $0x18,%esp
}
  80251d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802520:	5b                   	pop    %ebx
  802521:	5e                   	pop    %esi
  802522:	5d                   	pop    %ebp
  802523:	c3                   	ret    

00802524 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802524:	55                   	push   %ebp
  802525:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802527:	6a 00                	push   $0x0
  802529:	6a 00                	push   $0x0
  80252b:	6a 00                	push   $0x0
  80252d:	6a 00                	push   $0x0
  80252f:	ff 75 08             	pushl  0x8(%ebp)
  802532:	6a 0a                	push   $0xa
  802534:	e8 01 ff ff ff       	call   80243a <syscall>
  802539:	83 c4 18             	add    $0x18,%esp
}
  80253c:	c9                   	leave  
  80253d:	c3                   	ret    

0080253e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80253e:	55                   	push   %ebp
  80253f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	ff 75 0c             	pushl  0xc(%ebp)
  80254a:	ff 75 08             	pushl  0x8(%ebp)
  80254d:	6a 0b                	push   $0xb
  80254f:	e8 e6 fe ff ff       	call   80243a <syscall>
  802554:	83 c4 18             	add    $0x18,%esp
}
  802557:	c9                   	leave  
  802558:	c3                   	ret    

00802559 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802559:	55                   	push   %ebp
  80255a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 00                	push   $0x0
  802564:	6a 00                	push   $0x0
  802566:	6a 0c                	push   $0xc
  802568:	e8 cd fe ff ff       	call   80243a <syscall>
  80256d:	83 c4 18             	add    $0x18,%esp
}
  802570:	c9                   	leave  
  802571:	c3                   	ret    

00802572 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802572:	55                   	push   %ebp
  802573:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 0d                	push   $0xd
  802581:	e8 b4 fe ff ff       	call   80243a <syscall>
  802586:	83 c4 18             	add    $0x18,%esp
}
  802589:	c9                   	leave  
  80258a:	c3                   	ret    

0080258b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80258b:	55                   	push   %ebp
  80258c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 00                	push   $0x0
  802598:	6a 0e                	push   $0xe
  80259a:	e8 9b fe ff ff       	call   80243a <syscall>
  80259f:	83 c4 18             	add    $0x18,%esp
}
  8025a2:	c9                   	leave  
  8025a3:	c3                   	ret    

008025a4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8025a4:	55                   	push   %ebp
  8025a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 0f                	push   $0xf
  8025b3:	e8 82 fe ff ff       	call   80243a <syscall>
  8025b8:	83 c4 18             	add    $0x18,%esp
}
  8025bb:	c9                   	leave  
  8025bc:	c3                   	ret    

008025bd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8025bd:	55                   	push   %ebp
  8025be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	ff 75 08             	pushl  0x8(%ebp)
  8025cb:	6a 10                	push   $0x10
  8025cd:	e8 68 fe ff ff       	call   80243a <syscall>
  8025d2:	83 c4 18             	add    $0x18,%esp
}
  8025d5:	c9                   	leave  
  8025d6:	c3                   	ret    

008025d7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025d7:	55                   	push   %ebp
  8025d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	6a 11                	push   $0x11
  8025e6:	e8 4f fe ff ff       	call   80243a <syscall>
  8025eb:	83 c4 18             	add    $0x18,%esp
}
  8025ee:	90                   	nop
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
  8025f4:	83 ec 04             	sub    $0x4,%esp
  8025f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025fd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802601:	6a 00                	push   $0x0
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	50                   	push   %eax
  80260a:	6a 01                	push   $0x1
  80260c:	e8 29 fe ff ff       	call   80243a <syscall>
  802611:	83 c4 18             	add    $0x18,%esp
}
  802614:	90                   	nop
  802615:	c9                   	leave  
  802616:	c3                   	ret    

00802617 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80261a:	6a 00                	push   $0x0
  80261c:	6a 00                	push   $0x0
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 14                	push   $0x14
  802626:	e8 0f fe ff ff       	call   80243a <syscall>
  80262b:	83 c4 18             	add    $0x18,%esp
}
  80262e:	90                   	nop
  80262f:	c9                   	leave  
  802630:	c3                   	ret    

00802631 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802631:	55                   	push   %ebp
  802632:	89 e5                	mov    %esp,%ebp
  802634:	83 ec 04             	sub    $0x4,%esp
  802637:	8b 45 10             	mov    0x10(%ebp),%eax
  80263a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80263d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802640:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802644:	8b 45 08             	mov    0x8(%ebp),%eax
  802647:	6a 00                	push   $0x0
  802649:	51                   	push   %ecx
  80264a:	52                   	push   %edx
  80264b:	ff 75 0c             	pushl  0xc(%ebp)
  80264e:	50                   	push   %eax
  80264f:	6a 15                	push   $0x15
  802651:	e8 e4 fd ff ff       	call   80243a <syscall>
  802656:	83 c4 18             	add    $0x18,%esp
}
  802659:	c9                   	leave  
  80265a:	c3                   	ret    

0080265b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80265b:	55                   	push   %ebp
  80265c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80265e:	8b 55 10             	mov    0x10(%ebp),%edx
  802661:	8b 45 0c             	mov    0xc(%ebp),%eax
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	52                   	push   %edx
  802669:	50                   	push   %eax
  80266a:	ff 75 08             	pushl  0x8(%ebp)
  80266d:	6a 16                	push   $0x16
  80266f:	e8 c6 fd ff ff       	call   80243a <syscall>
  802674:	83 c4 18             	add    $0x18,%esp
}
  802677:	c9                   	leave  
  802678:	c3                   	ret    

00802679 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802679:	55                   	push   %ebp
  80267a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80267c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80267f:	8b 45 08             	mov    0x8(%ebp),%eax
  802682:	6a 00                	push   $0x0
  802684:	6a 00                	push   $0x0
  802686:	6a 00                	push   $0x0
  802688:	52                   	push   %edx
  802689:	50                   	push   %eax
  80268a:	6a 17                	push   $0x17
  80268c:	e8 a9 fd ff ff       	call   80243a <syscall>
  802691:	83 c4 18             	add    $0x18,%esp
}
  802694:	c9                   	leave  
  802695:	c3                   	ret    

00802696 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802696:	55                   	push   %ebp
  802697:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802699:	8b 55 0c             	mov    0xc(%ebp),%edx
  80269c:	8b 45 08             	mov    0x8(%ebp),%eax
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	52                   	push   %edx
  8026a6:	50                   	push   %eax
  8026a7:	6a 18                	push   $0x18
  8026a9:	e8 8c fd ff ff       	call   80243a <syscall>
  8026ae:	83 c4 18             	add    $0x18,%esp
}
  8026b1:	c9                   	leave  
  8026b2:	c3                   	ret    

008026b3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8026b3:	55                   	push   %ebp
  8026b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8026b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b9:	6a 00                	push   $0x0
  8026bb:	ff 75 14             	pushl  0x14(%ebp)
  8026be:	ff 75 10             	pushl  0x10(%ebp)
  8026c1:	ff 75 0c             	pushl  0xc(%ebp)
  8026c4:	50                   	push   %eax
  8026c5:	6a 19                	push   $0x19
  8026c7:	e8 6e fd ff ff       	call   80243a <syscall>
  8026cc:	83 c4 18             	add    $0x18,%esp
}
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	50                   	push   %eax
  8026e0:	6a 1a                	push   $0x1a
  8026e2:	e8 53 fd ff ff       	call   80243a <syscall>
  8026e7:	83 c4 18             	add    $0x18,%esp
}
  8026ea:	90                   	nop
  8026eb:	c9                   	leave  
  8026ec:	c3                   	ret    

008026ed <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026ed:	55                   	push   %ebp
  8026ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 00                	push   $0x0
  8026fb:	50                   	push   %eax
  8026fc:	6a 1b                	push   $0x1b
  8026fe:	e8 37 fd ff ff       	call   80243a <syscall>
  802703:	83 c4 18             	add    $0x18,%esp
}
  802706:	c9                   	leave  
  802707:	c3                   	ret    

00802708 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802708:	55                   	push   %ebp
  802709:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 05                	push   $0x5
  802717:	e8 1e fd ff ff       	call   80243a <syscall>
  80271c:	83 c4 18             	add    $0x18,%esp
}
  80271f:	c9                   	leave  
  802720:	c3                   	ret    

00802721 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802721:	55                   	push   %ebp
  802722:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	6a 06                	push   $0x6
  802730:	e8 05 fd ff ff       	call   80243a <syscall>
  802735:	83 c4 18             	add    $0x18,%esp
}
  802738:	c9                   	leave  
  802739:	c3                   	ret    

0080273a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80273a:	55                   	push   %ebp
  80273b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 07                	push   $0x7
  802749:	e8 ec fc ff ff       	call   80243a <syscall>
  80274e:	83 c4 18             	add    $0x18,%esp
}
  802751:	c9                   	leave  
  802752:	c3                   	ret    

00802753 <sys_exit_env>:


void sys_exit_env(void)
{
  802753:	55                   	push   %ebp
  802754:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	6a 00                	push   $0x0
  80275c:	6a 00                	push   $0x0
  80275e:	6a 00                	push   $0x0
  802760:	6a 1c                	push   $0x1c
  802762:	e8 d3 fc ff ff       	call   80243a <syscall>
  802767:	83 c4 18             	add    $0x18,%esp
}
  80276a:	90                   	nop
  80276b:	c9                   	leave  
  80276c:	c3                   	ret    

0080276d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80276d:	55                   	push   %ebp
  80276e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802770:	6a 00                	push   $0x0
  802772:	6a 00                	push   $0x0
  802774:	ff 75 10             	pushl  0x10(%ebp)
  802777:	ff 75 0c             	pushl  0xc(%ebp)
  80277a:	ff 75 08             	pushl  0x8(%ebp)
  80277d:	6a 13                	push   $0x13
  80277f:	e8 b6 fc ff ff       	call   80243a <syscall>
  802784:	83 c4 18             	add    $0x18,%esp
	return ;
  802787:	90                   	nop
}
  802788:	c9                   	leave  
  802789:	c3                   	ret    

0080278a <sys_rcr2>:
uint32 sys_rcr2()
{
  80278a:	55                   	push   %ebp
  80278b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	6a 1e                	push   $0x1e
  802799:	e8 9c fc ff ff       	call   80243a <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
}
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
  8027a6:	83 ec 04             	sub    $0x4,%esp
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8027af:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	6a 00                	push   $0x0
  8027bb:	50                   	push   %eax
  8027bc:	6a 1f                	push   $0x1f
  8027be:	e8 77 fc ff ff       	call   80243a <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c6:	90                   	nop
}
  8027c7:	c9                   	leave  
  8027c8:	c3                   	ret    

008027c9 <rsttst>:
void rsttst()
{
  8027c9:	55                   	push   %ebp
  8027ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 21                	push   $0x21
  8027d8:	e8 5d fc ff ff       	call   80243a <syscall>
  8027dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e0:	90                   	nop
}
  8027e1:	c9                   	leave  
  8027e2:	c3                   	ret    

008027e3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027e3:	55                   	push   %ebp
  8027e4:	89 e5                	mov    %esp,%ebp
  8027e6:	83 ec 04             	sub    $0x4,%esp
  8027e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027ef:	8b 55 18             	mov    0x18(%ebp),%edx
  8027f2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027f6:	52                   	push   %edx
  8027f7:	50                   	push   %eax
  8027f8:	ff 75 10             	pushl  0x10(%ebp)
  8027fb:	ff 75 0c             	pushl  0xc(%ebp)
  8027fe:	ff 75 08             	pushl  0x8(%ebp)
  802801:	6a 20                	push   $0x20
  802803:	e8 32 fc ff ff       	call   80243a <syscall>
  802808:	83 c4 18             	add    $0x18,%esp
	return ;
  80280b:	90                   	nop
}
  80280c:	c9                   	leave  
  80280d:	c3                   	ret    

0080280e <chktst>:
void chktst(uint32 n)
{
  80280e:	55                   	push   %ebp
  80280f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802811:	6a 00                	push   $0x0
  802813:	6a 00                	push   $0x0
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	ff 75 08             	pushl  0x8(%ebp)
  80281c:	6a 22                	push   $0x22
  80281e:	e8 17 fc ff ff       	call   80243a <syscall>
  802823:	83 c4 18             	add    $0x18,%esp
	return ;
  802826:	90                   	nop
}
  802827:	c9                   	leave  
  802828:	c3                   	ret    

00802829 <inctst>:

void inctst()
{
  802829:	55                   	push   %ebp
  80282a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 00                	push   $0x0
  802836:	6a 23                	push   $0x23
  802838:	e8 fd fb ff ff       	call   80243a <syscall>
  80283d:	83 c4 18             	add    $0x18,%esp
	return ;
  802840:	90                   	nop
}
  802841:	c9                   	leave  
  802842:	c3                   	ret    

00802843 <gettst>:
uint32 gettst()
{
  802843:	55                   	push   %ebp
  802844:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802846:	6a 00                	push   $0x0
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 24                	push   $0x24
  802852:	e8 e3 fb ff ff       	call   80243a <syscall>
  802857:	83 c4 18             	add    $0x18,%esp
}
  80285a:	c9                   	leave  
  80285b:	c3                   	ret    

0080285c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80285c:	55                   	push   %ebp
  80285d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80285f:	6a 00                	push   $0x0
  802861:	6a 00                	push   $0x0
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 25                	push   $0x25
  80286b:	e8 ca fb ff ff       	call   80243a <syscall>
  802870:	83 c4 18             	add    $0x18,%esp
  802873:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802878:	a1 48 50 80 00       	mov    0x805048,%eax
}
  80287d:	c9                   	leave  
  80287e:	c3                   	ret    

0080287f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802882:	8b 45 08             	mov    0x8(%ebp),%eax
  802885:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80288a:	6a 00                	push   $0x0
  80288c:	6a 00                	push   $0x0
  80288e:	6a 00                	push   $0x0
  802890:	6a 00                	push   $0x0
  802892:	ff 75 08             	pushl  0x8(%ebp)
  802895:	6a 26                	push   $0x26
  802897:	e8 9e fb ff ff       	call   80243a <syscall>
  80289c:	83 c4 18             	add    $0x18,%esp
	return ;
  80289f:	90                   	nop
}
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
  8028a5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8028a6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028a9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b2:	6a 00                	push   $0x0
  8028b4:	53                   	push   %ebx
  8028b5:	51                   	push   %ecx
  8028b6:	52                   	push   %edx
  8028b7:	50                   	push   %eax
  8028b8:	6a 27                	push   $0x27
  8028ba:	e8 7b fb ff ff       	call   80243a <syscall>
  8028bf:	83 c4 18             	add    $0x18,%esp
}
  8028c2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028c5:	c9                   	leave  
  8028c6:	c3                   	ret    

008028c7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028c7:	55                   	push   %ebp
  8028c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 00                	push   $0x0
  8028d6:	52                   	push   %edx
  8028d7:	50                   	push   %eax
  8028d8:	6a 28                	push   $0x28
  8028da:	e8 5b fb ff ff       	call   80243a <syscall>
  8028df:	83 c4 18             	add    $0x18,%esp
}
  8028e2:	c9                   	leave  
  8028e3:	c3                   	ret    

008028e4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028e7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f0:	6a 00                	push   $0x0
  8028f2:	51                   	push   %ecx
  8028f3:	ff 75 10             	pushl  0x10(%ebp)
  8028f6:	52                   	push   %edx
  8028f7:	50                   	push   %eax
  8028f8:	6a 29                	push   $0x29
  8028fa:	e8 3b fb ff ff       	call   80243a <syscall>
  8028ff:	83 c4 18             	add    $0x18,%esp
}
  802902:	c9                   	leave  
  802903:	c3                   	ret    

00802904 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802904:	55                   	push   %ebp
  802905:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802907:	6a 00                	push   $0x0
  802909:	6a 00                	push   $0x0
  80290b:	ff 75 10             	pushl  0x10(%ebp)
  80290e:	ff 75 0c             	pushl  0xc(%ebp)
  802911:	ff 75 08             	pushl  0x8(%ebp)
  802914:	6a 12                	push   $0x12
  802916:	e8 1f fb ff ff       	call   80243a <syscall>
  80291b:	83 c4 18             	add    $0x18,%esp
	return ;
  80291e:	90                   	nop
}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802924:	8b 55 0c             	mov    0xc(%ebp),%edx
  802927:	8b 45 08             	mov    0x8(%ebp),%eax
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 00                	push   $0x0
  802930:	52                   	push   %edx
  802931:	50                   	push   %eax
  802932:	6a 2a                	push   $0x2a
  802934:	e8 01 fb ff ff       	call   80243a <syscall>
  802939:	83 c4 18             	add    $0x18,%esp
	return;
  80293c:	90                   	nop
}
  80293d:	c9                   	leave  
  80293e:	c3                   	ret    

0080293f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80293f:	55                   	push   %ebp
  802940:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 00                	push   $0x0
  80294c:	6a 2b                	push   $0x2b
  80294e:	e8 e7 fa ff ff       	call   80243a <syscall>
  802953:	83 c4 18             	add    $0x18,%esp
}
  802956:	c9                   	leave  
  802957:	c3                   	ret    

00802958 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802958:	55                   	push   %ebp
  802959:	89 e5                	mov    %esp,%ebp
  80295b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80295e:	83 ec 04             	sub    $0x4,%esp
  802961:	68 58 40 80 00       	push   $0x804058
  802966:	68 0a 01 00 00       	push   $0x10a
  80296b:	68 68 40 80 00       	push   $0x804068
  802970:	e8 41 0b 00 00       	call   8034b6 <_panic>

00802975 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802975:	55                   	push   %ebp
  802976:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	ff 75 0c             	pushl  0xc(%ebp)
  802981:	ff 75 08             	pushl  0x8(%ebp)
  802984:	6a 33                	push   $0x33
  802986:	e8 af fa ff ff       	call   80243a <syscall>
  80298b:	83 c4 18             	add    $0x18,%esp
	return;
  80298e:	90                   	nop
}
  80298f:	c9                   	leave  
  802990:	c3                   	ret    

00802991 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802991:	55                   	push   %ebp
  802992:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802994:	6a 00                	push   $0x0
  802996:	6a 00                	push   $0x0
  802998:	6a 00                	push   $0x0
  80299a:	ff 75 0c             	pushl  0xc(%ebp)
  80299d:	ff 75 08             	pushl  0x8(%ebp)
  8029a0:	6a 34                	push   $0x34
  8029a2:	e8 93 fa ff ff       	call   80243a <syscall>
  8029a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8029aa:	90                   	nop
}
  8029ab:	c9                   	leave  
  8029ac:	c3                   	ret    

008029ad <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8029ad:	55                   	push   %ebp
  8029ae:	89 e5                	mov    %esp,%ebp
  8029b0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029b3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8029ba:	eb 36                	jmp    8029f2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8029bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bf:	c1 e0 04             	shl    $0x4,%eax
  8029c2:	05 60 50 80 00       	add    $0x805060,%eax
  8029c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d0:	c1 e0 04             	shl    $0x4,%eax
  8029d3:	05 64 50 80 00       	add    $0x805064,%eax
  8029d8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029e1:	c1 e0 04             	shl    $0x4,%eax
  8029e4:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029e9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029ef:	ff 45 fc             	incl   -0x4(%ebp)
  8029f2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029f6:	7e c4                	jle    8029bc <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029f8:	90                   	nop
  8029f9:	c9                   	leave  
  8029fa:	c3                   	ret    

008029fb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029fb:	55                   	push   %ebp
  8029fc:	89 e5                	mov    %esp,%ebp
  8029fe:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a01:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802a08:	eb 24                	jmp    802a2e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802a0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0d:	c1 e0 04             	shl    $0x4,%eax
  802a10:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a15:	8b 00                	mov    (%eax),%eax
  802a17:	83 ec 04             	sub    $0x4,%esp
  802a1a:	50                   	push   %eax
  802a1b:	ff 75 f4             	pushl  -0xc(%ebp)
  802a1e:	68 78 40 80 00       	push   $0x804078
  802a23:	e8 54 e3 ff ff       	call   800d7c <cprintf>
  802a28:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a2b:	ff 45 f4             	incl   -0xc(%ebp)
  802a2e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a32:	7e d6                	jle    802a0a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a34:	90                   	nop
  802a35:	c9                   	leave  
  802a36:	c3                   	ret    

00802a37 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a37:	55                   	push   %ebp
  802a38:	89 e5                	mov    %esp,%ebp
  802a3a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a40:	83 e8 0a             	sub    $0xa,%eax
  802a43:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a49:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a4c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	0f b6 c0             	movzbl %al,%eax
  802a54:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a5a:	ba 01 00 00 00       	mov    $0x1,%edx
  802a5f:	88 c1                	mov    %al,%cl
  802a61:	d3 e2                	shl    %cl,%edx
  802a63:	89 d0                	mov    %edx,%eax

}
  802a65:	c9                   	leave  
  802a66:	c3                   	ret    

00802a67 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a67:	55                   	push   %ebp
  802a68:	89 e5                	mov    %esp,%ebp
  802a6a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a6d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a71:	75 0a                	jne    802a7d <alloc_block+0x16>
  802a73:	b8 00 00 00 00       	mov    $0x0,%eax
  802a78:	e9 9e 04 00 00       	jmp    802f1b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a80:	83 c0 0a             	add    $0xa,%eax
  802a83:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a86:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a8d:	eb 1e                	jmp    802aad <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a92:	ba 01 00 00 00       	mov    $0x1,%edx
  802a97:	88 c1                	mov    %al,%cl
  802a99:	d3 e2                	shl    %cl,%edx
  802a9b:	89 d0                	mov    %edx,%eax
  802a9d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802aa0:	72 08                	jb     802aaa <alloc_block+0x43>
			level=i;
  802aa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802aa8:	eb 09                	jmp    802ab3 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802aaa:	ff 45 f0             	incl   -0x10(%ebp)
  802aad:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ab1:	7e dc                	jle    802a8f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802ab3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802abd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802ac0:	eb 23                	jmp    802ae5 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802ac2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac5:	c1 e0 04             	shl    $0x4,%eax
  802ac8:	05 6c 50 80 00       	add    $0x80506c,%eax
  802acd:	8b 00                	mov    (%eax),%eax
  802acf:	85 c0                	test   %eax,%eax
  802ad1:	74 0f                	je     802ae2 <alloc_block+0x7b>
			found = 1;
  802ad3:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ada:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802add:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802ae0:	eb 09                	jmp    802aeb <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ae2:	ff 45 e4             	incl   -0x1c(%ebp)
  802ae5:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ae9:	7e d7                	jle    802ac2 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802aeb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aef:	0f 85 4e 03 00 00    	jne    802e43 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802af5:	e8 f7 f2 ff ff       	call   801df1 <create_buddy_space>
  802afa:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802afd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802b01:	75 0a                	jne    802b0d <alloc_block+0xa6>
  802b03:	b8 00 00 00 00       	mov    $0x0,%eax
  802b08:	e9 0e 04 00 00       	jmp    802f1b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802b0d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b10:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802b13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b16:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802b19:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b1c:	05 00 08 00 00       	add    $0x800,%eax
  802b21:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802b24:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b27:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b2d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b34:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b37:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b3a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b41:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b44:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b48:	75 14                	jne    802b5e <alloc_block+0xf7>
  802b4a:	83 ec 04             	sub    $0x4,%esp
  802b4d:	68 88 40 80 00       	push   $0x804088
  802b52:	6a 5a                	push   $0x5a
  802b54:	68 ab 40 80 00       	push   $0x8040ab
  802b59:	e8 58 09 00 00       	call   8034b6 <_panic>
  802b5e:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b67:	89 50 02             	mov    %edx,0x2(%eax)
  802b6a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6d:	8b 40 02             	mov    0x2(%eax),%eax
  802b70:	85 c0                	test   %eax,%eax
  802b72:	74 0d                	je     802b81 <alloc_block+0x11a>
  802b74:	a1 10 51 80 00       	mov    0x805110,%eax
  802b79:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b7c:	89 50 06             	mov    %edx,0x6(%eax)
  802b7f:	eb 08                	jmp    802b89 <alloc_block+0x122>
  802b81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b84:	a3 14 51 80 00       	mov    %eax,0x805114
  802b89:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b8c:	a3 10 51 80 00       	mov    %eax,0x805110
  802b91:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b94:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b9b:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ba0:	40                   	inc    %eax
  802ba1:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ba6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802baa:	75 14                	jne    802bc0 <alloc_block+0x159>
  802bac:	83 ec 04             	sub    $0x4,%esp
  802baf:	68 88 40 80 00       	push   $0x804088
  802bb4:	6a 5b                	push   $0x5b
  802bb6:	68 ab 40 80 00       	push   $0x8040ab
  802bbb:	e8 f6 08 00 00       	call   8034b6 <_panic>
  802bc0:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802bc6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc9:	89 50 02             	mov    %edx,0x2(%eax)
  802bcc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcf:	8b 40 02             	mov    0x2(%eax),%eax
  802bd2:	85 c0                	test   %eax,%eax
  802bd4:	74 0d                	je     802be3 <alloc_block+0x17c>
  802bd6:	a1 10 51 80 00       	mov    0x805110,%eax
  802bdb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bde:	89 50 06             	mov    %edx,0x6(%eax)
  802be1:	eb 08                	jmp    802beb <alloc_block+0x184>
  802be3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be6:	a3 14 51 80 00       	mov    %eax,0x805114
  802beb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bee:	a3 10 51 80 00       	mov    %eax,0x805110
  802bf3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bfd:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c02:	40                   	inc    %eax
  802c03:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802c08:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802c0f:	e9 2f 02 00 00       	jmp    802e43 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802c14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c17:	c1 e0 04             	shl    $0x4,%eax
  802c1a:	05 60 50 80 00       	add    $0x805060,%eax
  802c1f:	8b 00                	mov    (%eax),%eax
  802c21:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802c24:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c28:	75 14                	jne    802c3e <alloc_block+0x1d7>
  802c2a:	83 ec 04             	sub    $0x4,%esp
  802c2d:	68 c3 40 80 00       	push   $0x8040c3
  802c32:	6a 62                	push   $0x62
  802c34:	68 ab 40 80 00       	push   $0x8040ab
  802c39:	e8 78 08 00 00       	call   8034b6 <_panic>
  802c3e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c41:	8b 40 02             	mov    0x2(%eax),%eax
  802c44:	85 c0                	test   %eax,%eax
  802c46:	74 11                	je     802c59 <alloc_block+0x1f2>
  802c48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c4b:	8b 40 02             	mov    0x2(%eax),%eax
  802c4e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c51:	8b 52 06             	mov    0x6(%edx),%edx
  802c54:	89 50 06             	mov    %edx,0x6(%eax)
  802c57:	eb 14                	jmp    802c6d <alloc_block+0x206>
  802c59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5c:	8b 40 06             	mov    0x6(%eax),%eax
  802c5f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c62:	c1 e2 04             	shl    $0x4,%edx
  802c65:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c6b:	89 02                	mov    %eax,(%edx)
  802c6d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c70:	8b 40 06             	mov    0x6(%eax),%eax
  802c73:	85 c0                	test   %eax,%eax
  802c75:	74 11                	je     802c88 <alloc_block+0x221>
  802c77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7a:	8b 40 06             	mov    0x6(%eax),%eax
  802c7d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c80:	8b 52 02             	mov    0x2(%edx),%edx
  802c83:	89 50 02             	mov    %edx,0x2(%eax)
  802c86:	eb 14                	jmp    802c9c <alloc_block+0x235>
  802c88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8b:	8b 40 02             	mov    0x2(%eax),%eax
  802c8e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c91:	c1 e2 04             	shl    $0x4,%edx
  802c94:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c9a:	89 02                	mov    %eax,(%edx)
  802c9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c9f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ca6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ca9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb3:	c1 e0 04             	shl    $0x4,%eax
  802cb6:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cbb:	8b 00                	mov    (%eax),%eax
  802cbd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc3:	c1 e0 04             	shl    $0x4,%eax
  802cc6:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ccb:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ccd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd0:	48                   	dec    %eax
  802cd1:	ba 01 00 00 00       	mov    $0x1,%edx
  802cd6:	88 c1                	mov    %al,%cl
  802cd8:	d3 e2                	shl    %cl,%edx
  802cda:	89 d0                	mov    %edx,%eax
  802cdc:	89 c2                	mov    %eax,%edx
  802cde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce1:	31 d0                	xor    %edx,%eax
  802ce3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ce6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce9:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cf5:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cf7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cfa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802d05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d08:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802d10:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802d14:	75 14                	jne    802d2a <alloc_block+0x2c3>
  802d16:	83 ec 04             	sub    $0x4,%esp
  802d19:	68 88 40 80 00       	push   $0x804088
  802d1e:	6a 69                	push   $0x69
  802d20:	68 ab 40 80 00       	push   $0x8040ab
  802d25:	e8 8c 07 00 00       	call   8034b6 <_panic>
  802d2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2d:	48                   	dec    %eax
  802d2e:	c1 e0 04             	shl    $0x4,%eax
  802d31:	05 60 50 80 00       	add    $0x805060,%eax
  802d36:	8b 10                	mov    (%eax),%edx
  802d38:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3b:	89 50 02             	mov    %edx,0x2(%eax)
  802d3e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d41:	8b 40 02             	mov    0x2(%eax),%eax
  802d44:	85 c0                	test   %eax,%eax
  802d46:	74 16                	je     802d5e <alloc_block+0x2f7>
  802d48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4b:	48                   	dec    %eax
  802d4c:	c1 e0 04             	shl    $0x4,%eax
  802d4f:	05 60 50 80 00       	add    $0x805060,%eax
  802d54:	8b 00                	mov    (%eax),%eax
  802d56:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d59:	89 50 06             	mov    %edx,0x6(%eax)
  802d5c:	eb 12                	jmp    802d70 <alloc_block+0x309>
  802d5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d61:	48                   	dec    %eax
  802d62:	c1 e0 04             	shl    $0x4,%eax
  802d65:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d6e:	89 02                	mov    %eax,(%edx)
  802d70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d73:	48                   	dec    %eax
  802d74:	c1 e0 04             	shl    $0x4,%eax
  802d77:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d7d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d80:	89 02                	mov    %eax,(%edx)
  802d82:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d85:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8f:	48                   	dec    %eax
  802d90:	89 c2                	mov    %eax,%edx
  802d92:	c1 e2 04             	shl    $0x4,%edx
  802d95:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d9b:	8b 12                	mov    (%edx),%edx
  802d9d:	42                   	inc    %edx
  802d9e:	c1 e0 04             	shl    $0x4,%eax
  802da1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802da6:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802da8:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802dac:	75 14                	jne    802dc2 <alloc_block+0x35b>
  802dae:	83 ec 04             	sub    $0x4,%esp
  802db1:	68 88 40 80 00       	push   $0x804088
  802db6:	6a 6a                	push   $0x6a
  802db8:	68 ab 40 80 00       	push   $0x8040ab
  802dbd:	e8 f4 06 00 00       	call   8034b6 <_panic>
  802dc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc5:	48                   	dec    %eax
  802dc6:	c1 e0 04             	shl    $0x4,%eax
  802dc9:	05 60 50 80 00       	add    $0x805060,%eax
  802dce:	8b 10                	mov    (%eax),%edx
  802dd0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd3:	89 50 02             	mov    %edx,0x2(%eax)
  802dd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd9:	8b 40 02             	mov    0x2(%eax),%eax
  802ddc:	85 c0                	test   %eax,%eax
  802dde:	74 16                	je     802df6 <alloc_block+0x38f>
  802de0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de3:	48                   	dec    %eax
  802de4:	c1 e0 04             	shl    $0x4,%eax
  802de7:	05 60 50 80 00       	add    $0x805060,%eax
  802dec:	8b 00                	mov    (%eax),%eax
  802dee:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802df1:	89 50 06             	mov    %edx,0x6(%eax)
  802df4:	eb 12                	jmp    802e08 <alloc_block+0x3a1>
  802df6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df9:	48                   	dec    %eax
  802dfa:	c1 e0 04             	shl    $0x4,%eax
  802dfd:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e06:	89 02                	mov    %eax,(%edx)
  802e08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e0b:	48                   	dec    %eax
  802e0c:	c1 e0 04             	shl    $0x4,%eax
  802e0f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e18:	89 02                	mov    %eax,(%edx)
  802e1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e1d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e27:	48                   	dec    %eax
  802e28:	89 c2                	mov    %eax,%edx
  802e2a:	c1 e2 04             	shl    $0x4,%edx
  802e2d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e33:	8b 12                	mov    (%edx),%edx
  802e35:	42                   	inc    %edx
  802e36:	c1 e0 04             	shl    $0x4,%eax
  802e39:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e3e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e40:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e46:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e49:	0f 87 c5 fd ff ff    	ja     802c14 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e52:	c1 e0 04             	shl    $0x4,%eax
  802e55:	05 60 50 80 00       	add    $0x805060,%eax
  802e5a:	8b 00                	mov    (%eax),%eax
  802e5c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e5f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e63:	75 14                	jne    802e79 <alloc_block+0x412>
  802e65:	83 ec 04             	sub    $0x4,%esp
  802e68:	68 c3 40 80 00       	push   $0x8040c3
  802e6d:	6a 6e                	push   $0x6e
  802e6f:	68 ab 40 80 00       	push   $0x8040ab
  802e74:	e8 3d 06 00 00       	call   8034b6 <_panic>
  802e79:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e7c:	8b 40 02             	mov    0x2(%eax),%eax
  802e7f:	85 c0                	test   %eax,%eax
  802e81:	74 11                	je     802e94 <alloc_block+0x42d>
  802e83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e86:	8b 40 02             	mov    0x2(%eax),%eax
  802e89:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e8c:	8b 52 06             	mov    0x6(%edx),%edx
  802e8f:	89 50 06             	mov    %edx,0x6(%eax)
  802e92:	eb 14                	jmp    802ea8 <alloc_block+0x441>
  802e94:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e97:	8b 40 06             	mov    0x6(%eax),%eax
  802e9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e9d:	c1 e2 04             	shl    $0x4,%edx
  802ea0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ea6:	89 02                	mov    %eax,(%edx)
  802ea8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eab:	8b 40 06             	mov    0x6(%eax),%eax
  802eae:	85 c0                	test   %eax,%eax
  802eb0:	74 11                	je     802ec3 <alloc_block+0x45c>
  802eb2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb5:	8b 40 06             	mov    0x6(%eax),%eax
  802eb8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ebb:	8b 52 02             	mov    0x2(%edx),%edx
  802ebe:	89 50 02             	mov    %edx,0x2(%eax)
  802ec1:	eb 14                	jmp    802ed7 <alloc_block+0x470>
  802ec3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec6:	8b 40 02             	mov    0x2(%eax),%eax
  802ec9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ecc:	c1 e2 04             	shl    $0x4,%edx
  802ecf:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ed5:	89 02                	mov    %eax,(%edx)
  802ed7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eda:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ee1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eee:	c1 e0 04             	shl    $0x4,%eax
  802ef1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ef6:	8b 00                	mov    (%eax),%eax
  802ef8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802efb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efe:	c1 e0 04             	shl    $0x4,%eax
  802f01:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f06:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802f08:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f0b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802f0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f12:	83 c0 0a             	add    $0xa,%eax
  802f15:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802f18:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802f1b:	c9                   	leave  
  802f1c:	c3                   	ret    

00802f1d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802f1d:	55                   	push   %ebp
  802f1e:	89 e5                	mov    %esp,%ebp
  802f20:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802f23:	8b 45 08             	mov    0x8(%ebp),%eax
  802f26:	83 e8 0a             	sub    $0xa,%eax
  802f29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f35:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f39:	e9 1a 01 00 00       	jmp    803058 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f41:	83 c0 0a             	add    $0xa,%eax
  802f44:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f47:	ff 75 ec             	pushl  -0x14(%ebp)
  802f4a:	e8 e8 fa ff ff       	call   802a37 <get_block_size>
  802f4f:	83 c4 04             	add    $0x4,%esp
  802f52:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f55:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f5e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f61:	8a 40 01             	mov    0x1(%eax),%al
  802f64:	3c 01                	cmp    $0x1,%al
  802f66:	0f 85 f9 00 00 00    	jne    803065 <free_block+0x148>
  802f6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6f:	8a 10                	mov    (%eax),%dl
  802f71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f74:	8a 00                	mov    (%eax),%al
  802f76:	38 c2                	cmp    %al,%dl
  802f78:	0f 85 e7 00 00 00    	jne    803065 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f81:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f84:	73 06                	jae    802f8c <free_block+0x6f>
  802f86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f89:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f90:	75 17                	jne    802fa9 <free_block+0x8c>
  802f92:	83 ec 04             	sub    $0x4,%esp
  802f95:	68 c3 40 80 00       	push   $0x8040c3
  802f9a:	68 83 00 00 00       	push   $0x83
  802f9f:	68 ab 40 80 00       	push   $0x8040ab
  802fa4:	e8 0d 05 00 00       	call   8034b6 <_panic>
  802fa9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fac:	8b 40 02             	mov    0x2(%eax),%eax
  802faf:	85 c0                	test   %eax,%eax
  802fb1:	74 11                	je     802fc4 <free_block+0xa7>
  802fb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb6:	8b 40 02             	mov    0x2(%eax),%eax
  802fb9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fbc:	8b 52 06             	mov    0x6(%edx),%edx
  802fbf:	89 50 06             	mov    %edx,0x6(%eax)
  802fc2:	eb 19                	jmp    802fdd <free_block+0xc0>
  802fc4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc7:	8a 00                	mov    (%eax),%al
  802fc9:	0f b6 d0             	movzbl %al,%edx
  802fcc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcf:	8b 40 06             	mov    0x6(%eax),%eax
  802fd2:	c1 e2 04             	shl    $0x4,%edx
  802fd5:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fdb:	89 02                	mov    %eax,(%edx)
  802fdd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe0:	8b 40 06             	mov    0x6(%eax),%eax
  802fe3:	85 c0                	test   %eax,%eax
  802fe5:	74 11                	je     802ff8 <free_block+0xdb>
  802fe7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fea:	8b 40 06             	mov    0x6(%eax),%eax
  802fed:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ff0:	8b 52 02             	mov    0x2(%edx),%edx
  802ff3:	89 50 02             	mov    %edx,0x2(%eax)
  802ff6:	eb 19                	jmp    803011 <free_block+0xf4>
  802ff8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffb:	8a 00                	mov    (%eax),%al
  802ffd:	0f b6 d0             	movzbl %al,%edx
  803000:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803003:	8b 40 02             	mov    0x2(%eax),%eax
  803006:	c1 e2 04             	shl    $0x4,%edx
  803009:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80300f:	89 02                	mov    %eax,(%edx)
  803011:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803014:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80301b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80301e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803025:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803028:	8a 00                	mov    (%eax),%al
  80302a:	0f b6 c0             	movzbl %al,%eax
  80302d:	89 c2                	mov    %eax,%edx
  80302f:	c1 e2 04             	shl    $0x4,%edx
  803032:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803038:	8b 12                	mov    (%edx),%edx
  80303a:	4a                   	dec    %edx
  80303b:	c1 e0 04             	shl    $0x4,%eax
  80303e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803043:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803048:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80304b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80304e:	8a 00                	mov    (%eax),%al
  803050:	8d 50 01             	lea    0x1(%eax),%edx
  803053:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803056:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803058:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305b:	8a 00                	mov    (%eax),%al
  80305d:	3c 0b                	cmp    $0xb,%al
  80305f:	0f 86 d9 fe ff ff    	jbe    802f3e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803065:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803068:	8a 00                	mov    (%eax),%al
  80306a:	3c 0b                	cmp    $0xb,%al
  80306c:	76 1c                	jbe    80308a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80306e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803071:	83 c0 0a             	add    $0xa,%eax
  803074:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803077:	83 ec 0c             	sub    $0xc,%esp
  80307a:	ff 75 e0             	pushl  -0x20(%ebp)
  80307d:	e8 b9 ed ff ff       	call   801e3b <delete_buddy_space>
  803082:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803085:	e9 af 00 00 00       	jmp    803139 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80308a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80308e:	75 17                	jne    8030a7 <free_block+0x18a>
  803090:	83 ec 04             	sub    $0x4,%esp
  803093:	68 88 40 80 00       	push   $0x804088
  803098:	68 8d 00 00 00       	push   $0x8d
  80309d:	68 ab 40 80 00       	push   $0x8040ab
  8030a2:	e8 0f 04 00 00       	call   8034b6 <_panic>
  8030a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030aa:	8a 00                	mov    (%eax),%al
  8030ac:	0f b6 c0             	movzbl %al,%eax
  8030af:	c1 e0 04             	shl    $0x4,%eax
  8030b2:	05 60 50 80 00       	add    $0x805060,%eax
  8030b7:	8b 10                	mov    (%eax),%edx
  8030b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030bc:	89 50 02             	mov    %edx,0x2(%eax)
  8030bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c2:	8b 40 02             	mov    0x2(%eax),%eax
  8030c5:	85 c0                	test   %eax,%eax
  8030c7:	74 1a                	je     8030e3 <free_block+0x1c6>
  8030c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cc:	8a 00                	mov    (%eax),%al
  8030ce:	0f b6 c0             	movzbl %al,%eax
  8030d1:	c1 e0 04             	shl    $0x4,%eax
  8030d4:	05 60 50 80 00       	add    $0x805060,%eax
  8030d9:	8b 00                	mov    (%eax),%eax
  8030db:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030de:	89 50 06             	mov    %edx,0x6(%eax)
  8030e1:	eb 16                	jmp    8030f9 <free_block+0x1dc>
  8030e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e6:	8a 00                	mov    (%eax),%al
  8030e8:	0f b6 c0             	movzbl %al,%eax
  8030eb:	c1 e0 04             	shl    $0x4,%eax
  8030ee:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f7:	89 02                	mov    %eax,(%edx)
  8030f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fc:	8a 00                	mov    (%eax),%al
  8030fe:	0f b6 c0             	movzbl %al,%eax
  803101:	c1 e0 04             	shl    $0x4,%eax
  803104:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80310a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310d:	89 02                	mov    %eax,(%edx)
  80310f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803112:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803119:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80311c:	8a 00                	mov    (%eax),%al
  80311e:	0f b6 c0             	movzbl %al,%eax
  803121:	89 c2                	mov    %eax,%edx
  803123:	c1 e2 04             	shl    $0x4,%edx
  803126:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80312c:	8b 12                	mov    (%edx),%edx
  80312e:	42                   	inc    %edx
  80312f:	c1 e0 04             	shl    $0x4,%eax
  803132:	05 6c 50 80 00       	add    $0x80506c,%eax
  803137:	89 10                	mov    %edx,(%eax)
}
  803139:	90                   	nop
  80313a:	c9                   	leave  
  80313b:	c3                   	ret    

0080313c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80313c:	55                   	push   %ebp
  80313d:	89 e5                	mov    %esp,%ebp
  80313f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  803142:	8b 45 08             	mov    0x8(%ebp),%eax
  803145:	83 e8 0a             	sub    $0xa,%eax
  803148:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80314b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80314e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803151:	8b 45 0c             	mov    0xc(%ebp),%eax
  803154:	83 c0 0a             	add    $0xa,%eax
  803157:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80315a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803161:	eb 1e                	jmp    803181 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  803163:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803166:	ba 01 00 00 00       	mov    $0x1,%edx
  80316b:	88 c1                	mov    %al,%cl
  80316d:	d3 e2                	shl    %cl,%edx
  80316f:	89 d0                	mov    %edx,%eax
  803171:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803174:	72 08                	jb     80317e <realloc_block+0x42>
			needed_level=i;
  803176:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803179:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80317c:	eb 09                	jmp    803187 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80317e:	ff 45 f0             	incl   -0x10(%ebp)
  803181:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803185:	7e dc                	jle    803163 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  803187:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80318a:	8a 00                	mov    (%eax),%al
  80318c:	0f b6 c0             	movzbl %al,%eax
  80318f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803192:	0f 8c 0b 01 00 00    	jl     8032a3 <realloc_block+0x167>
		while(cur->level>needed_level){
  803198:	e9 ed 00 00 00       	jmp    80328a <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  80319d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a0:	8a 00                	mov    (%eax),%al
  8031a2:	0f b6 c0             	movzbl %al,%eax
  8031a5:	48                   	dec    %eax
  8031a6:	ba 01 00 00 00       	mov    $0x1,%edx
  8031ab:	88 c1                	mov    %al,%cl
  8031ad:	d3 e2                	shl    %cl,%edx
  8031af:	89 d0                	mov    %edx,%eax
  8031b1:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031b4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031ba:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c0:	8a 00                	mov    (%eax),%al
  8031c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c8:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031cd:	8a 10                	mov    (%eax),%dl
  8031cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031d2:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031db:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031df:	75 17                	jne    8031f8 <realloc_block+0xbc>
  8031e1:	83 ec 04             	sub    $0x4,%esp
  8031e4:	68 88 40 80 00       	push   $0x804088
  8031e9:	68 ae 00 00 00       	push   $0xae
  8031ee:	68 ab 40 80 00       	push   $0x8040ab
  8031f3:	e8 be 02 00 00       	call   8034b6 <_panic>
  8031f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031fb:	8a 00                	mov    (%eax),%al
  8031fd:	0f b6 c0             	movzbl %al,%eax
  803200:	c1 e0 04             	shl    $0x4,%eax
  803203:	05 60 50 80 00       	add    $0x805060,%eax
  803208:	8b 10                	mov    (%eax),%edx
  80320a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80320d:	89 50 02             	mov    %edx,0x2(%eax)
  803210:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803213:	8b 40 02             	mov    0x2(%eax),%eax
  803216:	85 c0                	test   %eax,%eax
  803218:	74 1a                	je     803234 <realloc_block+0xf8>
  80321a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80321d:	8a 00                	mov    (%eax),%al
  80321f:	0f b6 c0             	movzbl %al,%eax
  803222:	c1 e0 04             	shl    $0x4,%eax
  803225:	05 60 50 80 00       	add    $0x805060,%eax
  80322a:	8b 00                	mov    (%eax),%eax
  80322c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80322f:	89 50 06             	mov    %edx,0x6(%eax)
  803232:	eb 16                	jmp    80324a <realloc_block+0x10e>
  803234:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803237:	8a 00                	mov    (%eax),%al
  803239:	0f b6 c0             	movzbl %al,%eax
  80323c:	c1 e0 04             	shl    $0x4,%eax
  80323f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803245:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803248:	89 02                	mov    %eax,(%edx)
  80324a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80324d:	8a 00                	mov    (%eax),%al
  80324f:	0f b6 c0             	movzbl %al,%eax
  803252:	c1 e0 04             	shl    $0x4,%eax
  803255:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80325b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80325e:	89 02                	mov    %eax,(%edx)
  803260:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803263:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80326a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80326d:	8a 00                	mov    (%eax),%al
  80326f:	0f b6 c0             	movzbl %al,%eax
  803272:	89 c2                	mov    %eax,%edx
  803274:	c1 e2 04             	shl    $0x4,%edx
  803277:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80327d:	8b 12                	mov    (%edx),%edx
  80327f:	42                   	inc    %edx
  803280:	c1 e0 04             	shl    $0x4,%eax
  803283:	05 6c 50 80 00       	add    $0x80506c,%eax
  803288:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80328a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80328d:	8a 00                	mov    (%eax),%al
  80328f:	0f b6 c0             	movzbl %al,%eax
  803292:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803295:	0f 8f 02 ff ff ff    	jg     80319d <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80329b:	8b 45 08             	mov    0x8(%ebp),%eax
  80329e:	e9 11 02 00 00       	jmp    8034b4 <realloc_block+0x378>
	}
	uint32 check_address=address;
  8032a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032ac:	8a 00                	mov    (%eax),%al
  8032ae:	0f b6 c0             	movzbl %al,%eax
  8032b1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032b4:	eb 42                	jmp    8032f8 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b9:	ba 01 00 00 00       	mov    $0x1,%edx
  8032be:	88 c1                	mov    %al,%cl
  8032c0:	d3 e2                	shl    %cl,%edx
  8032c2:	89 d0                	mov    %edx,%eax
  8032c4:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032c7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032ca:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032cd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032d3:	8a 40 01             	mov    0x1(%eax),%al
  8032d6:	3c 01                	cmp    $0x1,%al
  8032d8:	75 26                	jne    803300 <realloc_block+0x1c4>
  8032da:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032dd:	8a 00                	mov    (%eax),%al
  8032df:	0f b6 c0             	movzbl %al,%eax
  8032e2:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032e5:	75 19                	jne    803300 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8032e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032ea:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032ed:	73 06                	jae    8032f5 <realloc_block+0x1b9>
  8032ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032f2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032f5:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032fb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032fe:	7c b6                	jl     8032b6 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803300:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803303:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803306:	0f 85 56 01 00 00    	jne    803462 <realloc_block+0x326>
		check_address=address;
  80330c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80330f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803312:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803315:	8a 00                	mov    (%eax),%al
  803317:	0f b6 c0             	movzbl %al,%eax
  80331a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80331d:	e9 e4 00 00 00       	jmp    803406 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803322:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803325:	ba 01 00 00 00       	mov    $0x1,%edx
  80332a:	88 c1                	mov    %al,%cl
  80332c:	d3 e2                	shl    %cl,%edx
  80332e:	89 d0                	mov    %edx,%eax
  803330:	33 45 ec             	xor    -0x14(%ebp),%eax
  803333:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803336:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803339:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80333c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803340:	75 17                	jne    803359 <realloc_block+0x21d>
  803342:	83 ec 04             	sub    $0x4,%esp
  803345:	68 c3 40 80 00       	push   $0x8040c3
  80334a:	68 c4 00 00 00       	push   $0xc4
  80334f:	68 ab 40 80 00       	push   $0x8040ab
  803354:	e8 5d 01 00 00       	call   8034b6 <_panic>
  803359:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80335c:	8b 40 02             	mov    0x2(%eax),%eax
  80335f:	85 c0                	test   %eax,%eax
  803361:	74 11                	je     803374 <realloc_block+0x238>
  803363:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803366:	8b 40 02             	mov    0x2(%eax),%eax
  803369:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80336c:	8b 52 06             	mov    0x6(%edx),%edx
  80336f:	89 50 06             	mov    %edx,0x6(%eax)
  803372:	eb 19                	jmp    80338d <realloc_block+0x251>
  803374:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803377:	8a 00                	mov    (%eax),%al
  803379:	0f b6 d0             	movzbl %al,%edx
  80337c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80337f:	8b 40 06             	mov    0x6(%eax),%eax
  803382:	c1 e2 04             	shl    $0x4,%edx
  803385:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80338b:	89 02                	mov    %eax,(%edx)
  80338d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803390:	8b 40 06             	mov    0x6(%eax),%eax
  803393:	85 c0                	test   %eax,%eax
  803395:	74 11                	je     8033a8 <realloc_block+0x26c>
  803397:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80339a:	8b 40 06             	mov    0x6(%eax),%eax
  80339d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033a0:	8b 52 02             	mov    0x2(%edx),%edx
  8033a3:	89 50 02             	mov    %edx,0x2(%eax)
  8033a6:	eb 19                	jmp    8033c1 <realloc_block+0x285>
  8033a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ab:	8a 00                	mov    (%eax),%al
  8033ad:	0f b6 d0             	movzbl %al,%edx
  8033b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b3:	8b 40 02             	mov    0x2(%eax),%eax
  8033b6:	c1 e2 04             	shl    $0x4,%edx
  8033b9:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033bf:	89 02                	mov    %eax,(%edx)
  8033c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d8:	8a 00                	mov    (%eax),%al
  8033da:	0f b6 c0             	movzbl %al,%eax
  8033dd:	89 c2                	mov    %eax,%edx
  8033df:	c1 e2 04             	shl    $0x4,%edx
  8033e2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033e8:	8b 12                	mov    (%edx),%edx
  8033ea:	4a                   	dec    %edx
  8033eb:	c1 e0 04             	shl    $0x4,%eax
  8033ee:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033f3:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033f5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033f8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033fb:	73 06                	jae    803403 <realloc_block+0x2c7>
  8033fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803400:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803403:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803406:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803409:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80340c:	0f 8c 10 ff ff ff    	jl     803322 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803412:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803415:	83 c0 0a             	add    $0xa,%eax
  803418:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80341b:	8b 45 08             	mov    0x8(%ebp),%eax
  80341e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803421:	74 23                	je     803446 <realloc_block+0x30a>
  803423:	83 ec 0c             	sub    $0xc,%esp
  803426:	ff 75 08             	pushl  0x8(%ebp)
  803429:	e8 09 f6 ff ff       	call   802a37 <get_block_size>
  80342e:	83 c4 10             	add    $0x10,%esp
  803431:	83 e8 0a             	sub    $0xa,%eax
  803434:	83 ec 04             	sub    $0x4,%esp
  803437:	50                   	push   %eax
  803438:	ff 75 08             	pushl  0x8(%ebp)
  80343b:	ff 75 c0             	pushl  -0x40(%ebp)
  80343e:	e8 1b e3 ff ff       	call   80175e <memmove>
  803443:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803449:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80344c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344f:	88 c2                	mov    %al,%dl
  803451:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803454:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803456:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803459:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80345d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803460:	eb 52                	jmp    8034b4 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  803462:	83 ec 0c             	sub    $0xc,%esp
  803465:	ff 75 0c             	pushl  0xc(%ebp)
  803468:	e8 fa f5 ff ff       	call   802a67 <alloc_block>
  80346d:	83 c4 10             	add    $0x10,%esp
  803470:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803473:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803477:	74 36                	je     8034af <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803479:	83 ec 0c             	sub    $0xc,%esp
  80347c:	ff 75 08             	pushl  0x8(%ebp)
  80347f:	e8 b3 f5 ff ff       	call   802a37 <get_block_size>
  803484:	83 c4 10             	add    $0x10,%esp
  803487:	83 e8 0a             	sub    $0xa,%eax
  80348a:	83 ec 04             	sub    $0x4,%esp
  80348d:	50                   	push   %eax
  80348e:	ff 75 08             	pushl  0x8(%ebp)
  803491:	ff 75 b8             	pushl  -0x48(%ebp)
  803494:	e8 4d e2 ff ff       	call   8016e6 <memcpy>
  803499:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80349c:	83 ec 0c             	sub    $0xc,%esp
  80349f:	ff 75 08             	pushl  0x8(%ebp)
  8034a2:	e8 76 fa ff ff       	call   802f1d <free_block>
  8034a7:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034aa:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034ad:	eb 05                	jmp    8034b4 <realloc_block+0x378>
	}
	return NULL;
  8034af:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034b4:	c9                   	leave  
  8034b5:	c3                   	ret    

008034b6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8034b6:	55                   	push   %ebp
  8034b7:	89 e5                	mov    %esp,%ebp
  8034b9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8034bc:	8d 45 10             	lea    0x10(%ebp),%eax
  8034bf:	83 c0 04             	add    $0x4,%eax
  8034c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8034c5:	a1 b4 51 a0 00       	mov    0xa051b4,%eax
  8034ca:	85 c0                	test   %eax,%eax
  8034cc:	74 16                	je     8034e4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8034ce:	a1 b4 51 a0 00       	mov    0xa051b4,%eax
  8034d3:	83 ec 08             	sub    $0x8,%esp
  8034d6:	50                   	push   %eax
  8034d7:	68 e4 40 80 00       	push   $0x8040e4
  8034dc:	e8 9b d8 ff ff       	call   800d7c <cprintf>
  8034e1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8034e4:	a1 04 50 80 00       	mov    0x805004,%eax
  8034e9:	83 ec 0c             	sub    $0xc,%esp
  8034ec:	ff 75 0c             	pushl  0xc(%ebp)
  8034ef:	ff 75 08             	pushl  0x8(%ebp)
  8034f2:	50                   	push   %eax
  8034f3:	68 ec 40 80 00       	push   $0x8040ec
  8034f8:	6a 74                	push   $0x74
  8034fa:	e8 aa d8 ff ff       	call   800da9 <cprintf_colored>
  8034ff:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803502:	8b 45 10             	mov    0x10(%ebp),%eax
  803505:	83 ec 08             	sub    $0x8,%esp
  803508:	ff 75 f4             	pushl  -0xc(%ebp)
  80350b:	50                   	push   %eax
  80350c:	e8 fc d7 ff ff       	call   800d0d <vcprintf>
  803511:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803514:	83 ec 08             	sub    $0x8,%esp
  803517:	6a 00                	push   $0x0
  803519:	68 14 41 80 00       	push   $0x804114
  80351e:	e8 ea d7 ff ff       	call   800d0d <vcprintf>
  803523:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803526:	e8 63 d7 ff ff       	call   800c8e <exit>

	// should not return here
	while (1) ;
  80352b:	eb fe                	jmp    80352b <_panic+0x75>

0080352d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80352d:	55                   	push   %ebp
  80352e:	89 e5                	mov    %esp,%ebp
  803530:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803533:	a1 20 50 80 00       	mov    0x805020,%eax
  803538:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80353e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803541:	39 c2                	cmp    %eax,%edx
  803543:	74 14                	je     803559 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803545:	83 ec 04             	sub    $0x4,%esp
  803548:	68 18 41 80 00       	push   $0x804118
  80354d:	6a 26                	push   $0x26
  80354f:	68 64 41 80 00       	push   $0x804164
  803554:	e8 5d ff ff ff       	call   8034b6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803559:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803560:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803567:	e9 c5 00 00 00       	jmp    803631 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80356c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80356f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803576:	8b 45 08             	mov    0x8(%ebp),%eax
  803579:	01 d0                	add    %edx,%eax
  80357b:	8b 00                	mov    (%eax),%eax
  80357d:	85 c0                	test   %eax,%eax
  80357f:	75 08                	jne    803589 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803581:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803584:	e9 a5 00 00 00       	jmp    80362e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803589:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803590:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803597:	eb 69                	jmp    803602 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803599:	a1 20 50 80 00       	mov    0x805020,%eax
  80359e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8035a4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8035a7:	89 d0                	mov    %edx,%eax
  8035a9:	01 c0                	add    %eax,%eax
  8035ab:	01 d0                	add    %edx,%eax
  8035ad:	c1 e0 03             	shl    $0x3,%eax
  8035b0:	01 c8                	add    %ecx,%eax
  8035b2:	8a 40 04             	mov    0x4(%eax),%al
  8035b5:	84 c0                	test   %al,%al
  8035b7:	75 46                	jne    8035ff <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8035b9:	a1 20 50 80 00       	mov    0x805020,%eax
  8035be:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8035c4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8035c7:	89 d0                	mov    %edx,%eax
  8035c9:	01 c0                	add    %eax,%eax
  8035cb:	01 d0                	add    %edx,%eax
  8035cd:	c1 e0 03             	shl    $0x3,%eax
  8035d0:	01 c8                	add    %ecx,%eax
  8035d2:	8b 00                	mov    (%eax),%eax
  8035d4:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8035d7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8035da:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8035df:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8035e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035e4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8035eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ee:	01 c8                	add    %ecx,%eax
  8035f0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8035f2:	39 c2                	cmp    %eax,%edx
  8035f4:	75 09                	jne    8035ff <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8035f6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8035fd:	eb 15                	jmp    803614 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8035ff:	ff 45 e8             	incl   -0x18(%ebp)
  803602:	a1 20 50 80 00       	mov    0x805020,%eax
  803607:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80360d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803610:	39 c2                	cmp    %eax,%edx
  803612:	77 85                	ja     803599 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803614:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803618:	75 14                	jne    80362e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80361a:	83 ec 04             	sub    $0x4,%esp
  80361d:	68 70 41 80 00       	push   $0x804170
  803622:	6a 3a                	push   $0x3a
  803624:	68 64 41 80 00       	push   $0x804164
  803629:	e8 88 fe ff ff       	call   8034b6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80362e:	ff 45 f0             	incl   -0x10(%ebp)
  803631:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803634:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803637:	0f 8c 2f ff ff ff    	jl     80356c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80363d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803644:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80364b:	eb 26                	jmp    803673 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80364d:	a1 20 50 80 00       	mov    0x805020,%eax
  803652:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803658:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80365b:	89 d0                	mov    %edx,%eax
  80365d:	01 c0                	add    %eax,%eax
  80365f:	01 d0                	add    %edx,%eax
  803661:	c1 e0 03             	shl    $0x3,%eax
  803664:	01 c8                	add    %ecx,%eax
  803666:	8a 40 04             	mov    0x4(%eax),%al
  803669:	3c 01                	cmp    $0x1,%al
  80366b:	75 03                	jne    803670 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80366d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803670:	ff 45 e0             	incl   -0x20(%ebp)
  803673:	a1 20 50 80 00       	mov    0x805020,%eax
  803678:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80367e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803681:	39 c2                	cmp    %eax,%edx
  803683:	77 c8                	ja     80364d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803685:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803688:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80368b:	74 14                	je     8036a1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80368d:	83 ec 04             	sub    $0x4,%esp
  803690:	68 c4 41 80 00       	push   $0x8041c4
  803695:	6a 44                	push   $0x44
  803697:	68 64 41 80 00       	push   $0x804164
  80369c:	e8 15 fe ff ff       	call   8034b6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8036a1:	90                   	nop
  8036a2:	c9                   	leave  
  8036a3:	c3                   	ret    

008036a4 <__udivdi3>:
  8036a4:	55                   	push   %ebp
  8036a5:	57                   	push   %edi
  8036a6:	56                   	push   %esi
  8036a7:	53                   	push   %ebx
  8036a8:	83 ec 1c             	sub    $0x1c,%esp
  8036ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8036af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8036b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8036bb:	89 ca                	mov    %ecx,%edx
  8036bd:	89 f8                	mov    %edi,%eax
  8036bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8036c3:	85 f6                	test   %esi,%esi
  8036c5:	75 2d                	jne    8036f4 <__udivdi3+0x50>
  8036c7:	39 cf                	cmp    %ecx,%edi
  8036c9:	77 65                	ja     803730 <__udivdi3+0x8c>
  8036cb:	89 fd                	mov    %edi,%ebp
  8036cd:	85 ff                	test   %edi,%edi
  8036cf:	75 0b                	jne    8036dc <__udivdi3+0x38>
  8036d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8036d6:	31 d2                	xor    %edx,%edx
  8036d8:	f7 f7                	div    %edi
  8036da:	89 c5                	mov    %eax,%ebp
  8036dc:	31 d2                	xor    %edx,%edx
  8036de:	89 c8                	mov    %ecx,%eax
  8036e0:	f7 f5                	div    %ebp
  8036e2:	89 c1                	mov    %eax,%ecx
  8036e4:	89 d8                	mov    %ebx,%eax
  8036e6:	f7 f5                	div    %ebp
  8036e8:	89 cf                	mov    %ecx,%edi
  8036ea:	89 fa                	mov    %edi,%edx
  8036ec:	83 c4 1c             	add    $0x1c,%esp
  8036ef:	5b                   	pop    %ebx
  8036f0:	5e                   	pop    %esi
  8036f1:	5f                   	pop    %edi
  8036f2:	5d                   	pop    %ebp
  8036f3:	c3                   	ret    
  8036f4:	39 ce                	cmp    %ecx,%esi
  8036f6:	77 28                	ja     803720 <__udivdi3+0x7c>
  8036f8:	0f bd fe             	bsr    %esi,%edi
  8036fb:	83 f7 1f             	xor    $0x1f,%edi
  8036fe:	75 40                	jne    803740 <__udivdi3+0x9c>
  803700:	39 ce                	cmp    %ecx,%esi
  803702:	72 0a                	jb     80370e <__udivdi3+0x6a>
  803704:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803708:	0f 87 9e 00 00 00    	ja     8037ac <__udivdi3+0x108>
  80370e:	b8 01 00 00 00       	mov    $0x1,%eax
  803713:	89 fa                	mov    %edi,%edx
  803715:	83 c4 1c             	add    $0x1c,%esp
  803718:	5b                   	pop    %ebx
  803719:	5e                   	pop    %esi
  80371a:	5f                   	pop    %edi
  80371b:	5d                   	pop    %ebp
  80371c:	c3                   	ret    
  80371d:	8d 76 00             	lea    0x0(%esi),%esi
  803720:	31 ff                	xor    %edi,%edi
  803722:	31 c0                	xor    %eax,%eax
  803724:	89 fa                	mov    %edi,%edx
  803726:	83 c4 1c             	add    $0x1c,%esp
  803729:	5b                   	pop    %ebx
  80372a:	5e                   	pop    %esi
  80372b:	5f                   	pop    %edi
  80372c:	5d                   	pop    %ebp
  80372d:	c3                   	ret    
  80372e:	66 90                	xchg   %ax,%ax
  803730:	89 d8                	mov    %ebx,%eax
  803732:	f7 f7                	div    %edi
  803734:	31 ff                	xor    %edi,%edi
  803736:	89 fa                	mov    %edi,%edx
  803738:	83 c4 1c             	add    $0x1c,%esp
  80373b:	5b                   	pop    %ebx
  80373c:	5e                   	pop    %esi
  80373d:	5f                   	pop    %edi
  80373e:	5d                   	pop    %ebp
  80373f:	c3                   	ret    
  803740:	bd 20 00 00 00       	mov    $0x20,%ebp
  803745:	89 eb                	mov    %ebp,%ebx
  803747:	29 fb                	sub    %edi,%ebx
  803749:	89 f9                	mov    %edi,%ecx
  80374b:	d3 e6                	shl    %cl,%esi
  80374d:	89 c5                	mov    %eax,%ebp
  80374f:	88 d9                	mov    %bl,%cl
  803751:	d3 ed                	shr    %cl,%ebp
  803753:	89 e9                	mov    %ebp,%ecx
  803755:	09 f1                	or     %esi,%ecx
  803757:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80375b:	89 f9                	mov    %edi,%ecx
  80375d:	d3 e0                	shl    %cl,%eax
  80375f:	89 c5                	mov    %eax,%ebp
  803761:	89 d6                	mov    %edx,%esi
  803763:	88 d9                	mov    %bl,%cl
  803765:	d3 ee                	shr    %cl,%esi
  803767:	89 f9                	mov    %edi,%ecx
  803769:	d3 e2                	shl    %cl,%edx
  80376b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80376f:	88 d9                	mov    %bl,%cl
  803771:	d3 e8                	shr    %cl,%eax
  803773:	09 c2                	or     %eax,%edx
  803775:	89 d0                	mov    %edx,%eax
  803777:	89 f2                	mov    %esi,%edx
  803779:	f7 74 24 0c          	divl   0xc(%esp)
  80377d:	89 d6                	mov    %edx,%esi
  80377f:	89 c3                	mov    %eax,%ebx
  803781:	f7 e5                	mul    %ebp
  803783:	39 d6                	cmp    %edx,%esi
  803785:	72 19                	jb     8037a0 <__udivdi3+0xfc>
  803787:	74 0b                	je     803794 <__udivdi3+0xf0>
  803789:	89 d8                	mov    %ebx,%eax
  80378b:	31 ff                	xor    %edi,%edi
  80378d:	e9 58 ff ff ff       	jmp    8036ea <__udivdi3+0x46>
  803792:	66 90                	xchg   %ax,%ax
  803794:	8b 54 24 08          	mov    0x8(%esp),%edx
  803798:	89 f9                	mov    %edi,%ecx
  80379a:	d3 e2                	shl    %cl,%edx
  80379c:	39 c2                	cmp    %eax,%edx
  80379e:	73 e9                	jae    803789 <__udivdi3+0xe5>
  8037a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8037a3:	31 ff                	xor    %edi,%edi
  8037a5:	e9 40 ff ff ff       	jmp    8036ea <__udivdi3+0x46>
  8037aa:	66 90                	xchg   %ax,%ax
  8037ac:	31 c0                	xor    %eax,%eax
  8037ae:	e9 37 ff ff ff       	jmp    8036ea <__udivdi3+0x46>
  8037b3:	90                   	nop

008037b4 <__umoddi3>:
  8037b4:	55                   	push   %ebp
  8037b5:	57                   	push   %edi
  8037b6:	56                   	push   %esi
  8037b7:	53                   	push   %ebx
  8037b8:	83 ec 1c             	sub    $0x1c,%esp
  8037bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8037bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8037c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8037cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8037cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8037d3:	89 f3                	mov    %esi,%ebx
  8037d5:	89 fa                	mov    %edi,%edx
  8037d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037db:	89 34 24             	mov    %esi,(%esp)
  8037de:	85 c0                	test   %eax,%eax
  8037e0:	75 1a                	jne    8037fc <__umoddi3+0x48>
  8037e2:	39 f7                	cmp    %esi,%edi
  8037e4:	0f 86 a2 00 00 00    	jbe    80388c <__umoddi3+0xd8>
  8037ea:	89 c8                	mov    %ecx,%eax
  8037ec:	89 f2                	mov    %esi,%edx
  8037ee:	f7 f7                	div    %edi
  8037f0:	89 d0                	mov    %edx,%eax
  8037f2:	31 d2                	xor    %edx,%edx
  8037f4:	83 c4 1c             	add    $0x1c,%esp
  8037f7:	5b                   	pop    %ebx
  8037f8:	5e                   	pop    %esi
  8037f9:	5f                   	pop    %edi
  8037fa:	5d                   	pop    %ebp
  8037fb:	c3                   	ret    
  8037fc:	39 f0                	cmp    %esi,%eax
  8037fe:	0f 87 ac 00 00 00    	ja     8038b0 <__umoddi3+0xfc>
  803804:	0f bd e8             	bsr    %eax,%ebp
  803807:	83 f5 1f             	xor    $0x1f,%ebp
  80380a:	0f 84 ac 00 00 00    	je     8038bc <__umoddi3+0x108>
  803810:	bf 20 00 00 00       	mov    $0x20,%edi
  803815:	29 ef                	sub    %ebp,%edi
  803817:	89 fe                	mov    %edi,%esi
  803819:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80381d:	89 e9                	mov    %ebp,%ecx
  80381f:	d3 e0                	shl    %cl,%eax
  803821:	89 d7                	mov    %edx,%edi
  803823:	89 f1                	mov    %esi,%ecx
  803825:	d3 ef                	shr    %cl,%edi
  803827:	09 c7                	or     %eax,%edi
  803829:	89 e9                	mov    %ebp,%ecx
  80382b:	d3 e2                	shl    %cl,%edx
  80382d:	89 14 24             	mov    %edx,(%esp)
  803830:	89 d8                	mov    %ebx,%eax
  803832:	d3 e0                	shl    %cl,%eax
  803834:	89 c2                	mov    %eax,%edx
  803836:	8b 44 24 08          	mov    0x8(%esp),%eax
  80383a:	d3 e0                	shl    %cl,%eax
  80383c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803840:	8b 44 24 08          	mov    0x8(%esp),%eax
  803844:	89 f1                	mov    %esi,%ecx
  803846:	d3 e8                	shr    %cl,%eax
  803848:	09 d0                	or     %edx,%eax
  80384a:	d3 eb                	shr    %cl,%ebx
  80384c:	89 da                	mov    %ebx,%edx
  80384e:	f7 f7                	div    %edi
  803850:	89 d3                	mov    %edx,%ebx
  803852:	f7 24 24             	mull   (%esp)
  803855:	89 c6                	mov    %eax,%esi
  803857:	89 d1                	mov    %edx,%ecx
  803859:	39 d3                	cmp    %edx,%ebx
  80385b:	0f 82 87 00 00 00    	jb     8038e8 <__umoddi3+0x134>
  803861:	0f 84 91 00 00 00    	je     8038f8 <__umoddi3+0x144>
  803867:	8b 54 24 04          	mov    0x4(%esp),%edx
  80386b:	29 f2                	sub    %esi,%edx
  80386d:	19 cb                	sbb    %ecx,%ebx
  80386f:	89 d8                	mov    %ebx,%eax
  803871:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803875:	d3 e0                	shl    %cl,%eax
  803877:	89 e9                	mov    %ebp,%ecx
  803879:	d3 ea                	shr    %cl,%edx
  80387b:	09 d0                	or     %edx,%eax
  80387d:	89 e9                	mov    %ebp,%ecx
  80387f:	d3 eb                	shr    %cl,%ebx
  803881:	89 da                	mov    %ebx,%edx
  803883:	83 c4 1c             	add    $0x1c,%esp
  803886:	5b                   	pop    %ebx
  803887:	5e                   	pop    %esi
  803888:	5f                   	pop    %edi
  803889:	5d                   	pop    %ebp
  80388a:	c3                   	ret    
  80388b:	90                   	nop
  80388c:	89 fd                	mov    %edi,%ebp
  80388e:	85 ff                	test   %edi,%edi
  803890:	75 0b                	jne    80389d <__umoddi3+0xe9>
  803892:	b8 01 00 00 00       	mov    $0x1,%eax
  803897:	31 d2                	xor    %edx,%edx
  803899:	f7 f7                	div    %edi
  80389b:	89 c5                	mov    %eax,%ebp
  80389d:	89 f0                	mov    %esi,%eax
  80389f:	31 d2                	xor    %edx,%edx
  8038a1:	f7 f5                	div    %ebp
  8038a3:	89 c8                	mov    %ecx,%eax
  8038a5:	f7 f5                	div    %ebp
  8038a7:	89 d0                	mov    %edx,%eax
  8038a9:	e9 44 ff ff ff       	jmp    8037f2 <__umoddi3+0x3e>
  8038ae:	66 90                	xchg   %ax,%ax
  8038b0:	89 c8                	mov    %ecx,%eax
  8038b2:	89 f2                	mov    %esi,%edx
  8038b4:	83 c4 1c             	add    $0x1c,%esp
  8038b7:	5b                   	pop    %ebx
  8038b8:	5e                   	pop    %esi
  8038b9:	5f                   	pop    %edi
  8038ba:	5d                   	pop    %ebp
  8038bb:	c3                   	ret    
  8038bc:	3b 04 24             	cmp    (%esp),%eax
  8038bf:	72 06                	jb     8038c7 <__umoddi3+0x113>
  8038c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8038c5:	77 0f                	ja     8038d6 <__umoddi3+0x122>
  8038c7:	89 f2                	mov    %esi,%edx
  8038c9:	29 f9                	sub    %edi,%ecx
  8038cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8038cf:	89 14 24             	mov    %edx,(%esp)
  8038d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8038da:	8b 14 24             	mov    (%esp),%edx
  8038dd:	83 c4 1c             	add    $0x1c,%esp
  8038e0:	5b                   	pop    %ebx
  8038e1:	5e                   	pop    %esi
  8038e2:	5f                   	pop    %edi
  8038e3:	5d                   	pop    %ebp
  8038e4:	c3                   	ret    
  8038e5:	8d 76 00             	lea    0x0(%esi),%esi
  8038e8:	2b 04 24             	sub    (%esp),%eax
  8038eb:	19 fa                	sbb    %edi,%edx
  8038ed:	89 d1                	mov    %edx,%ecx
  8038ef:	89 c6                	mov    %eax,%esi
  8038f1:	e9 71 ff ff ff       	jmp    803867 <__umoddi3+0xb3>
  8038f6:	66 90                	xchg   %ax,%ax
  8038f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8038fc:	72 ea                	jb     8038e8 <__umoddi3+0x134>
  8038fe:	89 d9                	mov    %ebx,%ecx
  803900:	e9 62 ff ff ff       	jmp    803867 <__umoddi3+0xb3>
