
obj/user/matrix_operations:     file format elf32-i386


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
  800031:	e8 e4 09 00 00       	call   800a1a <libmain>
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
  80003c:	81 ec 24 01 00 00    	sub    $0x124,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
	do
	{
		val = 0;
  800050:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		NumOfElements = 3;
  800057:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80005e:	e8 36 25 00 00       	call   802599 <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 a0 36 80 00       	push   $0x8036a0
  80006b:	e8 ea 0c 00 00       	call   800d5a <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 a4 36 80 00       	push   $0x8036a4
  80007b:	e8 da 0c 00 00       	call   800d5a <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 c8 36 80 00       	push   $0x8036c8
  80008b:	e8 ca 0c 00 00       	call   800d5a <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 a4 36 80 00       	push   $0x8036a4
  80009b:	e8 ba 0c 00 00       	call   800d5a <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 a0 36 80 00       	push   $0x8036a0
  8000ab:	e8 aa 0c 00 00       	call   800d5a <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 ec 36 80 00       	push   $0x8036ec
  8000c2:	e8 6c 13 00 00       	call   801433 <readline>
  8000c7:	83 c4 10             	add    $0x10,%esp
		NumOfElements = strtol(Line, NULL, 10) ;
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 0a                	push   $0xa
  8000cf:	6a 00                	push   $0x0
  8000d1:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000d7:	50                   	push   %eax
  8000d8:	e8 6d 19 00 00       	call   801a4a <strtol>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8000e3:	83 ec 0c             	sub    $0xc,%esp
  8000e6:	68 0c 37 80 00       	push   $0x80370c
  8000eb:	e8 6a 0c 00 00       	call   800d5a <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 2e 37 80 00       	push   $0x80372e
  8000fb:	e8 5a 0c 00 00       	call   800d5a <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 3c 37 80 00       	push   $0x80373c
  80010b:	e8 4a 0c 00 00       	call   800d5a <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 4a 37 80 00       	push   $0x80374a
  80011b:	e8 3a 0c 00 00       	call   800d5a <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 5a 37 80 00       	push   $0x80375a
  80012b:	e8 2a 0c 00 00       	call   800d5a <cprintf>
  800130:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800133:	e8 bf 08 00 00       	call   8009f7 <getchar>
  800138:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80013b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80013f:	83 ec 0c             	sub    $0xc,%esp
  800142:	50                   	push   %eax
  800143:	e8 90 08 00 00       	call   8009d8 <cputchar>
  800148:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80014b:	83 ec 0c             	sub    $0xc,%esp
  80014e:	6a 0a                	push   $0xa
  800150:	e8 83 08 00 00       	call   8009d8 <cputchar>
  800155:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800158:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  80015c:	74 0c                	je     80016a <_main+0x132>
  80015e:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800162:	74 06                	je     80016a <_main+0x132>
  800164:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  800168:	75 b9                	jne    800123 <_main+0xeb>

		if (Chose == 'b')
  80016a:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  80016e:	75 30                	jne    8001a0 <_main+0x168>
		{
			readline("Enter the value to be initialized: ", Line);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800179:	50                   	push   %eax
  80017a:	68 64 37 80 00       	push   $0x803764
  80017f:	e8 af 12 00 00       	call   801433 <readline>
  800184:	83 c4 10             	add    $0x10,%esp
			val = strtol(Line, NULL, 10) ;
  800187:	83 ec 04             	sub    $0x4,%esp
  80018a:	6a 0a                	push   $0xa
  80018c:	6a 00                	push   $0x0
  80018e:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	e8 b0 18 00 00       	call   801a4a <strtol>
  80019a:	83 c4 10             	add    $0x10,%esp
  80019d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  8001a0:	e8 0e 24 00 00       	call   8025b3 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 a0 1e 00 00       	call   802054 <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 8b 1e 00 00       	call   802054 <malloc>
  8001c9:	83 c4 10             	add    $0x10,%esp
  8001cc:	89 45 d8             	mov    %eax,-0x28(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001cf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001d6:	eb 4b                	jmp    800223 <_main+0x1eb>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001e5:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001eb:	c1 e0 02             	shl    $0x2,%eax
  8001ee:	83 ec 0c             	sub    $0xc,%esp
  8001f1:	50                   	push   %eax
  8001f2:	e8 5d 1e 00 00       	call   802054 <malloc>
  8001f7:	83 c4 10             	add    $0x10,%esp
  8001fa:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800206:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800209:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80020c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80020f:	c1 e0 02             	shl    $0x2,%eax
  800212:	83 ec 0c             	sub    $0xc,%esp
  800215:	50                   	push   %eax
  800216:	e8 39 1e 00 00       	call   802054 <malloc>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800220:	ff 45 f0             	incl   -0x10(%ebp)
  800223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800226:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800229:	7c ad                	jl     8001d8 <_main+0x1a0>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80022b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80022f:	83 f8 62             	cmp    $0x62,%eax
  800232:	74 2e                	je     800262 <_main+0x22a>
  800234:	83 f8 63             	cmp    $0x63,%eax
  800237:	74 53                	je     80028c <_main+0x254>
  800239:	83 f8 61             	cmp    $0x61,%eax
  80023c:	75 72                	jne    8002b0 <_main+0x278>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	ff 75 e4             	pushl  -0x1c(%ebp)
  800244:	ff 75 dc             	pushl  -0x24(%ebp)
  800247:	e8 9b 05 00 00       	call   8007e7 <InitializeAscending>
  80024c:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 e4             	pushl  -0x1c(%ebp)
  800255:	ff 75 d8             	pushl  -0x28(%ebp)
  800258:	e8 8a 05 00 00       	call   8007e7 <InitializeAscending>
  80025d:	83 c4 10             	add    $0x10,%esp
			break ;
  800260:	eb 70                	jmp    8002d2 <_main+0x29a>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800262:	83 ec 04             	sub    $0x4,%esp
  800265:	ff 75 f4             	pushl  -0xc(%ebp)
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	ff 75 dc             	pushl  -0x24(%ebp)
  80026e:	e8 c3 05 00 00       	call   800836 <InitializeIdentical>
  800273:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800276:	83 ec 04             	sub    $0x4,%esp
  800279:	ff 75 f4             	pushl  -0xc(%ebp)
  80027c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80027f:	ff 75 d8             	pushl  -0x28(%ebp)
  800282:	e8 af 05 00 00       	call   800836 <InitializeIdentical>
  800287:	83 c4 10             	add    $0x10,%esp
			break ;
  80028a:	eb 46                	jmp    8002d2 <_main+0x29a>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80028c:	83 ec 08             	sub    $0x8,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	ff 75 dc             	pushl  -0x24(%ebp)
  800295:	e8 eb 05 00 00       	call   800885 <InitializeSemiRandom>
  80029a:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80029d:	83 ec 08             	sub    $0x8,%esp
  8002a0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a3:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a6:	e8 da 05 00 00       	call   800885 <InitializeSemiRandom>
  8002ab:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  8002ae:	eb 22                	jmp    8002d2 <_main+0x29a>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  8002b0:	83 ec 08             	sub    $0x8,%esp
  8002b3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	e8 c7 05 00 00       	call   800885 <InitializeSemiRandom>
  8002be:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002c1:	83 ec 08             	sub    $0x8,%esp
  8002c4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c7:	ff 75 d8             	pushl  -0x28(%ebp)
  8002ca:	e8 b6 05 00 00       	call   800885 <InitializeSemiRandom>
  8002cf:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002d2:	e8 c2 22 00 00       	call   802599 <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 88 37 80 00       	push   $0x803788
  8002df:	e8 76 0a 00 00       	call   800d5a <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 a6 37 80 00       	push   $0x8037a6
  8002ef:	e8 66 0a 00 00       	call   800d5a <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 bd 37 80 00       	push   $0x8037bd
  8002ff:	e8 56 0a 00 00       	call   800d5a <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 d4 37 80 00       	push   $0x8037d4
  80030f:	e8 46 0a 00 00       	call   800d5a <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 5a 37 80 00       	push   $0x80375a
  80031f:	e8 36 0a 00 00       	call   800d5a <cprintf>
  800324:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800327:	e8 cb 06 00 00       	call   8009f7 <getchar>
  80032c:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80032f:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  800333:	83 ec 0c             	sub    $0xc,%esp
  800336:	50                   	push   %eax
  800337:	e8 9c 06 00 00       	call   8009d8 <cputchar>
  80033c:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80033f:	83 ec 0c             	sub    $0xc,%esp
  800342:	6a 0a                	push   $0xa
  800344:	e8 8f 06 00 00       	call   8009d8 <cputchar>
  800349:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80034c:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  800350:	74 0c                	je     80035e <_main+0x326>
  800352:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800356:	74 06                	je     80035e <_main+0x326>
  800358:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  80035c:	75 b9                	jne    800317 <_main+0x2df>
		sys_unlock_cons();
  80035e:	e8 50 22 00 00       	call   8025b3 <sys_unlock_cons>


		int64** Res = NULL ;
  800363:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		switch (Chose)
  80036a:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80036e:	83 f8 62             	cmp    $0x62,%eax
  800371:	74 23                	je     800396 <_main+0x35e>
  800373:	83 f8 63             	cmp    $0x63,%eax
  800376:	74 37                	je     8003af <_main+0x377>
  800378:	83 f8 61             	cmp    $0x61,%eax
  80037b:	75 4b                	jne    8003c8 <_main+0x390>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  80037d:	83 ec 04             	sub    $0x4,%esp
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	ff 75 d8             	pushl  -0x28(%ebp)
  800386:	ff 75 dc             	pushl  -0x24(%ebp)
  800389:	e8 9f 02 00 00       	call   80062d <MatrixAddition>
  80038e:	83 c4 10             	add    $0x10,%esp
  800391:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800394:	eb 49                	jmp    8003df <_main+0x3a7>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  800396:	83 ec 04             	sub    $0x4,%esp
  800399:	ff 75 e4             	pushl  -0x1c(%ebp)
  80039c:	ff 75 d8             	pushl  -0x28(%ebp)
  80039f:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a2:	e8 62 03 00 00       	call   800709 <MatrixSubtraction>
  8003a7:	83 c4 10             	add    $0x10,%esp
  8003aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003ad:	eb 30                	jmp    8003df <_main+0x3a7>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003af:	83 ec 04             	sub    $0x4,%esp
  8003b2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003b5:	ff 75 d8             	pushl  -0x28(%ebp)
  8003b8:	ff 75 dc             	pushl  -0x24(%ebp)
  8003bb:	e8 1d 01 00 00       	call   8004dd <MatrixMultiply>
  8003c0:	83 c4 10             	add    $0x10,%esp
  8003c3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003c6:	eb 17                	jmp    8003df <_main+0x3a7>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003c8:	83 ec 04             	sub    $0x4,%esp
  8003cb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003ce:	ff 75 d8             	pushl  -0x28(%ebp)
  8003d1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d4:	e8 54 02 00 00       	call   80062d <MatrixAddition>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003df:	e8 b5 21 00 00       	call   802599 <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 eb 37 80 00       	push   $0x8037eb
  8003ec:	e8 69 09 00 00       	call   800d5a <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 ba 21 00 00       	call   8025b3 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800400:	eb 5a                	jmp    80045c <_main+0x424>
		{
			free(M1[i]);
  800402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800405:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80040f:	01 d0                	add    %edx,%eax
  800411:	8b 00                	mov    (%eax),%eax
  800413:	83 ec 0c             	sub    $0xc,%esp
  800416:	50                   	push   %eax
  800417:	e8 7e 1e 00 00       	call   80229a <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 61 1e 00 00       	call   80229a <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 44 1e 00 00       	call   80229a <free>
  800456:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
		cprintf("Operation is COMPLETED.\n");
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  800459:	ff 45 e8             	incl   -0x18(%ebp)
  80045c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80045f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800462:	7c 9e                	jl     800402 <_main+0x3ca>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800464:	83 ec 0c             	sub    $0xc,%esp
  800467:	ff 75 dc             	pushl  -0x24(%ebp)
  80046a:	e8 2b 1e 00 00       	call   80229a <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 1d 1e 00 00       	call   80229a <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 0f 1e 00 00       	call   80229a <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 06 21 00 00       	call   802599 <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 04 38 80 00       	push   $0x803804
  80049b:	e8 ba 08 00 00       	call   800d5a <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp
		Chose = getchar() ;
  8004a3:	e8 4f 05 00 00       	call   8009f7 <getchar>
  8004a8:	88 45 e3             	mov    %al,-0x1d(%ebp)
		cputchar(Chose);
  8004ab:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 20 05 00 00       	call   8009d8 <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 13 05 00 00       	call   8009d8 <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8004c8:	e8 e6 20 00 00       	call   8025b3 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  8004d1:	0f 84 79 fb ff ff    	je     800050 <_main+0x18>

}
  8004d7:	90                   	nop
  8004d8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004db:	c9                   	leave  
  8004dc:	c3                   	ret    

008004dd <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004dd:	55                   	push   %ebp
  8004de:	89 e5                	mov    %esp,%ebp
  8004e0:	57                   	push   %edi
  8004e1:	56                   	push   %esi
  8004e2:	53                   	push   %ebx
  8004e3:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8004e9:	c1 e0 03             	shl    $0x3,%eax
  8004ec:	83 ec 0c             	sub    $0xc,%esp
  8004ef:	50                   	push   %eax
  8004f0:	e8 5f 1b 00 00       	call   802054 <malloc>
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  8004fb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800502:	eb 27                	jmp    80052b <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800504:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800507:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80050e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800511:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800514:	8b 45 10             	mov    0x10(%ebp),%eax
  800517:	c1 e0 03             	shl    $0x3,%eax
  80051a:	83 ec 0c             	sub    $0xc,%esp
  80051d:	50                   	push   %eax
  80051e:	e8 31 1b 00 00       	call   802054 <malloc>
  800523:	83 c4 10             	add    $0x10,%esp
  800526:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800528:	ff 45 e4             	incl   -0x1c(%ebp)
  80052b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80052e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800531:	7c d1                	jl     800504 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800533:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053a:	e9 d7 00 00 00       	jmp    800616 <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80053f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800546:	e9 bc 00 00 00       	jmp    800607 <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  80054b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80054e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800555:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800558:	01 d0                	add    %edx,%eax
  80055a:	8b 00                	mov    (%eax),%eax
  80055c:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80055f:	c1 e2 03             	shl    $0x3,%edx
  800562:	01 d0                	add    %edx,%eax
  800564:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800571:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800578:	eb 7e                	jmp    8005f8 <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800584:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800587:	01 d0                	add    %edx,%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80058e:	c1 e2 03             	shl    $0x3,%edx
  800591:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800594:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800597:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80059e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a1:	01 d0                	add    %edx,%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005a8:	c1 e2 03             	shl    $0x3,%edx
  8005ab:	01 d0                	add    %edx,%eax
  8005ad:	8b 08                	mov    (%eax),%ecx
  8005af:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	01 d0                	add    %edx,%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005c6:	c1 e2 02             	shl    $0x2,%edx
  8005c9:	01 d0                	add    %edx,%eax
  8005cb:	8b 10                	mov    (%eax),%edx
  8005cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d0:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	01 f8                	add    %edi,%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e1:	c1 e7 02             	shl    $0x2,%edi
  8005e4:	01 f8                	add    %edi,%eax
  8005e6:	8b 00                	mov    (%eax),%eax
  8005e8:	0f af c2             	imul   %edx,%eax
  8005eb:	99                   	cltd   
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	11 da                	adc    %ebx,%edx
  8005f0:	89 06                	mov    %eax,(%esi)
  8005f2:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005f5:	ff 45 d8             	incl   -0x28(%ebp)
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8005fe:	0f 8c 76 ff ff ff    	jl     80057a <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800604:	ff 45 dc             	incl   -0x24(%ebp)
  800607:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80060d:	0f 8c 38 ff ff ff    	jl     80054b <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800613:	ff 45 e0             	incl   -0x20(%ebp)
  800616:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800619:	3b 45 10             	cmp    0x10(%ebp),%eax
  80061c:	0f 8c 1d ff ff ff    	jl     80053f <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  800625:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800628:	5b                   	pop    %ebx
  800629:	5e                   	pop    %esi
  80062a:	5f                   	pop    %edi
  80062b:	5d                   	pop    %ebp
  80062c:	c3                   	ret    

0080062d <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  80062d:	55                   	push   %ebp
  80062e:	89 e5                	mov    %esp,%ebp
  800630:	53                   	push   %ebx
  800631:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800634:	8b 45 10             	mov    0x10(%ebp),%eax
  800637:	c1 e0 03             	shl    $0x3,%eax
  80063a:	83 ec 0c             	sub    $0xc,%esp
  80063d:	50                   	push   %eax
  80063e:	e8 11 1a 00 00       	call   802054 <malloc>
  800643:	83 c4 10             	add    $0x10,%esp
  800646:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800649:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800650:	eb 27                	jmp    800679 <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800655:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80065c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065f:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800662:	8b 45 10             	mov    0x10(%ebp),%eax
  800665:	c1 e0 03             	shl    $0x3,%eax
  800668:	83 ec 0c             	sub    $0xc,%esp
  80066b:	50                   	push   %eax
  80066c:	e8 e3 19 00 00       	call   802054 <malloc>
  800671:	83 c4 10             	add    $0x10,%esp
  800674:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800676:	ff 45 f4             	incl   -0xc(%ebp)
  800679:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80067f:	7c d1                	jl     800652 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800681:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800688:	eb 6f                	jmp    8006f9 <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800691:	eb 5b                	jmp    8006ee <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800693:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800696:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a0:	01 d0                	add    %edx,%eax
  8006a2:	8b 00                	mov    (%eax),%eax
  8006a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006a7:	c1 e2 03             	shl    $0x3,%edx
  8006aa:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ba:	01 d0                	add    %edx,%eax
  8006bc:	8b 00                	mov    (%eax),%eax
  8006be:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c1:	c1 e2 02             	shl    $0x2,%edx
  8006c4:	01 d0                	add    %edx,%eax
  8006c6:	8b 10                	mov    (%eax),%edx
  8006c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006cb:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d5:	01 d8                	add    %ebx,%eax
  8006d7:	8b 00                	mov    (%eax),%eax
  8006d9:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006dc:	c1 e3 02             	shl    $0x2,%ebx
  8006df:	01 d8                	add    %ebx,%eax
  8006e1:	8b 00                	mov    (%eax),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	99                   	cltd   
  8006e6:	89 01                	mov    %eax,(%ecx)
  8006e8:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006eb:	ff 45 ec             	incl   -0x14(%ebp)
  8006ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f4:	7c 9d                	jl     800693 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006f6:	ff 45 f0             	incl   -0x10(%ebp)
  8006f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006fc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006ff:	7c 89                	jl     80068a <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800701:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800704:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800707:	c9                   	leave  
  800708:	c3                   	ret    

00800709 <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  800709:	55                   	push   %ebp
  80070a:	89 e5                	mov    %esp,%ebp
  80070c:	53                   	push   %ebx
  80070d:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800710:	8b 45 10             	mov    0x10(%ebp),%eax
  800713:	c1 e0 03             	shl    $0x3,%eax
  800716:	83 ec 0c             	sub    $0xc,%esp
  800719:	50                   	push   %eax
  80071a:	e8 35 19 00 00       	call   802054 <malloc>
  80071f:	83 c4 10             	add    $0x10,%esp
  800722:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800725:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80072c:	eb 27                	jmp    800755 <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800731:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800738:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80073b:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80073e:	8b 45 10             	mov    0x10(%ebp),%eax
  800741:	c1 e0 03             	shl    $0x3,%eax
  800744:	83 ec 0c             	sub    $0xc,%esp
  800747:	50                   	push   %eax
  800748:	e8 07 19 00 00       	call   802054 <malloc>
  80074d:	83 c4 10             	add    $0x10,%esp
  800750:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800752:	ff 45 f4             	incl   -0xc(%ebp)
  800755:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800758:	3b 45 10             	cmp    0x10(%ebp),%eax
  80075b:	7c d1                	jl     80072e <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  80075d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800764:	eb 71                	jmp    8007d7 <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800766:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80076d:	eb 5d                	jmp    8007cc <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  80076f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800772:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800779:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	8b 00                	mov    (%eax),%eax
  800780:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800783:	c1 e2 03             	shl    $0x3,%edx
  800786:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  800789:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80078c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	01 d0                	add    %edx,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80079d:	c1 e2 02             	shl    $0x2,%edx
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	8b 10                	mov    (%eax),%edx
  8007a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a7:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b1:	01 d8                	add    %ebx,%eax
  8007b3:	8b 00                	mov    (%eax),%eax
  8007b5:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007b8:	c1 e3 02             	shl    $0x2,%ebx
  8007bb:	01 d8                	add    %ebx,%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	29 c2                	sub    %eax,%edx
  8007c1:	89 d0                	mov    %edx,%eax
  8007c3:	99                   	cltd   
  8007c4:	89 01                	mov    %eax,(%ecx)
  8007c6:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007c9:	ff 45 ec             	incl   -0x14(%ebp)
  8007cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007cf:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d2:	7c 9b                	jl     80076f <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d4:	ff 45 f0             	incl   -0x10(%ebp)
  8007d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007da:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007dd:	7c 87                	jl     800766 <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007df:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e5:	c9                   	leave  
  8007e6:	c3                   	ret    

008007e7 <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007e7:	55                   	push   %ebp
  8007e8:	89 e5                	mov    %esp,%ebp
  8007ea:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f4:	eb 35                	jmp    80082b <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007f6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8007fd:	eb 21                	jmp    800820 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  8007ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800802:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	01 d0                	add    %edx,%eax
  80080e:	8b 00                	mov    (%eax),%eax
  800810:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800813:	c1 e2 02             	shl    $0x2,%edx
  800816:	01 c2                	add    %eax,%edx
  800818:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80081b:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80081d:	ff 45 f8             	incl   -0x8(%ebp)
  800820:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800823:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800826:	7c d7                	jl     8007ff <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800828:	ff 45 fc             	incl   -0x4(%ebp)
  80082b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80082e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800831:	7c c3                	jl     8007f6 <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800833:	90                   	nop
  800834:	c9                   	leave  
  800835:	c3                   	ret    

00800836 <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  800836:	55                   	push   %ebp
  800837:	89 e5                	mov    %esp,%ebp
  800839:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80083c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800843:	eb 35                	jmp    80087a <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800845:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80084c:	eb 21                	jmp    80086f <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  80084e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800851:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	01 d0                	add    %edx,%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800862:	c1 e2 02             	shl    $0x2,%edx
  800865:	01 c2                	add    %eax,%edx
  800867:	8b 45 10             	mov    0x10(%ebp),%eax
  80086a:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80086c:	ff 45 f8             	incl   -0x8(%ebp)
  80086f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800872:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800875:	7c d7                	jl     80084e <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800877:	ff 45 fc             	incl   -0x4(%ebp)
  80087a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80087d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800880:	7c c3                	jl     800845 <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800882:	90                   	nop
  800883:	c9                   	leave  
  800884:	c3                   	ret    

00800885 <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  800885:	55                   	push   %ebp
  800886:	89 e5                	mov    %esp,%ebp
  800888:	53                   	push   %ebx
  800889:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80088c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800893:	eb 56                	jmp    8008eb <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800895:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80089c:	eb 42                	jmp    8008e0 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  80089e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	01 d0                	add    %edx,%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b2:	c1 e2 02             	shl    $0x2,%edx
  8008b5:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008b8:	0f 31                	rdtsc  
  8008ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008bd:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008c9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008cf:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d7:	f7 f3                	div    %ebx
  8008d9:	89 d0                	mov    %edx,%eax
  8008db:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008dd:	ff 45 f4             	incl   -0xc(%ebp)
  8008e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008e6:	7c b6                	jl     80089e <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008e8:	ff 45 f8             	incl   -0x8(%ebp)
  8008eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008ee:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f1:	7c a2                	jl     800895 <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f3:	90                   	nop
  8008f4:	83 c4 20             	add    $0x20,%esp
  8008f7:	5b                   	pop    %ebx
  8008f8:	5d                   	pop    %ebp
  8008f9:	c3                   	ret    

008008fa <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
  8008fd:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800900:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800907:	eb 53                	jmp    80095c <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800909:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800910:	eb 2f                	jmp    800941 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800912:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800915:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	01 d0                	add    %edx,%eax
  800921:	8b 00                	mov    (%eax),%eax
  800923:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800926:	c1 e2 02             	shl    $0x2,%edx
  800929:	01 d0                	add    %edx,%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	83 ec 08             	sub    $0x8,%esp
  800930:	50                   	push   %eax
  800931:	68 22 38 80 00       	push   $0x803822
  800936:	e8 1f 04 00 00       	call   800d5a <cprintf>
  80093b:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80093e:	ff 45 f0             	incl   -0x10(%ebp)
  800941:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800944:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800947:	7c c9                	jl     800912 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  800949:	83 ec 0c             	sub    $0xc,%esp
  80094c:	68 29 38 80 00       	push   $0x803829
  800951:	e8 04 04 00 00       	call   800d5a <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800959:	ff 45 f4             	incl   -0xc(%ebp)
  80095c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80095f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800962:	7c a5                	jl     800909 <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800964:	90                   	nop
  800965:	c9                   	leave  
  800966:	c3                   	ret    

00800967 <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  800967:	55                   	push   %ebp
  800968:	89 e5                	mov    %esp,%ebp
  80096a:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80096d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800974:	eb 57                	jmp    8009cd <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800976:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80097d:	eb 33                	jmp    8009b2 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  80097f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800982:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800989:	8b 45 08             	mov    0x8(%ebp),%eax
  80098c:	01 d0                	add    %edx,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800993:	c1 e2 03             	shl    $0x3,%edx
  800996:	01 d0                	add    %edx,%eax
  800998:	8b 50 04             	mov    0x4(%eax),%edx
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	83 ec 04             	sub    $0x4,%esp
  8009a0:	52                   	push   %edx
  8009a1:	50                   	push   %eax
  8009a2:	68 2d 38 80 00       	push   $0x80382d
  8009a7:	e8 ae 03 00 00       	call   800d5a <cprintf>
  8009ac:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009af:	ff 45 f0             	incl   -0x10(%ebp)
  8009b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009b5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009b8:	7c c5                	jl     80097f <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009ba:	83 ec 0c             	sub    $0xc,%esp
  8009bd:	68 29 38 80 00       	push   $0x803829
  8009c2:	e8 93 03 00 00       	call   800d5a <cprintf>
  8009c7:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009ca:	ff 45 f4             	incl   -0xc(%ebp)
  8009cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d3:	7c a1                	jl     800976 <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009d5:	90                   	nop
  8009d6:	c9                   	leave  
  8009d7:	c3                   	ret    

008009d8 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009d8:	55                   	push   %ebp
  8009d9:	89 e5                	mov    %esp,%ebp
  8009db:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e4:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009e8:	83 ec 0c             	sub    $0xc,%esp
  8009eb:	50                   	push   %eax
  8009ec:	e8 f0 1c 00 00       	call   8026e1 <sys_cputc>
  8009f1:	83 c4 10             	add    $0x10,%esp
}
  8009f4:	90                   	nop
  8009f5:	c9                   	leave  
  8009f6:	c3                   	ret    

008009f7 <getchar>:


int
getchar(void)
{
  8009f7:	55                   	push   %ebp
  8009f8:	89 e5                	mov    %esp,%ebp
  8009fa:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8009fd:	e8 7e 1b 00 00       	call   802580 <sys_cgetc>
  800a02:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a09:	74 f2                	je     8009fd <getchar+0x6>
	return c;
  800a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a0e:	c9                   	leave  
  800a0f:	c3                   	ret    

00800a10 <iscons>:

int iscons(int fdnum)
{
  800a10:	55                   	push   %ebp
  800a11:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a13:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a18:	5d                   	pop    %ebp
  800a19:	c3                   	ret    

00800a1a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1a:	55                   	push   %ebp
  800a1b:	89 e5                	mov    %esp,%ebp
  800a1d:	57                   	push   %edi
  800a1e:	56                   	push   %esi
  800a1f:	53                   	push   %ebx
  800a20:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a26:	e8 e6 1d 00 00       	call   802811 <sys_getenvindex>
  800a2b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a31:	89 d0                	mov    %edx,%eax
  800a33:	c1 e0 03             	shl    $0x3,%eax
  800a36:	01 d0                	add    %edx,%eax
  800a38:	c1 e0 07             	shl    $0x7,%eax
  800a3b:	29 d0                	sub    %edx,%eax
  800a3d:	c1 e0 02             	shl    $0x2,%eax
  800a40:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a45:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4a:	a1 20 50 80 00       	mov    0x805020,%eax
  800a4f:	8a 40 10             	mov    0x10(%eax),%al
  800a52:	84 c0                	test   %al,%al
  800a54:	74 0d                	je     800a63 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a56:	a1 20 50 80 00       	mov    0x805020,%eax
  800a5b:	83 c0 10             	add    $0x10,%eax
  800a5e:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a67:	7e 0a                	jle    800a73 <libmain+0x59>
		binaryname = argv[0];
  800a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6c:	8b 00                	mov    (%eax),%eax
  800a6e:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 b7 f5 ff ff       	call   800038 <_main>
  800a81:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a84:	a1 00 50 80 00       	mov    0x805000,%eax
  800a89:	85 c0                	test   %eax,%eax
  800a8b:	0f 84 b7 01 00 00    	je     800c48 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a91:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a97:	bb 74 39 80 00       	mov    $0x803974,%ebx
  800a9c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa1:	89 c7                	mov    %eax,%edi
  800aa3:	89 de                	mov    %ebx,%esi
  800aa5:	89 d1                	mov    %edx,%ecx
  800aa7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aa9:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800aaf:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab4:	b0 00                	mov    $0x0,%al
  800ab6:	89 d7                	mov    %edx,%edi
  800ab8:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800aba:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac1:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	50                   	push   %eax
  800ac8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 3d 1f 00 00       	call   802a11 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 bd 1a 00 00       	call   802599 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 50 38 80 00       	push   $0x803850
  800ae4:	e8 71 02 00 00       	call   800d5a <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 37 1f 00 00       	call   802a2f <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb d8 39 80 00       	mov    $0x8039d8,%ebx
  800b06:	ba 11 00 00 00       	mov    $0x11,%edx
  800b0b:	89 c7                	mov    %eax,%edi
  800b0d:	89 de                	mov    %ebx,%esi
  800b0f:	89 d1                	mov    %edx,%ecx
  800b11:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b13:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b16:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b1b:	b0 00                	mov    $0x0,%al
  800b1d:	89 d7                	mov    %edx,%edi
  800b1f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b21:	83 ec 08             	sub    $0x8,%esp
  800b24:	ff 75 dc             	pushl  -0x24(%ebp)
  800b27:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b2d:	50                   	push   %eax
  800b2e:	e8 de 1e 00 00       	call   802a11 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 78 38 80 00       	push   $0x803878
  800b41:	e8 14 02 00 00       	call   800d5a <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b50:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800b56:	a1 20 50 80 00       	mov    0x805020,%eax
  800b5b:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 9c 38 80 00       	push   $0x80389c
  800b6b:	e8 ea 01 00 00       	call   800d5a <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 50 80 00       	mov    0x805020,%eax
  800b78:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800b7e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b83:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800b89:	a1 20 50 80 00       	mov    0x805020,%eax
  800b8e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 c4 38 80 00       	push   $0x8038c4
  800b9c:	e8 b9 01 00 00       	call   800d5a <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 1c 39 80 00       	push   $0x80391c
  800bb8:	e8 9d 01 00 00       	call   800d5a <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 30 39 80 00       	push   $0x803930
  800bc8:	e8 8d 01 00 00       	call   800d5a <cprintf>
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bd7:	eb 28                	jmp    800c01 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bd9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be1:	81 c2 74 04 00 00    	add    $0x474,%edx
  800be7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bea:	83 ec 04             	sub    $0x4,%esp
  800bed:	50                   	push   %eax
  800bee:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf1:	68 47 39 80 00       	push   $0x803947
  800bf6:	e8 5f 01 00 00       	call   800d5a <cprintf>
  800bfb:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bfe:	ff 45 e4             	incl   -0x1c(%ebp)
  800c01:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c05:	7e d2                	jle    800bd9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c07:	83 ec 0c             	sub    $0xc,%esp
  800c0a:	68 56 39 80 00       	push   $0x803956
  800c0f:	e8 46 01 00 00       	call   800d5a <cprintf>
  800c14:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c17:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	50                   	push   %eax
  800c26:	68 5a 39 80 00       	push   $0x80395a
  800c2b:	e8 2a 01 00 00       	call   800d5a <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c33:	83 ec 0c             	sub    $0xc,%esp
  800c36:	68 50 38 80 00       	push   $0x803850
  800c3b:	e8 1a 01 00 00       	call   800d5a <cprintf>
  800c40:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c43:	e8 6b 19 00 00       	call   8025b3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c48:	e8 1f 00 00 00       	call   800c6c <exit>
}
  800c4d:	90                   	nop
  800c4e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c51:	5b                   	pop    %ebx
  800c52:	5e                   	pop    %esi
  800c53:	5f                   	pop    %edi
  800c54:	5d                   	pop    %ebp
  800c55:	c3                   	ret    

00800c56 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c56:	55                   	push   %ebp
  800c57:	89 e5                	mov    %esp,%ebp
  800c59:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c5c:	83 ec 0c             	sub    $0xc,%esp
  800c5f:	6a 00                	push   $0x0
  800c61:	e8 77 1b 00 00       	call   8027dd <sys_destroy_env>
  800c66:	83 c4 10             	add    $0x10,%esp
}
  800c69:	90                   	nop
  800c6a:	c9                   	leave  
  800c6b:	c3                   	ret    

00800c6c <exit>:

void
exit(void)
{
  800c6c:	55                   	push   %ebp
  800c6d:	89 e5                	mov    %esp,%ebp
  800c6f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c72:	e8 cc 1b 00 00       	call   802843 <sys_exit_env>
}
  800c77:	90                   	nop
  800c78:	c9                   	leave  
  800c79:	c3                   	ret    

00800c7a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
  800c7d:	53                   	push   %ebx
  800c7e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c84:	8b 00                	mov    (%eax),%eax
  800c86:	8d 48 01             	lea    0x1(%eax),%ecx
  800c89:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c8c:	89 0a                	mov    %ecx,(%edx)
  800c8e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c91:	88 d1                	mov    %dl,%cl
  800c93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c96:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9d:	8b 00                	mov    (%eax),%eax
  800c9f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ca4:	75 30                	jne    800cd6 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ca6:	8b 15 a8 51 a0 00    	mov    0xa051a8,%edx
  800cac:	a0 40 50 80 00       	mov    0x805040,%al
  800cb1:	0f b6 c0             	movzbl %al,%eax
  800cb4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cb7:	8b 09                	mov    (%ecx),%ecx
  800cb9:	89 cb                	mov    %ecx,%ebx
  800cbb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cbe:	83 c1 08             	add    $0x8,%ecx
  800cc1:	52                   	push   %edx
  800cc2:	50                   	push   %eax
  800cc3:	53                   	push   %ebx
  800cc4:	51                   	push   %ecx
  800cc5:	e8 8b 18 00 00       	call   802555 <sys_cputs>
  800cca:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ccd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	8b 40 04             	mov    0x4(%eax),%eax
  800cdc:	8d 50 01             	lea    0x1(%eax),%edx
  800cdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce2:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ce5:	90                   	nop
  800ce6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ce9:	c9                   	leave  
  800cea:	c3                   	ret    

00800ceb <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ceb:	55                   	push   %ebp
  800cec:	89 e5                	mov    %esp,%ebp
  800cee:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cf4:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800cfb:	00 00 00 
	b.cnt = 0;
  800cfe:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d05:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d08:	ff 75 0c             	pushl  0xc(%ebp)
  800d0b:	ff 75 08             	pushl  0x8(%ebp)
  800d0e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d14:	50                   	push   %eax
  800d15:	68 7a 0c 80 00       	push   $0x800c7a
  800d1a:	e8 5a 02 00 00       	call   800f79 <vprintfmt>
  800d1f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d22:	8b 15 a8 51 a0 00    	mov    0xa051a8,%edx
  800d28:	a0 40 50 80 00       	mov    0x805040,%al
  800d2d:	0f b6 c0             	movzbl %al,%eax
  800d30:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d36:	52                   	push   %edx
  800d37:	50                   	push   %eax
  800d38:	51                   	push   %ecx
  800d39:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d3f:	83 c0 08             	add    $0x8,%eax
  800d42:	50                   	push   %eax
  800d43:	e8 0d 18 00 00       	call   802555 <sys_cputs>
  800d48:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d4b:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d52:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d58:	c9                   	leave  
  800d59:	c3                   	ret    

00800d5a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d5a:	55                   	push   %ebp
  800d5b:	89 e5                	mov    %esp,%ebp
  800d5d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d60:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d67:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d70:	83 ec 08             	sub    $0x8,%esp
  800d73:	ff 75 f4             	pushl  -0xc(%ebp)
  800d76:	50                   	push   %eax
  800d77:	e8 6f ff ff ff       	call   800ceb <vcprintf>
  800d7c:	83 c4 10             	add    $0x10,%esp
  800d7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d82:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d85:	c9                   	leave  
  800d86:	c3                   	ret    

00800d87 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d87:	55                   	push   %ebp
  800d88:	89 e5                	mov    %esp,%ebp
  800d8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d8d:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	c1 e0 08             	shl    $0x8,%eax
  800d9a:	a3 a8 51 a0 00       	mov    %eax,0xa051a8
	va_start(ap, fmt);
  800d9f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800da2:	83 c0 04             	add    $0x4,%eax
  800da5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dab:	83 ec 08             	sub    $0x8,%esp
  800dae:	ff 75 f4             	pushl  -0xc(%ebp)
  800db1:	50                   	push   %eax
  800db2:	e8 34 ff ff ff       	call   800ceb <vcprintf>
  800db7:	83 c4 10             	add    $0x10,%esp
  800dba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dbd:	c7 05 a8 51 a0 00 00 	movl   $0x700,0xa051a8
  800dc4:	07 00 00 

	return cnt;
  800dc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dca:	c9                   	leave  
  800dcb:	c3                   	ret    

00800dcc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800dcc:	55                   	push   %ebp
  800dcd:	89 e5                	mov    %esp,%ebp
  800dcf:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800dd2:	e8 c2 17 00 00       	call   802599 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800dd7:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dda:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	83 ec 08             	sub    $0x8,%esp
  800de3:	ff 75 f4             	pushl  -0xc(%ebp)
  800de6:	50                   	push   %eax
  800de7:	e8 ff fe ff ff       	call   800ceb <vcprintf>
  800dec:	83 c4 10             	add    $0x10,%esp
  800def:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800df2:	e8 bc 17 00 00       	call   8025b3 <sys_unlock_cons>
	return cnt;
  800df7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dfa:	c9                   	leave  
  800dfb:	c3                   	ret    

00800dfc <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800dfc:	55                   	push   %ebp
  800dfd:	89 e5                	mov    %esp,%ebp
  800dff:	53                   	push   %ebx
  800e00:	83 ec 14             	sub    $0x14,%esp
  800e03:	8b 45 10             	mov    0x10(%ebp),%eax
  800e06:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e09:	8b 45 14             	mov    0x14(%ebp),%eax
  800e0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e0f:	8b 45 18             	mov    0x18(%ebp),%eax
  800e12:	ba 00 00 00 00       	mov    $0x0,%edx
  800e17:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e1a:	77 55                	ja     800e71 <printnum+0x75>
  800e1c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e1f:	72 05                	jb     800e26 <printnum+0x2a>
  800e21:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e24:	77 4b                	ja     800e71 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e26:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e29:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e2c:	8b 45 18             	mov    0x18(%ebp),%eax
  800e2f:	ba 00 00 00 00       	mov    $0x0,%edx
  800e34:	52                   	push   %edx
  800e35:	50                   	push   %eax
  800e36:	ff 75 f4             	pushl  -0xc(%ebp)
  800e39:	ff 75 f0             	pushl  -0x10(%ebp)
  800e3c:	e8 f7 25 00 00       	call   803438 <__udivdi3>
  800e41:	83 c4 10             	add    $0x10,%esp
  800e44:	83 ec 04             	sub    $0x4,%esp
  800e47:	ff 75 20             	pushl  0x20(%ebp)
  800e4a:	53                   	push   %ebx
  800e4b:	ff 75 18             	pushl  0x18(%ebp)
  800e4e:	52                   	push   %edx
  800e4f:	50                   	push   %eax
  800e50:	ff 75 0c             	pushl  0xc(%ebp)
  800e53:	ff 75 08             	pushl  0x8(%ebp)
  800e56:	e8 a1 ff ff ff       	call   800dfc <printnum>
  800e5b:	83 c4 20             	add    $0x20,%esp
  800e5e:	eb 1a                	jmp    800e7a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e60:	83 ec 08             	sub    $0x8,%esp
  800e63:	ff 75 0c             	pushl  0xc(%ebp)
  800e66:	ff 75 20             	pushl  0x20(%ebp)
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	ff d0                	call   *%eax
  800e6e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e71:	ff 4d 1c             	decl   0x1c(%ebp)
  800e74:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e78:	7f e6                	jg     800e60 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e7a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e7d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e88:	53                   	push   %ebx
  800e89:	51                   	push   %ecx
  800e8a:	52                   	push   %edx
  800e8b:	50                   	push   %eax
  800e8c:	e8 b7 26 00 00       	call   803548 <__umoddi3>
  800e91:	83 c4 10             	add    $0x10,%esp
  800e94:	05 54 3c 80 00       	add    $0x803c54,%eax
  800e99:	8a 00                	mov    (%eax),%al
  800e9b:	0f be c0             	movsbl %al,%eax
  800e9e:	83 ec 08             	sub    $0x8,%esp
  800ea1:	ff 75 0c             	pushl  0xc(%ebp)
  800ea4:	50                   	push   %eax
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	ff d0                	call   *%eax
  800eaa:	83 c4 10             	add    $0x10,%esp
}
  800ead:	90                   	nop
  800eae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eb1:	c9                   	leave  
  800eb2:	c3                   	ret    

00800eb3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800eb3:	55                   	push   %ebp
  800eb4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800eb6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800eba:	7e 1c                	jle    800ed8 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	8b 00                	mov    (%eax),%eax
  800ec1:	8d 50 08             	lea    0x8(%eax),%edx
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	89 10                	mov    %edx,(%eax)
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	8b 00                	mov    (%eax),%eax
  800ece:	83 e8 08             	sub    $0x8,%eax
  800ed1:	8b 50 04             	mov    0x4(%eax),%edx
  800ed4:	8b 00                	mov    (%eax),%eax
  800ed6:	eb 40                	jmp    800f18 <getuint+0x65>
	else if (lflag)
  800ed8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800edc:	74 1e                	je     800efc <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	8b 00                	mov    (%eax),%eax
  800ee3:	8d 50 04             	lea    0x4(%eax),%edx
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	89 10                	mov    %edx,(%eax)
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	8b 00                	mov    (%eax),%eax
  800ef0:	83 e8 04             	sub    $0x4,%eax
  800ef3:	8b 00                	mov    (%eax),%eax
  800ef5:	ba 00 00 00 00       	mov    $0x0,%edx
  800efa:	eb 1c                	jmp    800f18 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800efc:	8b 45 08             	mov    0x8(%ebp),%eax
  800eff:	8b 00                	mov    (%eax),%eax
  800f01:	8d 50 04             	lea    0x4(%eax),%edx
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	89 10                	mov    %edx,(%eax)
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8b 00                	mov    (%eax),%eax
  800f0e:	83 e8 04             	sub    $0x4,%eax
  800f11:	8b 00                	mov    (%eax),%eax
  800f13:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f18:	5d                   	pop    %ebp
  800f19:	c3                   	ret    

00800f1a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f1a:	55                   	push   %ebp
  800f1b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f1d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f21:	7e 1c                	jle    800f3f <getint+0x25>
		return va_arg(*ap, long long);
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	8b 00                	mov    (%eax),%eax
  800f28:	8d 50 08             	lea    0x8(%eax),%edx
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	89 10                	mov    %edx,(%eax)
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8b 00                	mov    (%eax),%eax
  800f35:	83 e8 08             	sub    $0x8,%eax
  800f38:	8b 50 04             	mov    0x4(%eax),%edx
  800f3b:	8b 00                	mov    (%eax),%eax
  800f3d:	eb 38                	jmp    800f77 <getint+0x5d>
	else if (lflag)
  800f3f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f43:	74 1a                	je     800f5f <getint+0x45>
		return va_arg(*ap, long);
  800f45:	8b 45 08             	mov    0x8(%ebp),%eax
  800f48:	8b 00                	mov    (%eax),%eax
  800f4a:	8d 50 04             	lea    0x4(%eax),%edx
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	89 10                	mov    %edx,(%eax)
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	8b 00                	mov    (%eax),%eax
  800f57:	83 e8 04             	sub    $0x4,%eax
  800f5a:	8b 00                	mov    (%eax),%eax
  800f5c:	99                   	cltd   
  800f5d:	eb 18                	jmp    800f77 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	8b 00                	mov    (%eax),%eax
  800f64:	8d 50 04             	lea    0x4(%eax),%edx
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	89 10                	mov    %edx,(%eax)
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	8b 00                	mov    (%eax),%eax
  800f71:	83 e8 04             	sub    $0x4,%eax
  800f74:	8b 00                	mov    (%eax),%eax
  800f76:	99                   	cltd   
}
  800f77:	5d                   	pop    %ebp
  800f78:	c3                   	ret    

00800f79 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f79:	55                   	push   %ebp
  800f7a:	89 e5                	mov    %esp,%ebp
  800f7c:	56                   	push   %esi
  800f7d:	53                   	push   %ebx
  800f7e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f81:	eb 17                	jmp    800f9a <vprintfmt+0x21>
			if (ch == '\0')
  800f83:	85 db                	test   %ebx,%ebx
  800f85:	0f 84 c1 03 00 00    	je     80134c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f8b:	83 ec 08             	sub    $0x8,%esp
  800f8e:	ff 75 0c             	pushl  0xc(%ebp)
  800f91:	53                   	push   %ebx
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	ff d0                	call   *%eax
  800f97:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f9a:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9d:	8d 50 01             	lea    0x1(%eax),%edx
  800fa0:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa3:	8a 00                	mov    (%eax),%al
  800fa5:	0f b6 d8             	movzbl %al,%ebx
  800fa8:	83 fb 25             	cmp    $0x25,%ebx
  800fab:	75 d6                	jne    800f83 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fad:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fb1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fb8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fbf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fc6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd0:	8d 50 01             	lea    0x1(%eax),%edx
  800fd3:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd6:	8a 00                	mov    (%eax),%al
  800fd8:	0f b6 d8             	movzbl %al,%ebx
  800fdb:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fde:	83 f8 5b             	cmp    $0x5b,%eax
  800fe1:	0f 87 3d 03 00 00    	ja     801324 <vprintfmt+0x3ab>
  800fe7:	8b 04 85 78 3c 80 00 	mov    0x803c78(,%eax,4),%eax
  800fee:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ff0:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ff4:	eb d7                	jmp    800fcd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ff6:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ffa:	eb d1                	jmp    800fcd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ffc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801003:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801006:	89 d0                	mov    %edx,%eax
  801008:	c1 e0 02             	shl    $0x2,%eax
  80100b:	01 d0                	add    %edx,%eax
  80100d:	01 c0                	add    %eax,%eax
  80100f:	01 d8                	add    %ebx,%eax
  801011:	83 e8 30             	sub    $0x30,%eax
  801014:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801017:	8b 45 10             	mov    0x10(%ebp),%eax
  80101a:	8a 00                	mov    (%eax),%al
  80101c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80101f:	83 fb 2f             	cmp    $0x2f,%ebx
  801022:	7e 3e                	jle    801062 <vprintfmt+0xe9>
  801024:	83 fb 39             	cmp    $0x39,%ebx
  801027:	7f 39                	jg     801062 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801029:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80102c:	eb d5                	jmp    801003 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80102e:	8b 45 14             	mov    0x14(%ebp),%eax
  801031:	83 c0 04             	add    $0x4,%eax
  801034:	89 45 14             	mov    %eax,0x14(%ebp)
  801037:	8b 45 14             	mov    0x14(%ebp),%eax
  80103a:	83 e8 04             	sub    $0x4,%eax
  80103d:	8b 00                	mov    (%eax),%eax
  80103f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801042:	eb 1f                	jmp    801063 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801044:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801048:	79 83                	jns    800fcd <vprintfmt+0x54>
				width = 0;
  80104a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801051:	e9 77 ff ff ff       	jmp    800fcd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801056:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80105d:	e9 6b ff ff ff       	jmp    800fcd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801062:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801063:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801067:	0f 89 60 ff ff ff    	jns    800fcd <vprintfmt+0x54>
				width = precision, precision = -1;
  80106d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801070:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801073:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80107a:	e9 4e ff ff ff       	jmp    800fcd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80107f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801082:	e9 46 ff ff ff       	jmp    800fcd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801087:	8b 45 14             	mov    0x14(%ebp),%eax
  80108a:	83 c0 04             	add    $0x4,%eax
  80108d:	89 45 14             	mov    %eax,0x14(%ebp)
  801090:	8b 45 14             	mov    0x14(%ebp),%eax
  801093:	83 e8 04             	sub    $0x4,%eax
  801096:	8b 00                	mov    (%eax),%eax
  801098:	83 ec 08             	sub    $0x8,%esp
  80109b:	ff 75 0c             	pushl  0xc(%ebp)
  80109e:	50                   	push   %eax
  80109f:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a2:	ff d0                	call   *%eax
  8010a4:	83 c4 10             	add    $0x10,%esp
			break;
  8010a7:	e9 9b 02 00 00       	jmp    801347 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8010af:	83 c0 04             	add    $0x4,%eax
  8010b2:	89 45 14             	mov    %eax,0x14(%ebp)
  8010b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b8:	83 e8 04             	sub    $0x4,%eax
  8010bb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010bd:	85 db                	test   %ebx,%ebx
  8010bf:	79 02                	jns    8010c3 <vprintfmt+0x14a>
				err = -err;
  8010c1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010c3:	83 fb 64             	cmp    $0x64,%ebx
  8010c6:	7f 0b                	jg     8010d3 <vprintfmt+0x15a>
  8010c8:	8b 34 9d c0 3a 80 00 	mov    0x803ac0(,%ebx,4),%esi
  8010cf:	85 f6                	test   %esi,%esi
  8010d1:	75 19                	jne    8010ec <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010d3:	53                   	push   %ebx
  8010d4:	68 65 3c 80 00       	push   $0x803c65
  8010d9:	ff 75 0c             	pushl  0xc(%ebp)
  8010dc:	ff 75 08             	pushl  0x8(%ebp)
  8010df:	e8 70 02 00 00       	call   801354 <printfmt>
  8010e4:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8010e7:	e9 5b 02 00 00       	jmp    801347 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010ec:	56                   	push   %esi
  8010ed:	68 6e 3c 80 00       	push   $0x803c6e
  8010f2:	ff 75 0c             	pushl  0xc(%ebp)
  8010f5:	ff 75 08             	pushl  0x8(%ebp)
  8010f8:	e8 57 02 00 00       	call   801354 <printfmt>
  8010fd:	83 c4 10             	add    $0x10,%esp
			break;
  801100:	e9 42 02 00 00       	jmp    801347 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801105:	8b 45 14             	mov    0x14(%ebp),%eax
  801108:	83 c0 04             	add    $0x4,%eax
  80110b:	89 45 14             	mov    %eax,0x14(%ebp)
  80110e:	8b 45 14             	mov    0x14(%ebp),%eax
  801111:	83 e8 04             	sub    $0x4,%eax
  801114:	8b 30                	mov    (%eax),%esi
  801116:	85 f6                	test   %esi,%esi
  801118:	75 05                	jne    80111f <vprintfmt+0x1a6>
				p = "(null)";
  80111a:	be 71 3c 80 00       	mov    $0x803c71,%esi
			if (width > 0 && padc != '-')
  80111f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801123:	7e 6d                	jle    801192 <vprintfmt+0x219>
  801125:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801129:	74 67                	je     801192 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80112b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80112e:	83 ec 08             	sub    $0x8,%esp
  801131:	50                   	push   %eax
  801132:	56                   	push   %esi
  801133:	e8 26 05 00 00       	call   80165e <strnlen>
  801138:	83 c4 10             	add    $0x10,%esp
  80113b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80113e:	eb 16                	jmp    801156 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801140:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801144:	83 ec 08             	sub    $0x8,%esp
  801147:	ff 75 0c             	pushl  0xc(%ebp)
  80114a:	50                   	push   %eax
  80114b:	8b 45 08             	mov    0x8(%ebp),%eax
  80114e:	ff d0                	call   *%eax
  801150:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801153:	ff 4d e4             	decl   -0x1c(%ebp)
  801156:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80115a:	7f e4                	jg     801140 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80115c:	eb 34                	jmp    801192 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80115e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801162:	74 1c                	je     801180 <vprintfmt+0x207>
  801164:	83 fb 1f             	cmp    $0x1f,%ebx
  801167:	7e 05                	jle    80116e <vprintfmt+0x1f5>
  801169:	83 fb 7e             	cmp    $0x7e,%ebx
  80116c:	7e 12                	jle    801180 <vprintfmt+0x207>
					putch('?', putdat);
  80116e:	83 ec 08             	sub    $0x8,%esp
  801171:	ff 75 0c             	pushl  0xc(%ebp)
  801174:	6a 3f                	push   $0x3f
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	ff d0                	call   *%eax
  80117b:	83 c4 10             	add    $0x10,%esp
  80117e:	eb 0f                	jmp    80118f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801180:	83 ec 08             	sub    $0x8,%esp
  801183:	ff 75 0c             	pushl  0xc(%ebp)
  801186:	53                   	push   %ebx
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	ff d0                	call   *%eax
  80118c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80118f:	ff 4d e4             	decl   -0x1c(%ebp)
  801192:	89 f0                	mov    %esi,%eax
  801194:	8d 70 01             	lea    0x1(%eax),%esi
  801197:	8a 00                	mov    (%eax),%al
  801199:	0f be d8             	movsbl %al,%ebx
  80119c:	85 db                	test   %ebx,%ebx
  80119e:	74 24                	je     8011c4 <vprintfmt+0x24b>
  8011a0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011a4:	78 b8                	js     80115e <vprintfmt+0x1e5>
  8011a6:	ff 4d e0             	decl   -0x20(%ebp)
  8011a9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011ad:	79 af                	jns    80115e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011af:	eb 13                	jmp    8011c4 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011b1:	83 ec 08             	sub    $0x8,%esp
  8011b4:	ff 75 0c             	pushl  0xc(%ebp)
  8011b7:	6a 20                	push   $0x20
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	ff d0                	call   *%eax
  8011be:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011c1:	ff 4d e4             	decl   -0x1c(%ebp)
  8011c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011c8:	7f e7                	jg     8011b1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011ca:	e9 78 01 00 00       	jmp    801347 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011cf:	83 ec 08             	sub    $0x8,%esp
  8011d2:	ff 75 e8             	pushl  -0x18(%ebp)
  8011d5:	8d 45 14             	lea    0x14(%ebp),%eax
  8011d8:	50                   	push   %eax
  8011d9:	e8 3c fd ff ff       	call   800f1a <getint>
  8011de:	83 c4 10             	add    $0x10,%esp
  8011e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8011e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011ed:	85 d2                	test   %edx,%edx
  8011ef:	79 23                	jns    801214 <vprintfmt+0x29b>
				putch('-', putdat);
  8011f1:	83 ec 08             	sub    $0x8,%esp
  8011f4:	ff 75 0c             	pushl  0xc(%ebp)
  8011f7:	6a 2d                	push   $0x2d
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	ff d0                	call   *%eax
  8011fe:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801201:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801204:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801207:	f7 d8                	neg    %eax
  801209:	83 d2 00             	adc    $0x0,%edx
  80120c:	f7 da                	neg    %edx
  80120e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801211:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801214:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80121b:	e9 bc 00 00 00       	jmp    8012dc <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801220:	83 ec 08             	sub    $0x8,%esp
  801223:	ff 75 e8             	pushl  -0x18(%ebp)
  801226:	8d 45 14             	lea    0x14(%ebp),%eax
  801229:	50                   	push   %eax
  80122a:	e8 84 fc ff ff       	call   800eb3 <getuint>
  80122f:	83 c4 10             	add    $0x10,%esp
  801232:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801235:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801238:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80123f:	e9 98 00 00 00       	jmp    8012dc <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801244:	83 ec 08             	sub    $0x8,%esp
  801247:	ff 75 0c             	pushl  0xc(%ebp)
  80124a:	6a 58                	push   $0x58
  80124c:	8b 45 08             	mov    0x8(%ebp),%eax
  80124f:	ff d0                	call   *%eax
  801251:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801254:	83 ec 08             	sub    $0x8,%esp
  801257:	ff 75 0c             	pushl  0xc(%ebp)
  80125a:	6a 58                	push   $0x58
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	ff d0                	call   *%eax
  801261:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801264:	83 ec 08             	sub    $0x8,%esp
  801267:	ff 75 0c             	pushl  0xc(%ebp)
  80126a:	6a 58                	push   $0x58
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	ff d0                	call   *%eax
  801271:	83 c4 10             	add    $0x10,%esp
			break;
  801274:	e9 ce 00 00 00       	jmp    801347 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801279:	83 ec 08             	sub    $0x8,%esp
  80127c:	ff 75 0c             	pushl  0xc(%ebp)
  80127f:	6a 30                	push   $0x30
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	ff d0                	call   *%eax
  801286:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801289:	83 ec 08             	sub    $0x8,%esp
  80128c:	ff 75 0c             	pushl  0xc(%ebp)
  80128f:	6a 78                	push   $0x78
  801291:	8b 45 08             	mov    0x8(%ebp),%eax
  801294:	ff d0                	call   *%eax
  801296:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801299:	8b 45 14             	mov    0x14(%ebp),%eax
  80129c:	83 c0 04             	add    $0x4,%eax
  80129f:	89 45 14             	mov    %eax,0x14(%ebp)
  8012a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a5:	83 e8 04             	sub    $0x4,%eax
  8012a8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ad:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012b4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012bb:	eb 1f                	jmp    8012dc <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012bd:	83 ec 08             	sub    $0x8,%esp
  8012c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8012c3:	8d 45 14             	lea    0x14(%ebp),%eax
  8012c6:	50                   	push   %eax
  8012c7:	e8 e7 fb ff ff       	call   800eb3 <getuint>
  8012cc:	83 c4 10             	add    $0x10,%esp
  8012cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012d2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012d5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012dc:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012e3:	83 ec 04             	sub    $0x4,%esp
  8012e6:	52                   	push   %edx
  8012e7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012ea:	50                   	push   %eax
  8012eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8012ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8012f1:	ff 75 0c             	pushl  0xc(%ebp)
  8012f4:	ff 75 08             	pushl  0x8(%ebp)
  8012f7:	e8 00 fb ff ff       	call   800dfc <printnum>
  8012fc:	83 c4 20             	add    $0x20,%esp
			break;
  8012ff:	eb 46                	jmp    801347 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801301:	83 ec 08             	sub    $0x8,%esp
  801304:	ff 75 0c             	pushl  0xc(%ebp)
  801307:	53                   	push   %ebx
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	ff d0                	call   *%eax
  80130d:	83 c4 10             	add    $0x10,%esp
			break;
  801310:	eb 35                	jmp    801347 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801312:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801319:	eb 2c                	jmp    801347 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80131b:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801322:	eb 23                	jmp    801347 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801324:	83 ec 08             	sub    $0x8,%esp
  801327:	ff 75 0c             	pushl  0xc(%ebp)
  80132a:	6a 25                	push   $0x25
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	ff d0                	call   *%eax
  801331:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801334:	ff 4d 10             	decl   0x10(%ebp)
  801337:	eb 03                	jmp    80133c <vprintfmt+0x3c3>
  801339:	ff 4d 10             	decl   0x10(%ebp)
  80133c:	8b 45 10             	mov    0x10(%ebp),%eax
  80133f:	48                   	dec    %eax
  801340:	8a 00                	mov    (%eax),%al
  801342:	3c 25                	cmp    $0x25,%al
  801344:	75 f3                	jne    801339 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801346:	90                   	nop
		}
	}
  801347:	e9 35 fc ff ff       	jmp    800f81 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80134c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80134d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801350:	5b                   	pop    %ebx
  801351:	5e                   	pop    %esi
  801352:	5d                   	pop    %ebp
  801353:	c3                   	ret    

00801354 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801354:	55                   	push   %ebp
  801355:	89 e5                	mov    %esp,%ebp
  801357:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80135a:	8d 45 10             	lea    0x10(%ebp),%eax
  80135d:	83 c0 04             	add    $0x4,%eax
  801360:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801363:	8b 45 10             	mov    0x10(%ebp),%eax
  801366:	ff 75 f4             	pushl  -0xc(%ebp)
  801369:	50                   	push   %eax
  80136a:	ff 75 0c             	pushl  0xc(%ebp)
  80136d:	ff 75 08             	pushl  0x8(%ebp)
  801370:	e8 04 fc ff ff       	call   800f79 <vprintfmt>
  801375:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801378:	90                   	nop
  801379:	c9                   	leave  
  80137a:	c3                   	ret    

0080137b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80137b:	55                   	push   %ebp
  80137c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80137e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801381:	8b 40 08             	mov    0x8(%eax),%eax
  801384:	8d 50 01             	lea    0x1(%eax),%edx
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	8b 10                	mov    (%eax),%edx
  801392:	8b 45 0c             	mov    0xc(%ebp),%eax
  801395:	8b 40 04             	mov    0x4(%eax),%eax
  801398:	39 c2                	cmp    %eax,%edx
  80139a:	73 12                	jae    8013ae <sprintputch+0x33>
		*b->buf++ = ch;
  80139c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139f:	8b 00                	mov    (%eax),%eax
  8013a1:	8d 48 01             	lea    0x1(%eax),%ecx
  8013a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013a7:	89 0a                	mov    %ecx,(%edx)
  8013a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ac:	88 10                	mov    %dl,(%eax)
}
  8013ae:	90                   	nop
  8013af:	5d                   	pop    %ebp
  8013b0:	c3                   	ret    

008013b1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c6:	01 d0                	add    %edx,%eax
  8013c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013d2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d6:	74 06                	je     8013de <vsnprintf+0x2d>
  8013d8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013dc:	7f 07                	jg     8013e5 <vsnprintf+0x34>
		return -E_INVAL;
  8013de:	b8 03 00 00 00       	mov    $0x3,%eax
  8013e3:	eb 20                	jmp    801405 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8013e5:	ff 75 14             	pushl  0x14(%ebp)
  8013e8:	ff 75 10             	pushl  0x10(%ebp)
  8013eb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013ee:	50                   	push   %eax
  8013ef:	68 7b 13 80 00       	push   $0x80137b
  8013f4:	e8 80 fb ff ff       	call   800f79 <vprintfmt>
  8013f9:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8013ff:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801402:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801405:	c9                   	leave  
  801406:	c3                   	ret    

00801407 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801407:	55                   	push   %ebp
  801408:	89 e5                	mov    %esp,%ebp
  80140a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80140d:	8d 45 10             	lea    0x10(%ebp),%eax
  801410:	83 c0 04             	add    $0x4,%eax
  801413:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801416:	8b 45 10             	mov    0x10(%ebp),%eax
  801419:	ff 75 f4             	pushl  -0xc(%ebp)
  80141c:	50                   	push   %eax
  80141d:	ff 75 0c             	pushl  0xc(%ebp)
  801420:	ff 75 08             	pushl  0x8(%ebp)
  801423:	e8 89 ff ff ff       	call   8013b1 <vsnprintf>
  801428:	83 c4 10             	add    $0x10,%esp
  80142b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80142e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801431:	c9                   	leave  
  801432:	c3                   	ret    

00801433 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801433:	55                   	push   %ebp
  801434:	89 e5                	mov    %esp,%ebp
  801436:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801439:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80143d:	74 13                	je     801452 <readline+0x1f>
		cprintf("%s", prompt);
  80143f:	83 ec 08             	sub    $0x8,%esp
  801442:	ff 75 08             	pushl  0x8(%ebp)
  801445:	68 e8 3d 80 00       	push   $0x803de8
  80144a:	e8 0b f9 ff ff       	call   800d5a <cprintf>
  80144f:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801452:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801459:	83 ec 0c             	sub    $0xc,%esp
  80145c:	6a 00                	push   $0x0
  80145e:	e8 ad f5 ff ff       	call   800a10 <iscons>
  801463:	83 c4 10             	add    $0x10,%esp
  801466:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801469:	e8 89 f5 ff ff       	call   8009f7 <getchar>
  80146e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801471:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801475:	79 22                	jns    801499 <readline+0x66>
			if (c != -E_EOF)
  801477:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80147b:	0f 84 ad 00 00 00    	je     80152e <readline+0xfb>
				cprintf("read error: %e\n", c);
  801481:	83 ec 08             	sub    $0x8,%esp
  801484:	ff 75 ec             	pushl  -0x14(%ebp)
  801487:	68 eb 3d 80 00       	push   $0x803deb
  80148c:	e8 c9 f8 ff ff       	call   800d5a <cprintf>
  801491:	83 c4 10             	add    $0x10,%esp
			break;
  801494:	e9 95 00 00 00       	jmp    80152e <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801499:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  80149d:	7e 34                	jle    8014d3 <readline+0xa0>
  80149f:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014a6:	7f 2b                	jg     8014d3 <readline+0xa0>
			if (echoing)
  8014a8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014ac:	74 0e                	je     8014bc <readline+0x89>
				cputchar(c);
  8014ae:	83 ec 0c             	sub    $0xc,%esp
  8014b1:	ff 75 ec             	pushl  -0x14(%ebp)
  8014b4:	e8 1f f5 ff ff       	call   8009d8 <cputchar>
  8014b9:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8014bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014bf:	8d 50 01             	lea    0x1(%eax),%edx
  8014c2:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014c5:	89 c2                	mov    %eax,%edx
  8014c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ca:	01 d0                	add    %edx,%eax
  8014cc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014cf:	88 10                	mov    %dl,(%eax)
  8014d1:	eb 56                	jmp    801529 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014d3:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014d7:	75 1f                	jne    8014f8 <readline+0xc5>
  8014d9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014dd:	7e 19                	jle    8014f8 <readline+0xc5>
			if (echoing)
  8014df:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014e3:	74 0e                	je     8014f3 <readline+0xc0>
				cputchar(c);
  8014e5:	83 ec 0c             	sub    $0xc,%esp
  8014e8:	ff 75 ec             	pushl  -0x14(%ebp)
  8014eb:	e8 e8 f4 ff ff       	call   8009d8 <cputchar>
  8014f0:	83 c4 10             	add    $0x10,%esp

			i--;
  8014f3:	ff 4d f4             	decl   -0xc(%ebp)
  8014f6:	eb 31                	jmp    801529 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014f8:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014fc:	74 0a                	je     801508 <readline+0xd5>
  8014fe:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801502:	0f 85 61 ff ff ff    	jne    801469 <readline+0x36>
			if (echoing)
  801508:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80150c:	74 0e                	je     80151c <readline+0xe9>
				cputchar(c);
  80150e:	83 ec 0c             	sub    $0xc,%esp
  801511:	ff 75 ec             	pushl  -0x14(%ebp)
  801514:	e8 bf f4 ff ff       	call   8009d8 <cputchar>
  801519:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80151c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80151f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801522:	01 d0                	add    %edx,%eax
  801524:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801527:	eb 06                	jmp    80152f <readline+0xfc>
		}
	}
  801529:	e9 3b ff ff ff       	jmp    801469 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80152e:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80152f:	90                   	nop
  801530:	c9                   	leave  
  801531:	c3                   	ret    

00801532 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801532:	55                   	push   %ebp
  801533:	89 e5                	mov    %esp,%ebp
  801535:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801538:	e8 5c 10 00 00       	call   802599 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80153d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801541:	74 13                	je     801556 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801543:	83 ec 08             	sub    $0x8,%esp
  801546:	ff 75 08             	pushl  0x8(%ebp)
  801549:	68 e8 3d 80 00       	push   $0x803de8
  80154e:	e8 07 f8 ff ff       	call   800d5a <cprintf>
  801553:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801556:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80155d:	83 ec 0c             	sub    $0xc,%esp
  801560:	6a 00                	push   $0x0
  801562:	e8 a9 f4 ff ff       	call   800a10 <iscons>
  801567:	83 c4 10             	add    $0x10,%esp
  80156a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80156d:	e8 85 f4 ff ff       	call   8009f7 <getchar>
  801572:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801575:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801579:	79 22                	jns    80159d <atomic_readline+0x6b>
				if (c != -E_EOF)
  80157b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80157f:	0f 84 ad 00 00 00    	je     801632 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801585:	83 ec 08             	sub    $0x8,%esp
  801588:	ff 75 ec             	pushl  -0x14(%ebp)
  80158b:	68 eb 3d 80 00       	push   $0x803deb
  801590:	e8 c5 f7 ff ff       	call   800d5a <cprintf>
  801595:	83 c4 10             	add    $0x10,%esp
				break;
  801598:	e9 95 00 00 00       	jmp    801632 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  80159d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8015a1:	7e 34                	jle    8015d7 <atomic_readline+0xa5>
  8015a3:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8015aa:	7f 2b                	jg     8015d7 <atomic_readline+0xa5>
				if (echoing)
  8015ac:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015b0:	74 0e                	je     8015c0 <atomic_readline+0x8e>
					cputchar(c);
  8015b2:	83 ec 0c             	sub    $0xc,%esp
  8015b5:	ff 75 ec             	pushl  -0x14(%ebp)
  8015b8:	e8 1b f4 ff ff       	call   8009d8 <cputchar>
  8015bd:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8015c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015c3:	8d 50 01             	lea    0x1(%eax),%edx
  8015c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8015c9:	89 c2                	mov    %eax,%edx
  8015cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ce:	01 d0                	add    %edx,%eax
  8015d0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015d3:	88 10                	mov    %dl,(%eax)
  8015d5:	eb 56                	jmp    80162d <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015d7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015db:	75 1f                	jne    8015fc <atomic_readline+0xca>
  8015dd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015e1:	7e 19                	jle    8015fc <atomic_readline+0xca>
				if (echoing)
  8015e3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015e7:	74 0e                	je     8015f7 <atomic_readline+0xc5>
					cputchar(c);
  8015e9:	83 ec 0c             	sub    $0xc,%esp
  8015ec:	ff 75 ec             	pushl  -0x14(%ebp)
  8015ef:	e8 e4 f3 ff ff       	call   8009d8 <cputchar>
  8015f4:	83 c4 10             	add    $0x10,%esp
				i--;
  8015f7:	ff 4d f4             	decl   -0xc(%ebp)
  8015fa:	eb 31                	jmp    80162d <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015fc:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801600:	74 0a                	je     80160c <atomic_readline+0xda>
  801602:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801606:	0f 85 61 ff ff ff    	jne    80156d <atomic_readline+0x3b>
				if (echoing)
  80160c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801610:	74 0e                	je     801620 <atomic_readline+0xee>
					cputchar(c);
  801612:	83 ec 0c             	sub    $0xc,%esp
  801615:	ff 75 ec             	pushl  -0x14(%ebp)
  801618:	e8 bb f3 ff ff       	call   8009d8 <cputchar>
  80161d:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801620:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801623:	8b 45 0c             	mov    0xc(%ebp),%eax
  801626:	01 d0                	add    %edx,%eax
  801628:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80162b:	eb 06                	jmp    801633 <atomic_readline+0x101>
			}
		}
  80162d:	e9 3b ff ff ff       	jmp    80156d <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801632:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801633:	e8 7b 0f 00 00       	call   8025b3 <sys_unlock_cons>
}
  801638:	90                   	nop
  801639:	c9                   	leave  
  80163a:	c3                   	ret    

0080163b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80163b:	55                   	push   %ebp
  80163c:	89 e5                	mov    %esp,%ebp
  80163e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801641:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801648:	eb 06                	jmp    801650 <strlen+0x15>
		n++;
  80164a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80164d:	ff 45 08             	incl   0x8(%ebp)
  801650:	8b 45 08             	mov    0x8(%ebp),%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	84 c0                	test   %al,%al
  801657:	75 f1                	jne    80164a <strlen+0xf>
		n++;
	return n;
  801659:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801664:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80166b:	eb 09                	jmp    801676 <strnlen+0x18>
		n++;
  80166d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801670:	ff 45 08             	incl   0x8(%ebp)
  801673:	ff 4d 0c             	decl   0xc(%ebp)
  801676:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80167a:	74 09                	je     801685 <strnlen+0x27>
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	8a 00                	mov    (%eax),%al
  801681:	84 c0                	test   %al,%al
  801683:	75 e8                	jne    80166d <strnlen+0xf>
		n++;
	return n;
  801685:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801688:	c9                   	leave  
  801689:	c3                   	ret    

0080168a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80168a:	55                   	push   %ebp
  80168b:	89 e5                	mov    %esp,%ebp
  80168d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801696:	90                   	nop
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	8d 50 01             	lea    0x1(%eax),%edx
  80169d:	89 55 08             	mov    %edx,0x8(%ebp)
  8016a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016a3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016a9:	8a 12                	mov    (%edx),%dl
  8016ab:	88 10                	mov    %dl,(%eax)
  8016ad:	8a 00                	mov    (%eax),%al
  8016af:	84 c0                	test   %al,%al
  8016b1:	75 e4                	jne    801697 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
  8016bb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016c4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016cb:	eb 1f                	jmp    8016ec <strncpy+0x34>
		*dst++ = *src;
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	8d 50 01             	lea    0x1(%eax),%edx
  8016d3:	89 55 08             	mov    %edx,0x8(%ebp)
  8016d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d9:	8a 12                	mov    (%edx),%dl
  8016db:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e0:	8a 00                	mov    (%eax),%al
  8016e2:	84 c0                	test   %al,%al
  8016e4:	74 03                	je     8016e9 <strncpy+0x31>
			src++;
  8016e6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016e9:	ff 45 fc             	incl   -0x4(%ebp)
  8016ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ef:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016f2:	72 d9                	jb     8016cd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f7:	c9                   	leave  
  8016f8:	c3                   	ret    

008016f9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016f9:	55                   	push   %ebp
  8016fa:	89 e5                	mov    %esp,%ebp
  8016fc:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801702:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801705:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801709:	74 30                	je     80173b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80170b:	eb 16                	jmp    801723 <strlcpy+0x2a>
			*dst++ = *src++;
  80170d:	8b 45 08             	mov    0x8(%ebp),%eax
  801710:	8d 50 01             	lea    0x1(%eax),%edx
  801713:	89 55 08             	mov    %edx,0x8(%ebp)
  801716:	8b 55 0c             	mov    0xc(%ebp),%edx
  801719:	8d 4a 01             	lea    0x1(%edx),%ecx
  80171c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80171f:	8a 12                	mov    (%edx),%dl
  801721:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801723:	ff 4d 10             	decl   0x10(%ebp)
  801726:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80172a:	74 09                	je     801735 <strlcpy+0x3c>
  80172c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172f:	8a 00                	mov    (%eax),%al
  801731:	84 c0                	test   %al,%al
  801733:	75 d8                	jne    80170d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801735:	8b 45 08             	mov    0x8(%ebp),%eax
  801738:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80173b:	8b 55 08             	mov    0x8(%ebp),%edx
  80173e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801741:	29 c2                	sub    %eax,%edx
  801743:	89 d0                	mov    %edx,%eax
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80174a:	eb 06                	jmp    801752 <strcmp+0xb>
		p++, q++;
  80174c:	ff 45 08             	incl   0x8(%ebp)
  80174f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	8a 00                	mov    (%eax),%al
  801757:	84 c0                	test   %al,%al
  801759:	74 0e                	je     801769 <strcmp+0x22>
  80175b:	8b 45 08             	mov    0x8(%ebp),%eax
  80175e:	8a 10                	mov    (%eax),%dl
  801760:	8b 45 0c             	mov    0xc(%ebp),%eax
  801763:	8a 00                	mov    (%eax),%al
  801765:	38 c2                	cmp    %al,%dl
  801767:	74 e3                	je     80174c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	8a 00                	mov    (%eax),%al
  80176e:	0f b6 d0             	movzbl %al,%edx
  801771:	8b 45 0c             	mov    0xc(%ebp),%eax
  801774:	8a 00                	mov    (%eax),%al
  801776:	0f b6 c0             	movzbl %al,%eax
  801779:	29 c2                	sub    %eax,%edx
  80177b:	89 d0                	mov    %edx,%eax
}
  80177d:	5d                   	pop    %ebp
  80177e:	c3                   	ret    

0080177f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801782:	eb 09                	jmp    80178d <strncmp+0xe>
		n--, p++, q++;
  801784:	ff 4d 10             	decl   0x10(%ebp)
  801787:	ff 45 08             	incl   0x8(%ebp)
  80178a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80178d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801791:	74 17                	je     8017aa <strncmp+0x2b>
  801793:	8b 45 08             	mov    0x8(%ebp),%eax
  801796:	8a 00                	mov    (%eax),%al
  801798:	84 c0                	test   %al,%al
  80179a:	74 0e                	je     8017aa <strncmp+0x2b>
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	8a 10                	mov    (%eax),%dl
  8017a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a4:	8a 00                	mov    (%eax),%al
  8017a6:	38 c2                	cmp    %al,%dl
  8017a8:	74 da                	je     801784 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017aa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ae:	75 07                	jne    8017b7 <strncmp+0x38>
		return 0;
  8017b0:	b8 00 00 00 00       	mov    $0x0,%eax
  8017b5:	eb 14                	jmp    8017cb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ba:	8a 00                	mov    (%eax),%al
  8017bc:	0f b6 d0             	movzbl %al,%edx
  8017bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c2:	8a 00                	mov    (%eax),%al
  8017c4:	0f b6 c0             	movzbl %al,%eax
  8017c7:	29 c2                	sub    %eax,%edx
  8017c9:	89 d0                	mov    %edx,%eax
}
  8017cb:	5d                   	pop    %ebp
  8017cc:	c3                   	ret    

008017cd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
  8017d0:	83 ec 04             	sub    $0x4,%esp
  8017d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017d9:	eb 12                	jmp    8017ed <strchr+0x20>
		if (*s == c)
  8017db:	8b 45 08             	mov    0x8(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017e3:	75 05                	jne    8017ea <strchr+0x1d>
			return (char *) s;
  8017e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e8:	eb 11                	jmp    8017fb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017ea:	ff 45 08             	incl   0x8(%ebp)
  8017ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f0:	8a 00                	mov    (%eax),%al
  8017f2:	84 c0                	test   %al,%al
  8017f4:	75 e5                	jne    8017db <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017f6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017fb:	c9                   	leave  
  8017fc:	c3                   	ret    

008017fd <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017fd:	55                   	push   %ebp
  8017fe:	89 e5                	mov    %esp,%ebp
  801800:	83 ec 04             	sub    $0x4,%esp
  801803:	8b 45 0c             	mov    0xc(%ebp),%eax
  801806:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801809:	eb 0d                	jmp    801818 <strfind+0x1b>
		if (*s == c)
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	8a 00                	mov    (%eax),%al
  801810:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801813:	74 0e                	je     801823 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801815:	ff 45 08             	incl   0x8(%ebp)
  801818:	8b 45 08             	mov    0x8(%ebp),%eax
  80181b:	8a 00                	mov    (%eax),%al
  80181d:	84 c0                	test   %al,%al
  80181f:	75 ea                	jne    80180b <strfind+0xe>
  801821:	eb 01                	jmp    801824 <strfind+0x27>
		if (*s == c)
			break;
  801823:	90                   	nop
	return (char *) s;
  801824:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801827:	c9                   	leave  
  801828:	c3                   	ret    

00801829 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801829:	55                   	push   %ebp
  80182a:	89 e5                	mov    %esp,%ebp
  80182c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801835:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801839:	76 63                	jbe    80189e <memset+0x75>
		uint64 data_block = c;
  80183b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80183e:	99                   	cltd   
  80183f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801842:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801845:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801848:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80184b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80184f:	c1 e0 08             	shl    $0x8,%eax
  801852:	09 45 f0             	or     %eax,-0x10(%ebp)
  801855:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801858:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80185b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80185e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801862:	c1 e0 10             	shl    $0x10,%eax
  801865:	09 45 f0             	or     %eax,-0x10(%ebp)
  801868:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80186b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80186e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801871:	89 c2                	mov    %eax,%edx
  801873:	b8 00 00 00 00       	mov    $0x0,%eax
  801878:	09 45 f0             	or     %eax,-0x10(%ebp)
  80187b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80187e:	eb 18                	jmp    801898 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801880:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801883:	8d 41 08             	lea    0x8(%ecx),%eax
  801886:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801889:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80188f:	89 01                	mov    %eax,(%ecx)
  801891:	89 51 04             	mov    %edx,0x4(%ecx)
  801894:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801898:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80189c:	77 e2                	ja     801880 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80189e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018a2:	74 23                	je     8018c7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018aa:	eb 0e                	jmp    8018ba <memset+0x91>
			*p8++ = (uint8)c;
  8018ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018af:	8d 50 01             	lea    0x1(%eax),%edx
  8018b2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018b8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8018bd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018c0:	89 55 10             	mov    %edx,0x10(%ebp)
  8018c3:	85 c0                	test   %eax,%eax
  8018c5:	75 e5                	jne    8018ac <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018c7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018ca:	c9                   	leave  
  8018cb:	c3                   	ret    

008018cc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018cc:	55                   	push   %ebp
  8018cd:	89 e5                	mov    %esp,%ebp
  8018cf:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018db:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018de:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018e2:	76 24                	jbe    801908 <memcpy+0x3c>
		while(n >= 8){
  8018e4:	eb 1c                	jmp    801902 <memcpy+0x36>
			*d64 = *s64;
  8018e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018e9:	8b 50 04             	mov    0x4(%eax),%edx
  8018ec:	8b 00                	mov    (%eax),%eax
  8018ee:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018f1:	89 01                	mov    %eax,(%ecx)
  8018f3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018f6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018fa:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018fe:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801902:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801906:	77 de                	ja     8018e6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801908:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80190c:	74 31                	je     80193f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80190e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801911:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801914:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801917:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80191a:	eb 16                	jmp    801932 <memcpy+0x66>
			*d8++ = *s8++;
  80191c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191f:	8d 50 01             	lea    0x1(%eax),%edx
  801922:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801925:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801928:	8d 4a 01             	lea    0x1(%edx),%ecx
  80192b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80192e:	8a 12                	mov    (%edx),%dl
  801930:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801932:	8b 45 10             	mov    0x10(%ebp),%eax
  801935:	8d 50 ff             	lea    -0x1(%eax),%edx
  801938:	89 55 10             	mov    %edx,0x10(%ebp)
  80193b:	85 c0                	test   %eax,%eax
  80193d:	75 dd                	jne    80191c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80193f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801942:	c9                   	leave  
  801943:	c3                   	ret    

00801944 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801944:	55                   	push   %ebp
  801945:	89 e5                	mov    %esp,%ebp
  801947:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80194a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801956:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801959:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80195c:	73 50                	jae    8019ae <memmove+0x6a>
  80195e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801961:	8b 45 10             	mov    0x10(%ebp),%eax
  801964:	01 d0                	add    %edx,%eax
  801966:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801969:	76 43                	jbe    8019ae <memmove+0x6a>
		s += n;
  80196b:	8b 45 10             	mov    0x10(%ebp),%eax
  80196e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801971:	8b 45 10             	mov    0x10(%ebp),%eax
  801974:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801977:	eb 10                	jmp    801989 <memmove+0x45>
			*--d = *--s;
  801979:	ff 4d f8             	decl   -0x8(%ebp)
  80197c:	ff 4d fc             	decl   -0x4(%ebp)
  80197f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801982:	8a 10                	mov    (%eax),%dl
  801984:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801987:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801989:	8b 45 10             	mov    0x10(%ebp),%eax
  80198c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80198f:	89 55 10             	mov    %edx,0x10(%ebp)
  801992:	85 c0                	test   %eax,%eax
  801994:	75 e3                	jne    801979 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801996:	eb 23                	jmp    8019bb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801998:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80199b:	8d 50 01             	lea    0x1(%eax),%edx
  80199e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019a7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019aa:	8a 12                	mov    (%edx),%dl
  8019ac:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b4:	89 55 10             	mov    %edx,0x10(%ebp)
  8019b7:	85 c0                	test   %eax,%eax
  8019b9:	75 dd                	jne    801998 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019be:	c9                   	leave  
  8019bf:	c3                   	ret    

008019c0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019c0:	55                   	push   %ebp
  8019c1:	89 e5                	mov    %esp,%ebp
  8019c3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cf:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019d2:	eb 2a                	jmp    8019fe <memcmp+0x3e>
		if (*s1 != *s2)
  8019d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d7:	8a 10                	mov    (%eax),%dl
  8019d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019dc:	8a 00                	mov    (%eax),%al
  8019de:	38 c2                	cmp    %al,%dl
  8019e0:	74 16                	je     8019f8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019e5:	8a 00                	mov    (%eax),%al
  8019e7:	0f b6 d0             	movzbl %al,%edx
  8019ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ed:	8a 00                	mov    (%eax),%al
  8019ef:	0f b6 c0             	movzbl %al,%eax
  8019f2:	29 c2                	sub    %eax,%edx
  8019f4:	89 d0                	mov    %edx,%eax
  8019f6:	eb 18                	jmp    801a10 <memcmp+0x50>
		s1++, s2++;
  8019f8:	ff 45 fc             	incl   -0x4(%ebp)
  8019fb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801a01:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a04:	89 55 10             	mov    %edx,0x10(%ebp)
  801a07:	85 c0                	test   %eax,%eax
  801a09:	75 c9                	jne    8019d4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a0b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a10:	c9                   	leave  
  801a11:	c3                   	ret    

00801a12 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a12:	55                   	push   %ebp
  801a13:	89 e5                	mov    %esp,%ebp
  801a15:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a18:	8b 55 08             	mov    0x8(%ebp),%edx
  801a1b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1e:	01 d0                	add    %edx,%eax
  801a20:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a23:	eb 15                	jmp    801a3a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a25:	8b 45 08             	mov    0x8(%ebp),%eax
  801a28:	8a 00                	mov    (%eax),%al
  801a2a:	0f b6 d0             	movzbl %al,%edx
  801a2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a30:	0f b6 c0             	movzbl %al,%eax
  801a33:	39 c2                	cmp    %eax,%edx
  801a35:	74 0d                	je     801a44 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a37:	ff 45 08             	incl   0x8(%ebp)
  801a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a40:	72 e3                	jb     801a25 <memfind+0x13>
  801a42:	eb 01                	jmp    801a45 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a44:	90                   	nop
	return (void *) s;
  801a45:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a48:	c9                   	leave  
  801a49:	c3                   	ret    

00801a4a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a4a:	55                   	push   %ebp
  801a4b:	89 e5                	mov    %esp,%ebp
  801a4d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a50:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a57:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a5e:	eb 03                	jmp    801a63 <strtol+0x19>
		s++;
  801a60:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a63:	8b 45 08             	mov    0x8(%ebp),%eax
  801a66:	8a 00                	mov    (%eax),%al
  801a68:	3c 20                	cmp    $0x20,%al
  801a6a:	74 f4                	je     801a60 <strtol+0x16>
  801a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6f:	8a 00                	mov    (%eax),%al
  801a71:	3c 09                	cmp    $0x9,%al
  801a73:	74 eb                	je     801a60 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	8a 00                	mov    (%eax),%al
  801a7a:	3c 2b                	cmp    $0x2b,%al
  801a7c:	75 05                	jne    801a83 <strtol+0x39>
		s++;
  801a7e:	ff 45 08             	incl   0x8(%ebp)
  801a81:	eb 13                	jmp    801a96 <strtol+0x4c>
	else if (*s == '-')
  801a83:	8b 45 08             	mov    0x8(%ebp),%eax
  801a86:	8a 00                	mov    (%eax),%al
  801a88:	3c 2d                	cmp    $0x2d,%al
  801a8a:	75 0a                	jne    801a96 <strtol+0x4c>
		s++, neg = 1;
  801a8c:	ff 45 08             	incl   0x8(%ebp)
  801a8f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a96:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a9a:	74 06                	je     801aa2 <strtol+0x58>
  801a9c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801aa0:	75 20                	jne    801ac2 <strtol+0x78>
  801aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa5:	8a 00                	mov    (%eax),%al
  801aa7:	3c 30                	cmp    $0x30,%al
  801aa9:	75 17                	jne    801ac2 <strtol+0x78>
  801aab:	8b 45 08             	mov    0x8(%ebp),%eax
  801aae:	40                   	inc    %eax
  801aaf:	8a 00                	mov    (%eax),%al
  801ab1:	3c 78                	cmp    $0x78,%al
  801ab3:	75 0d                	jne    801ac2 <strtol+0x78>
		s += 2, base = 16;
  801ab5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ab9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ac0:	eb 28                	jmp    801aea <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ac2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ac6:	75 15                	jne    801add <strtol+0x93>
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	8a 00                	mov    (%eax),%al
  801acd:	3c 30                	cmp    $0x30,%al
  801acf:	75 0c                	jne    801add <strtol+0x93>
		s++, base = 8;
  801ad1:	ff 45 08             	incl   0x8(%ebp)
  801ad4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801adb:	eb 0d                	jmp    801aea <strtol+0xa0>
	else if (base == 0)
  801add:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae1:	75 07                	jne    801aea <strtol+0xa0>
		base = 10;
  801ae3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	8a 00                	mov    (%eax),%al
  801aef:	3c 2f                	cmp    $0x2f,%al
  801af1:	7e 19                	jle    801b0c <strtol+0xc2>
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	8a 00                	mov    (%eax),%al
  801af8:	3c 39                	cmp    $0x39,%al
  801afa:	7f 10                	jg     801b0c <strtol+0xc2>
			dig = *s - '0';
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	8a 00                	mov    (%eax),%al
  801b01:	0f be c0             	movsbl %al,%eax
  801b04:	83 e8 30             	sub    $0x30,%eax
  801b07:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b0a:	eb 42                	jmp    801b4e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0f:	8a 00                	mov    (%eax),%al
  801b11:	3c 60                	cmp    $0x60,%al
  801b13:	7e 19                	jle    801b2e <strtol+0xe4>
  801b15:	8b 45 08             	mov    0x8(%ebp),%eax
  801b18:	8a 00                	mov    (%eax),%al
  801b1a:	3c 7a                	cmp    $0x7a,%al
  801b1c:	7f 10                	jg     801b2e <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b21:	8a 00                	mov    (%eax),%al
  801b23:	0f be c0             	movsbl %al,%eax
  801b26:	83 e8 57             	sub    $0x57,%eax
  801b29:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b2c:	eb 20                	jmp    801b4e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	8a 00                	mov    (%eax),%al
  801b33:	3c 40                	cmp    $0x40,%al
  801b35:	7e 39                	jle    801b70 <strtol+0x126>
  801b37:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 5a                	cmp    $0x5a,%al
  801b3e:	7f 30                	jg     801b70 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b40:	8b 45 08             	mov    0x8(%ebp),%eax
  801b43:	8a 00                	mov    (%eax),%al
  801b45:	0f be c0             	movsbl %al,%eax
  801b48:	83 e8 37             	sub    $0x37,%eax
  801b4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b51:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b54:	7d 19                	jge    801b6f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b56:	ff 45 08             	incl   0x8(%ebp)
  801b59:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b5c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b60:	89 c2                	mov    %eax,%edx
  801b62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b65:	01 d0                	add    %edx,%eax
  801b67:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b6a:	e9 7b ff ff ff       	jmp    801aea <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b6f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b70:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b74:	74 08                	je     801b7e <strtol+0x134>
		*endptr = (char *) s;
  801b76:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b79:	8b 55 08             	mov    0x8(%ebp),%edx
  801b7c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b7e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b82:	74 07                	je     801b8b <strtol+0x141>
  801b84:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b87:	f7 d8                	neg    %eax
  801b89:	eb 03                	jmp    801b8e <strtol+0x144>
  801b8b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b8e:	c9                   	leave  
  801b8f:	c3                   	ret    

00801b90 <ltostr>:

void
ltostr(long value, char *str)
{
  801b90:	55                   	push   %ebp
  801b91:	89 e5                	mov    %esp,%ebp
  801b93:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b96:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b9d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ba4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ba8:	79 13                	jns    801bbd <ltostr+0x2d>
	{
		neg = 1;
  801baa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bb4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bb7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bba:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801bc5:	99                   	cltd   
  801bc6:	f7 f9                	idiv   %ecx
  801bc8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bcb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bce:	8d 50 01             	lea    0x1(%eax),%edx
  801bd1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bd4:	89 c2                	mov    %eax,%edx
  801bd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd9:	01 d0                	add    %edx,%eax
  801bdb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bde:	83 c2 30             	add    $0x30,%edx
  801be1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801be3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801be6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801beb:	f7 e9                	imul   %ecx
  801bed:	c1 fa 02             	sar    $0x2,%edx
  801bf0:	89 c8                	mov    %ecx,%eax
  801bf2:	c1 f8 1f             	sar    $0x1f,%eax
  801bf5:	29 c2                	sub    %eax,%edx
  801bf7:	89 d0                	mov    %edx,%eax
  801bf9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bfc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c00:	75 bb                	jne    801bbd <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c02:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c0c:	48                   	dec    %eax
  801c0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c10:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c14:	74 3d                	je     801c53 <ltostr+0xc3>
		start = 1 ;
  801c16:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c1d:	eb 34                	jmp    801c53 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c25:	01 d0                	add    %edx,%eax
  801c27:	8a 00                	mov    (%eax),%al
  801c29:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c2c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c32:	01 c2                	add    %eax,%edx
  801c34:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3a:	01 c8                	add    %ecx,%eax
  801c3c:	8a 00                	mov    (%eax),%al
  801c3e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c40:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c46:	01 c2                	add    %eax,%edx
  801c48:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c4b:	88 02                	mov    %al,(%edx)
		start++ ;
  801c4d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c50:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c56:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c59:	7c c4                	jl     801c1f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c5b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c61:	01 d0                	add    %edx,%eax
  801c63:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c66:	90                   	nop
  801c67:	c9                   	leave  
  801c68:	c3                   	ret    

00801c69 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c69:	55                   	push   %ebp
  801c6a:	89 e5                	mov    %esp,%ebp
  801c6c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c6f:	ff 75 08             	pushl  0x8(%ebp)
  801c72:	e8 c4 f9 ff ff       	call   80163b <strlen>
  801c77:	83 c4 04             	add    $0x4,%esp
  801c7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c7d:	ff 75 0c             	pushl  0xc(%ebp)
  801c80:	e8 b6 f9 ff ff       	call   80163b <strlen>
  801c85:	83 c4 04             	add    $0x4,%esp
  801c88:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c8b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c99:	eb 17                	jmp    801cb2 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca1:	01 c2                	add    %eax,%edx
  801ca3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca9:	01 c8                	add    %ecx,%eax
  801cab:	8a 00                	mov    (%eax),%al
  801cad:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801caf:	ff 45 fc             	incl   -0x4(%ebp)
  801cb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cb5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cb8:	7c e1                	jl     801c9b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cba:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cc1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801cc8:	eb 1f                	jmp    801ce9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801cca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ccd:	8d 50 01             	lea    0x1(%eax),%edx
  801cd0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cd3:	89 c2                	mov    %eax,%edx
  801cd5:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd8:	01 c2                	add    %eax,%edx
  801cda:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce0:	01 c8                	add    %ecx,%eax
  801ce2:	8a 00                	mov    (%eax),%al
  801ce4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ce6:	ff 45 f8             	incl   -0x8(%ebp)
  801ce9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cef:	7c d9                	jl     801cca <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cf1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cf4:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf7:	01 d0                	add    %edx,%eax
  801cf9:	c6 00 00             	movb   $0x0,(%eax)
}
  801cfc:	90                   	nop
  801cfd:	c9                   	leave  
  801cfe:	c3                   	ret    

00801cff <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cff:	55                   	push   %ebp
  801d00:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d02:	8b 45 14             	mov    0x14(%ebp),%eax
  801d05:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d0b:	8b 45 14             	mov    0x14(%ebp),%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d17:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1a:	01 d0                	add    %edx,%eax
  801d1c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d22:	eb 0c                	jmp    801d30 <strsplit+0x31>
			*string++ = 0;
  801d24:	8b 45 08             	mov    0x8(%ebp),%eax
  801d27:	8d 50 01             	lea    0x1(%eax),%edx
  801d2a:	89 55 08             	mov    %edx,0x8(%ebp)
  801d2d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d30:	8b 45 08             	mov    0x8(%ebp),%eax
  801d33:	8a 00                	mov    (%eax),%al
  801d35:	84 c0                	test   %al,%al
  801d37:	74 18                	je     801d51 <strsplit+0x52>
  801d39:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3c:	8a 00                	mov    (%eax),%al
  801d3e:	0f be c0             	movsbl %al,%eax
  801d41:	50                   	push   %eax
  801d42:	ff 75 0c             	pushl  0xc(%ebp)
  801d45:	e8 83 fa ff ff       	call   8017cd <strchr>
  801d4a:	83 c4 08             	add    $0x8,%esp
  801d4d:	85 c0                	test   %eax,%eax
  801d4f:	75 d3                	jne    801d24 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d51:	8b 45 08             	mov    0x8(%ebp),%eax
  801d54:	8a 00                	mov    (%eax),%al
  801d56:	84 c0                	test   %al,%al
  801d58:	74 5a                	je     801db4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d5a:	8b 45 14             	mov    0x14(%ebp),%eax
  801d5d:	8b 00                	mov    (%eax),%eax
  801d5f:	83 f8 0f             	cmp    $0xf,%eax
  801d62:	75 07                	jne    801d6b <strsplit+0x6c>
		{
			return 0;
  801d64:	b8 00 00 00 00       	mov    $0x0,%eax
  801d69:	eb 66                	jmp    801dd1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d6b:	8b 45 14             	mov    0x14(%ebp),%eax
  801d6e:	8b 00                	mov    (%eax),%eax
  801d70:	8d 48 01             	lea    0x1(%eax),%ecx
  801d73:	8b 55 14             	mov    0x14(%ebp),%edx
  801d76:	89 0a                	mov    %ecx,(%edx)
  801d78:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d7f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d82:	01 c2                	add    %eax,%edx
  801d84:	8b 45 08             	mov    0x8(%ebp),%eax
  801d87:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d89:	eb 03                	jmp    801d8e <strsplit+0x8f>
			string++;
  801d8b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d91:	8a 00                	mov    (%eax),%al
  801d93:	84 c0                	test   %al,%al
  801d95:	74 8b                	je     801d22 <strsplit+0x23>
  801d97:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9a:	8a 00                	mov    (%eax),%al
  801d9c:	0f be c0             	movsbl %al,%eax
  801d9f:	50                   	push   %eax
  801da0:	ff 75 0c             	pushl  0xc(%ebp)
  801da3:	e8 25 fa ff ff       	call   8017cd <strchr>
  801da8:	83 c4 08             	add    $0x8,%esp
  801dab:	85 c0                	test   %eax,%eax
  801dad:	74 dc                	je     801d8b <strsplit+0x8c>
			string++;
	}
  801daf:	e9 6e ff ff ff       	jmp    801d22 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801db4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801db5:	8b 45 14             	mov    0x14(%ebp),%eax
  801db8:	8b 00                	mov    (%eax),%eax
  801dba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dc1:	8b 45 10             	mov    0x10(%ebp),%eax
  801dc4:	01 d0                	add    %edx,%eax
  801dc6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801dcc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
  801dd6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801ddf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801de6:	eb 4a                	jmp    801e32 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801de8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801deb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dee:	01 c2                	add    %eax,%edx
  801df0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df6:	01 c8                	add    %ecx,%eax
  801df8:	8a 00                	mov    (%eax),%al
  801dfa:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801dfc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e02:	01 d0                	add    %edx,%eax
  801e04:	8a 00                	mov    (%eax),%al
  801e06:	3c 40                	cmp    $0x40,%al
  801e08:	7e 25                	jle    801e2f <str2lower+0x5c>
  801e0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e10:	01 d0                	add    %edx,%eax
  801e12:	8a 00                	mov    (%eax),%al
  801e14:	3c 5a                	cmp    $0x5a,%al
  801e16:	7f 17                	jg     801e2f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e18:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1e:	01 d0                	add    %edx,%eax
  801e20:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e23:	8b 55 08             	mov    0x8(%ebp),%edx
  801e26:	01 ca                	add    %ecx,%edx
  801e28:	8a 12                	mov    (%edx),%dl
  801e2a:	83 c2 20             	add    $0x20,%edx
  801e2d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e2f:	ff 45 fc             	incl   -0x4(%ebp)
  801e32:	ff 75 0c             	pushl  0xc(%ebp)
  801e35:	e8 01 f8 ff ff       	call   80163b <strlen>
  801e3a:	83 c4 04             	add    $0x4,%esp
  801e3d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e40:	7f a6                	jg     801de8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e42:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e45:	c9                   	leave  
  801e46:	c3                   	ret    

00801e47 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e47:	55                   	push   %ebp
  801e48:	89 e5                	mov    %esp,%ebp
  801e4a:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e4d:	a1 10 50 80 00       	mov    0x805010,%eax
  801e52:	85 c0                	test   %eax,%eax
  801e54:	74 2d                	je     801e83 <uheap_init+0x3c>
	{
		buddy_init();
  801e56:	e8 42 0c 00 00       	call   802a9d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e5b:	e8 ec 0a 00 00       	call   80294c <sys_get_uheap_strategy>
  801e60:	a3 b8 50 98 00       	mov    %eax,0x9850b8
		uheapPageAllocStart = USER_HEAP_START;
  801e65:	c7 05 a0 51 a0 00 00 	movl   $0x80000000,0xa051a0
  801e6c:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e6f:	c7 05 d4 50 a0 00 00 	movl   $0x80000000,0xa050d4
  801e76:	00 00 80 
		__firstTimeFlag = 0;
  801e79:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801e80:	00 00 00 
	}
}
  801e83:	90                   	nop
  801e84:	c9                   	leave  
  801e85:	c3                   	ret    

00801e86 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e86:	55                   	push   %ebp
  801e87:	89 e5                	mov    %esp,%ebp
  801e89:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e95:	05 00 00 00 80       	add    $0x80000000,%eax
  801e9a:	c1 e8 0c             	shr    $0xc,%eax
  801e9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ea0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ea3:	c9                   	leave  
  801ea4:	c3                   	ret    

00801ea5 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ea5:	55                   	push   %ebp
  801ea6:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eab:	05 00 00 08 00       	add    $0x80000,%eax
  801eb0:	c1 e0 0c             	shl    $0xc,%eax
}
  801eb3:	5d                   	pop    %ebp
  801eb4:	c3                   	ret    

00801eb5 <uremgap>:

void uremgap(uint32 curgap)
{
  801eb5:	55                   	push   %ebp
  801eb6:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebb:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801ec2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ec7:	74 1d                	je     801ee6 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecc:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801ed3:	8b 55 08             	mov    0x8(%ebp),%edx
  801ed6:	8b 14 95 a0 50 90 00 	mov    0x9050a0(,%edx,4),%edx
  801edd:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)
  801ee4:	eb 0f                	jmp    801ef5 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee9:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801ef0:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef8:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801eff:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f04:	74 1d                	je     801f23 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f06:	8b 45 08             	mov    0x8(%ebp),%eax
  801f09:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801f10:	8b 55 08             	mov    0x8(%ebp),%edx
  801f13:	8b 14 95 80 50 88 00 	mov    0x885080(,%edx,4),%edx
  801f1a:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
  801f21:	eb 0f                	jmp    801f32 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801f2d:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f32:	8b 45 08             	mov    0x8(%ebp),%eax
  801f35:	c7 04 85 80 50 88 00 	movl   $0xa0000000,0x885080(,%eax,4)
  801f3c:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	c7 04 85 a0 50 90 00 	movl   $0xa0000000,0x9050a0(,%eax,4)
  801f4a:	00 00 00 a0 
}
  801f4e:	90                   	nop
  801f4f:	5d                   	pop    %ebp
  801f50:	c3                   	ret    

00801f51 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f51:	55                   	push   %ebp
  801f52:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f54:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f57:	8b 55 08             	mov    0x8(%ebp),%edx
  801f5a:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f61:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f68:	75 1a                	jne    801f84 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f6a:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f73:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
        UFirstGap = curgap;
  801f7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7d:	a3 08 50 80 00       	mov    %eax,0x805008
  801f82:	eb 21                	jmp    801fa5 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f84:	8b 45 08             	mov    0x8(%ebp),%eax
  801f87:	8b 14 85 80 50 88 00 	mov    0x885080(,%eax,4),%edx
  801f8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f91:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
        unext[idxafter] = curgap;
  801f98:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9e:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fa5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa8:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801faf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fb4:	74 16                	je     801fcc <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb9:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801fc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc3:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801fca:	eb 08                	jmp    801fd4 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fcf:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801fd4:	90                   	nop
  801fd5:	5d                   	pop    %ebp
  801fd6:	c3                   	ret    

00801fd7 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
  801fda:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801fdd:	83 ec 0c             	sub    $0xc,%esp
  801fe0:	68 00 10 00 00       	push   $0x1000
  801fe5:	e8 6a 00 00 00       	call   802054 <malloc>
  801fea:	83 c4 10             	add    $0x10,%esp
  801fed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ff0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ff4:	75 07                	jne    801ffd <create_buddy_space+0x26>
  801ff6:	b8 00 00 00 00       	mov    $0x0,%eax
  801ffb:	eb 22                	jmp    80201f <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801ffd:	83 ec 0c             	sub    $0xc,%esp
  802000:	ff 75 f4             	pushl  -0xc(%ebp)
  802003:	e8 7e fe ff ff       	call   801e86 <ugetindex>
  802008:	83 c4 10             	add    $0x10,%esp
  80200b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80200e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802011:	c7 04 85 c0 50 98 00 	movl   $0x1,0x9850c0(,%eax,4)
  802018:	01 00 00 00 
	return va;
  80201c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
  802024:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802027:	ff 75 08             	pushl  0x8(%ebp)
  80202a:	e8 57 fe ff ff       	call   801e86 <ugetindex>
  80202f:	83 c4 04             	add    $0x4,%esp
  802032:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802035:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802038:	c7 04 85 c0 50 98 00 	movl   $0x0,0x9850c0(,%eax,4)
  80203f:	00 00 00 00 
	free(va);
  802043:	83 ec 0c             	sub    $0xc,%esp
  802046:	ff 75 08             	pushl  0x8(%ebp)
  802049:	e8 4c 02 00 00       	call   80229a <free>
  80204e:	83 c4 10             	add    $0x10,%esp
}
  802051:	90                   	nop
  802052:	c9                   	leave  
  802053:	c3                   	ret    

00802054 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802054:	55                   	push   %ebp
  802055:	89 e5                	mov    %esp,%ebp
  802057:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80205a:	e8 e8 fd ff ff       	call   801e47 <uheap_init>
	if (size == 0) return NULL ;
  80205f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802063:	75 0a                	jne    80206f <malloc+0x1b>
  802065:	b8 00 00 00 00       	mov    $0x0,%eax
  80206a:	e9 29 02 00 00       	jmp    802298 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80206f:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802076:	77 13                	ja     80208b <malloc+0x37>
  802078:	83 ec 0c             	sub    $0xc,%esp
  80207b:	ff 75 08             	pushl  0x8(%ebp)
  80207e:	e8 d4 0a 00 00       	call   802b57 <alloc_block>
  802083:	83 c4 10             	add    $0x10,%esp
  802086:	e9 0d 02 00 00       	jmp    802298 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80208b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802092:	76 0a                	jbe    80209e <malloc+0x4a>
  802094:	b8 00 00 00 00       	mov    $0x0,%eax
  802099:	e9 fa 01 00 00       	jmp    802298 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80209e:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8020a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ab:	01 d0                	add    %edx,%eax
  8020ad:	48                   	dec    %eax
  8020ae:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b4:	ba 00 00 00 00       	mov    $0x0,%edx
  8020b9:	f7 75 ec             	divl   -0x14(%ebp)
  8020bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bf:	29 d0                	sub    %edx,%eax
  8020c1:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8020c4:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020cb:	a1 08 50 80 00       	mov    0x805008,%eax
  8020d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020d3:	eb 4b                	jmp    802120 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8020d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d8:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8020df:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020e2:	75 08                	jne    8020ec <malloc+0x98>
			mx = cur;
  8020e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020ea:	eb 3d                	jmp    802129 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020ec:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020f3:	74 18                	je     80210d <malloc+0xb9>
  8020f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f8:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  8020ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802102:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802109:	39 c2                	cmp    %eax,%edx
  80210b:	73 06                	jae    802113 <malloc+0xbf>
  80210d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802110:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802113:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802116:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  80211d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802120:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802127:	75 ac                	jne    8020d5 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802129:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802130:	0f 84 a3 00 00 00    	je     8021d9 <malloc+0x185>
  802136:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802139:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802140:	3b 45 08             	cmp    0x8(%ebp),%eax
  802143:	0f 86 90 00 00 00    	jbe    8021d9 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802149:	83 ec 0c             	sub    $0xc,%esp
  80214c:	ff 75 f0             	pushl  -0x10(%ebp)
  80214f:	e8 51 fd ff ff       	call   801ea5 <ugetaddr>
  802154:	83 c4 10             	add    $0x10,%esp
  802157:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80215a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215d:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802164:	2b 45 08             	sub    0x8(%ebp),%eax
  802167:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80216a:	8b 45 08             	mov    0x8(%ebp),%eax
  80216d:	c1 e8 0c             	shr    $0xc,%eax
  802170:	89 c2                	mov    %eax,%edx
  802172:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802175:	01 d0                	add    %edx,%eax
  802177:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80217a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217d:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  802184:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802187:	83 ec 0c             	sub    $0xc,%esp
  80218a:	ff 75 f0             	pushl  -0x10(%ebp)
  80218d:	e8 23 fd ff ff       	call   801eb5 <uremgap>
  802192:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802195:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802198:	8b 55 08             	mov    0x8(%ebp),%edx
  80219b:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		usz[newadd] = newsz;
  8021a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021a8:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		uaddgap(prv, newadd);
  8021af:	83 ec 08             	sub    $0x8,%esp
  8021b2:	ff 75 dc             	pushl  -0x24(%ebp)
  8021b5:	ff 75 d8             	pushl  -0x28(%ebp)
  8021b8:	e8 94 fd ff ff       	call   801f51 <uaddgap>
  8021bd:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021c0:	83 ec 08             	sub    $0x8,%esp
  8021c3:	ff 75 08             	pushl  0x8(%ebp)
  8021c6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021c9:	e8 b3 08 00 00       	call   802a81 <sys_allocate_user_mem>
  8021ce:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021d4:	e9 bf 00 00 00       	jmp    802298 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021d9:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021e0:	74 51                	je     802233 <malloc+0x1df>
  8021e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e5:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8021ec:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021ef:	75 42                	jne    802233 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021f1:	83 ec 0c             	sub    $0xc,%esp
  8021f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8021f7:	e8 a9 fc ff ff       	call   801ea5 <ugetaddr>
  8021fc:	83 c4 10             	add    $0x10,%esp
  8021ff:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802202:	83 ec 0c             	sub    $0xc,%esp
  802205:	ff 75 f0             	pushl  -0x10(%ebp)
  802208:	e8 a8 fc ff ff       	call   801eb5 <uremgap>
  80220d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802210:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802213:	8b 55 08             	mov    0x8(%ebp),%edx
  802216:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80221d:	83 ec 08             	sub    $0x8,%esp
  802220:	ff 75 08             	pushl  0x8(%ebp)
  802223:	ff 75 d4             	pushl  -0x2c(%ebp)
  802226:	e8 56 08 00 00       	call   802a81 <sys_allocate_user_mem>
  80222b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80222e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802231:	eb 65                	jmp    802298 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802233:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  802238:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80223d:	29 c2                	sub    %eax,%edx
  80223f:	89 d0                	mov    %edx,%eax
  802241:	3b 45 08             	cmp    0x8(%ebp),%eax
  802244:	73 07                	jae    80224d <malloc+0x1f9>
  802246:	b8 00 00 00 00       	mov    $0x0,%eax
  80224b:	eb 4b                	jmp    802298 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80224d:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  802252:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802255:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802258:	83 ec 0c             	sub    $0xc,%esp
  80225b:	50                   	push   %eax
  80225c:	e8 25 fc ff ff       	call   801e86 <ugetindex>
  802261:	83 c4 10             	add    $0x10,%esp
  802264:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802267:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80226a:	8b 55 08             	mov    0x8(%ebp),%edx
  80226d:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		uheapPageAllocBreak += size;
  802274:	8b 15 d4 50 a0 00    	mov    0xa050d4,%edx
  80227a:	8b 45 08             	mov    0x8(%ebp),%eax
  80227d:	01 d0                	add    %edx,%eax
  80227f:	a3 d4 50 a0 00       	mov    %eax,0xa050d4
		sys_allocate_user_mem(ret, size);
  802284:	83 ec 08             	sub    $0x8,%esp
  802287:	ff 75 08             	pushl  0x8(%ebp)
  80228a:	ff 75 d0             	pushl  -0x30(%ebp)
  80228d:	e8 ef 07 00 00       	call   802a81 <sys_allocate_user_mem>
  802292:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802295:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802298:	c9                   	leave  
  802299:	c3                   	ret    

0080229a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80229a:	55                   	push   %ebp
  80229b:	89 e5                	mov    %esp,%ebp
  80229d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022a9:	85 c0                	test   %eax,%eax
  8022ab:	0f 89 fd 01 00 00    	jns    8024ae <free+0x214>
  8022b1:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  8022b6:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022b9:	0f 83 ef 01 00 00    	jae    8024ae <free+0x214>
  8022bf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022c3:	0f 84 e5 01 00 00    	je     8024ae <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022cc:	50                   	push   %eax
  8022cd:	e8 b4 fb ff ff       	call   801e86 <ugetindex>
  8022d2:	83 c4 04             	add    $0x4,%esp
  8022d5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022db:	8b 04 85 c0 50 98 00 	mov    0x9850c0(,%eax,4),%eax
  8022e2:	85 c0                	test   %eax,%eax
  8022e4:	74 13                	je     8022f9 <free+0x5f>
		free_block(virtual_address);
  8022e6:	83 ec 0c             	sub    $0xc,%esp
  8022e9:	ff 75 08             	pushl  0x8(%ebp)
  8022ec:	e8 1c 0d 00 00       	call   80300d <free_block>
  8022f1:	83 c4 10             	add    $0x10,%esp
		return;
  8022f4:	e9 b9 01 00 00       	jmp    8024b2 <free+0x218>
	}
	uint32 size = usz[index];
  8022f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022fc:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802303:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802306:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802309:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80230c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802313:	a1 08 50 80 00       	mov    0x805008,%eax
  802318:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80231b:	eb 1b                	jmp    802338 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80231d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802320:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802323:	73 1e                	jae    802343 <free+0xa9>
  802325:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802328:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80232b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232e:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  802335:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802338:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80233f:	75 dc                	jne    80231d <free+0x83>
  802341:	eb 01                	jmp    802344 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802343:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802344:	83 ec 08             	sub    $0x8,%esp
  802347:	ff 75 e0             	pushl  -0x20(%ebp)
  80234a:	ff 75 f0             	pushl  -0x10(%ebp)
  80234d:	e8 ff fb ff ff       	call   801f51 <uaddgap>
  802352:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802355:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802358:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  80235f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802362:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802365:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  80236c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80236f:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802376:	74 55                	je     8023cd <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802378:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80237b:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802382:	c1 e8 0c             	shr    $0xc,%eax
  802385:	89 c2                	mov    %eax,%edx
  802387:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80238a:	01 d0                	add    %edx,%eax
  80238c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80238f:	75 3c                	jne    8023cd <free+0x133>
			usz[cur] += usz[nxt];
  802391:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802394:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  80239b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80239e:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8023a5:	01 c2                	add    %eax,%edx
  8023a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023aa:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
			usz[nxt] = 0;
  8023b1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023b4:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  8023bb:	00 00 00 00 
			uremgap(nxt);
  8023bf:	83 ec 0c             	sub    $0xc,%esp
  8023c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8023c5:	e8 eb fa ff ff       	call   801eb5 <uremgap>
  8023ca:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023cd:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023d4:	74 5b                	je     802431 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023d9:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8023e0:	c1 e8 0c             	shr    $0xc,%eax
  8023e3:	89 c2                	mov    %eax,%edx
  8023e5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e8:	01 d0                	add    %edx,%eax
  8023ea:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023ed:	75 42                	jne    802431 <free+0x197>
			usz[prv] += usz[cur];
  8023ef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f2:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  8023f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fc:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802403:	01 c2                	add    %eax,%edx
  802405:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802408:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
			usz[cur] = 0;
  80240f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802412:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  802419:	00 00 00 00 
			uremgap(cur);
  80241d:	83 ec 0c             	sub    $0xc,%esp
  802420:	ff 75 e0             	pushl  -0x20(%ebp)
  802423:	e8 8d fa ff ff       	call   801eb5 <uremgap>
  802428:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80242b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80242e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802431:	83 ec 08             	sub    $0x8,%esp
  802434:	ff 75 e4             	pushl  -0x1c(%ebp)
  802437:	ff 75 ec             	pushl  -0x14(%ebp)
  80243a:	e8 26 06 00 00       	call   802a65 <sys_free_user_mem>
  80243f:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802442:	eb 5c                	jmp    8024a0 <free+0x206>
		uint32 tmp = ULastGap;
  802444:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802449:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80244c:	83 ec 0c             	sub    $0xc,%esp
  80244f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802452:	e8 4e fa ff ff       	call   801ea5 <ugetaddr>
  802457:	83 c4 10             	add    $0x10,%esp
  80245a:	89 c2                	mov    %eax,%edx
  80245c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80245f:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802466:	01 c2                	add    %eax,%edx
  802468:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  80246d:	39 c2                	cmp    %eax,%edx
  80246f:	75 40                	jne    8024b1 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802471:	83 ec 0c             	sub    $0xc,%esp
  802474:	ff 75 d4             	pushl  -0x2c(%ebp)
  802477:	e8 29 fa ff ff       	call   801ea5 <ugetaddr>
  80247c:	83 c4 10             	add    $0x10,%esp
  80247f:	a3 d4 50 a0 00       	mov    %eax,0xa050d4
		uremgap(tmp);
  802484:	83 ec 0c             	sub    $0xc,%esp
  802487:	ff 75 d4             	pushl  -0x2c(%ebp)
  80248a:	e8 26 fa ff ff       	call   801eb5 <uremgap>
  80248f:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802492:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802495:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  80249c:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024a0:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024a5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024aa:	75 98                	jne    802444 <free+0x1aa>
  8024ac:	eb 04                	jmp    8024b2 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024ae:	90                   	nop
  8024af:	eb 01                	jmp    8024b2 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024b1:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
  8024b7:	83 ec 18             	sub    $0x18,%esp
  8024ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8024bd:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c0:	e8 82 f9 ff ff       	call   801e47 <uheap_init>
	if (size == 0) return NULL ;
  8024c5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024c9:	75 07                	jne    8024d2 <smalloc+0x1e>
  8024cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8024d0:	eb 17                	jmp    8024e9 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8024d2:	83 ec 04             	sub    $0x4,%esp
  8024d5:	68 fc 3d 80 00       	push   $0x803dfc
  8024da:	68 e4 00 00 00       	push   $0xe4
  8024df:	68 22 3e 80 00       	push   $0x803e22
  8024e4:	e8 60 0d 00 00       	call   803249 <_panic>
}
  8024e9:	c9                   	leave  
  8024ea:	c3                   	ret    

008024eb <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8024eb:	55                   	push   %ebp
  8024ec:	89 e5                	mov    %esp,%ebp
  8024ee:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024f1:	e8 51 f9 ff ff       	call   801e47 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8024f6:	83 ec 04             	sub    $0x4,%esp
  8024f9:	68 30 3e 80 00       	push   $0x803e30
  8024fe:	68 f4 00 00 00       	push   $0xf4
  802503:	68 22 3e 80 00       	push   $0x803e22
  802508:	e8 3c 0d 00 00       	call   803249 <_panic>

0080250d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80250d:	55                   	push   %ebp
  80250e:	89 e5                	mov    %esp,%ebp
  802510:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802513:	83 ec 04             	sub    $0x4,%esp
  802516:	68 54 3e 80 00       	push   $0x803e54
  80251b:	68 03 01 00 00       	push   $0x103
  802520:	68 22 3e 80 00       	push   $0x803e22
  802525:	e8 1f 0d 00 00       	call   803249 <_panic>

0080252a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80252a:	55                   	push   %ebp
  80252b:	89 e5                	mov    %esp,%ebp
  80252d:	57                   	push   %edi
  80252e:	56                   	push   %esi
  80252f:	53                   	push   %ebx
  802530:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802533:	8b 45 08             	mov    0x8(%ebp),%eax
  802536:	8b 55 0c             	mov    0xc(%ebp),%edx
  802539:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80253c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80253f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802542:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802545:	cd 30                	int    $0x30
  802547:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80254a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80254d:	83 c4 10             	add    $0x10,%esp
  802550:	5b                   	pop    %ebx
  802551:	5e                   	pop    %esi
  802552:	5f                   	pop    %edi
  802553:	5d                   	pop    %ebp
  802554:	c3                   	ret    

00802555 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802555:	55                   	push   %ebp
  802556:	89 e5                	mov    %esp,%ebp
  802558:	83 ec 04             	sub    $0x4,%esp
  80255b:	8b 45 10             	mov    0x10(%ebp),%eax
  80255e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802561:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802564:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802568:	8b 45 08             	mov    0x8(%ebp),%eax
  80256b:	6a 00                	push   $0x0
  80256d:	51                   	push   %ecx
  80256e:	52                   	push   %edx
  80256f:	ff 75 0c             	pushl  0xc(%ebp)
  802572:	50                   	push   %eax
  802573:	6a 00                	push   $0x0
  802575:	e8 b0 ff ff ff       	call   80252a <syscall>
  80257a:	83 c4 18             	add    $0x18,%esp
}
  80257d:	90                   	nop
  80257e:	c9                   	leave  
  80257f:	c3                   	ret    

00802580 <sys_cgetc>:

int
sys_cgetc(void)
{
  802580:	55                   	push   %ebp
  802581:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 00                	push   $0x0
  802589:	6a 00                	push   $0x0
  80258b:	6a 00                	push   $0x0
  80258d:	6a 02                	push   $0x2
  80258f:	e8 96 ff ff ff       	call   80252a <syscall>
  802594:	83 c4 18             	add    $0x18,%esp
}
  802597:	c9                   	leave  
  802598:	c3                   	ret    

00802599 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802599:	55                   	push   %ebp
  80259a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 00                	push   $0x0
  8025a2:	6a 00                	push   $0x0
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 03                	push   $0x3
  8025a8:	e8 7d ff ff ff       	call   80252a <syscall>
  8025ad:	83 c4 18             	add    $0x18,%esp
}
  8025b0:	90                   	nop
  8025b1:	c9                   	leave  
  8025b2:	c3                   	ret    

008025b3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8025b3:	55                   	push   %ebp
  8025b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8025b6:	6a 00                	push   $0x0
  8025b8:	6a 00                	push   $0x0
  8025ba:	6a 00                	push   $0x0
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 04                	push   $0x4
  8025c2:	e8 63 ff ff ff       	call   80252a <syscall>
  8025c7:	83 c4 18             	add    $0x18,%esp
}
  8025ca:	90                   	nop
  8025cb:	c9                   	leave  
  8025cc:	c3                   	ret    

008025cd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8025cd:	55                   	push   %ebp
  8025ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8025d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	52                   	push   %edx
  8025dd:	50                   	push   %eax
  8025de:	6a 08                	push   $0x8
  8025e0:	e8 45 ff ff ff       	call   80252a <syscall>
  8025e5:	83 c4 18             	add    $0x18,%esp
}
  8025e8:	c9                   	leave  
  8025e9:	c3                   	ret    

008025ea <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
  8025ed:	56                   	push   %esi
  8025ee:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025ef:	8b 75 18             	mov    0x18(%ebp),%esi
  8025f2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025f5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fe:	56                   	push   %esi
  8025ff:	53                   	push   %ebx
  802600:	51                   	push   %ecx
  802601:	52                   	push   %edx
  802602:	50                   	push   %eax
  802603:	6a 09                	push   $0x9
  802605:	e8 20 ff ff ff       	call   80252a <syscall>
  80260a:	83 c4 18             	add    $0x18,%esp
}
  80260d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802610:	5b                   	pop    %ebx
  802611:	5e                   	pop    %esi
  802612:	5d                   	pop    %ebp
  802613:	c3                   	ret    

00802614 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802614:	55                   	push   %ebp
  802615:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802617:	6a 00                	push   $0x0
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	ff 75 08             	pushl  0x8(%ebp)
  802622:	6a 0a                	push   $0xa
  802624:	e8 01 ff ff ff       	call   80252a <syscall>
  802629:	83 c4 18             	add    $0x18,%esp
}
  80262c:	c9                   	leave  
  80262d:	c3                   	ret    

0080262e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80262e:	55                   	push   %ebp
  80262f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	ff 75 0c             	pushl  0xc(%ebp)
  80263a:	ff 75 08             	pushl  0x8(%ebp)
  80263d:	6a 0b                	push   $0xb
  80263f:	e8 e6 fe ff ff       	call   80252a <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
}
  802647:	c9                   	leave  
  802648:	c3                   	ret    

00802649 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802649:	55                   	push   %ebp
  80264a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 00                	push   $0x0
  802656:	6a 0c                	push   $0xc
  802658:	e8 cd fe ff ff       	call   80252a <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802665:	6a 00                	push   $0x0
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 0d                	push   $0xd
  802671:	e8 b4 fe ff ff       	call   80252a <syscall>
  802676:	83 c4 18             	add    $0x18,%esp
}
  802679:	c9                   	leave  
  80267a:	c3                   	ret    

0080267b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80267b:	55                   	push   %ebp
  80267c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	6a 00                	push   $0x0
  802684:	6a 00                	push   $0x0
  802686:	6a 00                	push   $0x0
  802688:	6a 0e                	push   $0xe
  80268a:	e8 9b fe ff ff       	call   80252a <syscall>
  80268f:	83 c4 18             	add    $0x18,%esp
}
  802692:	c9                   	leave  
  802693:	c3                   	ret    

00802694 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802694:	55                   	push   %ebp
  802695:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802697:	6a 00                	push   $0x0
  802699:	6a 00                	push   $0x0
  80269b:	6a 00                	push   $0x0
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 0f                	push   $0xf
  8026a3:	e8 82 fe ff ff       	call   80252a <syscall>
  8026a8:	83 c4 18             	add    $0x18,%esp
}
  8026ab:	c9                   	leave  
  8026ac:	c3                   	ret    

008026ad <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8026ad:	55                   	push   %ebp
  8026ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8026b0:	6a 00                	push   $0x0
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	ff 75 08             	pushl  0x8(%ebp)
  8026bb:	6a 10                	push   $0x10
  8026bd:	e8 68 fe ff ff       	call   80252a <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 11                	push   $0x11
  8026d6:	e8 4f fe ff ff       	call   80252a <syscall>
  8026db:	83 c4 18             	add    $0x18,%esp
}
  8026de:	90                   	nop
  8026df:	c9                   	leave  
  8026e0:	c3                   	ret    

008026e1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8026e1:	55                   	push   %ebp
  8026e2:	89 e5                	mov    %esp,%ebp
  8026e4:	83 ec 04             	sub    $0x4,%esp
  8026e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026ed:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	50                   	push   %eax
  8026fa:	6a 01                	push   $0x1
  8026fc:	e8 29 fe ff ff       	call   80252a <syscall>
  802701:	83 c4 18             	add    $0x18,%esp
}
  802704:	90                   	nop
  802705:	c9                   	leave  
  802706:	c3                   	ret    

00802707 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802707:	55                   	push   %ebp
  802708:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 14                	push   $0x14
  802716:	e8 0f fe ff ff       	call   80252a <syscall>
  80271b:	83 c4 18             	add    $0x18,%esp
}
  80271e:	90                   	nop
  80271f:	c9                   	leave  
  802720:	c3                   	ret    

00802721 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802721:	55                   	push   %ebp
  802722:	89 e5                	mov    %esp,%ebp
  802724:	83 ec 04             	sub    $0x4,%esp
  802727:	8b 45 10             	mov    0x10(%ebp),%eax
  80272a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80272d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802730:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802734:	8b 45 08             	mov    0x8(%ebp),%eax
  802737:	6a 00                	push   $0x0
  802739:	51                   	push   %ecx
  80273a:	52                   	push   %edx
  80273b:	ff 75 0c             	pushl  0xc(%ebp)
  80273e:	50                   	push   %eax
  80273f:	6a 15                	push   $0x15
  802741:	e8 e4 fd ff ff       	call   80252a <syscall>
  802746:	83 c4 18             	add    $0x18,%esp
}
  802749:	c9                   	leave  
  80274a:	c3                   	ret    

0080274b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80274b:	55                   	push   %ebp
  80274c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80274e:	8b 55 10             	mov    0x10(%ebp),%edx
  802751:	8b 45 0c             	mov    0xc(%ebp),%eax
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	52                   	push   %edx
  802759:	50                   	push   %eax
  80275a:	ff 75 08             	pushl  0x8(%ebp)
  80275d:	6a 16                	push   $0x16
  80275f:	e8 c6 fd ff ff       	call   80252a <syscall>
  802764:	83 c4 18             	add    $0x18,%esp
}
  802767:	c9                   	leave  
  802768:	c3                   	ret    

00802769 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802769:	55                   	push   %ebp
  80276a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80276c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80276f:	8b 45 08             	mov    0x8(%ebp),%eax
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	6a 00                	push   $0x0
  802778:	52                   	push   %edx
  802779:	50                   	push   %eax
  80277a:	6a 17                	push   $0x17
  80277c:	e8 a9 fd ff ff       	call   80252a <syscall>
  802781:	83 c4 18             	add    $0x18,%esp
}
  802784:	c9                   	leave  
  802785:	c3                   	ret    

00802786 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802786:	55                   	push   %ebp
  802787:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802789:	8b 55 0c             	mov    0xc(%ebp),%edx
  80278c:	8b 45 08             	mov    0x8(%ebp),%eax
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	52                   	push   %edx
  802796:	50                   	push   %eax
  802797:	6a 18                	push   $0x18
  802799:	e8 8c fd ff ff       	call   80252a <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
}
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8027a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a9:	6a 00                	push   $0x0
  8027ab:	ff 75 14             	pushl  0x14(%ebp)
  8027ae:	ff 75 10             	pushl  0x10(%ebp)
  8027b1:	ff 75 0c             	pushl  0xc(%ebp)
  8027b4:	50                   	push   %eax
  8027b5:	6a 19                	push   $0x19
  8027b7:	e8 6e fd ff ff       	call   80252a <syscall>
  8027bc:	83 c4 18             	add    $0x18,%esp
}
  8027bf:	c9                   	leave  
  8027c0:	c3                   	ret    

008027c1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8027c1:	55                   	push   %ebp
  8027c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8027c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	50                   	push   %eax
  8027d0:	6a 1a                	push   $0x1a
  8027d2:	e8 53 fd ff ff       	call   80252a <syscall>
  8027d7:	83 c4 18             	add    $0x18,%esp
}
  8027da:	90                   	nop
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8027e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	50                   	push   %eax
  8027ec:	6a 1b                	push   $0x1b
  8027ee:	e8 37 fd ff ff       	call   80252a <syscall>
  8027f3:	83 c4 18             	add    $0x18,%esp
}
  8027f6:	c9                   	leave  
  8027f7:	c3                   	ret    

008027f8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027f8:	55                   	push   %ebp
  8027f9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 05                	push   $0x5
  802807:	e8 1e fd ff ff       	call   80252a <syscall>
  80280c:	83 c4 18             	add    $0x18,%esp
}
  80280f:	c9                   	leave  
  802810:	c3                   	ret    

00802811 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802811:	55                   	push   %ebp
  802812:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	6a 06                	push   $0x6
  802820:	e8 05 fd ff ff       	call   80252a <syscall>
  802825:	83 c4 18             	add    $0x18,%esp
}
  802828:	c9                   	leave  
  802829:	c3                   	ret    

0080282a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80282a:	55                   	push   %ebp
  80282b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	6a 07                	push   $0x7
  802839:	e8 ec fc ff ff       	call   80252a <syscall>
  80283e:	83 c4 18             	add    $0x18,%esp
}
  802841:	c9                   	leave  
  802842:	c3                   	ret    

00802843 <sys_exit_env>:


void sys_exit_env(void)
{
  802843:	55                   	push   %ebp
  802844:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802846:	6a 00                	push   $0x0
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 1c                	push   $0x1c
  802852:	e8 d3 fc ff ff       	call   80252a <syscall>
  802857:	83 c4 18             	add    $0x18,%esp
}
  80285a:	90                   	nop
  80285b:	c9                   	leave  
  80285c:	c3                   	ret    

0080285d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80285d:	55                   	push   %ebp
  80285e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802860:	6a 00                	push   $0x0
  802862:	6a 00                	push   $0x0
  802864:	ff 75 10             	pushl  0x10(%ebp)
  802867:	ff 75 0c             	pushl  0xc(%ebp)
  80286a:	ff 75 08             	pushl  0x8(%ebp)
  80286d:	6a 13                	push   $0x13
  80286f:	e8 b6 fc ff ff       	call   80252a <syscall>
  802874:	83 c4 18             	add    $0x18,%esp
	return ;
  802877:	90                   	nop
}
  802878:	c9                   	leave  
  802879:	c3                   	ret    

0080287a <sys_rcr2>:
uint32 sys_rcr2()
{
  80287a:	55                   	push   %ebp
  80287b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	6a 1e                	push   $0x1e
  802889:	e8 9c fc ff ff       	call   80252a <syscall>
  80288e:	83 c4 18             	add    $0x18,%esp
}
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
  802896:	83 ec 04             	sub    $0x4,%esp
  802899:	8b 45 08             	mov    0x8(%ebp),%eax
  80289c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80289f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8028a3:	6a 00                	push   $0x0
  8028a5:	6a 00                	push   $0x0
  8028a7:	6a 00                	push   $0x0
  8028a9:	6a 00                	push   $0x0
  8028ab:	50                   	push   %eax
  8028ac:	6a 1f                	push   $0x1f
  8028ae:	e8 77 fc ff ff       	call   80252a <syscall>
  8028b3:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b6:	90                   	nop
}
  8028b7:	c9                   	leave  
  8028b8:	c3                   	ret    

008028b9 <rsttst>:
void rsttst()
{
  8028b9:	55                   	push   %ebp
  8028ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	6a 00                	push   $0x0
  8028c2:	6a 00                	push   $0x0
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 21                	push   $0x21
  8028c8:	e8 5d fc ff ff       	call   80252a <syscall>
  8028cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8028d0:	90                   	nop
}
  8028d1:	c9                   	leave  
  8028d2:	c3                   	ret    

008028d3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8028d3:	55                   	push   %ebp
  8028d4:	89 e5                	mov    %esp,%ebp
  8028d6:	83 ec 04             	sub    $0x4,%esp
  8028d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8028dc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8028df:	8b 55 18             	mov    0x18(%ebp),%edx
  8028e2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028e6:	52                   	push   %edx
  8028e7:	50                   	push   %eax
  8028e8:	ff 75 10             	pushl  0x10(%ebp)
  8028eb:	ff 75 0c             	pushl  0xc(%ebp)
  8028ee:	ff 75 08             	pushl  0x8(%ebp)
  8028f1:	6a 20                	push   $0x20
  8028f3:	e8 32 fc ff ff       	call   80252a <syscall>
  8028f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8028fb:	90                   	nop
}
  8028fc:	c9                   	leave  
  8028fd:	c3                   	ret    

008028fe <chktst>:
void chktst(uint32 n)
{
  8028fe:	55                   	push   %ebp
  8028ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	ff 75 08             	pushl  0x8(%ebp)
  80290c:	6a 22                	push   $0x22
  80290e:	e8 17 fc ff ff       	call   80252a <syscall>
  802913:	83 c4 18             	add    $0x18,%esp
	return ;
  802916:	90                   	nop
}
  802917:	c9                   	leave  
  802918:	c3                   	ret    

00802919 <inctst>:

void inctst()
{
  802919:	55                   	push   %ebp
  80291a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80291c:	6a 00                	push   $0x0
  80291e:	6a 00                	push   $0x0
  802920:	6a 00                	push   $0x0
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	6a 23                	push   $0x23
  802928:	e8 fd fb ff ff       	call   80252a <syscall>
  80292d:	83 c4 18             	add    $0x18,%esp
	return ;
  802930:	90                   	nop
}
  802931:	c9                   	leave  
  802932:	c3                   	ret    

00802933 <gettst>:
uint32 gettst()
{
  802933:	55                   	push   %ebp
  802934:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 00                	push   $0x0
  80293e:	6a 00                	push   $0x0
  802940:	6a 24                	push   $0x24
  802942:	e8 e3 fb ff ff       	call   80252a <syscall>
  802947:	83 c4 18             	add    $0x18,%esp
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	6a 25                	push   $0x25
  80295b:	e8 ca fb ff ff       	call   80252a <syscall>
  802960:	83 c4 18             	add    $0x18,%esp
  802963:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	return uheapPlaceStrategy ;
  802968:	a1 b8 50 98 00       	mov    0x9850b8,%eax
}
  80296d:	c9                   	leave  
  80296e:	c3                   	ret    

0080296f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80296f:	55                   	push   %ebp
  802970:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	6a 00                	push   $0x0
  802982:	ff 75 08             	pushl  0x8(%ebp)
  802985:	6a 26                	push   $0x26
  802987:	e8 9e fb ff ff       	call   80252a <syscall>
  80298c:	83 c4 18             	add    $0x18,%esp
	return ;
  80298f:	90                   	nop
}
  802990:	c9                   	leave  
  802991:	c3                   	ret    

00802992 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802992:	55                   	push   %ebp
  802993:	89 e5                	mov    %esp,%ebp
  802995:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802996:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802999:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80299c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80299f:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a2:	6a 00                	push   $0x0
  8029a4:	53                   	push   %ebx
  8029a5:	51                   	push   %ecx
  8029a6:	52                   	push   %edx
  8029a7:	50                   	push   %eax
  8029a8:	6a 27                	push   $0x27
  8029aa:	e8 7b fb ff ff       	call   80252a <syscall>
  8029af:	83 c4 18             	add    $0x18,%esp
}
  8029b2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8029b5:	c9                   	leave  
  8029b6:	c3                   	ret    

008029b7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8029b7:	55                   	push   %ebp
  8029b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8029ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 00                	push   $0x0
  8029c4:	6a 00                	push   $0x0
  8029c6:	52                   	push   %edx
  8029c7:	50                   	push   %eax
  8029c8:	6a 28                	push   $0x28
  8029ca:	e8 5b fb ff ff       	call   80252a <syscall>
  8029cf:	83 c4 18             	add    $0x18,%esp
}
  8029d2:	c9                   	leave  
  8029d3:	c3                   	ret    

008029d4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8029d4:	55                   	push   %ebp
  8029d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8029d7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e0:	6a 00                	push   $0x0
  8029e2:	51                   	push   %ecx
  8029e3:	ff 75 10             	pushl  0x10(%ebp)
  8029e6:	52                   	push   %edx
  8029e7:	50                   	push   %eax
  8029e8:	6a 29                	push   $0x29
  8029ea:	e8 3b fb ff ff       	call   80252a <syscall>
  8029ef:	83 c4 18             	add    $0x18,%esp
}
  8029f2:	c9                   	leave  
  8029f3:	c3                   	ret    

008029f4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029f4:	55                   	push   %ebp
  8029f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	ff 75 10             	pushl  0x10(%ebp)
  8029fe:	ff 75 0c             	pushl  0xc(%ebp)
  802a01:	ff 75 08             	pushl  0x8(%ebp)
  802a04:	6a 12                	push   $0x12
  802a06:	e8 1f fb ff ff       	call   80252a <syscall>
  802a0b:	83 c4 18             	add    $0x18,%esp
	return ;
  802a0e:	90                   	nop
}
  802a0f:	c9                   	leave  
  802a10:	c3                   	ret    

00802a11 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802a11:	55                   	push   %ebp
  802a12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802a14:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a17:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 00                	push   $0x0
  802a1e:	6a 00                	push   $0x0
  802a20:	52                   	push   %edx
  802a21:	50                   	push   %eax
  802a22:	6a 2a                	push   $0x2a
  802a24:	e8 01 fb ff ff       	call   80252a <syscall>
  802a29:	83 c4 18             	add    $0x18,%esp
	return;
  802a2c:	90                   	nop
}
  802a2d:	c9                   	leave  
  802a2e:	c3                   	ret    

00802a2f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802a2f:	55                   	push   %ebp
  802a30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802a32:	6a 00                	push   $0x0
  802a34:	6a 00                	push   $0x0
  802a36:	6a 00                	push   $0x0
  802a38:	6a 00                	push   $0x0
  802a3a:	6a 00                	push   $0x0
  802a3c:	6a 2b                	push   $0x2b
  802a3e:	e8 e7 fa ff ff       	call   80252a <syscall>
  802a43:	83 c4 18             	add    $0x18,%esp
}
  802a46:	c9                   	leave  
  802a47:	c3                   	ret    

00802a48 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a48:	55                   	push   %ebp
  802a49:	89 e5                	mov    %esp,%ebp
  802a4b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a4e:	83 ec 04             	sub    $0x4,%esp
  802a51:	68 78 3e 80 00       	push   $0x803e78
  802a56:	68 0a 01 00 00       	push   $0x10a
  802a5b:	68 88 3e 80 00       	push   $0x803e88
  802a60:	e8 e4 07 00 00       	call   803249 <_panic>

00802a65 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a65:	55                   	push   %ebp
  802a66:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a68:	6a 00                	push   $0x0
  802a6a:	6a 00                	push   $0x0
  802a6c:	6a 00                	push   $0x0
  802a6e:	ff 75 0c             	pushl  0xc(%ebp)
  802a71:	ff 75 08             	pushl  0x8(%ebp)
  802a74:	6a 33                	push   $0x33
  802a76:	e8 af fa ff ff       	call   80252a <syscall>
  802a7b:	83 c4 18             	add    $0x18,%esp
	return;
  802a7e:	90                   	nop
}
  802a7f:	c9                   	leave  
  802a80:	c3                   	ret    

00802a81 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a81:	55                   	push   %ebp
  802a82:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a84:	6a 00                	push   $0x0
  802a86:	6a 00                	push   $0x0
  802a88:	6a 00                	push   $0x0
  802a8a:	ff 75 0c             	pushl  0xc(%ebp)
  802a8d:	ff 75 08             	pushl  0x8(%ebp)
  802a90:	6a 34                	push   $0x34
  802a92:	e8 93 fa ff ff       	call   80252a <syscall>
  802a97:	83 c4 18             	add    $0x18,%esp
	return ;
  802a9a:	90                   	nop
}
  802a9b:	c9                   	leave  
  802a9c:	c3                   	ret    

00802a9d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a9d:	55                   	push   %ebp
  802a9e:	89 e5                	mov    %esp,%ebp
  802aa0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802aa3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802aaa:	eb 36                	jmp    802ae2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802aac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802aaf:	c1 e0 04             	shl    $0x4,%eax
  802ab2:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802ab7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802abd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ac0:	c1 e0 04             	shl    $0x4,%eax
  802ac3:	05 e4 50 a0 00       	add    $0xa050e4,%eax
  802ac8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802ace:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad1:	c1 e0 04             	shl    $0x4,%eax
  802ad4:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802ad9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802adf:	ff 45 fc             	incl   -0x4(%ebp)
  802ae2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802ae6:	7e c4                	jle    802aac <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802ae8:	90                   	nop
  802ae9:	c9                   	leave  
  802aea:	c3                   	ret    

00802aeb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802aeb:	55                   	push   %ebp
  802aec:	89 e5                	mov    %esp,%ebp
  802aee:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802af1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802af8:	eb 24                	jmp    802b1e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802afa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802afd:	c1 e0 04             	shl    $0x4,%eax
  802b00:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802b05:	8b 00                	mov    (%eax),%eax
  802b07:	83 ec 04             	sub    $0x4,%esp
  802b0a:	50                   	push   %eax
  802b0b:	ff 75 f4             	pushl  -0xc(%ebp)
  802b0e:	68 98 3e 80 00       	push   $0x803e98
  802b13:	e8 42 e2 ff ff       	call   800d5a <cprintf>
  802b18:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b1b:	ff 45 f4             	incl   -0xc(%ebp)
  802b1e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b22:	7e d6                	jle    802afa <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802b24:	90                   	nop
  802b25:	c9                   	leave  
  802b26:	c3                   	ret    

00802b27 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802b27:	55                   	push   %ebp
  802b28:	89 e5                	mov    %esp,%ebp
  802b2a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b30:	83 e8 0a             	sub    $0xa,%eax
  802b33:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802b36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b39:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802b3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b3f:	8a 00                	mov    (%eax),%al
  802b41:	0f b6 c0             	movzbl %al,%eax
  802b44:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802b47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b4a:	ba 01 00 00 00       	mov    $0x1,%edx
  802b4f:	88 c1                	mov    %al,%cl
  802b51:	d3 e2                	shl    %cl,%edx
  802b53:	89 d0                	mov    %edx,%eax

}
  802b55:	c9                   	leave  
  802b56:	c3                   	ret    

00802b57 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b57:	55                   	push   %ebp
  802b58:	89 e5                	mov    %esp,%ebp
  802b5a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b61:	75 0a                	jne    802b6d <alloc_block+0x16>
  802b63:	b8 00 00 00 00       	mov    $0x0,%eax
  802b68:	e9 9e 04 00 00       	jmp    80300b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b70:	83 c0 0a             	add    $0xa,%eax
  802b73:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b76:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b7d:	eb 1e                	jmp    802b9d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b82:	ba 01 00 00 00       	mov    $0x1,%edx
  802b87:	88 c1                	mov    %al,%cl
  802b89:	d3 e2                	shl    %cl,%edx
  802b8b:	89 d0                	mov    %edx,%eax
  802b8d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b90:	72 08                	jb     802b9a <alloc_block+0x43>
			level=i;
  802b92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b95:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b98:	eb 09                	jmp    802ba3 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b9a:	ff 45 f0             	incl   -0x10(%ebp)
  802b9d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ba1:	7e dc                	jle    802b7f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802ba3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802baa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802bb0:	eb 23                	jmp    802bd5 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802bb2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bb5:	c1 e0 04             	shl    $0x4,%eax
  802bb8:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802bbd:	8b 00                	mov    (%eax),%eax
  802bbf:	85 c0                	test   %eax,%eax
  802bc1:	74 0f                	je     802bd2 <alloc_block+0x7b>
			found = 1;
  802bc3:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802bca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bcd:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802bd0:	eb 09                	jmp    802bdb <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802bd2:	ff 45 e4             	incl   -0x1c(%ebp)
  802bd5:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802bd9:	7e d7                	jle    802bb2 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802bdb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802bdf:	0f 85 4e 03 00 00    	jne    802f33 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802be5:	e8 ed f3 ff ff       	call   801fd7 <create_buddy_space>
  802bea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802bed:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802bf1:	75 0a                	jne    802bfd <alloc_block+0xa6>
  802bf3:	b8 00 00 00 00       	mov    $0x0,%eax
  802bf8:	e9 0e 04 00 00       	jmp    80300b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802bfd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c00:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802c03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c06:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802c09:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c0c:	05 00 08 00 00       	add    $0x800,%eax
  802c11:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802c14:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c17:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802c1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c1d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802c21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c24:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802c27:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c2a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802c2e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c31:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802c34:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802c38:	75 14                	jne    802c4e <alloc_block+0xf7>
  802c3a:	83 ec 04             	sub    $0x4,%esp
  802c3d:	68 a8 3e 80 00       	push   $0x803ea8
  802c42:	6a 5a                	push   $0x5a
  802c44:	68 cb 3e 80 00       	push   $0x803ecb
  802c49:	e8 fb 05 00 00       	call   803249 <_panic>
  802c4e:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802c54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c57:	89 50 02             	mov    %edx,0x2(%eax)
  802c5a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c5d:	8b 40 02             	mov    0x2(%eax),%eax
  802c60:	85 c0                	test   %eax,%eax
  802c62:	74 0d                	je     802c71 <alloc_block+0x11a>
  802c64:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802c69:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c6c:	89 50 06             	mov    %edx,0x6(%eax)
  802c6f:	eb 08                	jmp    802c79 <alloc_block+0x122>
  802c71:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c74:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802c79:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c7c:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802c81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8b:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802c90:	40                   	inc    %eax
  802c91:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c96:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c9a:	75 14                	jne    802cb0 <alloc_block+0x159>
  802c9c:	83 ec 04             	sub    $0x4,%esp
  802c9f:	68 a8 3e 80 00       	push   $0x803ea8
  802ca4:	6a 5b                	push   $0x5b
  802ca6:	68 cb 3e 80 00       	push   $0x803ecb
  802cab:	e8 99 05 00 00       	call   803249 <_panic>
  802cb0:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802cb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb9:	89 50 02             	mov    %edx,0x2(%eax)
  802cbc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cbf:	8b 40 02             	mov    0x2(%eax),%eax
  802cc2:	85 c0                	test   %eax,%eax
  802cc4:	74 0d                	je     802cd3 <alloc_block+0x17c>
  802cc6:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802ccb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cce:	89 50 06             	mov    %edx,0x6(%eax)
  802cd1:	eb 08                	jmp    802cdb <alloc_block+0x184>
  802cd3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd6:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802cdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cde:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802ce3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ced:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802cf2:	40                   	inc    %eax
  802cf3:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		first_free_level=BUDDY_UPPER_LEVEL;
  802cf8:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802cff:	e9 2f 02 00 00       	jmp    802f33 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802d04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d07:	c1 e0 04             	shl    $0x4,%eax
  802d0a:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802d0f:	8b 00                	mov    (%eax),%eax
  802d11:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802d14:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d18:	75 14                	jne    802d2e <alloc_block+0x1d7>
  802d1a:	83 ec 04             	sub    $0x4,%esp
  802d1d:	68 e3 3e 80 00       	push   $0x803ee3
  802d22:	6a 62                	push   $0x62
  802d24:	68 cb 3e 80 00       	push   $0x803ecb
  802d29:	e8 1b 05 00 00       	call   803249 <_panic>
  802d2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d31:	8b 40 02             	mov    0x2(%eax),%eax
  802d34:	85 c0                	test   %eax,%eax
  802d36:	74 11                	je     802d49 <alloc_block+0x1f2>
  802d38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3b:	8b 40 02             	mov    0x2(%eax),%eax
  802d3e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d41:	8b 52 06             	mov    0x6(%edx),%edx
  802d44:	89 50 06             	mov    %edx,0x6(%eax)
  802d47:	eb 14                	jmp    802d5d <alloc_block+0x206>
  802d49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d4c:	8b 40 06             	mov    0x6(%eax),%eax
  802d4f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d52:	c1 e2 04             	shl    $0x4,%edx
  802d55:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  802d5b:	89 02                	mov    %eax,(%edx)
  802d5d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d60:	8b 40 06             	mov    0x6(%eax),%eax
  802d63:	85 c0                	test   %eax,%eax
  802d65:	74 11                	je     802d78 <alloc_block+0x221>
  802d67:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d6a:	8b 40 06             	mov    0x6(%eax),%eax
  802d6d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d70:	8b 52 02             	mov    0x2(%edx),%edx
  802d73:	89 50 02             	mov    %edx,0x2(%eax)
  802d76:	eb 14                	jmp    802d8c <alloc_block+0x235>
  802d78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d7b:	8b 40 02             	mov    0x2(%eax),%eax
  802d7e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d81:	c1 e2 04             	shl    $0x4,%edx
  802d84:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  802d8a:	89 02                	mov    %eax,(%edx)
  802d8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d96:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d99:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802da0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da3:	c1 e0 04             	shl    $0x4,%eax
  802da6:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802dab:	8b 00                	mov    (%eax),%eax
  802dad:	8d 50 ff             	lea    -0x1(%eax),%edx
  802db0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db3:	c1 e0 04             	shl    $0x4,%eax
  802db6:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802dbb:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802dbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc0:	48                   	dec    %eax
  802dc1:	ba 01 00 00 00       	mov    $0x1,%edx
  802dc6:	88 c1                	mov    %al,%cl
  802dc8:	d3 e2                	shl    %cl,%edx
  802dca:	89 d0                	mov    %edx,%eax
  802dcc:	89 c2                	mov    %eax,%edx
  802dce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd1:	31 d0                	xor    %edx,%eax
  802dd3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802dd6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd9:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802ddc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ddf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802de2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802de5:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802de7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802dee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802df5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dfb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dfe:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802e00:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802e04:	75 14                	jne    802e1a <alloc_block+0x2c3>
  802e06:	83 ec 04             	sub    $0x4,%esp
  802e09:	68 a8 3e 80 00       	push   $0x803ea8
  802e0e:	6a 69                	push   $0x69
  802e10:	68 cb 3e 80 00       	push   $0x803ecb
  802e15:	e8 2f 04 00 00       	call   803249 <_panic>
  802e1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1d:	48                   	dec    %eax
  802e1e:	c1 e0 04             	shl    $0x4,%eax
  802e21:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802e26:	8b 10                	mov    (%eax),%edx
  802e28:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e2b:	89 50 02             	mov    %edx,0x2(%eax)
  802e2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e31:	8b 40 02             	mov    0x2(%eax),%eax
  802e34:	85 c0                	test   %eax,%eax
  802e36:	74 16                	je     802e4e <alloc_block+0x2f7>
  802e38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e3b:	48                   	dec    %eax
  802e3c:	c1 e0 04             	shl    $0x4,%eax
  802e3f:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802e44:	8b 00                	mov    (%eax),%eax
  802e46:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e49:	89 50 06             	mov    %edx,0x6(%eax)
  802e4c:	eb 12                	jmp    802e60 <alloc_block+0x309>
  802e4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e51:	48                   	dec    %eax
  802e52:	c1 e0 04             	shl    $0x4,%eax
  802e55:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802e5b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e5e:	89 02                	mov    %eax,(%edx)
  802e60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e63:	48                   	dec    %eax
  802e64:	c1 e0 04             	shl    $0x4,%eax
  802e67:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802e6d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e70:	89 02                	mov    %eax,(%edx)
  802e72:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e75:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e7f:	48                   	dec    %eax
  802e80:	89 c2                	mov    %eax,%edx
  802e82:	c1 e2 04             	shl    $0x4,%edx
  802e85:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  802e8b:	8b 12                	mov    (%edx),%edx
  802e8d:	42                   	inc    %edx
  802e8e:	c1 e0 04             	shl    $0x4,%eax
  802e91:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802e96:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e98:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e9c:	75 14                	jne    802eb2 <alloc_block+0x35b>
  802e9e:	83 ec 04             	sub    $0x4,%esp
  802ea1:	68 a8 3e 80 00       	push   $0x803ea8
  802ea6:	6a 6a                	push   $0x6a
  802ea8:	68 cb 3e 80 00       	push   $0x803ecb
  802ead:	e8 97 03 00 00       	call   803249 <_panic>
  802eb2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb5:	48                   	dec    %eax
  802eb6:	c1 e0 04             	shl    $0x4,%eax
  802eb9:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802ebe:	8b 10                	mov    (%eax),%edx
  802ec0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec3:	89 50 02             	mov    %edx,0x2(%eax)
  802ec6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec9:	8b 40 02             	mov    0x2(%eax),%eax
  802ecc:	85 c0                	test   %eax,%eax
  802ece:	74 16                	je     802ee6 <alloc_block+0x38f>
  802ed0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed3:	48                   	dec    %eax
  802ed4:	c1 e0 04             	shl    $0x4,%eax
  802ed7:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802edc:	8b 00                	mov    (%eax),%eax
  802ede:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ee1:	89 50 06             	mov    %edx,0x6(%eax)
  802ee4:	eb 12                	jmp    802ef8 <alloc_block+0x3a1>
  802ee6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ee9:	48                   	dec    %eax
  802eea:	c1 e0 04             	shl    $0x4,%eax
  802eed:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802ef3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ef6:	89 02                	mov    %eax,(%edx)
  802ef8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802efb:	48                   	dec    %eax
  802efc:	c1 e0 04             	shl    $0x4,%eax
  802eff:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802f05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f08:	89 02                	mov    %eax,(%edx)
  802f0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f0d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f17:	48                   	dec    %eax
  802f18:	89 c2                	mov    %eax,%edx
  802f1a:	c1 e2 04             	shl    $0x4,%edx
  802f1d:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  802f23:	8b 12                	mov    (%edx),%edx
  802f25:	42                   	inc    %edx
  802f26:	c1 e0 04             	shl    $0x4,%eax
  802f29:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802f2e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802f30:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802f33:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f36:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f39:	0f 87 c5 fd ff ff    	ja     802d04 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802f3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f42:	c1 e0 04             	shl    $0x4,%eax
  802f45:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802f4a:	8b 00                	mov    (%eax),%eax
  802f4c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f4f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f53:	75 14                	jne    802f69 <alloc_block+0x412>
  802f55:	83 ec 04             	sub    $0x4,%esp
  802f58:	68 e3 3e 80 00       	push   $0x803ee3
  802f5d:	6a 6e                	push   $0x6e
  802f5f:	68 cb 3e 80 00       	push   $0x803ecb
  802f64:	e8 e0 02 00 00       	call   803249 <_panic>
  802f69:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f6c:	8b 40 02             	mov    0x2(%eax),%eax
  802f6f:	85 c0                	test   %eax,%eax
  802f71:	74 11                	je     802f84 <alloc_block+0x42d>
  802f73:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f76:	8b 40 02             	mov    0x2(%eax),%eax
  802f79:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f7c:	8b 52 06             	mov    0x6(%edx),%edx
  802f7f:	89 50 06             	mov    %edx,0x6(%eax)
  802f82:	eb 14                	jmp    802f98 <alloc_block+0x441>
  802f84:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f87:	8b 40 06             	mov    0x6(%eax),%eax
  802f8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f8d:	c1 e2 04             	shl    $0x4,%edx
  802f90:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  802f96:	89 02                	mov    %eax,(%edx)
  802f98:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f9b:	8b 40 06             	mov    0x6(%eax),%eax
  802f9e:	85 c0                	test   %eax,%eax
  802fa0:	74 11                	je     802fb3 <alloc_block+0x45c>
  802fa2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fa5:	8b 40 06             	mov    0x6(%eax),%eax
  802fa8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802fab:	8b 52 02             	mov    0x2(%edx),%edx
  802fae:	89 50 02             	mov    %edx,0x2(%eax)
  802fb1:	eb 14                	jmp    802fc7 <alloc_block+0x470>
  802fb3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fb6:	8b 40 02             	mov    0x2(%eax),%eax
  802fb9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802fbc:	c1 e2 04             	shl    $0x4,%edx
  802fbf:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  802fc5:	89 02                	mov    %eax,(%edx)
  802fc7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fd4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fde:	c1 e0 04             	shl    $0x4,%eax
  802fe1:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802fe6:	8b 00                	mov    (%eax),%eax
  802fe8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802feb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fee:	c1 e0 04             	shl    $0x4,%eax
  802ff1:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802ff6:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ff8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ffb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802fff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803002:	83 c0 0a             	add    $0xa,%eax
  803005:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803008:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80300b:	c9                   	leave  
  80300c:	c3                   	ret    

0080300d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80300d:	55                   	push   %ebp
  80300e:	89 e5                	mov    %esp,%ebp
  803010:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803013:	8b 45 08             	mov    0x8(%ebp),%eax
  803016:	83 e8 0a             	sub    $0xa,%eax
  803019:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80301c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80301f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803025:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803029:	e9 1a 01 00 00       	jmp    803148 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80302e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803031:	83 c0 0a             	add    $0xa,%eax
  803034:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803037:	ff 75 ec             	pushl  -0x14(%ebp)
  80303a:	e8 e8 fa ff ff       	call   802b27 <get_block_size>
  80303f:	83 c4 04             	add    $0x4,%esp
  803042:	33 45 f4             	xor    -0xc(%ebp),%eax
  803045:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803048:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80304b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80304e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803051:	8a 40 01             	mov    0x1(%eax),%al
  803054:	3c 01                	cmp    $0x1,%al
  803056:	0f 85 f9 00 00 00    	jne    803155 <free_block+0x148>
  80305c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80305f:	8a 10                	mov    (%eax),%dl
  803061:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803064:	8a 00                	mov    (%eax),%al
  803066:	38 c2                	cmp    %al,%dl
  803068:	0f 85 e7 00 00 00    	jne    803155 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80306e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803071:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803074:	73 06                	jae    80307c <free_block+0x6f>
  803076:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803079:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80307c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803080:	75 17                	jne    803099 <free_block+0x8c>
  803082:	83 ec 04             	sub    $0x4,%esp
  803085:	68 e3 3e 80 00       	push   $0x803ee3
  80308a:	68 83 00 00 00       	push   $0x83
  80308f:	68 cb 3e 80 00       	push   $0x803ecb
  803094:	e8 b0 01 00 00       	call   803249 <_panic>
  803099:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80309c:	8b 40 02             	mov    0x2(%eax),%eax
  80309f:	85 c0                	test   %eax,%eax
  8030a1:	74 11                	je     8030b4 <free_block+0xa7>
  8030a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a6:	8b 40 02             	mov    0x2(%eax),%eax
  8030a9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030ac:	8b 52 06             	mov    0x6(%edx),%edx
  8030af:	89 50 06             	mov    %edx,0x6(%eax)
  8030b2:	eb 19                	jmp    8030cd <free_block+0xc0>
  8030b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b7:	8a 00                	mov    (%eax),%al
  8030b9:	0f b6 d0             	movzbl %al,%edx
  8030bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030bf:	8b 40 06             	mov    0x6(%eax),%eax
  8030c2:	c1 e2 04             	shl    $0x4,%edx
  8030c5:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  8030cb:	89 02                	mov    %eax,(%edx)
  8030cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030d0:	8b 40 06             	mov    0x6(%eax),%eax
  8030d3:	85 c0                	test   %eax,%eax
  8030d5:	74 11                	je     8030e8 <free_block+0xdb>
  8030d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030da:	8b 40 06             	mov    0x6(%eax),%eax
  8030dd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030e0:	8b 52 02             	mov    0x2(%edx),%edx
  8030e3:	89 50 02             	mov    %edx,0x2(%eax)
  8030e6:	eb 19                	jmp    803101 <free_block+0xf4>
  8030e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030eb:	8a 00                	mov    (%eax),%al
  8030ed:	0f b6 d0             	movzbl %al,%edx
  8030f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f3:	8b 40 02             	mov    0x2(%eax),%eax
  8030f6:	c1 e2 04             	shl    $0x4,%edx
  8030f9:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  8030ff:	89 02                	mov    %eax,(%edx)
  803101:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803104:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80310b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80310e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803115:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803118:	8a 00                	mov    (%eax),%al
  80311a:	0f b6 c0             	movzbl %al,%eax
  80311d:	89 c2                	mov    %eax,%edx
  80311f:	c1 e2 04             	shl    $0x4,%edx
  803122:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  803128:	8b 12                	mov    (%edx),%edx
  80312a:	4a                   	dec    %edx
  80312b:	c1 e0 04             	shl    $0x4,%eax
  80312e:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  803133:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803135:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803138:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80313b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80313e:	8a 00                	mov    (%eax),%al
  803140:	8d 50 01             	lea    0x1(%eax),%edx
  803143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803146:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314b:	8a 00                	mov    (%eax),%al
  80314d:	3c 0b                	cmp    $0xb,%al
  80314f:	0f 86 d9 fe ff ff    	jbe    80302e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803155:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803158:	8a 00                	mov    (%eax),%al
  80315a:	3c 0b                	cmp    $0xb,%al
  80315c:	76 1c                	jbe    80317a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80315e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803161:	83 c0 0a             	add    $0xa,%eax
  803164:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803167:	83 ec 0c             	sub    $0xc,%esp
  80316a:	ff 75 e0             	pushl  -0x20(%ebp)
  80316d:	e8 af ee ff ff       	call   802021 <delete_buddy_space>
  803172:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803175:	e9 af 00 00 00       	jmp    803229 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80317a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80317e:	75 17                	jne    803197 <free_block+0x18a>
  803180:	83 ec 04             	sub    $0x4,%esp
  803183:	68 a8 3e 80 00       	push   $0x803ea8
  803188:	68 8d 00 00 00       	push   $0x8d
  80318d:	68 cb 3e 80 00       	push   $0x803ecb
  803192:	e8 b2 00 00 00       	call   803249 <_panic>
  803197:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319a:	8a 00                	mov    (%eax),%al
  80319c:	0f b6 c0             	movzbl %al,%eax
  80319f:	c1 e0 04             	shl    $0x4,%eax
  8031a2:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  8031a7:	8b 10                	mov    (%eax),%edx
  8031a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ac:	89 50 02             	mov    %edx,0x2(%eax)
  8031af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b2:	8b 40 02             	mov    0x2(%eax),%eax
  8031b5:	85 c0                	test   %eax,%eax
  8031b7:	74 1a                	je     8031d3 <free_block+0x1c6>
  8031b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031bc:	8a 00                	mov    (%eax),%al
  8031be:	0f b6 c0             	movzbl %al,%eax
  8031c1:	c1 e0 04             	shl    $0x4,%eax
  8031c4:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  8031c9:	8b 00                	mov    (%eax),%eax
  8031cb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8031ce:	89 50 06             	mov    %edx,0x6(%eax)
  8031d1:	eb 16                	jmp    8031e9 <free_block+0x1dc>
  8031d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d6:	8a 00                	mov    (%eax),%al
  8031d8:	0f b6 c0             	movzbl %al,%eax
  8031db:	c1 e0 04             	shl    $0x4,%eax
  8031de:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  8031e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e7:	89 02                	mov    %eax,(%edx)
  8031e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ec:	8a 00                	mov    (%eax),%al
  8031ee:	0f b6 c0             	movzbl %al,%eax
  8031f1:	c1 e0 04             	shl    $0x4,%eax
  8031f4:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  8031fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031fd:	89 02                	mov    %eax,(%edx)
  8031ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803202:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803209:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320c:	8a 00                	mov    (%eax),%al
  80320e:	0f b6 c0             	movzbl %al,%eax
  803211:	89 c2                	mov    %eax,%edx
  803213:	c1 e2 04             	shl    $0x4,%edx
  803216:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  80321c:	8b 12                	mov    (%edx),%edx
  80321e:	42                   	inc    %edx
  80321f:	c1 e0 04             	shl    $0x4,%eax
  803222:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  803227:	89 10                	mov    %edx,(%eax)
}
  803229:	90                   	nop
  80322a:	c9                   	leave  
  80322b:	c3                   	ret    

0080322c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80322c:	55                   	push   %ebp
  80322d:	89 e5                	mov    %esp,%ebp
  80322f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803232:	83 ec 04             	sub    $0x4,%esp
  803235:	68 04 3f 80 00       	push   $0x803f04
  80323a:	68 9c 00 00 00       	push   $0x9c
  80323f:	68 cb 3e 80 00       	push   $0x803ecb
  803244:	e8 00 00 00 00       	call   803249 <_panic>

00803249 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803249:	55                   	push   %ebp
  80324a:	89 e5                	mov    %esp,%ebp
  80324c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80324f:	8d 45 10             	lea    0x10(%ebp),%eax
  803252:	83 c0 04             	add    $0x4,%eax
  803255:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803258:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  80325d:	85 c0                	test   %eax,%eax
  80325f:	74 16                	je     803277 <_panic+0x2e>
		cprintf("%s: ", argv0);
  803261:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  803266:	83 ec 08             	sub    $0x8,%esp
  803269:	50                   	push   %eax
  80326a:	68 28 3f 80 00       	push   $0x803f28
  80326f:	e8 e6 da ff ff       	call   800d5a <cprintf>
  803274:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  803277:	a1 04 50 80 00       	mov    0x805004,%eax
  80327c:	83 ec 0c             	sub    $0xc,%esp
  80327f:	ff 75 0c             	pushl  0xc(%ebp)
  803282:	ff 75 08             	pushl  0x8(%ebp)
  803285:	50                   	push   %eax
  803286:	68 30 3f 80 00       	push   $0x803f30
  80328b:	6a 74                	push   $0x74
  80328d:	e8 f5 da ff ff       	call   800d87 <cprintf_colored>
  803292:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803295:	8b 45 10             	mov    0x10(%ebp),%eax
  803298:	83 ec 08             	sub    $0x8,%esp
  80329b:	ff 75 f4             	pushl  -0xc(%ebp)
  80329e:	50                   	push   %eax
  80329f:	e8 47 da ff ff       	call   800ceb <vcprintf>
  8032a4:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8032a7:	83 ec 08             	sub    $0x8,%esp
  8032aa:	6a 00                	push   $0x0
  8032ac:	68 58 3f 80 00       	push   $0x803f58
  8032b1:	e8 35 da ff ff       	call   800ceb <vcprintf>
  8032b6:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8032b9:	e8 ae d9 ff ff       	call   800c6c <exit>

	// should not return here
	while (1) ;
  8032be:	eb fe                	jmp    8032be <_panic+0x75>

008032c0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8032c0:	55                   	push   %ebp
  8032c1:	89 e5                	mov    %esp,%ebp
  8032c3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8032c6:	a1 20 50 80 00       	mov    0x805020,%eax
  8032cb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8032d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032d4:	39 c2                	cmp    %eax,%edx
  8032d6:	74 14                	je     8032ec <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8032d8:	83 ec 04             	sub    $0x4,%esp
  8032db:	68 5c 3f 80 00       	push   $0x803f5c
  8032e0:	6a 26                	push   $0x26
  8032e2:	68 a8 3f 80 00       	push   $0x803fa8
  8032e7:	e8 5d ff ff ff       	call   803249 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8032ec:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8032f3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8032fa:	e9 c5 00 00 00       	jmp    8033c4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8032ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803302:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803309:	8b 45 08             	mov    0x8(%ebp),%eax
  80330c:	01 d0                	add    %edx,%eax
  80330e:	8b 00                	mov    (%eax),%eax
  803310:	85 c0                	test   %eax,%eax
  803312:	75 08                	jne    80331c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803314:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803317:	e9 a5 00 00 00       	jmp    8033c1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80331c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803323:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80332a:	eb 69                	jmp    803395 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80332c:	a1 20 50 80 00       	mov    0x805020,%eax
  803331:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803337:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80333a:	89 d0                	mov    %edx,%eax
  80333c:	01 c0                	add    %eax,%eax
  80333e:	01 d0                	add    %edx,%eax
  803340:	c1 e0 03             	shl    $0x3,%eax
  803343:	01 c8                	add    %ecx,%eax
  803345:	8a 40 04             	mov    0x4(%eax),%al
  803348:	84 c0                	test   %al,%al
  80334a:	75 46                	jne    803392 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80334c:	a1 20 50 80 00       	mov    0x805020,%eax
  803351:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803357:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80335a:	89 d0                	mov    %edx,%eax
  80335c:	01 c0                	add    %eax,%eax
  80335e:	01 d0                	add    %edx,%eax
  803360:	c1 e0 03             	shl    $0x3,%eax
  803363:	01 c8                	add    %ecx,%eax
  803365:	8b 00                	mov    (%eax),%eax
  803367:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80336a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80336d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803372:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803374:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803377:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80337e:	8b 45 08             	mov    0x8(%ebp),%eax
  803381:	01 c8                	add    %ecx,%eax
  803383:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803385:	39 c2                	cmp    %eax,%edx
  803387:	75 09                	jne    803392 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803389:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803390:	eb 15                	jmp    8033a7 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803392:	ff 45 e8             	incl   -0x18(%ebp)
  803395:	a1 20 50 80 00       	mov    0x805020,%eax
  80339a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8033a0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a3:	39 c2                	cmp    %eax,%edx
  8033a5:	77 85                	ja     80332c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8033a7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8033ab:	75 14                	jne    8033c1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8033ad:	83 ec 04             	sub    $0x4,%esp
  8033b0:	68 b4 3f 80 00       	push   $0x803fb4
  8033b5:	6a 3a                	push   $0x3a
  8033b7:	68 a8 3f 80 00       	push   $0x803fa8
  8033bc:	e8 88 fe ff ff       	call   803249 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8033c1:	ff 45 f0             	incl   -0x10(%ebp)
  8033c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033c7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8033ca:	0f 8c 2f ff ff ff    	jl     8032ff <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8033d0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8033d7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8033de:	eb 26                	jmp    803406 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8033e0:	a1 20 50 80 00       	mov    0x805020,%eax
  8033e5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8033eb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8033ee:	89 d0                	mov    %edx,%eax
  8033f0:	01 c0                	add    %eax,%eax
  8033f2:	01 d0                	add    %edx,%eax
  8033f4:	c1 e0 03             	shl    $0x3,%eax
  8033f7:	01 c8                	add    %ecx,%eax
  8033f9:	8a 40 04             	mov    0x4(%eax),%al
  8033fc:	3c 01                	cmp    $0x1,%al
  8033fe:	75 03                	jne    803403 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803400:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803403:	ff 45 e0             	incl   -0x20(%ebp)
  803406:	a1 20 50 80 00       	mov    0x805020,%eax
  80340b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803414:	39 c2                	cmp    %eax,%edx
  803416:	77 c8                	ja     8033e0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803418:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80341b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80341e:	74 14                	je     803434 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803420:	83 ec 04             	sub    $0x4,%esp
  803423:	68 08 40 80 00       	push   $0x804008
  803428:	6a 44                	push   $0x44
  80342a:	68 a8 3f 80 00       	push   $0x803fa8
  80342f:	e8 15 fe ff ff       	call   803249 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803434:	90                   	nop
  803435:	c9                   	leave  
  803436:	c3                   	ret    
  803437:	90                   	nop

00803438 <__udivdi3>:
  803438:	55                   	push   %ebp
  803439:	57                   	push   %edi
  80343a:	56                   	push   %esi
  80343b:	53                   	push   %ebx
  80343c:	83 ec 1c             	sub    $0x1c,%esp
  80343f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803443:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803447:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80344b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80344f:	89 ca                	mov    %ecx,%edx
  803451:	89 f8                	mov    %edi,%eax
  803453:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803457:	85 f6                	test   %esi,%esi
  803459:	75 2d                	jne    803488 <__udivdi3+0x50>
  80345b:	39 cf                	cmp    %ecx,%edi
  80345d:	77 65                	ja     8034c4 <__udivdi3+0x8c>
  80345f:	89 fd                	mov    %edi,%ebp
  803461:	85 ff                	test   %edi,%edi
  803463:	75 0b                	jne    803470 <__udivdi3+0x38>
  803465:	b8 01 00 00 00       	mov    $0x1,%eax
  80346a:	31 d2                	xor    %edx,%edx
  80346c:	f7 f7                	div    %edi
  80346e:	89 c5                	mov    %eax,%ebp
  803470:	31 d2                	xor    %edx,%edx
  803472:	89 c8                	mov    %ecx,%eax
  803474:	f7 f5                	div    %ebp
  803476:	89 c1                	mov    %eax,%ecx
  803478:	89 d8                	mov    %ebx,%eax
  80347a:	f7 f5                	div    %ebp
  80347c:	89 cf                	mov    %ecx,%edi
  80347e:	89 fa                	mov    %edi,%edx
  803480:	83 c4 1c             	add    $0x1c,%esp
  803483:	5b                   	pop    %ebx
  803484:	5e                   	pop    %esi
  803485:	5f                   	pop    %edi
  803486:	5d                   	pop    %ebp
  803487:	c3                   	ret    
  803488:	39 ce                	cmp    %ecx,%esi
  80348a:	77 28                	ja     8034b4 <__udivdi3+0x7c>
  80348c:	0f bd fe             	bsr    %esi,%edi
  80348f:	83 f7 1f             	xor    $0x1f,%edi
  803492:	75 40                	jne    8034d4 <__udivdi3+0x9c>
  803494:	39 ce                	cmp    %ecx,%esi
  803496:	72 0a                	jb     8034a2 <__udivdi3+0x6a>
  803498:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80349c:	0f 87 9e 00 00 00    	ja     803540 <__udivdi3+0x108>
  8034a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8034a7:	89 fa                	mov    %edi,%edx
  8034a9:	83 c4 1c             	add    $0x1c,%esp
  8034ac:	5b                   	pop    %ebx
  8034ad:	5e                   	pop    %esi
  8034ae:	5f                   	pop    %edi
  8034af:	5d                   	pop    %ebp
  8034b0:	c3                   	ret    
  8034b1:	8d 76 00             	lea    0x0(%esi),%esi
  8034b4:	31 ff                	xor    %edi,%edi
  8034b6:	31 c0                	xor    %eax,%eax
  8034b8:	89 fa                	mov    %edi,%edx
  8034ba:	83 c4 1c             	add    $0x1c,%esp
  8034bd:	5b                   	pop    %ebx
  8034be:	5e                   	pop    %esi
  8034bf:	5f                   	pop    %edi
  8034c0:	5d                   	pop    %ebp
  8034c1:	c3                   	ret    
  8034c2:	66 90                	xchg   %ax,%ax
  8034c4:	89 d8                	mov    %ebx,%eax
  8034c6:	f7 f7                	div    %edi
  8034c8:	31 ff                	xor    %edi,%edi
  8034ca:	89 fa                	mov    %edi,%edx
  8034cc:	83 c4 1c             	add    $0x1c,%esp
  8034cf:	5b                   	pop    %ebx
  8034d0:	5e                   	pop    %esi
  8034d1:	5f                   	pop    %edi
  8034d2:	5d                   	pop    %ebp
  8034d3:	c3                   	ret    
  8034d4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8034d9:	89 eb                	mov    %ebp,%ebx
  8034db:	29 fb                	sub    %edi,%ebx
  8034dd:	89 f9                	mov    %edi,%ecx
  8034df:	d3 e6                	shl    %cl,%esi
  8034e1:	89 c5                	mov    %eax,%ebp
  8034e3:	88 d9                	mov    %bl,%cl
  8034e5:	d3 ed                	shr    %cl,%ebp
  8034e7:	89 e9                	mov    %ebp,%ecx
  8034e9:	09 f1                	or     %esi,%ecx
  8034eb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8034ef:	89 f9                	mov    %edi,%ecx
  8034f1:	d3 e0                	shl    %cl,%eax
  8034f3:	89 c5                	mov    %eax,%ebp
  8034f5:	89 d6                	mov    %edx,%esi
  8034f7:	88 d9                	mov    %bl,%cl
  8034f9:	d3 ee                	shr    %cl,%esi
  8034fb:	89 f9                	mov    %edi,%ecx
  8034fd:	d3 e2                	shl    %cl,%edx
  8034ff:	8b 44 24 08          	mov    0x8(%esp),%eax
  803503:	88 d9                	mov    %bl,%cl
  803505:	d3 e8                	shr    %cl,%eax
  803507:	09 c2                	or     %eax,%edx
  803509:	89 d0                	mov    %edx,%eax
  80350b:	89 f2                	mov    %esi,%edx
  80350d:	f7 74 24 0c          	divl   0xc(%esp)
  803511:	89 d6                	mov    %edx,%esi
  803513:	89 c3                	mov    %eax,%ebx
  803515:	f7 e5                	mul    %ebp
  803517:	39 d6                	cmp    %edx,%esi
  803519:	72 19                	jb     803534 <__udivdi3+0xfc>
  80351b:	74 0b                	je     803528 <__udivdi3+0xf0>
  80351d:	89 d8                	mov    %ebx,%eax
  80351f:	31 ff                	xor    %edi,%edi
  803521:	e9 58 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  803526:	66 90                	xchg   %ax,%ax
  803528:	8b 54 24 08          	mov    0x8(%esp),%edx
  80352c:	89 f9                	mov    %edi,%ecx
  80352e:	d3 e2                	shl    %cl,%edx
  803530:	39 c2                	cmp    %eax,%edx
  803532:	73 e9                	jae    80351d <__udivdi3+0xe5>
  803534:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803537:	31 ff                	xor    %edi,%edi
  803539:	e9 40 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  80353e:	66 90                	xchg   %ax,%ax
  803540:	31 c0                	xor    %eax,%eax
  803542:	e9 37 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  803547:	90                   	nop

00803548 <__umoddi3>:
  803548:	55                   	push   %ebp
  803549:	57                   	push   %edi
  80354a:	56                   	push   %esi
  80354b:	53                   	push   %ebx
  80354c:	83 ec 1c             	sub    $0x1c,%esp
  80354f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803553:	8b 74 24 34          	mov    0x34(%esp),%esi
  803557:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80355b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80355f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803563:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803567:	89 f3                	mov    %esi,%ebx
  803569:	89 fa                	mov    %edi,%edx
  80356b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80356f:	89 34 24             	mov    %esi,(%esp)
  803572:	85 c0                	test   %eax,%eax
  803574:	75 1a                	jne    803590 <__umoddi3+0x48>
  803576:	39 f7                	cmp    %esi,%edi
  803578:	0f 86 a2 00 00 00    	jbe    803620 <__umoddi3+0xd8>
  80357e:	89 c8                	mov    %ecx,%eax
  803580:	89 f2                	mov    %esi,%edx
  803582:	f7 f7                	div    %edi
  803584:	89 d0                	mov    %edx,%eax
  803586:	31 d2                	xor    %edx,%edx
  803588:	83 c4 1c             	add    $0x1c,%esp
  80358b:	5b                   	pop    %ebx
  80358c:	5e                   	pop    %esi
  80358d:	5f                   	pop    %edi
  80358e:	5d                   	pop    %ebp
  80358f:	c3                   	ret    
  803590:	39 f0                	cmp    %esi,%eax
  803592:	0f 87 ac 00 00 00    	ja     803644 <__umoddi3+0xfc>
  803598:	0f bd e8             	bsr    %eax,%ebp
  80359b:	83 f5 1f             	xor    $0x1f,%ebp
  80359e:	0f 84 ac 00 00 00    	je     803650 <__umoddi3+0x108>
  8035a4:	bf 20 00 00 00       	mov    $0x20,%edi
  8035a9:	29 ef                	sub    %ebp,%edi
  8035ab:	89 fe                	mov    %edi,%esi
  8035ad:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8035b1:	89 e9                	mov    %ebp,%ecx
  8035b3:	d3 e0                	shl    %cl,%eax
  8035b5:	89 d7                	mov    %edx,%edi
  8035b7:	89 f1                	mov    %esi,%ecx
  8035b9:	d3 ef                	shr    %cl,%edi
  8035bb:	09 c7                	or     %eax,%edi
  8035bd:	89 e9                	mov    %ebp,%ecx
  8035bf:	d3 e2                	shl    %cl,%edx
  8035c1:	89 14 24             	mov    %edx,(%esp)
  8035c4:	89 d8                	mov    %ebx,%eax
  8035c6:	d3 e0                	shl    %cl,%eax
  8035c8:	89 c2                	mov    %eax,%edx
  8035ca:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035ce:	d3 e0                	shl    %cl,%eax
  8035d0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8035d4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035d8:	89 f1                	mov    %esi,%ecx
  8035da:	d3 e8                	shr    %cl,%eax
  8035dc:	09 d0                	or     %edx,%eax
  8035de:	d3 eb                	shr    %cl,%ebx
  8035e0:	89 da                	mov    %ebx,%edx
  8035e2:	f7 f7                	div    %edi
  8035e4:	89 d3                	mov    %edx,%ebx
  8035e6:	f7 24 24             	mull   (%esp)
  8035e9:	89 c6                	mov    %eax,%esi
  8035eb:	89 d1                	mov    %edx,%ecx
  8035ed:	39 d3                	cmp    %edx,%ebx
  8035ef:	0f 82 87 00 00 00    	jb     80367c <__umoddi3+0x134>
  8035f5:	0f 84 91 00 00 00    	je     80368c <__umoddi3+0x144>
  8035fb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8035ff:	29 f2                	sub    %esi,%edx
  803601:	19 cb                	sbb    %ecx,%ebx
  803603:	89 d8                	mov    %ebx,%eax
  803605:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803609:	d3 e0                	shl    %cl,%eax
  80360b:	89 e9                	mov    %ebp,%ecx
  80360d:	d3 ea                	shr    %cl,%edx
  80360f:	09 d0                	or     %edx,%eax
  803611:	89 e9                	mov    %ebp,%ecx
  803613:	d3 eb                	shr    %cl,%ebx
  803615:	89 da                	mov    %ebx,%edx
  803617:	83 c4 1c             	add    $0x1c,%esp
  80361a:	5b                   	pop    %ebx
  80361b:	5e                   	pop    %esi
  80361c:	5f                   	pop    %edi
  80361d:	5d                   	pop    %ebp
  80361e:	c3                   	ret    
  80361f:	90                   	nop
  803620:	89 fd                	mov    %edi,%ebp
  803622:	85 ff                	test   %edi,%edi
  803624:	75 0b                	jne    803631 <__umoddi3+0xe9>
  803626:	b8 01 00 00 00       	mov    $0x1,%eax
  80362b:	31 d2                	xor    %edx,%edx
  80362d:	f7 f7                	div    %edi
  80362f:	89 c5                	mov    %eax,%ebp
  803631:	89 f0                	mov    %esi,%eax
  803633:	31 d2                	xor    %edx,%edx
  803635:	f7 f5                	div    %ebp
  803637:	89 c8                	mov    %ecx,%eax
  803639:	f7 f5                	div    %ebp
  80363b:	89 d0                	mov    %edx,%eax
  80363d:	e9 44 ff ff ff       	jmp    803586 <__umoddi3+0x3e>
  803642:	66 90                	xchg   %ax,%ax
  803644:	89 c8                	mov    %ecx,%eax
  803646:	89 f2                	mov    %esi,%edx
  803648:	83 c4 1c             	add    $0x1c,%esp
  80364b:	5b                   	pop    %ebx
  80364c:	5e                   	pop    %esi
  80364d:	5f                   	pop    %edi
  80364e:	5d                   	pop    %ebp
  80364f:	c3                   	ret    
  803650:	3b 04 24             	cmp    (%esp),%eax
  803653:	72 06                	jb     80365b <__umoddi3+0x113>
  803655:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803659:	77 0f                	ja     80366a <__umoddi3+0x122>
  80365b:	89 f2                	mov    %esi,%edx
  80365d:	29 f9                	sub    %edi,%ecx
  80365f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803663:	89 14 24             	mov    %edx,(%esp)
  803666:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80366a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80366e:	8b 14 24             	mov    (%esp),%edx
  803671:	83 c4 1c             	add    $0x1c,%esp
  803674:	5b                   	pop    %ebx
  803675:	5e                   	pop    %esi
  803676:	5f                   	pop    %edi
  803677:	5d                   	pop    %ebp
  803678:	c3                   	ret    
  803679:	8d 76 00             	lea    0x0(%esi),%esi
  80367c:	2b 04 24             	sub    (%esp),%eax
  80367f:	19 fa                	sbb    %edi,%edx
  803681:	89 d1                	mov    %edx,%ecx
  803683:	89 c6                	mov    %eax,%esi
  803685:	e9 71 ff ff ff       	jmp    8035fb <__umoddi3+0xb3>
  80368a:	66 90                	xchg   %ax,%ax
  80368c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803690:	72 ea                	jb     80367c <__umoddi3+0x134>
  803692:	89 d9                	mov    %ebx,%ecx
  803694:	e9 62 ff ff ff       	jmp    8035fb <__umoddi3+0xb3>
