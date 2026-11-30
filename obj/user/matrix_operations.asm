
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
  80005e:	e8 2c 26 00 00       	call   80268f <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 a0 37 80 00       	push   $0x8037a0
  80006b:	e8 ea 0c 00 00       	call   800d5a <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 a4 37 80 00       	push   $0x8037a4
  80007b:	e8 da 0c 00 00       	call   800d5a <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 c8 37 80 00       	push   $0x8037c8
  80008b:	e8 ca 0c 00 00       	call   800d5a <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 a4 37 80 00       	push   $0x8037a4
  80009b:	e8 ba 0c 00 00       	call   800d5a <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 a0 37 80 00       	push   $0x8037a0
  8000ab:	e8 aa 0c 00 00       	call   800d5a <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 ec 37 80 00       	push   $0x8037ec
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
  8000e6:	68 0c 38 80 00       	push   $0x80380c
  8000eb:	e8 6a 0c 00 00       	call   800d5a <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 2e 38 80 00       	push   $0x80382e
  8000fb:	e8 5a 0c 00 00       	call   800d5a <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 3c 38 80 00       	push   $0x80383c
  80010b:	e8 4a 0c 00 00       	call   800d5a <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 4a 38 80 00       	push   $0x80384a
  80011b:	e8 3a 0c 00 00       	call   800d5a <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 5a 38 80 00       	push   $0x80385a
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
  80017a:	68 64 38 80 00       	push   $0x803864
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
  8001a0:	e8 04 25 00 00       	call   8026a9 <sys_unlock_cons>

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
  8002d2:	e8 b8 23 00 00       	call   80268f <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 88 38 80 00       	push   $0x803888
  8002df:	e8 76 0a 00 00       	call   800d5a <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 a6 38 80 00       	push   $0x8038a6
  8002ef:	e8 66 0a 00 00       	call   800d5a <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 bd 38 80 00       	push   $0x8038bd
  8002ff:	e8 56 0a 00 00       	call   800d5a <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 d4 38 80 00       	push   $0x8038d4
  80030f:	e8 46 0a 00 00       	call   800d5a <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 5a 38 80 00       	push   $0x80385a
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
  80035e:	e8 46 23 00 00       	call   8026a9 <sys_unlock_cons>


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
  8003df:	e8 ab 22 00 00       	call   80268f <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 eb 38 80 00       	push   $0x8038eb
  8003ec:	e8 69 09 00 00       	call   800d5a <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 b0 22 00 00       	call   8026a9 <sys_unlock_cons>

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
  80048e:	e8 fc 21 00 00       	call   80268f <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 04 39 80 00       	push   $0x803904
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
  8004c8:	e8 dc 21 00 00       	call   8026a9 <sys_unlock_cons>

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
  800931:	68 22 39 80 00       	push   $0x803922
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
  80094c:	68 29 39 80 00       	push   $0x803929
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
  8009a2:	68 2d 39 80 00       	push   $0x80392d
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
  8009bd:	68 29 39 80 00       	push   $0x803929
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
  8009ec:	e8 e6 1d 00 00       	call   8027d7 <sys_cputc>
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
  8009fd:	e8 74 1c 00 00       	call   802676 <sys_cgetc>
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
  800a26:	e8 dc 1e 00 00       	call   802907 <sys_getenvindex>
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
  800a97:	bb 74 3a 80 00       	mov    $0x803a74,%ebx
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
  800acf:	e8 33 20 00 00       	call   802b07 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 b3 1b 00 00       	call   80268f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 50 39 80 00       	push   $0x803950
  800ae4:	e8 71 02 00 00       	call   800d5a <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 2d 20 00 00       	call   802b25 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb d8 3a 80 00       	mov    $0x803ad8,%ebx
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
  800b2e:	e8 d4 1f 00 00       	call   802b07 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 78 39 80 00       	push   $0x803978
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
  800b66:	68 9c 39 80 00       	push   $0x80399c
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
  800b97:	68 c4 39 80 00       	push   $0x8039c4
  800b9c:	e8 b9 01 00 00       	call   800d5a <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 1c 3a 80 00       	push   $0x803a1c
  800bb8:	e8 9d 01 00 00       	call   800d5a <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 30 3a 80 00       	push   $0x803a30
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
  800bf1:	68 47 3a 80 00       	push   $0x803a47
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
  800c0a:	68 56 3a 80 00       	push   $0x803a56
  800c0f:	e8 46 01 00 00       	call   800d5a <cprintf>
  800c14:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c17:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	50                   	push   %eax
  800c26:	68 5a 3a 80 00       	push   $0x803a5a
  800c2b:	e8 2a 01 00 00       	call   800d5a <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c33:	83 ec 0c             	sub    $0xc,%esp
  800c36:	68 50 39 80 00       	push   $0x803950
  800c3b:	e8 1a 01 00 00       	call   800d5a <cprintf>
  800c40:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c43:	e8 61 1a 00 00       	call   8026a9 <sys_unlock_cons>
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
  800c61:	e8 6d 1c 00 00       	call   8028d3 <sys_destroy_env>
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
  800c72:	e8 c2 1c 00 00       	call   802939 <sys_exit_env>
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
  800cc5:	e8 81 19 00 00       	call   80264b <sys_cputs>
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
  800d43:	e8 03 19 00 00       	call   80264b <sys_cputs>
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
  800dd2:	e8 b8 18 00 00       	call   80268f <sys_lock_cons>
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
  800df2:	e8 b2 18 00 00       	call   8026a9 <sys_unlock_cons>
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
  800e3c:	e8 ef 26 00 00       	call   803530 <__udivdi3>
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
  800e8c:	e8 af 27 00 00       	call   803640 <__umoddi3>
  800e91:	83 c4 10             	add    $0x10,%esp
  800e94:	05 54 3d 80 00       	add    $0x803d54,%eax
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
  800fe7:	8b 04 85 78 3d 80 00 	mov    0x803d78(,%eax,4),%eax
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
  8010c8:	8b 34 9d c0 3b 80 00 	mov    0x803bc0(,%ebx,4),%esi
  8010cf:	85 f6                	test   %esi,%esi
  8010d1:	75 19                	jne    8010ec <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010d3:	53                   	push   %ebx
  8010d4:	68 65 3d 80 00       	push   $0x803d65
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
  8010ed:	68 6e 3d 80 00       	push   $0x803d6e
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
  80111a:	be 71 3d 80 00       	mov    $0x803d71,%esi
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
  801445:	68 e8 3e 80 00       	push   $0x803ee8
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
  801487:	68 eb 3e 80 00       	push   $0x803eeb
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
  801538:	e8 52 11 00 00       	call   80268f <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80153d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801541:	74 13                	je     801556 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801543:	83 ec 08             	sub    $0x8,%esp
  801546:	ff 75 08             	pushl  0x8(%ebp)
  801549:	68 e8 3e 80 00       	push   $0x803ee8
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
  80158b:	68 eb 3e 80 00       	push   $0x803eeb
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
  801633:	e8 71 10 00 00       	call   8026a9 <sys_unlock_cons>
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
  801e56:	e8 38 0d 00 00       	call   802b93 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e5b:	e8 e2 0b 00 00       	call   802a42 <sys_get_uheap_strategy>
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
  80207e:	e8 ca 0b 00 00       	call   802c4d <alloc_block>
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
  8021c9:	e8 a9 09 00 00       	call   802b77 <sys_allocate_user_mem>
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
  802226:	e8 4c 09 00 00       	call   802b77 <sys_allocate_user_mem>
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
  80228d:	e8 e5 08 00 00       	call   802b77 <sys_allocate_user_mem>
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
  8022ec:	e8 12 0e 00 00       	call   803103 <free_block>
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
  80243a:	e8 1c 07 00 00       	call   802b5b <sys_free_user_mem>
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
  8024b7:	83 ec 38             	sub    $0x38,%esp
  8024ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8024bd:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c0:	e8 82 f9 ff ff       	call   801e47 <uheap_init>
	if (size == 0) return NULL ;
  8024c5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024c9:	75 0a                	jne    8024d5 <smalloc+0x21>
  8024cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8024d0:	e9 87 00 00 00       	jmp    80255c <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024d5:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024e2:	01 d0                	add    %edx,%eax
  8024e4:	48                   	dec    %eax
  8024e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024eb:	ba 00 00 00 00       	mov    $0x0,%edx
  8024f0:	f7 75 f4             	divl   -0xc(%ebp)
  8024f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f6:	29 d0                	sub    %edx,%eax
  8024f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8024fb:	83 ec 0c             	sub    $0xc,%esp
  8024fe:	ff 75 ec             	pushl  -0x14(%ebp)
  802501:	e8 4e fb ff ff       	call   802054 <malloc>
  802506:	83 c4 10             	add    $0x10,%esp
  802509:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80250c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802510:	75 07                	jne    802519 <smalloc+0x65>
  802512:	b8 00 00 00 00       	mov    $0x0,%eax
  802517:	eb 43                	jmp    80255c <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802519:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80251d:	ff 75 e8             	pushl  -0x18(%ebp)
  802520:	50                   	push   %eax
  802521:	ff 75 0c             	pushl  0xc(%ebp)
  802524:	ff 75 08             	pushl  0x8(%ebp)
  802527:	e8 eb 02 00 00       	call   802817 <sys_create_shared_object>
  80252c:	83 c4 10             	add    $0x10,%esp
  80252f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802532:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802536:	74 0c                	je     802544 <smalloc+0x90>
  802538:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80253c:	74 06                	je     802544 <smalloc+0x90>
  80253e:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802542:	75 15                	jne    802559 <smalloc+0xa5>
		free(va);
  802544:	83 ec 0c             	sub    $0xc,%esp
  802547:	ff 75 e8             	pushl  -0x18(%ebp)
  80254a:	e8 4b fd ff ff       	call   80229a <free>
  80254f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802552:	b8 00 00 00 00       	mov    $0x0,%eax
  802557:	eb 03                	jmp    80255c <smalloc+0xa8>
	}
	return va;
  802559:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80255c:	c9                   	leave  
  80255d:	c3                   	ret    

0080255e <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80255e:	55                   	push   %ebp
  80255f:	89 e5                	mov    %esp,%ebp
  802561:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802564:	e8 de f8 ff ff       	call   801e47 <uheap_init>
	//==============================================================
	int size = 0;
  802569:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802570:	8b 45 08             	mov    0x8(%ebp),%eax
  802573:	83 ec 04             	sub    $0x4,%esp
  802576:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802579:	52                   	push   %edx
  80257a:	ff 75 0c             	pushl  0xc(%ebp)
  80257d:	50                   	push   %eax
  80257e:	e8 be 02 00 00       	call   802841 <sys_get_share_info>
  802583:	83 c4 10             	add    $0x10,%esp
  802586:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802589:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80258d:	75 07                	jne    802596 <sget+0x38>
  80258f:	b8 00 00 00 00       	mov    $0x0,%eax
  802594:	eb 6b                	jmp    802601 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802596:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80259d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025a0:	89 c2                	mov    %eax,%edx
  8025a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a5:	01 d0                	add    %edx,%eax
  8025a7:	48                   	dec    %eax
  8025a8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8025b3:	f7 75 f0             	divl   -0x10(%ebp)
  8025b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b9:	29 d0                	sub    %edx,%eax
  8025bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c1:	83 ec 0c             	sub    $0xc,%esp
  8025c4:	50                   	push   %eax
  8025c5:	e8 8a fa ff ff       	call   802054 <malloc>
  8025ca:	83 c4 10             	add    $0x10,%esp
  8025cd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8025d0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025d4:	75 07                	jne    8025dd <sget+0x7f>
  8025d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8025db:	eb 24                	jmp    802601 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8025dd:	83 ec 08             	sub    $0x8,%esp
  8025e0:	ff 75 e8             	pushl  -0x18(%ebp)
  8025e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8025e6:	e8 74 02 00 00       	call   80285f <sys_get_shared_object>
  8025eb:	83 c4 10             	add    $0x10,%esp
  8025ee:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8025f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025f5:	75 05                	jne    8025fc <sget+0x9e>
  8025f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025fa:	eb 05                	jmp    802601 <sget+0xa3>
	else return NULL;
  8025fc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802601:	c9                   	leave  
  802602:	c3                   	ret    

00802603 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802603:	55                   	push   %ebp
  802604:	89 e5                	mov    %esp,%ebp
  802606:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802609:	83 ec 04             	sub    $0x4,%esp
  80260c:	68 fc 3e 80 00       	push   $0x803efc
  802611:	68 0b 01 00 00       	push   $0x10b
  802616:	68 20 3f 80 00       	push   $0x803f20
  80261b:	e8 1f 0d 00 00       	call   80333f <_panic>

00802620 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802620:	55                   	push   %ebp
  802621:	89 e5                	mov    %esp,%ebp
  802623:	57                   	push   %edi
  802624:	56                   	push   %esi
  802625:	53                   	push   %ebx
  802626:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802629:	8b 45 08             	mov    0x8(%ebp),%eax
  80262c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80262f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802632:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802635:	8b 7d 18             	mov    0x18(%ebp),%edi
  802638:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80263b:	cd 30                	int    $0x30
  80263d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802640:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802643:	83 c4 10             	add    $0x10,%esp
  802646:	5b                   	pop    %ebx
  802647:	5e                   	pop    %esi
  802648:	5f                   	pop    %edi
  802649:	5d                   	pop    %ebp
  80264a:	c3                   	ret    

0080264b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80264b:	55                   	push   %ebp
  80264c:	89 e5                	mov    %esp,%ebp
  80264e:	83 ec 04             	sub    $0x4,%esp
  802651:	8b 45 10             	mov    0x10(%ebp),%eax
  802654:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802657:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80265a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80265e:	8b 45 08             	mov    0x8(%ebp),%eax
  802661:	6a 00                	push   $0x0
  802663:	51                   	push   %ecx
  802664:	52                   	push   %edx
  802665:	ff 75 0c             	pushl  0xc(%ebp)
  802668:	50                   	push   %eax
  802669:	6a 00                	push   $0x0
  80266b:	e8 b0 ff ff ff       	call   802620 <syscall>
  802670:	83 c4 18             	add    $0x18,%esp
}
  802673:	90                   	nop
  802674:	c9                   	leave  
  802675:	c3                   	ret    

00802676 <sys_cgetc>:

int
sys_cgetc(void)
{
  802676:	55                   	push   %ebp
  802677:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802679:	6a 00                	push   $0x0
  80267b:	6a 00                	push   $0x0
  80267d:	6a 00                	push   $0x0
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	6a 02                	push   $0x2
  802685:	e8 96 ff ff ff       	call   802620 <syscall>
  80268a:	83 c4 18             	add    $0x18,%esp
}
  80268d:	c9                   	leave  
  80268e:	c3                   	ret    

0080268f <sys_lock_cons>:

void sys_lock_cons(void)
{
  80268f:	55                   	push   %ebp
  802690:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 03                	push   $0x3
  80269e:	e8 7d ff ff ff       	call   802620 <syscall>
  8026a3:	83 c4 18             	add    $0x18,%esp
}
  8026a6:	90                   	nop
  8026a7:	c9                   	leave  
  8026a8:	c3                   	ret    

008026a9 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026a9:	55                   	push   %ebp
  8026aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026ac:	6a 00                	push   $0x0
  8026ae:	6a 00                	push   $0x0
  8026b0:	6a 00                	push   $0x0
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 04                	push   $0x4
  8026b8:	e8 63 ff ff ff       	call   802620 <syscall>
  8026bd:	83 c4 18             	add    $0x18,%esp
}
  8026c0:	90                   	nop
  8026c1:	c9                   	leave  
  8026c2:	c3                   	ret    

008026c3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8026c3:	55                   	push   %ebp
  8026c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8026c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	52                   	push   %edx
  8026d3:	50                   	push   %eax
  8026d4:	6a 08                	push   $0x8
  8026d6:	e8 45 ff ff ff       	call   802620 <syscall>
  8026db:	83 c4 18             	add    $0x18,%esp
}
  8026de:	c9                   	leave  
  8026df:	c3                   	ret    

008026e0 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026e0:	55                   	push   %ebp
  8026e1:	89 e5                	mov    %esp,%ebp
  8026e3:	56                   	push   %esi
  8026e4:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026e5:	8b 75 18             	mov    0x18(%ebp),%esi
  8026e8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026eb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f4:	56                   	push   %esi
  8026f5:	53                   	push   %ebx
  8026f6:	51                   	push   %ecx
  8026f7:	52                   	push   %edx
  8026f8:	50                   	push   %eax
  8026f9:	6a 09                	push   $0x9
  8026fb:	e8 20 ff ff ff       	call   802620 <syscall>
  802700:	83 c4 18             	add    $0x18,%esp
}
  802703:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802706:	5b                   	pop    %ebx
  802707:	5e                   	pop    %esi
  802708:	5d                   	pop    %ebp
  802709:	c3                   	ret    

0080270a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80270a:	55                   	push   %ebp
  80270b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	ff 75 08             	pushl  0x8(%ebp)
  802718:	6a 0a                	push   $0xa
  80271a:	e8 01 ff ff ff       	call   802620 <syscall>
  80271f:	83 c4 18             	add    $0x18,%esp
}
  802722:	c9                   	leave  
  802723:	c3                   	ret    

00802724 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802724:	55                   	push   %ebp
  802725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	ff 75 0c             	pushl  0xc(%ebp)
  802730:	ff 75 08             	pushl  0x8(%ebp)
  802733:	6a 0b                	push   $0xb
  802735:	e8 e6 fe ff ff       	call   802620 <syscall>
  80273a:	83 c4 18             	add    $0x18,%esp
}
  80273d:	c9                   	leave  
  80273e:	c3                   	ret    

0080273f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80273f:	55                   	push   %ebp
  802740:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 0c                	push   $0xc
  80274e:	e8 cd fe ff ff       	call   802620 <syscall>
  802753:	83 c4 18             	add    $0x18,%esp
}
  802756:	c9                   	leave  
  802757:	c3                   	ret    

00802758 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802758:	55                   	push   %ebp
  802759:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 00                	push   $0x0
  802765:	6a 0d                	push   $0xd
  802767:	e8 b4 fe ff ff       	call   802620 <syscall>
  80276c:	83 c4 18             	add    $0x18,%esp
}
  80276f:	c9                   	leave  
  802770:	c3                   	ret    

00802771 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802771:	55                   	push   %ebp
  802772:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802774:	6a 00                	push   $0x0
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 0e                	push   $0xe
  802780:	e8 9b fe ff ff       	call   802620 <syscall>
  802785:	83 c4 18             	add    $0x18,%esp
}
  802788:	c9                   	leave  
  802789:	c3                   	ret    

0080278a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80278a:	55                   	push   %ebp
  80278b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	6a 0f                	push   $0xf
  802799:	e8 82 fe ff ff       	call   802620 <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
}
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027a6:	6a 00                	push   $0x0
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	ff 75 08             	pushl  0x8(%ebp)
  8027b1:	6a 10                	push   $0x10
  8027b3:	e8 68 fe ff ff       	call   802620 <syscall>
  8027b8:	83 c4 18             	add    $0x18,%esp
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <sys_scarce_memory>:

void sys_scarce_memory()
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 00                	push   $0x0
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 11                	push   $0x11
  8027cc:	e8 4f fe ff ff       	call   802620 <syscall>
  8027d1:	83 c4 18             	add    $0x18,%esp
}
  8027d4:	90                   	nop
  8027d5:	c9                   	leave  
  8027d6:	c3                   	ret    

008027d7 <sys_cputc>:

void
sys_cputc(const char c)
{
  8027d7:	55                   	push   %ebp
  8027d8:	89 e5                	mov    %esp,%ebp
  8027da:	83 ec 04             	sub    $0x4,%esp
  8027dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027e3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	50                   	push   %eax
  8027f0:	6a 01                	push   $0x1
  8027f2:	e8 29 fe ff ff       	call   802620 <syscall>
  8027f7:	83 c4 18             	add    $0x18,%esp
}
  8027fa:	90                   	nop
  8027fb:	c9                   	leave  
  8027fc:	c3                   	ret    

008027fd <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027fd:	55                   	push   %ebp
  8027fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802800:	6a 00                	push   $0x0
  802802:	6a 00                	push   $0x0
  802804:	6a 00                	push   $0x0
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 14                	push   $0x14
  80280c:	e8 0f fe ff ff       	call   802620 <syscall>
  802811:	83 c4 18             	add    $0x18,%esp
}
  802814:	90                   	nop
  802815:	c9                   	leave  
  802816:	c3                   	ret    

00802817 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
  80281a:	83 ec 04             	sub    $0x4,%esp
  80281d:	8b 45 10             	mov    0x10(%ebp),%eax
  802820:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802823:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802826:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80282a:	8b 45 08             	mov    0x8(%ebp),%eax
  80282d:	6a 00                	push   $0x0
  80282f:	51                   	push   %ecx
  802830:	52                   	push   %edx
  802831:	ff 75 0c             	pushl  0xc(%ebp)
  802834:	50                   	push   %eax
  802835:	6a 15                	push   $0x15
  802837:	e8 e4 fd ff ff       	call   802620 <syscall>
  80283c:	83 c4 18             	add    $0x18,%esp
}
  80283f:	c9                   	leave  
  802840:	c3                   	ret    

00802841 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802841:	55                   	push   %ebp
  802842:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802844:	8b 55 10             	mov    0x10(%ebp),%edx
  802847:	8b 45 0c             	mov    0xc(%ebp),%eax
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	52                   	push   %edx
  80284f:	50                   	push   %eax
  802850:	ff 75 08             	pushl  0x8(%ebp)
  802853:	6a 16                	push   $0x16
  802855:	e8 c6 fd ff ff       	call   802620 <syscall>
  80285a:	83 c4 18             	add    $0x18,%esp
}
  80285d:	c9                   	leave  
  80285e:	c3                   	ret    

0080285f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80285f:	55                   	push   %ebp
  802860:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802862:	8b 55 0c             	mov    0xc(%ebp),%edx
  802865:	8b 45 08             	mov    0x8(%ebp),%eax
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	6a 00                	push   $0x0
  80286e:	52                   	push   %edx
  80286f:	50                   	push   %eax
  802870:	6a 17                	push   $0x17
  802872:	e8 a9 fd ff ff       	call   802620 <syscall>
  802877:	83 c4 18             	add    $0x18,%esp
}
  80287a:	c9                   	leave  
  80287b:	c3                   	ret    

0080287c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80287c:	55                   	push   %ebp
  80287d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80287f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802882:	8b 45 08             	mov    0x8(%ebp),%eax
  802885:	6a 00                	push   $0x0
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	52                   	push   %edx
  80288c:	50                   	push   %eax
  80288d:	6a 18                	push   $0x18
  80288f:	e8 8c fd ff ff       	call   802620 <syscall>
  802894:	83 c4 18             	add    $0x18,%esp
}
  802897:	c9                   	leave  
  802898:	c3                   	ret    

00802899 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80289c:	8b 45 08             	mov    0x8(%ebp),%eax
  80289f:	6a 00                	push   $0x0
  8028a1:	ff 75 14             	pushl  0x14(%ebp)
  8028a4:	ff 75 10             	pushl  0x10(%ebp)
  8028a7:	ff 75 0c             	pushl  0xc(%ebp)
  8028aa:	50                   	push   %eax
  8028ab:	6a 19                	push   $0x19
  8028ad:	e8 6e fd ff ff       	call   802620 <syscall>
  8028b2:	83 c4 18             	add    $0x18,%esp
}
  8028b5:	c9                   	leave  
  8028b6:	c3                   	ret    

008028b7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8028b7:	55                   	push   %ebp
  8028b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8028ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bd:	6a 00                	push   $0x0
  8028bf:	6a 00                	push   $0x0
  8028c1:	6a 00                	push   $0x0
  8028c3:	6a 00                	push   $0x0
  8028c5:	50                   	push   %eax
  8028c6:	6a 1a                	push   $0x1a
  8028c8:	e8 53 fd ff ff       	call   802620 <syscall>
  8028cd:	83 c4 18             	add    $0x18,%esp
}
  8028d0:	90                   	nop
  8028d1:	c9                   	leave  
  8028d2:	c3                   	ret    

008028d3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028d3:	55                   	push   %ebp
  8028d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	6a 00                	push   $0x0
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	50                   	push   %eax
  8028e2:	6a 1b                	push   $0x1b
  8028e4:	e8 37 fd ff ff       	call   802620 <syscall>
  8028e9:	83 c4 18             	add    $0x18,%esp
}
  8028ec:	c9                   	leave  
  8028ed:	c3                   	ret    

008028ee <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 05                	push   $0x5
  8028fd:	e8 1e fd ff ff       	call   802620 <syscall>
  802902:	83 c4 18             	add    $0x18,%esp
}
  802905:	c9                   	leave  
  802906:	c3                   	ret    

00802907 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802907:	55                   	push   %ebp
  802908:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 06                	push   $0x6
  802916:	e8 05 fd ff ff       	call   802620 <syscall>
  80291b:	83 c4 18             	add    $0x18,%esp
}
  80291e:	c9                   	leave  
  80291f:	c3                   	ret    

00802920 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802920:	55                   	push   %ebp
  802921:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802923:	6a 00                	push   $0x0
  802925:	6a 00                	push   $0x0
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	6a 07                	push   $0x7
  80292f:	e8 ec fc ff ff       	call   802620 <syscall>
  802934:	83 c4 18             	add    $0x18,%esp
}
  802937:	c9                   	leave  
  802938:	c3                   	ret    

00802939 <sys_exit_env>:


void sys_exit_env(void)
{
  802939:	55                   	push   %ebp
  80293a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80293c:	6a 00                	push   $0x0
  80293e:	6a 00                	push   $0x0
  802940:	6a 00                	push   $0x0
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 1c                	push   $0x1c
  802948:	e8 d3 fc ff ff       	call   802620 <syscall>
  80294d:	83 c4 18             	add    $0x18,%esp
}
  802950:	90                   	nop
  802951:	c9                   	leave  
  802952:	c3                   	ret    

00802953 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802953:	55                   	push   %ebp
  802954:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802956:	6a 00                	push   $0x0
  802958:	6a 00                	push   $0x0
  80295a:	ff 75 10             	pushl  0x10(%ebp)
  80295d:	ff 75 0c             	pushl  0xc(%ebp)
  802960:	ff 75 08             	pushl  0x8(%ebp)
  802963:	6a 13                	push   $0x13
  802965:	e8 b6 fc ff ff       	call   802620 <syscall>
  80296a:	83 c4 18             	add    $0x18,%esp
	return ;
  80296d:	90                   	nop
}
  80296e:	c9                   	leave  
  80296f:	c3                   	ret    

00802970 <sys_rcr2>:
uint32 sys_rcr2()
{
  802970:	55                   	push   %ebp
  802971:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802973:	6a 00                	push   $0x0
  802975:	6a 00                	push   $0x0
  802977:	6a 00                	push   $0x0
  802979:	6a 00                	push   $0x0
  80297b:	6a 00                	push   $0x0
  80297d:	6a 1e                	push   $0x1e
  80297f:	e8 9c fc ff ff       	call   802620 <syscall>
  802984:	83 c4 18             	add    $0x18,%esp
}
  802987:	c9                   	leave  
  802988:	c3                   	ret    

00802989 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802989:	55                   	push   %ebp
  80298a:	89 e5                	mov    %esp,%ebp
  80298c:	83 ec 04             	sub    $0x4,%esp
  80298f:	8b 45 08             	mov    0x8(%ebp),%eax
  802992:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802995:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802999:	6a 00                	push   $0x0
  80299b:	6a 00                	push   $0x0
  80299d:	6a 00                	push   $0x0
  80299f:	6a 00                	push   $0x0
  8029a1:	50                   	push   %eax
  8029a2:	6a 1f                	push   $0x1f
  8029a4:	e8 77 fc ff ff       	call   802620 <syscall>
  8029a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8029ac:	90                   	nop
}
  8029ad:	c9                   	leave  
  8029ae:	c3                   	ret    

008029af <rsttst>:
void rsttst()
{
  8029af:	55                   	push   %ebp
  8029b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8029b2:	6a 00                	push   $0x0
  8029b4:	6a 00                	push   $0x0
  8029b6:	6a 00                	push   $0x0
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 00                	push   $0x0
  8029bc:	6a 21                	push   $0x21
  8029be:	e8 5d fc ff ff       	call   802620 <syscall>
  8029c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c6:	90                   	nop
}
  8029c7:	c9                   	leave  
  8029c8:	c3                   	ret    

008029c9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8029c9:	55                   	push   %ebp
  8029ca:	89 e5                	mov    %esp,%ebp
  8029cc:	83 ec 04             	sub    $0x4,%esp
  8029cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8029d2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029d5:	8b 55 18             	mov    0x18(%ebp),%edx
  8029d8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029dc:	52                   	push   %edx
  8029dd:	50                   	push   %eax
  8029de:	ff 75 10             	pushl  0x10(%ebp)
  8029e1:	ff 75 0c             	pushl  0xc(%ebp)
  8029e4:	ff 75 08             	pushl  0x8(%ebp)
  8029e7:	6a 20                	push   $0x20
  8029e9:	e8 32 fc ff ff       	call   802620 <syscall>
  8029ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f1:	90                   	nop
}
  8029f2:	c9                   	leave  
  8029f3:	c3                   	ret    

008029f4 <chktst>:
void chktst(uint32 n)
{
  8029f4:	55                   	push   %ebp
  8029f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	6a 00                	push   $0x0
  8029fd:	6a 00                	push   $0x0
  8029ff:	ff 75 08             	pushl  0x8(%ebp)
  802a02:	6a 22                	push   $0x22
  802a04:	e8 17 fc ff ff       	call   802620 <syscall>
  802a09:	83 c4 18             	add    $0x18,%esp
	return ;
  802a0c:	90                   	nop
}
  802a0d:	c9                   	leave  
  802a0e:	c3                   	ret    

00802a0f <inctst>:

void inctst()
{
  802a0f:	55                   	push   %ebp
  802a10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a12:	6a 00                	push   $0x0
  802a14:	6a 00                	push   $0x0
  802a16:	6a 00                	push   $0x0
  802a18:	6a 00                	push   $0x0
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 23                	push   $0x23
  802a1e:	e8 fd fb ff ff       	call   802620 <syscall>
  802a23:	83 c4 18             	add    $0x18,%esp
	return ;
  802a26:	90                   	nop
}
  802a27:	c9                   	leave  
  802a28:	c3                   	ret    

00802a29 <gettst>:
uint32 gettst()
{
  802a29:	55                   	push   %ebp
  802a2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	6a 00                	push   $0x0
  802a32:	6a 00                	push   $0x0
  802a34:	6a 00                	push   $0x0
  802a36:	6a 24                	push   $0x24
  802a38:	e8 e3 fb ff ff       	call   802620 <syscall>
  802a3d:	83 c4 18             	add    $0x18,%esp
}
  802a40:	c9                   	leave  
  802a41:	c3                   	ret    

00802a42 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a42:	55                   	push   %ebp
  802a43:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a45:	6a 00                	push   $0x0
  802a47:	6a 00                	push   $0x0
  802a49:	6a 00                	push   $0x0
  802a4b:	6a 00                	push   $0x0
  802a4d:	6a 00                	push   $0x0
  802a4f:	6a 25                	push   $0x25
  802a51:	e8 ca fb ff ff       	call   802620 <syscall>
  802a56:	83 c4 18             	add    $0x18,%esp
  802a59:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	return uheapPlaceStrategy ;
  802a5e:	a1 b8 50 98 00       	mov    0x9850b8,%eax
}
  802a63:	c9                   	leave  
  802a64:	c3                   	ret    

00802a65 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a65:	55                   	push   %ebp
  802a66:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a68:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6b:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a70:	6a 00                	push   $0x0
  802a72:	6a 00                	push   $0x0
  802a74:	6a 00                	push   $0x0
  802a76:	6a 00                	push   $0x0
  802a78:	ff 75 08             	pushl  0x8(%ebp)
  802a7b:	6a 26                	push   $0x26
  802a7d:	e8 9e fb ff ff       	call   802620 <syscall>
  802a82:	83 c4 18             	add    $0x18,%esp
	return ;
  802a85:	90                   	nop
}
  802a86:	c9                   	leave  
  802a87:	c3                   	ret    

00802a88 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a88:	55                   	push   %ebp
  802a89:	89 e5                	mov    %esp,%ebp
  802a8b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a8c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a8f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a92:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a95:	8b 45 08             	mov    0x8(%ebp),%eax
  802a98:	6a 00                	push   $0x0
  802a9a:	53                   	push   %ebx
  802a9b:	51                   	push   %ecx
  802a9c:	52                   	push   %edx
  802a9d:	50                   	push   %eax
  802a9e:	6a 27                	push   $0x27
  802aa0:	e8 7b fb ff ff       	call   802620 <syscall>
  802aa5:	83 c4 18             	add    $0x18,%esp
}
  802aa8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802aab:	c9                   	leave  
  802aac:	c3                   	ret    

00802aad <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802aad:	55                   	push   %ebp
  802aae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802ab0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab6:	6a 00                	push   $0x0
  802ab8:	6a 00                	push   $0x0
  802aba:	6a 00                	push   $0x0
  802abc:	52                   	push   %edx
  802abd:	50                   	push   %eax
  802abe:	6a 28                	push   $0x28
  802ac0:	e8 5b fb ff ff       	call   802620 <syscall>
  802ac5:	83 c4 18             	add    $0x18,%esp
}
  802ac8:	c9                   	leave  
  802ac9:	c3                   	ret    

00802aca <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802aca:	55                   	push   %ebp
  802acb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802acd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ad0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad6:	6a 00                	push   $0x0
  802ad8:	51                   	push   %ecx
  802ad9:	ff 75 10             	pushl  0x10(%ebp)
  802adc:	52                   	push   %edx
  802add:	50                   	push   %eax
  802ade:	6a 29                	push   $0x29
  802ae0:	e8 3b fb ff ff       	call   802620 <syscall>
  802ae5:	83 c4 18             	add    $0x18,%esp
}
  802ae8:	c9                   	leave  
  802ae9:	c3                   	ret    

00802aea <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802aea:	55                   	push   %ebp
  802aeb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802aed:	6a 00                	push   $0x0
  802aef:	6a 00                	push   $0x0
  802af1:	ff 75 10             	pushl  0x10(%ebp)
  802af4:	ff 75 0c             	pushl  0xc(%ebp)
  802af7:	ff 75 08             	pushl  0x8(%ebp)
  802afa:	6a 12                	push   $0x12
  802afc:	e8 1f fb ff ff       	call   802620 <syscall>
  802b01:	83 c4 18             	add    $0x18,%esp
	return ;
  802b04:	90                   	nop
}
  802b05:	c9                   	leave  
  802b06:	c3                   	ret    

00802b07 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b07:	55                   	push   %ebp
  802b08:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b10:	6a 00                	push   $0x0
  802b12:	6a 00                	push   $0x0
  802b14:	6a 00                	push   $0x0
  802b16:	52                   	push   %edx
  802b17:	50                   	push   %eax
  802b18:	6a 2a                	push   $0x2a
  802b1a:	e8 01 fb ff ff       	call   802620 <syscall>
  802b1f:	83 c4 18             	add    $0x18,%esp
	return;
  802b22:	90                   	nop
}
  802b23:	c9                   	leave  
  802b24:	c3                   	ret    

00802b25 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b25:	55                   	push   %ebp
  802b26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b28:	6a 00                	push   $0x0
  802b2a:	6a 00                	push   $0x0
  802b2c:	6a 00                	push   $0x0
  802b2e:	6a 00                	push   $0x0
  802b30:	6a 00                	push   $0x0
  802b32:	6a 2b                	push   $0x2b
  802b34:	e8 e7 fa ff ff       	call   802620 <syscall>
  802b39:	83 c4 18             	add    $0x18,%esp
}
  802b3c:	c9                   	leave  
  802b3d:	c3                   	ret    

00802b3e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b3e:	55                   	push   %ebp
  802b3f:	89 e5                	mov    %esp,%ebp
  802b41:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b44:	83 ec 04             	sub    $0x4,%esp
  802b47:	68 2c 3f 80 00       	push   $0x803f2c
  802b4c:	68 0a 01 00 00       	push   $0x10a
  802b51:	68 3c 3f 80 00       	push   $0x803f3c
  802b56:	e8 e4 07 00 00       	call   80333f <_panic>

00802b5b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b5b:	55                   	push   %ebp
  802b5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b5e:	6a 00                	push   $0x0
  802b60:	6a 00                	push   $0x0
  802b62:	6a 00                	push   $0x0
  802b64:	ff 75 0c             	pushl  0xc(%ebp)
  802b67:	ff 75 08             	pushl  0x8(%ebp)
  802b6a:	6a 33                	push   $0x33
  802b6c:	e8 af fa ff ff       	call   802620 <syscall>
  802b71:	83 c4 18             	add    $0x18,%esp
	return;
  802b74:	90                   	nop
}
  802b75:	c9                   	leave  
  802b76:	c3                   	ret    

00802b77 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b77:	55                   	push   %ebp
  802b78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b7a:	6a 00                	push   $0x0
  802b7c:	6a 00                	push   $0x0
  802b7e:	6a 00                	push   $0x0
  802b80:	ff 75 0c             	pushl  0xc(%ebp)
  802b83:	ff 75 08             	pushl  0x8(%ebp)
  802b86:	6a 34                	push   $0x34
  802b88:	e8 93 fa ff ff       	call   802620 <syscall>
  802b8d:	83 c4 18             	add    $0x18,%esp
	return ;
  802b90:	90                   	nop
}
  802b91:	c9                   	leave  
  802b92:	c3                   	ret    

00802b93 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b93:	55                   	push   %ebp
  802b94:	89 e5                	mov    %esp,%ebp
  802b96:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b99:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ba0:	eb 36                	jmp    802bd8 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ba2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ba5:	c1 e0 04             	shl    $0x4,%eax
  802ba8:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802bad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bb6:	c1 e0 04             	shl    $0x4,%eax
  802bb9:	05 e4 50 a0 00       	add    $0xa050e4,%eax
  802bbe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bc7:	c1 e0 04             	shl    $0x4,%eax
  802bca:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802bcf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bd5:	ff 45 fc             	incl   -0x4(%ebp)
  802bd8:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802bdc:	7e c4                	jle    802ba2 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802bde:	90                   	nop
  802bdf:	c9                   	leave  
  802be0:	c3                   	ret    

00802be1 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802be1:	55                   	push   %ebp
  802be2:	89 e5                	mov    %esp,%ebp
  802be4:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802be7:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bee:	eb 24                	jmp    802c14 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bf0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bf3:	c1 e0 04             	shl    $0x4,%eax
  802bf6:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802bfb:	8b 00                	mov    (%eax),%eax
  802bfd:	83 ec 04             	sub    $0x4,%esp
  802c00:	50                   	push   %eax
  802c01:	ff 75 f4             	pushl  -0xc(%ebp)
  802c04:	68 4c 3f 80 00       	push   $0x803f4c
  802c09:	e8 4c e1 ff ff       	call   800d5a <cprintf>
  802c0e:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c11:	ff 45 f4             	incl   -0xc(%ebp)
  802c14:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c18:	7e d6                	jle    802bf0 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c1a:	90                   	nop
  802c1b:	c9                   	leave  
  802c1c:	c3                   	ret    

00802c1d <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802c1d:	55                   	push   %ebp
  802c1e:	89 e5                	mov    %esp,%ebp
  802c20:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c23:	8b 45 08             	mov    0x8(%ebp),%eax
  802c26:	83 e8 0a             	sub    $0xa,%eax
  802c29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c2f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c32:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c35:	8a 00                	mov    (%eax),%al
  802c37:	0f b6 c0             	movzbl %al,%eax
  802c3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802c3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c40:	ba 01 00 00 00       	mov    $0x1,%edx
  802c45:	88 c1                	mov    %al,%cl
  802c47:	d3 e2                	shl    %cl,%edx
  802c49:	89 d0                	mov    %edx,%eax

}
  802c4b:	c9                   	leave  
  802c4c:	c3                   	ret    

00802c4d <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c4d:	55                   	push   %ebp
  802c4e:	89 e5                	mov    %esp,%ebp
  802c50:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c57:	75 0a                	jne    802c63 <alloc_block+0x16>
  802c59:	b8 00 00 00 00       	mov    $0x0,%eax
  802c5e:	e9 9e 04 00 00       	jmp    803101 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c63:	8b 45 08             	mov    0x8(%ebp),%eax
  802c66:	83 c0 0a             	add    $0xa,%eax
  802c69:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c6c:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c73:	eb 1e                	jmp    802c93 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c78:	ba 01 00 00 00       	mov    $0x1,%edx
  802c7d:	88 c1                	mov    %al,%cl
  802c7f:	d3 e2                	shl    %cl,%edx
  802c81:	89 d0                	mov    %edx,%eax
  802c83:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802c86:	72 08                	jb     802c90 <alloc_block+0x43>
			level=i;
  802c88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c8e:	eb 09                	jmp    802c99 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c90:	ff 45 f0             	incl   -0x10(%ebp)
  802c93:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c97:	7e dc                	jle    802c75 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802c99:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ca0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802ca6:	eb 23                	jmp    802ccb <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802ca8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cab:	c1 e0 04             	shl    $0x4,%eax
  802cae:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802cb3:	8b 00                	mov    (%eax),%eax
  802cb5:	85 c0                	test   %eax,%eax
  802cb7:	74 0f                	je     802cc8 <alloc_block+0x7b>
			found = 1;
  802cb9:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802cc0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802cc6:	eb 09                	jmp    802cd1 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802cc8:	ff 45 e4             	incl   -0x1c(%ebp)
  802ccb:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ccf:	7e d7                	jle    802ca8 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802cd1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802cd5:	0f 85 4e 03 00 00    	jne    803029 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802cdb:	e8 f7 f2 ff ff       	call   801fd7 <create_buddy_space>
  802ce0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ce3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ce7:	75 0a                	jne    802cf3 <alloc_block+0xa6>
  802ce9:	b8 00 00 00 00       	mov    $0x0,%eax
  802cee:	e9 0e 04 00 00       	jmp    803101 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802cf3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cf6:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802cf9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cfc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802cff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d02:	05 00 08 00 00       	add    $0x800,%eax
  802d07:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d0a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d0d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d13:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d17:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d1a:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802d1d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d20:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d24:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d27:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d2a:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d2e:	75 14                	jne    802d44 <alloc_block+0xf7>
  802d30:	83 ec 04             	sub    $0x4,%esp
  802d33:	68 5c 3f 80 00       	push   $0x803f5c
  802d38:	6a 5a                	push   $0x5a
  802d3a:	68 7f 3f 80 00       	push   $0x803f7f
  802d3f:	e8 fb 05 00 00       	call   80333f <_panic>
  802d44:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802d4a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d4d:	89 50 02             	mov    %edx,0x2(%eax)
  802d50:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d53:	8b 40 02             	mov    0x2(%eax),%eax
  802d56:	85 c0                	test   %eax,%eax
  802d58:	74 0d                	je     802d67 <alloc_block+0x11a>
  802d5a:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802d5f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d62:	89 50 06             	mov    %edx,0x6(%eax)
  802d65:	eb 08                	jmp    802d6f <alloc_block+0x122>
  802d67:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d6a:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802d6f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d72:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802d77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d7a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d81:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802d86:	40                   	inc    %eax
  802d87:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802d8c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d90:	75 14                	jne    802da6 <alloc_block+0x159>
  802d92:	83 ec 04             	sub    $0x4,%esp
  802d95:	68 5c 3f 80 00       	push   $0x803f5c
  802d9a:	6a 5b                	push   $0x5b
  802d9c:	68 7f 3f 80 00       	push   $0x803f7f
  802da1:	e8 99 05 00 00       	call   80333f <_panic>
  802da6:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802dac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802daf:	89 50 02             	mov    %edx,0x2(%eax)
  802db2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db5:	8b 40 02             	mov    0x2(%eax),%eax
  802db8:	85 c0                	test   %eax,%eax
  802dba:	74 0d                	je     802dc9 <alloc_block+0x17c>
  802dbc:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802dc1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802dc4:	89 50 06             	mov    %edx,0x6(%eax)
  802dc7:	eb 08                	jmp    802dd1 <alloc_block+0x184>
  802dc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dcc:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802dd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd4:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802dd9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ddc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802de3:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802de8:	40                   	inc    %eax
  802de9:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		first_free_level=BUDDY_UPPER_LEVEL;
  802dee:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802df5:	e9 2f 02 00 00       	jmp    803029 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802dfa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dfd:	c1 e0 04             	shl    $0x4,%eax
  802e00:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802e05:	8b 00                	mov    (%eax),%eax
  802e07:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e0a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e0e:	75 14                	jne    802e24 <alloc_block+0x1d7>
  802e10:	83 ec 04             	sub    $0x4,%esp
  802e13:	68 97 3f 80 00       	push   $0x803f97
  802e18:	6a 62                	push   $0x62
  802e1a:	68 7f 3f 80 00       	push   $0x803f7f
  802e1f:	e8 1b 05 00 00       	call   80333f <_panic>
  802e24:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e27:	8b 40 02             	mov    0x2(%eax),%eax
  802e2a:	85 c0                	test   %eax,%eax
  802e2c:	74 11                	je     802e3f <alloc_block+0x1f2>
  802e2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e31:	8b 40 02             	mov    0x2(%eax),%eax
  802e34:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e37:	8b 52 06             	mov    0x6(%edx),%edx
  802e3a:	89 50 06             	mov    %edx,0x6(%eax)
  802e3d:	eb 14                	jmp    802e53 <alloc_block+0x206>
  802e3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e42:	8b 40 06             	mov    0x6(%eax),%eax
  802e45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e48:	c1 e2 04             	shl    $0x4,%edx
  802e4b:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  802e51:	89 02                	mov    %eax,(%edx)
  802e53:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e56:	8b 40 06             	mov    0x6(%eax),%eax
  802e59:	85 c0                	test   %eax,%eax
  802e5b:	74 11                	je     802e6e <alloc_block+0x221>
  802e5d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e60:	8b 40 06             	mov    0x6(%eax),%eax
  802e63:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e66:	8b 52 02             	mov    0x2(%edx),%edx
  802e69:	89 50 02             	mov    %edx,0x2(%eax)
  802e6c:	eb 14                	jmp    802e82 <alloc_block+0x235>
  802e6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e71:	8b 40 02             	mov    0x2(%eax),%eax
  802e74:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e77:	c1 e2 04             	shl    $0x4,%edx
  802e7a:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  802e80:	89 02                	mov    %eax,(%edx)
  802e82:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e85:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e8f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e99:	c1 e0 04             	shl    $0x4,%eax
  802e9c:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802ea1:	8b 00                	mov    (%eax),%eax
  802ea3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ea6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea9:	c1 e0 04             	shl    $0x4,%eax
  802eac:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802eb1:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802eb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb6:	48                   	dec    %eax
  802eb7:	ba 01 00 00 00       	mov    $0x1,%edx
  802ebc:	88 c1                	mov    %al,%cl
  802ebe:	d3 e2                	shl    %cl,%edx
  802ec0:	89 d0                	mov    %edx,%eax
  802ec2:	89 c2                	mov    %eax,%edx
  802ec4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec7:	31 d0                	xor    %edx,%eax
  802ec9:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ecc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ecf:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802ed2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed5:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802edb:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802edd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ee0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ee4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802eeb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eee:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ef1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ef4:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ef6:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802efa:	75 14                	jne    802f10 <alloc_block+0x2c3>
  802efc:	83 ec 04             	sub    $0x4,%esp
  802eff:	68 5c 3f 80 00       	push   $0x803f5c
  802f04:	6a 69                	push   $0x69
  802f06:	68 7f 3f 80 00       	push   $0x803f7f
  802f0b:	e8 2f 04 00 00       	call   80333f <_panic>
  802f10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f13:	48                   	dec    %eax
  802f14:	c1 e0 04             	shl    $0x4,%eax
  802f17:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802f1c:	8b 10                	mov    (%eax),%edx
  802f1e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f21:	89 50 02             	mov    %edx,0x2(%eax)
  802f24:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f27:	8b 40 02             	mov    0x2(%eax),%eax
  802f2a:	85 c0                	test   %eax,%eax
  802f2c:	74 16                	je     802f44 <alloc_block+0x2f7>
  802f2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f31:	48                   	dec    %eax
  802f32:	c1 e0 04             	shl    $0x4,%eax
  802f35:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802f3a:	8b 00                	mov    (%eax),%eax
  802f3c:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802f3f:	89 50 06             	mov    %edx,0x6(%eax)
  802f42:	eb 12                	jmp    802f56 <alloc_block+0x309>
  802f44:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f47:	48                   	dec    %eax
  802f48:	c1 e0 04             	shl    $0x4,%eax
  802f4b:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802f51:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f54:	89 02                	mov    %eax,(%edx)
  802f56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f59:	48                   	dec    %eax
  802f5a:	c1 e0 04             	shl    $0x4,%eax
  802f5d:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802f63:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f66:	89 02                	mov    %eax,(%edx)
  802f68:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f6b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f75:	48                   	dec    %eax
  802f76:	89 c2                	mov    %eax,%edx
  802f78:	c1 e2 04             	shl    $0x4,%edx
  802f7b:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  802f81:	8b 12                	mov    (%edx),%edx
  802f83:	42                   	inc    %edx
  802f84:	c1 e0 04             	shl    $0x4,%eax
  802f87:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802f8c:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802f8e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f92:	75 14                	jne    802fa8 <alloc_block+0x35b>
  802f94:	83 ec 04             	sub    $0x4,%esp
  802f97:	68 5c 3f 80 00       	push   $0x803f5c
  802f9c:	6a 6a                	push   $0x6a
  802f9e:	68 7f 3f 80 00       	push   $0x803f7f
  802fa3:	e8 97 03 00 00       	call   80333f <_panic>
  802fa8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fab:	48                   	dec    %eax
  802fac:	c1 e0 04             	shl    $0x4,%eax
  802faf:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802fb4:	8b 10                	mov    (%eax),%edx
  802fb6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fb9:	89 50 02             	mov    %edx,0x2(%eax)
  802fbc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fbf:	8b 40 02             	mov    0x2(%eax),%eax
  802fc2:	85 c0                	test   %eax,%eax
  802fc4:	74 16                	je     802fdc <alloc_block+0x38f>
  802fc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc9:	48                   	dec    %eax
  802fca:	c1 e0 04             	shl    $0x4,%eax
  802fcd:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802fd2:	8b 00                	mov    (%eax),%eax
  802fd4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802fd7:	89 50 06             	mov    %edx,0x6(%eax)
  802fda:	eb 12                	jmp    802fee <alloc_block+0x3a1>
  802fdc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fdf:	48                   	dec    %eax
  802fe0:	c1 e0 04             	shl    $0x4,%eax
  802fe3:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802fe9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fec:	89 02                	mov    %eax,(%edx)
  802fee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ff1:	48                   	dec    %eax
  802ff2:	c1 e0 04             	shl    $0x4,%eax
  802ff5:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802ffb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ffe:	89 02                	mov    %eax,(%edx)
  803000:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803003:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80300a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80300d:	48                   	dec    %eax
  80300e:	89 c2                	mov    %eax,%edx
  803010:	c1 e2 04             	shl    $0x4,%edx
  803013:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  803019:	8b 12                	mov    (%edx),%edx
  80301b:	42                   	inc    %edx
  80301c:	c1 e0 04             	shl    $0x4,%eax
  80301f:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  803024:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803026:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803029:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80302c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80302f:	0f 87 c5 fd ff ff    	ja     802dfa <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803035:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803038:	c1 e0 04             	shl    $0x4,%eax
  80303b:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  803040:	8b 00                	mov    (%eax),%eax
  803042:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803045:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803049:	75 14                	jne    80305f <alloc_block+0x412>
  80304b:	83 ec 04             	sub    $0x4,%esp
  80304e:	68 97 3f 80 00       	push   $0x803f97
  803053:	6a 6e                	push   $0x6e
  803055:	68 7f 3f 80 00       	push   $0x803f7f
  80305a:	e8 e0 02 00 00       	call   80333f <_panic>
  80305f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803062:	8b 40 02             	mov    0x2(%eax),%eax
  803065:	85 c0                	test   %eax,%eax
  803067:	74 11                	je     80307a <alloc_block+0x42d>
  803069:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80306c:	8b 40 02             	mov    0x2(%eax),%eax
  80306f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803072:	8b 52 06             	mov    0x6(%edx),%edx
  803075:	89 50 06             	mov    %edx,0x6(%eax)
  803078:	eb 14                	jmp    80308e <alloc_block+0x441>
  80307a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80307d:	8b 40 06             	mov    0x6(%eax),%eax
  803080:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803083:	c1 e2 04             	shl    $0x4,%edx
  803086:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  80308c:	89 02                	mov    %eax,(%edx)
  80308e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803091:	8b 40 06             	mov    0x6(%eax),%eax
  803094:	85 c0                	test   %eax,%eax
  803096:	74 11                	je     8030a9 <alloc_block+0x45c>
  803098:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80309b:	8b 40 06             	mov    0x6(%eax),%eax
  80309e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030a1:	8b 52 02             	mov    0x2(%edx),%edx
  8030a4:	89 50 02             	mov    %edx,0x2(%eax)
  8030a7:	eb 14                	jmp    8030bd <alloc_block+0x470>
  8030a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030ac:	8b 40 02             	mov    0x2(%eax),%eax
  8030af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030b2:	c1 e2 04             	shl    $0x4,%edx
  8030b5:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  8030bb:	89 02                	mov    %eax,(%edx)
  8030bd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030c0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030c7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030ca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d4:	c1 e0 04             	shl    $0x4,%eax
  8030d7:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  8030dc:	8b 00                	mov    (%eax),%eax
  8030de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e4:	c1 e0 04             	shl    $0x4,%eax
  8030e7:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  8030ec:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8030ee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8030f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f8:	83 c0 0a             	add    $0xa,%eax
  8030fb:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8030fe:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803101:	c9                   	leave  
  803102:	c3                   	ret    

00803103 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803103:	55                   	push   %ebp
  803104:	89 e5                	mov    %esp,%ebp
  803106:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803109:	8b 45 08             	mov    0x8(%ebp),%eax
  80310c:	83 e8 0a             	sub    $0xa,%eax
  80310f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803112:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803115:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803118:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80311b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80311f:	e9 1a 01 00 00       	jmp    80323e <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803124:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803127:	83 c0 0a             	add    $0xa,%eax
  80312a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80312d:	ff 75 ec             	pushl  -0x14(%ebp)
  803130:	e8 e8 fa ff ff       	call   802c1d <get_block_size>
  803135:	83 c4 04             	add    $0x4,%esp
  803138:	33 45 f4             	xor    -0xc(%ebp),%eax
  80313b:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80313e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803141:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803144:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803147:	8a 40 01             	mov    0x1(%eax),%al
  80314a:	3c 01                	cmp    $0x1,%al
  80314c:	0f 85 f9 00 00 00    	jne    80324b <free_block+0x148>
  803152:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803155:	8a 10                	mov    (%eax),%dl
  803157:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315a:	8a 00                	mov    (%eax),%al
  80315c:	38 c2                	cmp    %al,%dl
  80315e:	0f 85 e7 00 00 00    	jne    80324b <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803164:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803167:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80316a:	73 06                	jae    803172 <free_block+0x6f>
  80316c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80316f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803172:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803176:	75 17                	jne    80318f <free_block+0x8c>
  803178:	83 ec 04             	sub    $0x4,%esp
  80317b:	68 97 3f 80 00       	push   $0x803f97
  803180:	68 83 00 00 00       	push   $0x83
  803185:	68 7f 3f 80 00       	push   $0x803f7f
  80318a:	e8 b0 01 00 00       	call   80333f <_panic>
  80318f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803192:	8b 40 02             	mov    0x2(%eax),%eax
  803195:	85 c0                	test   %eax,%eax
  803197:	74 11                	je     8031aa <free_block+0xa7>
  803199:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80319c:	8b 40 02             	mov    0x2(%eax),%eax
  80319f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031a2:	8b 52 06             	mov    0x6(%edx),%edx
  8031a5:	89 50 06             	mov    %edx,0x6(%eax)
  8031a8:	eb 19                	jmp    8031c3 <free_block+0xc0>
  8031aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ad:	8a 00                	mov    (%eax),%al
  8031af:	0f b6 d0             	movzbl %al,%edx
  8031b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b5:	8b 40 06             	mov    0x6(%eax),%eax
  8031b8:	c1 e2 04             	shl    $0x4,%edx
  8031bb:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  8031c1:	89 02                	mov    %eax,(%edx)
  8031c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031c6:	8b 40 06             	mov    0x6(%eax),%eax
  8031c9:	85 c0                	test   %eax,%eax
  8031cb:	74 11                	je     8031de <free_block+0xdb>
  8031cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031d0:	8b 40 06             	mov    0x6(%eax),%eax
  8031d3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031d6:	8b 52 02             	mov    0x2(%edx),%edx
  8031d9:	89 50 02             	mov    %edx,0x2(%eax)
  8031dc:	eb 19                	jmp    8031f7 <free_block+0xf4>
  8031de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e1:	8a 00                	mov    (%eax),%al
  8031e3:	0f b6 d0             	movzbl %al,%edx
  8031e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e9:	8b 40 02             	mov    0x2(%eax),%eax
  8031ec:	c1 e2 04             	shl    $0x4,%edx
  8031ef:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  8031f5:	89 02                	mov    %eax,(%edx)
  8031f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031fa:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803201:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803204:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80320b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320e:	8a 00                	mov    (%eax),%al
  803210:	0f b6 c0             	movzbl %al,%eax
  803213:	89 c2                	mov    %eax,%edx
  803215:	c1 e2 04             	shl    $0x4,%edx
  803218:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  80321e:	8b 12                	mov    (%edx),%edx
  803220:	4a                   	dec    %edx
  803221:	c1 e0 04             	shl    $0x4,%eax
  803224:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  803229:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80322b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80322e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803231:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803234:	8a 00                	mov    (%eax),%al
  803236:	8d 50 01             	lea    0x1(%eax),%edx
  803239:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80323c:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80323e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803241:	8a 00                	mov    (%eax),%al
  803243:	3c 0b                	cmp    $0xb,%al
  803245:	0f 86 d9 fe ff ff    	jbe    803124 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80324b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80324e:	8a 00                	mov    (%eax),%al
  803250:	3c 0b                	cmp    $0xb,%al
  803252:	76 1c                	jbe    803270 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803254:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803257:	83 c0 0a             	add    $0xa,%eax
  80325a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80325d:	83 ec 0c             	sub    $0xc,%esp
  803260:	ff 75 e0             	pushl  -0x20(%ebp)
  803263:	e8 b9 ed ff ff       	call   802021 <delete_buddy_space>
  803268:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80326b:	e9 af 00 00 00       	jmp    80331f <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803270:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803274:	75 17                	jne    80328d <free_block+0x18a>
  803276:	83 ec 04             	sub    $0x4,%esp
  803279:	68 5c 3f 80 00       	push   $0x803f5c
  80327e:	68 8d 00 00 00       	push   $0x8d
  803283:	68 7f 3f 80 00       	push   $0x803f7f
  803288:	e8 b2 00 00 00       	call   80333f <_panic>
  80328d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803290:	8a 00                	mov    (%eax),%al
  803292:	0f b6 c0             	movzbl %al,%eax
  803295:	c1 e0 04             	shl    $0x4,%eax
  803298:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  80329d:	8b 10                	mov    (%eax),%edx
  80329f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a2:	89 50 02             	mov    %edx,0x2(%eax)
  8032a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a8:	8b 40 02             	mov    0x2(%eax),%eax
  8032ab:	85 c0                	test   %eax,%eax
  8032ad:	74 1a                	je     8032c9 <free_block+0x1c6>
  8032af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032b2:	8a 00                	mov    (%eax),%al
  8032b4:	0f b6 c0             	movzbl %al,%eax
  8032b7:	c1 e0 04             	shl    $0x4,%eax
  8032ba:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  8032bf:	8b 00                	mov    (%eax),%eax
  8032c1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032c4:	89 50 06             	mov    %edx,0x6(%eax)
  8032c7:	eb 16                	jmp    8032df <free_block+0x1dc>
  8032c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032cc:	8a 00                	mov    (%eax),%al
  8032ce:	0f b6 c0             	movzbl %al,%eax
  8032d1:	c1 e0 04             	shl    $0x4,%eax
  8032d4:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  8032da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032dd:	89 02                	mov    %eax,(%edx)
  8032df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e2:	8a 00                	mov    (%eax),%al
  8032e4:	0f b6 c0             	movzbl %al,%eax
  8032e7:	c1 e0 04             	shl    $0x4,%eax
  8032ea:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  8032f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f3:	89 02                	mov    %eax,(%edx)
  8032f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803302:	8a 00                	mov    (%eax),%al
  803304:	0f b6 c0             	movzbl %al,%eax
  803307:	89 c2                	mov    %eax,%edx
  803309:	c1 e2 04             	shl    $0x4,%edx
  80330c:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  803312:	8b 12                	mov    (%edx),%edx
  803314:	42                   	inc    %edx
  803315:	c1 e0 04             	shl    $0x4,%eax
  803318:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  80331d:	89 10                	mov    %edx,(%eax)
}
  80331f:	90                   	nop
  803320:	c9                   	leave  
  803321:	c3                   	ret    

00803322 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803322:	55                   	push   %ebp
  803323:	89 e5                	mov    %esp,%ebp
  803325:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803328:	83 ec 04             	sub    $0x4,%esp
  80332b:	68 b8 3f 80 00       	push   $0x803fb8
  803330:	68 9c 00 00 00       	push   $0x9c
  803335:	68 7f 3f 80 00       	push   $0x803f7f
  80333a:	e8 00 00 00 00       	call   80333f <_panic>

0080333f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80333f:	55                   	push   %ebp
  803340:	89 e5                	mov    %esp,%ebp
  803342:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803345:	8d 45 10             	lea    0x10(%ebp),%eax
  803348:	83 c0 04             	add    $0x4,%eax
  80334b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80334e:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  803353:	85 c0                	test   %eax,%eax
  803355:	74 16                	je     80336d <_panic+0x2e>
		cprintf("%s: ", argv0);
  803357:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  80335c:	83 ec 08             	sub    $0x8,%esp
  80335f:	50                   	push   %eax
  803360:	68 dc 3f 80 00       	push   $0x803fdc
  803365:	e8 f0 d9 ff ff       	call   800d5a <cprintf>
  80336a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80336d:	a1 04 50 80 00       	mov    0x805004,%eax
  803372:	83 ec 0c             	sub    $0xc,%esp
  803375:	ff 75 0c             	pushl  0xc(%ebp)
  803378:	ff 75 08             	pushl  0x8(%ebp)
  80337b:	50                   	push   %eax
  80337c:	68 e4 3f 80 00       	push   $0x803fe4
  803381:	6a 74                	push   $0x74
  803383:	e8 ff d9 ff ff       	call   800d87 <cprintf_colored>
  803388:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80338b:	8b 45 10             	mov    0x10(%ebp),%eax
  80338e:	83 ec 08             	sub    $0x8,%esp
  803391:	ff 75 f4             	pushl  -0xc(%ebp)
  803394:	50                   	push   %eax
  803395:	e8 51 d9 ff ff       	call   800ceb <vcprintf>
  80339a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80339d:	83 ec 08             	sub    $0x8,%esp
  8033a0:	6a 00                	push   $0x0
  8033a2:	68 0c 40 80 00       	push   $0x80400c
  8033a7:	e8 3f d9 ff ff       	call   800ceb <vcprintf>
  8033ac:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8033af:	e8 b8 d8 ff ff       	call   800c6c <exit>

	// should not return here
	while (1) ;
  8033b4:	eb fe                	jmp    8033b4 <_panic+0x75>

008033b6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8033b6:	55                   	push   %ebp
  8033b7:	89 e5                	mov    %esp,%ebp
  8033b9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8033bc:	a1 20 50 80 00       	mov    0x805020,%eax
  8033c1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8033c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033ca:	39 c2                	cmp    %eax,%edx
  8033cc:	74 14                	je     8033e2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8033ce:	83 ec 04             	sub    $0x4,%esp
  8033d1:	68 10 40 80 00       	push   $0x804010
  8033d6:	6a 26                	push   $0x26
  8033d8:	68 5c 40 80 00       	push   $0x80405c
  8033dd:	e8 5d ff ff ff       	call   80333f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8033e2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8033e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8033f0:	e9 c5 00 00 00       	jmp    8034ba <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8033f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8033ff:	8b 45 08             	mov    0x8(%ebp),%eax
  803402:	01 d0                	add    %edx,%eax
  803404:	8b 00                	mov    (%eax),%eax
  803406:	85 c0                	test   %eax,%eax
  803408:	75 08                	jne    803412 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80340a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80340d:	e9 a5 00 00 00       	jmp    8034b7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803412:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803419:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803420:	eb 69                	jmp    80348b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803422:	a1 20 50 80 00       	mov    0x805020,%eax
  803427:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80342d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803430:	89 d0                	mov    %edx,%eax
  803432:	01 c0                	add    %eax,%eax
  803434:	01 d0                	add    %edx,%eax
  803436:	c1 e0 03             	shl    $0x3,%eax
  803439:	01 c8                	add    %ecx,%eax
  80343b:	8a 40 04             	mov    0x4(%eax),%al
  80343e:	84 c0                	test   %al,%al
  803440:	75 46                	jne    803488 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803442:	a1 20 50 80 00       	mov    0x805020,%eax
  803447:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80344d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803450:	89 d0                	mov    %edx,%eax
  803452:	01 c0                	add    %eax,%eax
  803454:	01 d0                	add    %edx,%eax
  803456:	c1 e0 03             	shl    $0x3,%eax
  803459:	01 c8                	add    %ecx,%eax
  80345b:	8b 00                	mov    (%eax),%eax
  80345d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803460:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803463:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803468:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80346a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803474:	8b 45 08             	mov    0x8(%ebp),%eax
  803477:	01 c8                	add    %ecx,%eax
  803479:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80347b:	39 c2                	cmp    %eax,%edx
  80347d:	75 09                	jne    803488 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80347f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803486:	eb 15                	jmp    80349d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803488:	ff 45 e8             	incl   -0x18(%ebp)
  80348b:	a1 20 50 80 00       	mov    0x805020,%eax
  803490:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803496:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803499:	39 c2                	cmp    %eax,%edx
  80349b:	77 85                	ja     803422 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80349d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8034a1:	75 14                	jne    8034b7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8034a3:	83 ec 04             	sub    $0x4,%esp
  8034a6:	68 68 40 80 00       	push   $0x804068
  8034ab:	6a 3a                	push   $0x3a
  8034ad:	68 5c 40 80 00       	push   $0x80405c
  8034b2:	e8 88 fe ff ff       	call   80333f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8034b7:	ff 45 f0             	incl   -0x10(%ebp)
  8034ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8034c0:	0f 8c 2f ff ff ff    	jl     8033f5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8034c6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8034cd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8034d4:	eb 26                	jmp    8034fc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8034d6:	a1 20 50 80 00       	mov    0x805020,%eax
  8034db:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8034e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034e4:	89 d0                	mov    %edx,%eax
  8034e6:	01 c0                	add    %eax,%eax
  8034e8:	01 d0                	add    %edx,%eax
  8034ea:	c1 e0 03             	shl    $0x3,%eax
  8034ed:	01 c8                	add    %ecx,%eax
  8034ef:	8a 40 04             	mov    0x4(%eax),%al
  8034f2:	3c 01                	cmp    $0x1,%al
  8034f4:	75 03                	jne    8034f9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8034f6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8034f9:	ff 45 e0             	incl   -0x20(%ebp)
  8034fc:	a1 20 50 80 00       	mov    0x805020,%eax
  803501:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803507:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80350a:	39 c2                	cmp    %eax,%edx
  80350c:	77 c8                	ja     8034d6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80350e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803511:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803514:	74 14                	je     80352a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803516:	83 ec 04             	sub    $0x4,%esp
  803519:	68 bc 40 80 00       	push   $0x8040bc
  80351e:	6a 44                	push   $0x44
  803520:	68 5c 40 80 00       	push   $0x80405c
  803525:	e8 15 fe ff ff       	call   80333f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80352a:	90                   	nop
  80352b:	c9                   	leave  
  80352c:	c3                   	ret    
  80352d:	66 90                	xchg   %ax,%ax
  80352f:	90                   	nop

00803530 <__udivdi3>:
  803530:	55                   	push   %ebp
  803531:	57                   	push   %edi
  803532:	56                   	push   %esi
  803533:	53                   	push   %ebx
  803534:	83 ec 1c             	sub    $0x1c,%esp
  803537:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80353b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80353f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803543:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803547:	89 ca                	mov    %ecx,%edx
  803549:	89 f8                	mov    %edi,%eax
  80354b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80354f:	85 f6                	test   %esi,%esi
  803551:	75 2d                	jne    803580 <__udivdi3+0x50>
  803553:	39 cf                	cmp    %ecx,%edi
  803555:	77 65                	ja     8035bc <__udivdi3+0x8c>
  803557:	89 fd                	mov    %edi,%ebp
  803559:	85 ff                	test   %edi,%edi
  80355b:	75 0b                	jne    803568 <__udivdi3+0x38>
  80355d:	b8 01 00 00 00       	mov    $0x1,%eax
  803562:	31 d2                	xor    %edx,%edx
  803564:	f7 f7                	div    %edi
  803566:	89 c5                	mov    %eax,%ebp
  803568:	31 d2                	xor    %edx,%edx
  80356a:	89 c8                	mov    %ecx,%eax
  80356c:	f7 f5                	div    %ebp
  80356e:	89 c1                	mov    %eax,%ecx
  803570:	89 d8                	mov    %ebx,%eax
  803572:	f7 f5                	div    %ebp
  803574:	89 cf                	mov    %ecx,%edi
  803576:	89 fa                	mov    %edi,%edx
  803578:	83 c4 1c             	add    $0x1c,%esp
  80357b:	5b                   	pop    %ebx
  80357c:	5e                   	pop    %esi
  80357d:	5f                   	pop    %edi
  80357e:	5d                   	pop    %ebp
  80357f:	c3                   	ret    
  803580:	39 ce                	cmp    %ecx,%esi
  803582:	77 28                	ja     8035ac <__udivdi3+0x7c>
  803584:	0f bd fe             	bsr    %esi,%edi
  803587:	83 f7 1f             	xor    $0x1f,%edi
  80358a:	75 40                	jne    8035cc <__udivdi3+0x9c>
  80358c:	39 ce                	cmp    %ecx,%esi
  80358e:	72 0a                	jb     80359a <__udivdi3+0x6a>
  803590:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803594:	0f 87 9e 00 00 00    	ja     803638 <__udivdi3+0x108>
  80359a:	b8 01 00 00 00       	mov    $0x1,%eax
  80359f:	89 fa                	mov    %edi,%edx
  8035a1:	83 c4 1c             	add    $0x1c,%esp
  8035a4:	5b                   	pop    %ebx
  8035a5:	5e                   	pop    %esi
  8035a6:	5f                   	pop    %edi
  8035a7:	5d                   	pop    %ebp
  8035a8:	c3                   	ret    
  8035a9:	8d 76 00             	lea    0x0(%esi),%esi
  8035ac:	31 ff                	xor    %edi,%edi
  8035ae:	31 c0                	xor    %eax,%eax
  8035b0:	89 fa                	mov    %edi,%edx
  8035b2:	83 c4 1c             	add    $0x1c,%esp
  8035b5:	5b                   	pop    %ebx
  8035b6:	5e                   	pop    %esi
  8035b7:	5f                   	pop    %edi
  8035b8:	5d                   	pop    %ebp
  8035b9:	c3                   	ret    
  8035ba:	66 90                	xchg   %ax,%ax
  8035bc:	89 d8                	mov    %ebx,%eax
  8035be:	f7 f7                	div    %edi
  8035c0:	31 ff                	xor    %edi,%edi
  8035c2:	89 fa                	mov    %edi,%edx
  8035c4:	83 c4 1c             	add    $0x1c,%esp
  8035c7:	5b                   	pop    %ebx
  8035c8:	5e                   	pop    %esi
  8035c9:	5f                   	pop    %edi
  8035ca:	5d                   	pop    %ebp
  8035cb:	c3                   	ret    
  8035cc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8035d1:	89 eb                	mov    %ebp,%ebx
  8035d3:	29 fb                	sub    %edi,%ebx
  8035d5:	89 f9                	mov    %edi,%ecx
  8035d7:	d3 e6                	shl    %cl,%esi
  8035d9:	89 c5                	mov    %eax,%ebp
  8035db:	88 d9                	mov    %bl,%cl
  8035dd:	d3 ed                	shr    %cl,%ebp
  8035df:	89 e9                	mov    %ebp,%ecx
  8035e1:	09 f1                	or     %esi,%ecx
  8035e3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8035e7:	89 f9                	mov    %edi,%ecx
  8035e9:	d3 e0                	shl    %cl,%eax
  8035eb:	89 c5                	mov    %eax,%ebp
  8035ed:	89 d6                	mov    %edx,%esi
  8035ef:	88 d9                	mov    %bl,%cl
  8035f1:	d3 ee                	shr    %cl,%esi
  8035f3:	89 f9                	mov    %edi,%ecx
  8035f5:	d3 e2                	shl    %cl,%edx
  8035f7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035fb:	88 d9                	mov    %bl,%cl
  8035fd:	d3 e8                	shr    %cl,%eax
  8035ff:	09 c2                	or     %eax,%edx
  803601:	89 d0                	mov    %edx,%eax
  803603:	89 f2                	mov    %esi,%edx
  803605:	f7 74 24 0c          	divl   0xc(%esp)
  803609:	89 d6                	mov    %edx,%esi
  80360b:	89 c3                	mov    %eax,%ebx
  80360d:	f7 e5                	mul    %ebp
  80360f:	39 d6                	cmp    %edx,%esi
  803611:	72 19                	jb     80362c <__udivdi3+0xfc>
  803613:	74 0b                	je     803620 <__udivdi3+0xf0>
  803615:	89 d8                	mov    %ebx,%eax
  803617:	31 ff                	xor    %edi,%edi
  803619:	e9 58 ff ff ff       	jmp    803576 <__udivdi3+0x46>
  80361e:	66 90                	xchg   %ax,%ax
  803620:	8b 54 24 08          	mov    0x8(%esp),%edx
  803624:	89 f9                	mov    %edi,%ecx
  803626:	d3 e2                	shl    %cl,%edx
  803628:	39 c2                	cmp    %eax,%edx
  80362a:	73 e9                	jae    803615 <__udivdi3+0xe5>
  80362c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80362f:	31 ff                	xor    %edi,%edi
  803631:	e9 40 ff ff ff       	jmp    803576 <__udivdi3+0x46>
  803636:	66 90                	xchg   %ax,%ax
  803638:	31 c0                	xor    %eax,%eax
  80363a:	e9 37 ff ff ff       	jmp    803576 <__udivdi3+0x46>
  80363f:	90                   	nop

00803640 <__umoddi3>:
  803640:	55                   	push   %ebp
  803641:	57                   	push   %edi
  803642:	56                   	push   %esi
  803643:	53                   	push   %ebx
  803644:	83 ec 1c             	sub    $0x1c,%esp
  803647:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80364b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80364f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803653:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803657:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80365b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80365f:	89 f3                	mov    %esi,%ebx
  803661:	89 fa                	mov    %edi,%edx
  803663:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803667:	89 34 24             	mov    %esi,(%esp)
  80366a:	85 c0                	test   %eax,%eax
  80366c:	75 1a                	jne    803688 <__umoddi3+0x48>
  80366e:	39 f7                	cmp    %esi,%edi
  803670:	0f 86 a2 00 00 00    	jbe    803718 <__umoddi3+0xd8>
  803676:	89 c8                	mov    %ecx,%eax
  803678:	89 f2                	mov    %esi,%edx
  80367a:	f7 f7                	div    %edi
  80367c:	89 d0                	mov    %edx,%eax
  80367e:	31 d2                	xor    %edx,%edx
  803680:	83 c4 1c             	add    $0x1c,%esp
  803683:	5b                   	pop    %ebx
  803684:	5e                   	pop    %esi
  803685:	5f                   	pop    %edi
  803686:	5d                   	pop    %ebp
  803687:	c3                   	ret    
  803688:	39 f0                	cmp    %esi,%eax
  80368a:	0f 87 ac 00 00 00    	ja     80373c <__umoddi3+0xfc>
  803690:	0f bd e8             	bsr    %eax,%ebp
  803693:	83 f5 1f             	xor    $0x1f,%ebp
  803696:	0f 84 ac 00 00 00    	je     803748 <__umoddi3+0x108>
  80369c:	bf 20 00 00 00       	mov    $0x20,%edi
  8036a1:	29 ef                	sub    %ebp,%edi
  8036a3:	89 fe                	mov    %edi,%esi
  8036a5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8036a9:	89 e9                	mov    %ebp,%ecx
  8036ab:	d3 e0                	shl    %cl,%eax
  8036ad:	89 d7                	mov    %edx,%edi
  8036af:	89 f1                	mov    %esi,%ecx
  8036b1:	d3 ef                	shr    %cl,%edi
  8036b3:	09 c7                	or     %eax,%edi
  8036b5:	89 e9                	mov    %ebp,%ecx
  8036b7:	d3 e2                	shl    %cl,%edx
  8036b9:	89 14 24             	mov    %edx,(%esp)
  8036bc:	89 d8                	mov    %ebx,%eax
  8036be:	d3 e0                	shl    %cl,%eax
  8036c0:	89 c2                	mov    %eax,%edx
  8036c2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8036c6:	d3 e0                	shl    %cl,%eax
  8036c8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8036cc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8036d0:	89 f1                	mov    %esi,%ecx
  8036d2:	d3 e8                	shr    %cl,%eax
  8036d4:	09 d0                	or     %edx,%eax
  8036d6:	d3 eb                	shr    %cl,%ebx
  8036d8:	89 da                	mov    %ebx,%edx
  8036da:	f7 f7                	div    %edi
  8036dc:	89 d3                	mov    %edx,%ebx
  8036de:	f7 24 24             	mull   (%esp)
  8036e1:	89 c6                	mov    %eax,%esi
  8036e3:	89 d1                	mov    %edx,%ecx
  8036e5:	39 d3                	cmp    %edx,%ebx
  8036e7:	0f 82 87 00 00 00    	jb     803774 <__umoddi3+0x134>
  8036ed:	0f 84 91 00 00 00    	je     803784 <__umoddi3+0x144>
  8036f3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8036f7:	29 f2                	sub    %esi,%edx
  8036f9:	19 cb                	sbb    %ecx,%ebx
  8036fb:	89 d8                	mov    %ebx,%eax
  8036fd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803701:	d3 e0                	shl    %cl,%eax
  803703:	89 e9                	mov    %ebp,%ecx
  803705:	d3 ea                	shr    %cl,%edx
  803707:	09 d0                	or     %edx,%eax
  803709:	89 e9                	mov    %ebp,%ecx
  80370b:	d3 eb                	shr    %cl,%ebx
  80370d:	89 da                	mov    %ebx,%edx
  80370f:	83 c4 1c             	add    $0x1c,%esp
  803712:	5b                   	pop    %ebx
  803713:	5e                   	pop    %esi
  803714:	5f                   	pop    %edi
  803715:	5d                   	pop    %ebp
  803716:	c3                   	ret    
  803717:	90                   	nop
  803718:	89 fd                	mov    %edi,%ebp
  80371a:	85 ff                	test   %edi,%edi
  80371c:	75 0b                	jne    803729 <__umoddi3+0xe9>
  80371e:	b8 01 00 00 00       	mov    $0x1,%eax
  803723:	31 d2                	xor    %edx,%edx
  803725:	f7 f7                	div    %edi
  803727:	89 c5                	mov    %eax,%ebp
  803729:	89 f0                	mov    %esi,%eax
  80372b:	31 d2                	xor    %edx,%edx
  80372d:	f7 f5                	div    %ebp
  80372f:	89 c8                	mov    %ecx,%eax
  803731:	f7 f5                	div    %ebp
  803733:	89 d0                	mov    %edx,%eax
  803735:	e9 44 ff ff ff       	jmp    80367e <__umoddi3+0x3e>
  80373a:	66 90                	xchg   %ax,%ax
  80373c:	89 c8                	mov    %ecx,%eax
  80373e:	89 f2                	mov    %esi,%edx
  803740:	83 c4 1c             	add    $0x1c,%esp
  803743:	5b                   	pop    %ebx
  803744:	5e                   	pop    %esi
  803745:	5f                   	pop    %edi
  803746:	5d                   	pop    %ebp
  803747:	c3                   	ret    
  803748:	3b 04 24             	cmp    (%esp),%eax
  80374b:	72 06                	jb     803753 <__umoddi3+0x113>
  80374d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803751:	77 0f                	ja     803762 <__umoddi3+0x122>
  803753:	89 f2                	mov    %esi,%edx
  803755:	29 f9                	sub    %edi,%ecx
  803757:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80375b:	89 14 24             	mov    %edx,(%esp)
  80375e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803762:	8b 44 24 04          	mov    0x4(%esp),%eax
  803766:	8b 14 24             	mov    (%esp),%edx
  803769:	83 c4 1c             	add    $0x1c,%esp
  80376c:	5b                   	pop    %ebx
  80376d:	5e                   	pop    %esi
  80376e:	5f                   	pop    %edi
  80376f:	5d                   	pop    %ebp
  803770:	c3                   	ret    
  803771:	8d 76 00             	lea    0x0(%esi),%esi
  803774:	2b 04 24             	sub    (%esp),%eax
  803777:	19 fa                	sbb    %edi,%edx
  803779:	89 d1                	mov    %edx,%ecx
  80377b:	89 c6                	mov    %eax,%esi
  80377d:	e9 71 ff ff ff       	jmp    8036f3 <__umoddi3+0xb3>
  803782:	66 90                	xchg   %ax,%ax
  803784:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803788:	72 ea                	jb     803774 <__umoddi3+0x134>
  80378a:	89 d9                	mov    %ebx,%ecx
  80378c:	e9 62 ff ff ff       	jmp    8036f3 <__umoddi3+0xb3>
