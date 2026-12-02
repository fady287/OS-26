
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
  80005e:	e8 2d 26 00 00       	call   802690 <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 a0 37 80 00       	push   $0x8037a0
  80006b:	e8 eb 0c 00 00       	call   800d5b <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 a4 37 80 00       	push   $0x8037a4
  80007b:	e8 db 0c 00 00       	call   800d5b <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 c8 37 80 00       	push   $0x8037c8
  80008b:	e8 cb 0c 00 00       	call   800d5b <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 a4 37 80 00       	push   $0x8037a4
  80009b:	e8 bb 0c 00 00       	call   800d5b <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 a0 37 80 00       	push   $0x8037a0
  8000ab:	e8 ab 0c 00 00       	call   800d5b <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 ec 37 80 00       	push   $0x8037ec
  8000c2:	e8 6d 13 00 00       	call   801434 <readline>
  8000c7:	83 c4 10             	add    $0x10,%esp
		NumOfElements = strtol(Line, NULL, 10) ;
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 0a                	push   $0xa
  8000cf:	6a 00                	push   $0x0
  8000d1:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000d7:	50                   	push   %eax
  8000d8:	e8 6e 19 00 00       	call   801a4b <strtol>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8000e3:	83 ec 0c             	sub    $0xc,%esp
  8000e6:	68 0c 38 80 00       	push   $0x80380c
  8000eb:	e8 6b 0c 00 00       	call   800d5b <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 2e 38 80 00       	push   $0x80382e
  8000fb:	e8 5b 0c 00 00       	call   800d5b <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 3c 38 80 00       	push   $0x80383c
  80010b:	e8 4b 0c 00 00       	call   800d5b <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 4a 38 80 00       	push   $0x80384a
  80011b:	e8 3b 0c 00 00       	call   800d5b <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 5a 38 80 00       	push   $0x80385a
  80012b:	e8 2b 0c 00 00       	call   800d5b <cprintf>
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
  80017f:	e8 b0 12 00 00       	call   801434 <readline>
  800184:	83 c4 10             	add    $0x10,%esp
			val = strtol(Line, NULL, 10) ;
  800187:	83 ec 04             	sub    $0x4,%esp
  80018a:	6a 0a                	push   $0xa
  80018c:	6a 00                	push   $0x0
  80018e:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	e8 b1 18 00 00       	call   801a4b <strtol>
  80019a:	83 c4 10             	add    $0x10,%esp
  80019d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  8001a0:	e8 05 25 00 00       	call   8026aa <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 a1 1e 00 00       	call   802055 <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 8c 1e 00 00       	call   802055 <malloc>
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
  8001f2:	e8 5e 1e 00 00       	call   802055 <malloc>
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
  800216:	e8 3a 1e 00 00       	call   802055 <malloc>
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
  8002d2:	e8 b9 23 00 00       	call   802690 <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 88 38 80 00       	push   $0x803888
  8002df:	e8 77 0a 00 00       	call   800d5b <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 a6 38 80 00       	push   $0x8038a6
  8002ef:	e8 67 0a 00 00       	call   800d5b <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 bd 38 80 00       	push   $0x8038bd
  8002ff:	e8 57 0a 00 00       	call   800d5b <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 d4 38 80 00       	push   $0x8038d4
  80030f:	e8 47 0a 00 00       	call   800d5b <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 5a 38 80 00       	push   $0x80385a
  80031f:	e8 37 0a 00 00       	call   800d5b <cprintf>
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
  80035e:	e8 47 23 00 00       	call   8026aa <sys_unlock_cons>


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
  8003df:	e8 ac 22 00 00       	call   802690 <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 eb 38 80 00       	push   $0x8038eb
  8003ec:	e8 6a 09 00 00       	call   800d5b <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 b1 22 00 00       	call   8026aa <sys_unlock_cons>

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
  800417:	e8 7f 1e 00 00       	call   80229b <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 62 1e 00 00       	call   80229b <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 45 1e 00 00       	call   80229b <free>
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
  80046a:	e8 2c 1e 00 00       	call   80229b <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 1e 1e 00 00       	call   80229b <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 10 1e 00 00       	call   80229b <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 fd 21 00 00       	call   802690 <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 04 39 80 00       	push   $0x803904
  80049b:	e8 bb 08 00 00       	call   800d5b <cprintf>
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
  8004c8:	e8 dd 21 00 00       	call   8026aa <sys_unlock_cons>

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
  8004f0:	e8 60 1b 00 00       	call   802055 <malloc>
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
  80051e:	e8 32 1b 00 00       	call   802055 <malloc>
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
  80063e:	e8 12 1a 00 00       	call   802055 <malloc>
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
  80066c:	e8 e4 19 00 00       	call   802055 <malloc>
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
  80071a:	e8 36 19 00 00       	call   802055 <malloc>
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
  800748:	e8 08 19 00 00       	call   802055 <malloc>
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
  800936:	e8 20 04 00 00       	call   800d5b <cprintf>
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
  800951:	e8 05 04 00 00       	call   800d5b <cprintf>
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
  8009a7:	e8 af 03 00 00       	call   800d5b <cprintf>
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
  8009c2:	e8 94 03 00 00       	call   800d5b <cprintf>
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
  8009ec:	e8 e7 1d 00 00       	call   8027d8 <sys_cputc>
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
  8009fd:	e8 75 1c 00 00       	call   802677 <sys_cgetc>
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
  800a26:	e8 dd 1e 00 00       	call   802908 <sys_getenvindex>
  800a2b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a31:	89 d0                	mov    %edx,%eax
  800a33:	c1 e0 03             	shl    $0x3,%eax
  800a36:	01 d0                	add    %edx,%eax
  800a38:	c1 e0 07             	shl    $0x7,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 02             	shl    $0x2,%eax
  800a40:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a45:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4a:	a1 20 50 80 00       	mov    0x805020,%eax
  800a4f:	8a 40 18             	mov    0x18(%eax),%al
  800a52:	84 c0                	test   %al,%al
  800a54:	74 0d                	je     800a63 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a56:	a1 20 50 80 00       	mov    0x805020,%eax
  800a5b:	83 c0 18             	add    $0x18,%eax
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
  800a8b:	0f 84 b8 01 00 00    	je     800c49 <libmain+0x22f>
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
  800acf:	e8 34 20 00 00       	call   802b08 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 b4 1b 00 00       	call   802690 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 50 39 80 00       	push   $0x803950
  800ae4:	e8 72 02 00 00       	call   800d5b <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 2e 20 00 00       	call   802b26 <sys_get_optimal_num_faults>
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
  800b2e:	e8 d5 1f 00 00       	call   802b08 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 78 39 80 00       	push   $0x803978
  800b41:	e8 15 02 00 00       	call   800d5b <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b50:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b56:	a1 20 50 80 00       	mov    0x805020,%eax
  800b5b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 9c 39 80 00       	push   $0x80399c
  800b6b:	e8 eb 01 00 00       	call   800d5b <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 50 80 00       	mov    0x805020,%eax
  800b78:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b7e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b83:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800b89:	a1 20 50 80 00       	mov    0x805020,%eax
  800b8e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 c4 39 80 00       	push   $0x8039c4
  800b9c:	e8 ba 01 00 00       	call   800d5b <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 1c 3a 80 00       	push   $0x803a1c
  800bb8:	e8 9e 01 00 00       	call   800d5b <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 30 3a 80 00       	push   $0x803a30
  800bc8:	e8 8e 01 00 00       	call   800d5b <cprintf>
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bd7:	eb 29                	jmp    800c02 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bd9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be1:	81 c2 74 04 00 00    	add    $0x474,%edx
  800be7:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800beb:	83 ec 04             	sub    $0x4,%esp
  800bee:	50                   	push   %eax
  800bef:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf2:	68 47 3a 80 00       	push   $0x803a47
  800bf7:	e8 5f 01 00 00       	call   800d5b <cprintf>
  800bfc:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bff:	ff 45 e4             	incl   -0x1c(%ebp)
  800c02:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c06:	7e d1                	jle    800bd9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c08:	83 ec 0c             	sub    $0xc,%esp
  800c0b:	68 56 3a 80 00       	push   $0x803a56
  800c10:	e8 46 01 00 00       	call   800d5b <cprintf>
  800c15:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800c18:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c23:	83 ec 08             	sub    $0x8,%esp
  800c26:	50                   	push   %eax
  800c27:	68 5a 3a 80 00       	push   $0x803a5a
  800c2c:	e8 2a 01 00 00       	call   800d5b <cprintf>
  800c31:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c34:	83 ec 0c             	sub    $0xc,%esp
  800c37:	68 50 39 80 00       	push   $0x803950
  800c3c:	e8 1a 01 00 00       	call   800d5b <cprintf>
  800c41:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c44:	e8 61 1a 00 00       	call   8026aa <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c49:	e8 1f 00 00 00       	call   800c6d <exit>
}
  800c4e:	90                   	nop
  800c4f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c52:	5b                   	pop    %ebx
  800c53:	5e                   	pop    %esi
  800c54:	5f                   	pop    %edi
  800c55:	5d                   	pop    %ebp
  800c56:	c3                   	ret    

00800c57 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c57:	55                   	push   %ebp
  800c58:	89 e5                	mov    %esp,%ebp
  800c5a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c5d:	83 ec 0c             	sub    $0xc,%esp
  800c60:	6a 00                	push   $0x0
  800c62:	e8 6d 1c 00 00       	call   8028d4 <sys_destroy_env>
  800c67:	83 c4 10             	add    $0x10,%esp
}
  800c6a:	90                   	nop
  800c6b:	c9                   	leave  
  800c6c:	c3                   	ret    

00800c6d <exit>:

void
exit(void)
{
  800c6d:	55                   	push   %ebp
  800c6e:	89 e5                	mov    %esp,%ebp
  800c70:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c73:	e8 c2 1c 00 00       	call   80293a <sys_exit_env>
}
  800c78:	90                   	nop
  800c79:	c9                   	leave  
  800c7a:	c3                   	ret    

00800c7b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c7b:	55                   	push   %ebp
  800c7c:	89 e5                	mov    %esp,%ebp
  800c7e:	53                   	push   %ebx
  800c7f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c85:	8b 00                	mov    (%eax),%eax
  800c87:	8d 48 01             	lea    0x1(%eax),%ecx
  800c8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c8d:	89 0a                	mov    %ecx,(%edx)
  800c8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800c92:	88 d1                	mov    %dl,%cl
  800c94:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c97:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9e:	8b 00                	mov    (%eax),%eax
  800ca0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ca5:	75 30                	jne    800cd7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ca7:	8b 15 a8 51 a0 00    	mov    0xa051a8,%edx
  800cad:	a0 40 50 80 00       	mov    0x805040,%al
  800cb2:	0f b6 c0             	movzbl %al,%eax
  800cb5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cb8:	8b 09                	mov    (%ecx),%ecx
  800cba:	89 cb                	mov    %ecx,%ebx
  800cbc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cbf:	83 c1 08             	add    $0x8,%ecx
  800cc2:	52                   	push   %edx
  800cc3:	50                   	push   %eax
  800cc4:	53                   	push   %ebx
  800cc5:	51                   	push   %ecx
  800cc6:	e8 81 19 00 00       	call   80264c <sys_cputs>
  800ccb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cce:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cda:	8b 40 04             	mov    0x4(%eax),%eax
  800cdd:	8d 50 01             	lea    0x1(%eax),%edx
  800ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce3:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ce6:	90                   	nop
  800ce7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cea:	c9                   	leave  
  800ceb:	c3                   	ret    

00800cec <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800cec:	55                   	push   %ebp
  800ced:	89 e5                	mov    %esp,%ebp
  800cef:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cf5:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800cfc:	00 00 00 
	b.cnt = 0;
  800cff:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d06:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d09:	ff 75 0c             	pushl  0xc(%ebp)
  800d0c:	ff 75 08             	pushl  0x8(%ebp)
  800d0f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d15:	50                   	push   %eax
  800d16:	68 7b 0c 80 00       	push   $0x800c7b
  800d1b:	e8 5a 02 00 00       	call   800f7a <vprintfmt>
  800d20:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d23:	8b 15 a8 51 a0 00    	mov    0xa051a8,%edx
  800d29:	a0 40 50 80 00       	mov    0x805040,%al
  800d2e:	0f b6 c0             	movzbl %al,%eax
  800d31:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d37:	52                   	push   %edx
  800d38:	50                   	push   %eax
  800d39:	51                   	push   %ecx
  800d3a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d40:	83 c0 08             	add    $0x8,%eax
  800d43:	50                   	push   %eax
  800d44:	e8 03 19 00 00       	call   80264c <sys_cputs>
  800d49:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d4c:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d53:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d59:	c9                   	leave  
  800d5a:	c3                   	ret    

00800d5b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d5b:	55                   	push   %ebp
  800d5c:	89 e5                	mov    %esp,%ebp
  800d5e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d61:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d68:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	83 ec 08             	sub    $0x8,%esp
  800d74:	ff 75 f4             	pushl  -0xc(%ebp)
  800d77:	50                   	push   %eax
  800d78:	e8 6f ff ff ff       	call   800cec <vcprintf>
  800d7d:	83 c4 10             	add    $0x10,%esp
  800d80:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d83:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d86:	c9                   	leave  
  800d87:	c3                   	ret    

00800d88 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d88:	55                   	push   %ebp
  800d89:	89 e5                	mov    %esp,%ebp
  800d8b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d8e:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	c1 e0 08             	shl    $0x8,%eax
  800d9b:	a3 a8 51 a0 00       	mov    %eax,0xa051a8
	va_start(ap, fmt);
  800da0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800da3:	83 c0 04             	add    $0x4,%eax
  800da6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800da9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dac:	83 ec 08             	sub    $0x8,%esp
  800daf:	ff 75 f4             	pushl  -0xc(%ebp)
  800db2:	50                   	push   %eax
  800db3:	e8 34 ff ff ff       	call   800cec <vcprintf>
  800db8:	83 c4 10             	add    $0x10,%esp
  800dbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dbe:	c7 05 a8 51 a0 00 00 	movl   $0x700,0xa051a8
  800dc5:	07 00 00 

	return cnt;
  800dc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dcb:	c9                   	leave  
  800dcc:	c3                   	ret    

00800dcd <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800dcd:	55                   	push   %ebp
  800dce:	89 e5                	mov    %esp,%ebp
  800dd0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800dd3:	e8 b8 18 00 00       	call   802690 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800dd8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ddb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800dde:	8b 45 08             	mov    0x8(%ebp),%eax
  800de1:	83 ec 08             	sub    $0x8,%esp
  800de4:	ff 75 f4             	pushl  -0xc(%ebp)
  800de7:	50                   	push   %eax
  800de8:	e8 ff fe ff ff       	call   800cec <vcprintf>
  800ded:	83 c4 10             	add    $0x10,%esp
  800df0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800df3:	e8 b2 18 00 00       	call   8026aa <sys_unlock_cons>
	return cnt;
  800df8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dfb:	c9                   	leave  
  800dfc:	c3                   	ret    

00800dfd <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800dfd:	55                   	push   %ebp
  800dfe:	89 e5                	mov    %esp,%ebp
  800e00:	53                   	push   %ebx
  800e01:	83 ec 14             	sub    $0x14,%esp
  800e04:	8b 45 10             	mov    0x10(%ebp),%eax
  800e07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e0a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e10:	8b 45 18             	mov    0x18(%ebp),%eax
  800e13:	ba 00 00 00 00       	mov    $0x0,%edx
  800e18:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e1b:	77 55                	ja     800e72 <printnum+0x75>
  800e1d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e20:	72 05                	jb     800e27 <printnum+0x2a>
  800e22:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e25:	77 4b                	ja     800e72 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e27:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e2a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e2d:	8b 45 18             	mov    0x18(%ebp),%eax
  800e30:	ba 00 00 00 00       	mov    $0x0,%edx
  800e35:	52                   	push   %edx
  800e36:	50                   	push   %eax
  800e37:	ff 75 f4             	pushl  -0xc(%ebp)
  800e3a:	ff 75 f0             	pushl  -0x10(%ebp)
  800e3d:	e8 ee 26 00 00       	call   803530 <__udivdi3>
  800e42:	83 c4 10             	add    $0x10,%esp
  800e45:	83 ec 04             	sub    $0x4,%esp
  800e48:	ff 75 20             	pushl  0x20(%ebp)
  800e4b:	53                   	push   %ebx
  800e4c:	ff 75 18             	pushl  0x18(%ebp)
  800e4f:	52                   	push   %edx
  800e50:	50                   	push   %eax
  800e51:	ff 75 0c             	pushl  0xc(%ebp)
  800e54:	ff 75 08             	pushl  0x8(%ebp)
  800e57:	e8 a1 ff ff ff       	call   800dfd <printnum>
  800e5c:	83 c4 20             	add    $0x20,%esp
  800e5f:	eb 1a                	jmp    800e7b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e61:	83 ec 08             	sub    $0x8,%esp
  800e64:	ff 75 0c             	pushl  0xc(%ebp)
  800e67:	ff 75 20             	pushl  0x20(%ebp)
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	ff d0                	call   *%eax
  800e6f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e72:	ff 4d 1c             	decl   0x1c(%ebp)
  800e75:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e79:	7f e6                	jg     800e61 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e7b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e7e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e89:	53                   	push   %ebx
  800e8a:	51                   	push   %ecx
  800e8b:	52                   	push   %edx
  800e8c:	50                   	push   %eax
  800e8d:	e8 ae 27 00 00       	call   803640 <__umoddi3>
  800e92:	83 c4 10             	add    $0x10,%esp
  800e95:	05 54 3d 80 00       	add    $0x803d54,%eax
  800e9a:	8a 00                	mov    (%eax),%al
  800e9c:	0f be c0             	movsbl %al,%eax
  800e9f:	83 ec 08             	sub    $0x8,%esp
  800ea2:	ff 75 0c             	pushl  0xc(%ebp)
  800ea5:	50                   	push   %eax
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	ff d0                	call   *%eax
  800eab:	83 c4 10             	add    $0x10,%esp
}
  800eae:	90                   	nop
  800eaf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eb2:	c9                   	leave  
  800eb3:	c3                   	ret    

00800eb4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800eb4:	55                   	push   %ebp
  800eb5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800eb7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ebb:	7e 1c                	jle    800ed9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8b 00                	mov    (%eax),%eax
  800ec2:	8d 50 08             	lea    0x8(%eax),%edx
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	89 10                	mov    %edx,(%eax)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8b 00                	mov    (%eax),%eax
  800ecf:	83 e8 08             	sub    $0x8,%eax
  800ed2:	8b 50 04             	mov    0x4(%eax),%edx
  800ed5:	8b 00                	mov    (%eax),%eax
  800ed7:	eb 40                	jmp    800f19 <getuint+0x65>
	else if (lflag)
  800ed9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800edd:	74 1e                	je     800efd <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	8b 00                	mov    (%eax),%eax
  800ee4:	8d 50 04             	lea    0x4(%eax),%edx
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	89 10                	mov    %edx,(%eax)
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	8b 00                	mov    (%eax),%eax
  800ef1:	83 e8 04             	sub    $0x4,%eax
  800ef4:	8b 00                	mov    (%eax),%eax
  800ef6:	ba 00 00 00 00       	mov    $0x0,%edx
  800efb:	eb 1c                	jmp    800f19 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8b 00                	mov    (%eax),%eax
  800f02:	8d 50 04             	lea    0x4(%eax),%edx
  800f05:	8b 45 08             	mov    0x8(%ebp),%eax
  800f08:	89 10                	mov    %edx,(%eax)
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	8b 00                	mov    (%eax),%eax
  800f0f:	83 e8 04             	sub    $0x4,%eax
  800f12:	8b 00                	mov    (%eax),%eax
  800f14:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f19:	5d                   	pop    %ebp
  800f1a:	c3                   	ret    

00800f1b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f1b:	55                   	push   %ebp
  800f1c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f1e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f22:	7e 1c                	jle    800f40 <getint+0x25>
		return va_arg(*ap, long long);
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
  800f27:	8b 00                	mov    (%eax),%eax
  800f29:	8d 50 08             	lea    0x8(%eax),%edx
  800f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2f:	89 10                	mov    %edx,(%eax)
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8b 00                	mov    (%eax),%eax
  800f36:	83 e8 08             	sub    $0x8,%eax
  800f39:	8b 50 04             	mov    0x4(%eax),%edx
  800f3c:	8b 00                	mov    (%eax),%eax
  800f3e:	eb 38                	jmp    800f78 <getint+0x5d>
	else if (lflag)
  800f40:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f44:	74 1a                	je     800f60 <getint+0x45>
		return va_arg(*ap, long);
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8b 00                	mov    (%eax),%eax
  800f4b:	8d 50 04             	lea    0x4(%eax),%edx
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	89 10                	mov    %edx,(%eax)
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8b 00                	mov    (%eax),%eax
  800f58:	83 e8 04             	sub    $0x4,%eax
  800f5b:	8b 00                	mov    (%eax),%eax
  800f5d:	99                   	cltd   
  800f5e:	eb 18                	jmp    800f78 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	8b 00                	mov    (%eax),%eax
  800f65:	8d 50 04             	lea    0x4(%eax),%edx
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6b:	89 10                	mov    %edx,(%eax)
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	8b 00                	mov    (%eax),%eax
  800f72:	83 e8 04             	sub    $0x4,%eax
  800f75:	8b 00                	mov    (%eax),%eax
  800f77:	99                   	cltd   
}
  800f78:	5d                   	pop    %ebp
  800f79:	c3                   	ret    

00800f7a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f7a:	55                   	push   %ebp
  800f7b:	89 e5                	mov    %esp,%ebp
  800f7d:	56                   	push   %esi
  800f7e:	53                   	push   %ebx
  800f7f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f82:	eb 17                	jmp    800f9b <vprintfmt+0x21>
			if (ch == '\0')
  800f84:	85 db                	test   %ebx,%ebx
  800f86:	0f 84 c1 03 00 00    	je     80134d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f8c:	83 ec 08             	sub    $0x8,%esp
  800f8f:	ff 75 0c             	pushl  0xc(%ebp)
  800f92:	53                   	push   %ebx
  800f93:	8b 45 08             	mov    0x8(%ebp),%eax
  800f96:	ff d0                	call   *%eax
  800f98:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9e:	8d 50 01             	lea    0x1(%eax),%edx
  800fa1:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	0f b6 d8             	movzbl %al,%ebx
  800fa9:	83 fb 25             	cmp    $0x25,%ebx
  800fac:	75 d6                	jne    800f84 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fae:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fb2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fb9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fc0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fc7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fce:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd1:	8d 50 01             	lea    0x1(%eax),%edx
  800fd4:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	0f b6 d8             	movzbl %al,%ebx
  800fdc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fdf:	83 f8 5b             	cmp    $0x5b,%eax
  800fe2:	0f 87 3d 03 00 00    	ja     801325 <vprintfmt+0x3ab>
  800fe8:	8b 04 85 78 3d 80 00 	mov    0x803d78(,%eax,4),%eax
  800fef:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ff1:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ff5:	eb d7                	jmp    800fce <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ff7:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ffb:	eb d1                	jmp    800fce <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ffd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801004:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801007:	89 d0                	mov    %edx,%eax
  801009:	c1 e0 02             	shl    $0x2,%eax
  80100c:	01 d0                	add    %edx,%eax
  80100e:	01 c0                	add    %eax,%eax
  801010:	01 d8                	add    %ebx,%eax
  801012:	83 e8 30             	sub    $0x30,%eax
  801015:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801018:	8b 45 10             	mov    0x10(%ebp),%eax
  80101b:	8a 00                	mov    (%eax),%al
  80101d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801020:	83 fb 2f             	cmp    $0x2f,%ebx
  801023:	7e 3e                	jle    801063 <vprintfmt+0xe9>
  801025:	83 fb 39             	cmp    $0x39,%ebx
  801028:	7f 39                	jg     801063 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80102a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80102d:	eb d5                	jmp    801004 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80102f:	8b 45 14             	mov    0x14(%ebp),%eax
  801032:	83 c0 04             	add    $0x4,%eax
  801035:	89 45 14             	mov    %eax,0x14(%ebp)
  801038:	8b 45 14             	mov    0x14(%ebp),%eax
  80103b:	83 e8 04             	sub    $0x4,%eax
  80103e:	8b 00                	mov    (%eax),%eax
  801040:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801043:	eb 1f                	jmp    801064 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801045:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801049:	79 83                	jns    800fce <vprintfmt+0x54>
				width = 0;
  80104b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801052:	e9 77 ff ff ff       	jmp    800fce <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801057:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80105e:	e9 6b ff ff ff       	jmp    800fce <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801063:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801064:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801068:	0f 89 60 ff ff ff    	jns    800fce <vprintfmt+0x54>
				width = precision, precision = -1;
  80106e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801071:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801074:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80107b:	e9 4e ff ff ff       	jmp    800fce <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801080:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801083:	e9 46 ff ff ff       	jmp    800fce <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801088:	8b 45 14             	mov    0x14(%ebp),%eax
  80108b:	83 c0 04             	add    $0x4,%eax
  80108e:	89 45 14             	mov    %eax,0x14(%ebp)
  801091:	8b 45 14             	mov    0x14(%ebp),%eax
  801094:	83 e8 04             	sub    $0x4,%eax
  801097:	8b 00                	mov    (%eax),%eax
  801099:	83 ec 08             	sub    $0x8,%esp
  80109c:	ff 75 0c             	pushl  0xc(%ebp)
  80109f:	50                   	push   %eax
  8010a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a3:	ff d0                	call   *%eax
  8010a5:	83 c4 10             	add    $0x10,%esp
			break;
  8010a8:	e9 9b 02 00 00       	jmp    801348 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b0:	83 c0 04             	add    $0x4,%eax
  8010b3:	89 45 14             	mov    %eax,0x14(%ebp)
  8010b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b9:	83 e8 04             	sub    $0x4,%eax
  8010bc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010be:	85 db                	test   %ebx,%ebx
  8010c0:	79 02                	jns    8010c4 <vprintfmt+0x14a>
				err = -err;
  8010c2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010c4:	83 fb 64             	cmp    $0x64,%ebx
  8010c7:	7f 0b                	jg     8010d4 <vprintfmt+0x15a>
  8010c9:	8b 34 9d c0 3b 80 00 	mov    0x803bc0(,%ebx,4),%esi
  8010d0:	85 f6                	test   %esi,%esi
  8010d2:	75 19                	jne    8010ed <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010d4:	53                   	push   %ebx
  8010d5:	68 65 3d 80 00       	push   $0x803d65
  8010da:	ff 75 0c             	pushl  0xc(%ebp)
  8010dd:	ff 75 08             	pushl  0x8(%ebp)
  8010e0:	e8 70 02 00 00       	call   801355 <printfmt>
  8010e5:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8010e8:	e9 5b 02 00 00       	jmp    801348 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010ed:	56                   	push   %esi
  8010ee:	68 6e 3d 80 00       	push   $0x803d6e
  8010f3:	ff 75 0c             	pushl  0xc(%ebp)
  8010f6:	ff 75 08             	pushl  0x8(%ebp)
  8010f9:	e8 57 02 00 00       	call   801355 <printfmt>
  8010fe:	83 c4 10             	add    $0x10,%esp
			break;
  801101:	e9 42 02 00 00       	jmp    801348 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801106:	8b 45 14             	mov    0x14(%ebp),%eax
  801109:	83 c0 04             	add    $0x4,%eax
  80110c:	89 45 14             	mov    %eax,0x14(%ebp)
  80110f:	8b 45 14             	mov    0x14(%ebp),%eax
  801112:	83 e8 04             	sub    $0x4,%eax
  801115:	8b 30                	mov    (%eax),%esi
  801117:	85 f6                	test   %esi,%esi
  801119:	75 05                	jne    801120 <vprintfmt+0x1a6>
				p = "(null)";
  80111b:	be 71 3d 80 00       	mov    $0x803d71,%esi
			if (width > 0 && padc != '-')
  801120:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801124:	7e 6d                	jle    801193 <vprintfmt+0x219>
  801126:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80112a:	74 67                	je     801193 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80112c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80112f:	83 ec 08             	sub    $0x8,%esp
  801132:	50                   	push   %eax
  801133:	56                   	push   %esi
  801134:	e8 26 05 00 00       	call   80165f <strnlen>
  801139:	83 c4 10             	add    $0x10,%esp
  80113c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80113f:	eb 16                	jmp    801157 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801141:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801145:	83 ec 08             	sub    $0x8,%esp
  801148:	ff 75 0c             	pushl  0xc(%ebp)
  80114b:	50                   	push   %eax
  80114c:	8b 45 08             	mov    0x8(%ebp),%eax
  80114f:	ff d0                	call   *%eax
  801151:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801154:	ff 4d e4             	decl   -0x1c(%ebp)
  801157:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80115b:	7f e4                	jg     801141 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80115d:	eb 34                	jmp    801193 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80115f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801163:	74 1c                	je     801181 <vprintfmt+0x207>
  801165:	83 fb 1f             	cmp    $0x1f,%ebx
  801168:	7e 05                	jle    80116f <vprintfmt+0x1f5>
  80116a:	83 fb 7e             	cmp    $0x7e,%ebx
  80116d:	7e 12                	jle    801181 <vprintfmt+0x207>
					putch('?', putdat);
  80116f:	83 ec 08             	sub    $0x8,%esp
  801172:	ff 75 0c             	pushl  0xc(%ebp)
  801175:	6a 3f                	push   $0x3f
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	ff d0                	call   *%eax
  80117c:	83 c4 10             	add    $0x10,%esp
  80117f:	eb 0f                	jmp    801190 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801181:	83 ec 08             	sub    $0x8,%esp
  801184:	ff 75 0c             	pushl  0xc(%ebp)
  801187:	53                   	push   %ebx
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	ff d0                	call   *%eax
  80118d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801190:	ff 4d e4             	decl   -0x1c(%ebp)
  801193:	89 f0                	mov    %esi,%eax
  801195:	8d 70 01             	lea    0x1(%eax),%esi
  801198:	8a 00                	mov    (%eax),%al
  80119a:	0f be d8             	movsbl %al,%ebx
  80119d:	85 db                	test   %ebx,%ebx
  80119f:	74 24                	je     8011c5 <vprintfmt+0x24b>
  8011a1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011a5:	78 b8                	js     80115f <vprintfmt+0x1e5>
  8011a7:	ff 4d e0             	decl   -0x20(%ebp)
  8011aa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011ae:	79 af                	jns    80115f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011b0:	eb 13                	jmp    8011c5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011b2:	83 ec 08             	sub    $0x8,%esp
  8011b5:	ff 75 0c             	pushl  0xc(%ebp)
  8011b8:	6a 20                	push   $0x20
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	ff d0                	call   *%eax
  8011bf:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011c2:	ff 4d e4             	decl   -0x1c(%ebp)
  8011c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011c9:	7f e7                	jg     8011b2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011cb:	e9 78 01 00 00       	jmp    801348 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011d0:	83 ec 08             	sub    $0x8,%esp
  8011d3:	ff 75 e8             	pushl  -0x18(%ebp)
  8011d6:	8d 45 14             	lea    0x14(%ebp),%eax
  8011d9:	50                   	push   %eax
  8011da:	e8 3c fd ff ff       	call   800f1b <getint>
  8011df:	83 c4 10             	add    $0x10,%esp
  8011e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8011e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011ee:	85 d2                	test   %edx,%edx
  8011f0:	79 23                	jns    801215 <vprintfmt+0x29b>
				putch('-', putdat);
  8011f2:	83 ec 08             	sub    $0x8,%esp
  8011f5:	ff 75 0c             	pushl  0xc(%ebp)
  8011f8:	6a 2d                	push   $0x2d
  8011fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fd:	ff d0                	call   *%eax
  8011ff:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801202:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801205:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801208:	f7 d8                	neg    %eax
  80120a:	83 d2 00             	adc    $0x0,%edx
  80120d:	f7 da                	neg    %edx
  80120f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801212:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801215:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80121c:	e9 bc 00 00 00       	jmp    8012dd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801221:	83 ec 08             	sub    $0x8,%esp
  801224:	ff 75 e8             	pushl  -0x18(%ebp)
  801227:	8d 45 14             	lea    0x14(%ebp),%eax
  80122a:	50                   	push   %eax
  80122b:	e8 84 fc ff ff       	call   800eb4 <getuint>
  801230:	83 c4 10             	add    $0x10,%esp
  801233:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801236:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801239:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801240:	e9 98 00 00 00       	jmp    8012dd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801245:	83 ec 08             	sub    $0x8,%esp
  801248:	ff 75 0c             	pushl  0xc(%ebp)
  80124b:	6a 58                	push   $0x58
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	ff d0                	call   *%eax
  801252:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801255:	83 ec 08             	sub    $0x8,%esp
  801258:	ff 75 0c             	pushl  0xc(%ebp)
  80125b:	6a 58                	push   $0x58
  80125d:	8b 45 08             	mov    0x8(%ebp),%eax
  801260:	ff d0                	call   *%eax
  801262:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801265:	83 ec 08             	sub    $0x8,%esp
  801268:	ff 75 0c             	pushl  0xc(%ebp)
  80126b:	6a 58                	push   $0x58
  80126d:	8b 45 08             	mov    0x8(%ebp),%eax
  801270:	ff d0                	call   *%eax
  801272:	83 c4 10             	add    $0x10,%esp
			break;
  801275:	e9 ce 00 00 00       	jmp    801348 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80127a:	83 ec 08             	sub    $0x8,%esp
  80127d:	ff 75 0c             	pushl  0xc(%ebp)
  801280:	6a 30                	push   $0x30
  801282:	8b 45 08             	mov    0x8(%ebp),%eax
  801285:	ff d0                	call   *%eax
  801287:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80128a:	83 ec 08             	sub    $0x8,%esp
  80128d:	ff 75 0c             	pushl  0xc(%ebp)
  801290:	6a 78                	push   $0x78
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	ff d0                	call   *%eax
  801297:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80129a:	8b 45 14             	mov    0x14(%ebp),%eax
  80129d:	83 c0 04             	add    $0x4,%eax
  8012a0:	89 45 14             	mov    %eax,0x14(%ebp)
  8012a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a6:	83 e8 04             	sub    $0x4,%eax
  8012a9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012b5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012bc:	eb 1f                	jmp    8012dd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012be:	83 ec 08             	sub    $0x8,%esp
  8012c1:	ff 75 e8             	pushl  -0x18(%ebp)
  8012c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8012c7:	50                   	push   %eax
  8012c8:	e8 e7 fb ff ff       	call   800eb4 <getuint>
  8012cd:	83 c4 10             	add    $0x10,%esp
  8012d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012d6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012dd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012e4:	83 ec 04             	sub    $0x4,%esp
  8012e7:	52                   	push   %edx
  8012e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012eb:	50                   	push   %eax
  8012ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8012ef:	ff 75 f0             	pushl  -0x10(%ebp)
  8012f2:	ff 75 0c             	pushl  0xc(%ebp)
  8012f5:	ff 75 08             	pushl  0x8(%ebp)
  8012f8:	e8 00 fb ff ff       	call   800dfd <printnum>
  8012fd:	83 c4 20             	add    $0x20,%esp
			break;
  801300:	eb 46                	jmp    801348 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801302:	83 ec 08             	sub    $0x8,%esp
  801305:	ff 75 0c             	pushl  0xc(%ebp)
  801308:	53                   	push   %ebx
  801309:	8b 45 08             	mov    0x8(%ebp),%eax
  80130c:	ff d0                	call   *%eax
  80130e:	83 c4 10             	add    $0x10,%esp
			break;
  801311:	eb 35                	jmp    801348 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801313:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80131a:	eb 2c                	jmp    801348 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80131c:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801323:	eb 23                	jmp    801348 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801325:	83 ec 08             	sub    $0x8,%esp
  801328:	ff 75 0c             	pushl  0xc(%ebp)
  80132b:	6a 25                	push   $0x25
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	ff d0                	call   *%eax
  801332:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801335:	ff 4d 10             	decl   0x10(%ebp)
  801338:	eb 03                	jmp    80133d <vprintfmt+0x3c3>
  80133a:	ff 4d 10             	decl   0x10(%ebp)
  80133d:	8b 45 10             	mov    0x10(%ebp),%eax
  801340:	48                   	dec    %eax
  801341:	8a 00                	mov    (%eax),%al
  801343:	3c 25                	cmp    $0x25,%al
  801345:	75 f3                	jne    80133a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801347:	90                   	nop
		}
	}
  801348:	e9 35 fc ff ff       	jmp    800f82 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80134d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80134e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801351:	5b                   	pop    %ebx
  801352:	5e                   	pop    %esi
  801353:	5d                   	pop    %ebp
  801354:	c3                   	ret    

00801355 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801355:	55                   	push   %ebp
  801356:	89 e5                	mov    %esp,%ebp
  801358:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80135b:	8d 45 10             	lea    0x10(%ebp),%eax
  80135e:	83 c0 04             	add    $0x4,%eax
  801361:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801364:	8b 45 10             	mov    0x10(%ebp),%eax
  801367:	ff 75 f4             	pushl  -0xc(%ebp)
  80136a:	50                   	push   %eax
  80136b:	ff 75 0c             	pushl  0xc(%ebp)
  80136e:	ff 75 08             	pushl  0x8(%ebp)
  801371:	e8 04 fc ff ff       	call   800f7a <vprintfmt>
  801376:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801379:	90                   	nop
  80137a:	c9                   	leave  
  80137b:	c3                   	ret    

0080137c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80137c:	55                   	push   %ebp
  80137d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80137f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801382:	8b 40 08             	mov    0x8(%eax),%eax
  801385:	8d 50 01             	lea    0x1(%eax),%edx
  801388:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80138e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801391:	8b 10                	mov    (%eax),%edx
  801393:	8b 45 0c             	mov    0xc(%ebp),%eax
  801396:	8b 40 04             	mov    0x4(%eax),%eax
  801399:	39 c2                	cmp    %eax,%edx
  80139b:	73 12                	jae    8013af <sprintputch+0x33>
		*b->buf++ = ch;
  80139d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a0:	8b 00                	mov    (%eax),%eax
  8013a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8013a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013a8:	89 0a                	mov    %ecx,(%edx)
  8013aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ad:	88 10                	mov    %dl,(%eax)
}
  8013af:	90                   	nop
  8013b0:	5d                   	pop    %ebp
  8013b1:	c3                   	ret    

008013b2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
  8013b5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c7:	01 d0                	add    %edx,%eax
  8013c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013cc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d7:	74 06                	je     8013df <vsnprintf+0x2d>
  8013d9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013dd:	7f 07                	jg     8013e6 <vsnprintf+0x34>
		return -E_INVAL;
  8013df:	b8 03 00 00 00       	mov    $0x3,%eax
  8013e4:	eb 20                	jmp    801406 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8013e6:	ff 75 14             	pushl  0x14(%ebp)
  8013e9:	ff 75 10             	pushl  0x10(%ebp)
  8013ec:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013ef:	50                   	push   %eax
  8013f0:	68 7c 13 80 00       	push   $0x80137c
  8013f5:	e8 80 fb ff ff       	call   800f7a <vprintfmt>
  8013fa:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801400:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801403:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801406:	c9                   	leave  
  801407:	c3                   	ret    

00801408 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801408:	55                   	push   %ebp
  801409:	89 e5                	mov    %esp,%ebp
  80140b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80140e:	8d 45 10             	lea    0x10(%ebp),%eax
  801411:	83 c0 04             	add    $0x4,%eax
  801414:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801417:	8b 45 10             	mov    0x10(%ebp),%eax
  80141a:	ff 75 f4             	pushl  -0xc(%ebp)
  80141d:	50                   	push   %eax
  80141e:	ff 75 0c             	pushl  0xc(%ebp)
  801421:	ff 75 08             	pushl  0x8(%ebp)
  801424:	e8 89 ff ff ff       	call   8013b2 <vsnprintf>
  801429:	83 c4 10             	add    $0x10,%esp
  80142c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80142f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801432:	c9                   	leave  
  801433:	c3                   	ret    

00801434 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801434:	55                   	push   %ebp
  801435:	89 e5                	mov    %esp,%ebp
  801437:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80143a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80143e:	74 13                	je     801453 <readline+0x1f>
		cprintf("%s", prompt);
  801440:	83 ec 08             	sub    $0x8,%esp
  801443:	ff 75 08             	pushl  0x8(%ebp)
  801446:	68 e8 3e 80 00       	push   $0x803ee8
  80144b:	e8 0b f9 ff ff       	call   800d5b <cprintf>
  801450:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801453:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80145a:	83 ec 0c             	sub    $0xc,%esp
  80145d:	6a 00                	push   $0x0
  80145f:	e8 ac f5 ff ff       	call   800a10 <iscons>
  801464:	83 c4 10             	add    $0x10,%esp
  801467:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80146a:	e8 88 f5 ff ff       	call   8009f7 <getchar>
  80146f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801472:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801476:	79 22                	jns    80149a <readline+0x66>
			if (c != -E_EOF)
  801478:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80147c:	0f 84 ad 00 00 00    	je     80152f <readline+0xfb>
				cprintf("read error: %e\n", c);
  801482:	83 ec 08             	sub    $0x8,%esp
  801485:	ff 75 ec             	pushl  -0x14(%ebp)
  801488:	68 eb 3e 80 00       	push   $0x803eeb
  80148d:	e8 c9 f8 ff ff       	call   800d5b <cprintf>
  801492:	83 c4 10             	add    $0x10,%esp
			break;
  801495:	e9 95 00 00 00       	jmp    80152f <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80149a:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  80149e:	7e 34                	jle    8014d4 <readline+0xa0>
  8014a0:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014a7:	7f 2b                	jg     8014d4 <readline+0xa0>
			if (echoing)
  8014a9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014ad:	74 0e                	je     8014bd <readline+0x89>
				cputchar(c);
  8014af:	83 ec 0c             	sub    $0xc,%esp
  8014b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8014b5:	e8 1e f5 ff ff       	call   8009d8 <cputchar>
  8014ba:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8014bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014c0:	8d 50 01             	lea    0x1(%eax),%edx
  8014c3:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014c6:	89 c2                	mov    %eax,%edx
  8014c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cb:	01 d0                	add    %edx,%eax
  8014cd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014d0:	88 10                	mov    %dl,(%eax)
  8014d2:	eb 56                	jmp    80152a <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014d4:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014d8:	75 1f                	jne    8014f9 <readline+0xc5>
  8014da:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014de:	7e 19                	jle    8014f9 <readline+0xc5>
			if (echoing)
  8014e0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014e4:	74 0e                	je     8014f4 <readline+0xc0>
				cputchar(c);
  8014e6:	83 ec 0c             	sub    $0xc,%esp
  8014e9:	ff 75 ec             	pushl  -0x14(%ebp)
  8014ec:	e8 e7 f4 ff ff       	call   8009d8 <cputchar>
  8014f1:	83 c4 10             	add    $0x10,%esp

			i--;
  8014f4:	ff 4d f4             	decl   -0xc(%ebp)
  8014f7:	eb 31                	jmp    80152a <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014f9:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014fd:	74 0a                	je     801509 <readline+0xd5>
  8014ff:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801503:	0f 85 61 ff ff ff    	jne    80146a <readline+0x36>
			if (echoing)
  801509:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80150d:	74 0e                	je     80151d <readline+0xe9>
				cputchar(c);
  80150f:	83 ec 0c             	sub    $0xc,%esp
  801512:	ff 75 ec             	pushl  -0x14(%ebp)
  801515:	e8 be f4 ff ff       	call   8009d8 <cputchar>
  80151a:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80151d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	01 d0                	add    %edx,%eax
  801525:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801528:	eb 06                	jmp    801530 <readline+0xfc>
		}
	}
  80152a:	e9 3b ff ff ff       	jmp    80146a <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80152f:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801530:	90                   	nop
  801531:	c9                   	leave  
  801532:	c3                   	ret    

00801533 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801533:	55                   	push   %ebp
  801534:	89 e5                	mov    %esp,%ebp
  801536:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801539:	e8 52 11 00 00       	call   802690 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80153e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801542:	74 13                	je     801557 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801544:	83 ec 08             	sub    $0x8,%esp
  801547:	ff 75 08             	pushl  0x8(%ebp)
  80154a:	68 e8 3e 80 00       	push   $0x803ee8
  80154f:	e8 07 f8 ff ff       	call   800d5b <cprintf>
  801554:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801557:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80155e:	83 ec 0c             	sub    $0xc,%esp
  801561:	6a 00                	push   $0x0
  801563:	e8 a8 f4 ff ff       	call   800a10 <iscons>
  801568:	83 c4 10             	add    $0x10,%esp
  80156b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80156e:	e8 84 f4 ff ff       	call   8009f7 <getchar>
  801573:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801576:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80157a:	79 22                	jns    80159e <atomic_readline+0x6b>
				if (c != -E_EOF)
  80157c:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801580:	0f 84 ad 00 00 00    	je     801633 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801586:	83 ec 08             	sub    $0x8,%esp
  801589:	ff 75 ec             	pushl  -0x14(%ebp)
  80158c:	68 eb 3e 80 00       	push   $0x803eeb
  801591:	e8 c5 f7 ff ff       	call   800d5b <cprintf>
  801596:	83 c4 10             	add    $0x10,%esp
				break;
  801599:	e9 95 00 00 00       	jmp    801633 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  80159e:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8015a2:	7e 34                	jle    8015d8 <atomic_readline+0xa5>
  8015a4:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8015ab:	7f 2b                	jg     8015d8 <atomic_readline+0xa5>
				if (echoing)
  8015ad:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015b1:	74 0e                	je     8015c1 <atomic_readline+0x8e>
					cputchar(c);
  8015b3:	83 ec 0c             	sub    $0xc,%esp
  8015b6:	ff 75 ec             	pushl  -0x14(%ebp)
  8015b9:	e8 1a f4 ff ff       	call   8009d8 <cputchar>
  8015be:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8015c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015c4:	8d 50 01             	lea    0x1(%eax),%edx
  8015c7:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8015ca:	89 c2                	mov    %eax,%edx
  8015cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cf:	01 d0                	add    %edx,%eax
  8015d1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015d4:	88 10                	mov    %dl,(%eax)
  8015d6:	eb 56                	jmp    80162e <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015d8:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015dc:	75 1f                	jne    8015fd <atomic_readline+0xca>
  8015de:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015e2:	7e 19                	jle    8015fd <atomic_readline+0xca>
				if (echoing)
  8015e4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015e8:	74 0e                	je     8015f8 <atomic_readline+0xc5>
					cputchar(c);
  8015ea:	83 ec 0c             	sub    $0xc,%esp
  8015ed:	ff 75 ec             	pushl  -0x14(%ebp)
  8015f0:	e8 e3 f3 ff ff       	call   8009d8 <cputchar>
  8015f5:	83 c4 10             	add    $0x10,%esp
				i--;
  8015f8:	ff 4d f4             	decl   -0xc(%ebp)
  8015fb:	eb 31                	jmp    80162e <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015fd:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801601:	74 0a                	je     80160d <atomic_readline+0xda>
  801603:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801607:	0f 85 61 ff ff ff    	jne    80156e <atomic_readline+0x3b>
				if (echoing)
  80160d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801611:	74 0e                	je     801621 <atomic_readline+0xee>
					cputchar(c);
  801613:	83 ec 0c             	sub    $0xc,%esp
  801616:	ff 75 ec             	pushl  -0x14(%ebp)
  801619:	e8 ba f3 ff ff       	call   8009d8 <cputchar>
  80161e:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801621:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801624:	8b 45 0c             	mov    0xc(%ebp),%eax
  801627:	01 d0                	add    %edx,%eax
  801629:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80162c:	eb 06                	jmp    801634 <atomic_readline+0x101>
			}
		}
  80162e:	e9 3b ff ff ff       	jmp    80156e <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801633:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801634:	e8 71 10 00 00       	call   8026aa <sys_unlock_cons>
}
  801639:	90                   	nop
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
  80163f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801642:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801649:	eb 06                	jmp    801651 <strlen+0x15>
		n++;
  80164b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80164e:	ff 45 08             	incl   0x8(%ebp)
  801651:	8b 45 08             	mov    0x8(%ebp),%eax
  801654:	8a 00                	mov    (%eax),%al
  801656:	84 c0                	test   %al,%al
  801658:	75 f1                	jne    80164b <strlen+0xf>
		n++;
	return n;
  80165a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
  801662:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801665:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80166c:	eb 09                	jmp    801677 <strnlen+0x18>
		n++;
  80166e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801671:	ff 45 08             	incl   0x8(%ebp)
  801674:	ff 4d 0c             	decl   0xc(%ebp)
  801677:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80167b:	74 09                	je     801686 <strnlen+0x27>
  80167d:	8b 45 08             	mov    0x8(%ebp),%eax
  801680:	8a 00                	mov    (%eax),%al
  801682:	84 c0                	test   %al,%al
  801684:	75 e8                	jne    80166e <strnlen+0xf>
		n++;
	return n;
  801686:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801689:	c9                   	leave  
  80168a:	c3                   	ret    

0080168b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80168b:	55                   	push   %ebp
  80168c:	89 e5                	mov    %esp,%ebp
  80168e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801697:	90                   	nop
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	8d 50 01             	lea    0x1(%eax),%edx
  80169e:	89 55 08             	mov    %edx,0x8(%ebp)
  8016a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016a4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016aa:	8a 12                	mov    (%edx),%dl
  8016ac:	88 10                	mov    %dl,(%eax)
  8016ae:	8a 00                	mov    (%eax),%al
  8016b0:	84 c0                	test   %al,%al
  8016b2:	75 e4                	jne    801698 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
  8016bc:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016cc:	eb 1f                	jmp    8016ed <strncpy+0x34>
		*dst++ = *src;
  8016ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d1:	8d 50 01             	lea    0x1(%eax),%edx
  8016d4:	89 55 08             	mov    %edx,0x8(%ebp)
  8016d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016da:	8a 12                	mov    (%edx),%dl
  8016dc:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e1:	8a 00                	mov    (%eax),%al
  8016e3:	84 c0                	test   %al,%al
  8016e5:	74 03                	je     8016ea <strncpy+0x31>
			src++;
  8016e7:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016ea:	ff 45 fc             	incl   -0x4(%ebp)
  8016ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016f3:	72 d9                	jb     8016ce <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
  8016fd:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801700:	8b 45 08             	mov    0x8(%ebp),%eax
  801703:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801706:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170a:	74 30                	je     80173c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80170c:	eb 16                	jmp    801724 <strlcpy+0x2a>
			*dst++ = *src++;
  80170e:	8b 45 08             	mov    0x8(%ebp),%eax
  801711:	8d 50 01             	lea    0x1(%eax),%edx
  801714:	89 55 08             	mov    %edx,0x8(%ebp)
  801717:	8b 55 0c             	mov    0xc(%ebp),%edx
  80171a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80171d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801720:	8a 12                	mov    (%edx),%dl
  801722:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801724:	ff 4d 10             	decl   0x10(%ebp)
  801727:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80172b:	74 09                	je     801736 <strlcpy+0x3c>
  80172d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	84 c0                	test   %al,%al
  801734:	75 d8                	jne    80170e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
  801739:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80173c:	8b 55 08             	mov    0x8(%ebp),%edx
  80173f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801742:	29 c2                	sub    %eax,%edx
  801744:	89 d0                	mov    %edx,%eax
}
  801746:	c9                   	leave  
  801747:	c3                   	ret    

00801748 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801748:	55                   	push   %ebp
  801749:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80174b:	eb 06                	jmp    801753 <strcmp+0xb>
		p++, q++;
  80174d:	ff 45 08             	incl   0x8(%ebp)
  801750:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	8a 00                	mov    (%eax),%al
  801758:	84 c0                	test   %al,%al
  80175a:	74 0e                	je     80176a <strcmp+0x22>
  80175c:	8b 45 08             	mov    0x8(%ebp),%eax
  80175f:	8a 10                	mov    (%eax),%dl
  801761:	8b 45 0c             	mov    0xc(%ebp),%eax
  801764:	8a 00                	mov    (%eax),%al
  801766:	38 c2                	cmp    %al,%dl
  801768:	74 e3                	je     80174d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	8a 00                	mov    (%eax),%al
  80176f:	0f b6 d0             	movzbl %al,%edx
  801772:	8b 45 0c             	mov    0xc(%ebp),%eax
  801775:	8a 00                	mov    (%eax),%al
  801777:	0f b6 c0             	movzbl %al,%eax
  80177a:	29 c2                	sub    %eax,%edx
  80177c:	89 d0                	mov    %edx,%eax
}
  80177e:	5d                   	pop    %ebp
  80177f:	c3                   	ret    

00801780 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801780:	55                   	push   %ebp
  801781:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801783:	eb 09                	jmp    80178e <strncmp+0xe>
		n--, p++, q++;
  801785:	ff 4d 10             	decl   0x10(%ebp)
  801788:	ff 45 08             	incl   0x8(%ebp)
  80178b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80178e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801792:	74 17                	je     8017ab <strncmp+0x2b>
  801794:	8b 45 08             	mov    0x8(%ebp),%eax
  801797:	8a 00                	mov    (%eax),%al
  801799:	84 c0                	test   %al,%al
  80179b:	74 0e                	je     8017ab <strncmp+0x2b>
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	8a 10                	mov    (%eax),%dl
  8017a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a5:	8a 00                	mov    (%eax),%al
  8017a7:	38 c2                	cmp    %al,%dl
  8017a9:	74 da                	je     801785 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017ab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017af:	75 07                	jne    8017b8 <strncmp+0x38>
		return 0;
  8017b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8017b6:	eb 14                	jmp    8017cc <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	8a 00                	mov    (%eax),%al
  8017bd:	0f b6 d0             	movzbl %al,%edx
  8017c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c3:	8a 00                	mov    (%eax),%al
  8017c5:	0f b6 c0             	movzbl %al,%eax
  8017c8:	29 c2                	sub    %eax,%edx
  8017ca:	89 d0                	mov    %edx,%eax
}
  8017cc:	5d                   	pop    %ebp
  8017cd:	c3                   	ret    

008017ce <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
  8017d1:	83 ec 04             	sub    $0x4,%esp
  8017d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017da:	eb 12                	jmp    8017ee <strchr+0x20>
		if (*s == c)
  8017dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017df:	8a 00                	mov    (%eax),%al
  8017e1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017e4:	75 05                	jne    8017eb <strchr+0x1d>
			return (char *) s;
  8017e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e9:	eb 11                	jmp    8017fc <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017eb:	ff 45 08             	incl   0x8(%ebp)
  8017ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f1:	8a 00                	mov    (%eax),%al
  8017f3:	84 c0                	test   %al,%al
  8017f5:	75 e5                	jne    8017dc <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017f7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017fc:	c9                   	leave  
  8017fd:	c3                   	ret    

008017fe <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017fe:	55                   	push   %ebp
  8017ff:	89 e5                	mov    %esp,%ebp
  801801:	83 ec 04             	sub    $0x4,%esp
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80180a:	eb 0d                	jmp    801819 <strfind+0x1b>
		if (*s == c)
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801814:	74 0e                	je     801824 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801816:	ff 45 08             	incl   0x8(%ebp)
  801819:	8b 45 08             	mov    0x8(%ebp),%eax
  80181c:	8a 00                	mov    (%eax),%al
  80181e:	84 c0                	test   %al,%al
  801820:	75 ea                	jne    80180c <strfind+0xe>
  801822:	eb 01                	jmp    801825 <strfind+0x27>
		if (*s == c)
			break;
  801824:	90                   	nop
	return (char *) s;
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
  80182d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801830:	8b 45 08             	mov    0x8(%ebp),%eax
  801833:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801836:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80183a:	76 63                	jbe    80189f <memset+0x75>
		uint64 data_block = c;
  80183c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80183f:	99                   	cltd   
  801840:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801843:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801849:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80184c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801850:	c1 e0 08             	shl    $0x8,%eax
  801853:	09 45 f0             	or     %eax,-0x10(%ebp)
  801856:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801859:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80185c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80185f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801863:	c1 e0 10             	shl    $0x10,%eax
  801866:	09 45 f0             	or     %eax,-0x10(%ebp)
  801869:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80186c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80186f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801872:	89 c2                	mov    %eax,%edx
  801874:	b8 00 00 00 00       	mov    $0x0,%eax
  801879:	09 45 f0             	or     %eax,-0x10(%ebp)
  80187c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80187f:	eb 18                	jmp    801899 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801881:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801884:	8d 41 08             	lea    0x8(%ecx),%eax
  801887:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80188a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801890:	89 01                	mov    %eax,(%ecx)
  801892:	89 51 04             	mov    %edx,0x4(%ecx)
  801895:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801899:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80189d:	77 e2                	ja     801881 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80189f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018a3:	74 23                	je     8018c8 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018a8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018ab:	eb 0e                	jmp    8018bb <memset+0x91>
			*p8++ = (uint8)c;
  8018ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b0:	8d 50 01             	lea    0x1(%eax),%edx
  8018b3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018b9:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8018be:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018c1:	89 55 10             	mov    %edx,0x10(%ebp)
  8018c4:	85 c0                	test   %eax,%eax
  8018c6:	75 e5                	jne    8018ad <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018cb:	c9                   	leave  
  8018cc:	c3                   	ret    

008018cd <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018cd:	55                   	push   %ebp
  8018ce:	89 e5                	mov    %esp,%ebp
  8018d0:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018df:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018e3:	76 24                	jbe    801909 <memcpy+0x3c>
		while(n >= 8){
  8018e5:	eb 1c                	jmp    801903 <memcpy+0x36>
			*d64 = *s64;
  8018e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018ea:	8b 50 04             	mov    0x4(%eax),%edx
  8018ed:	8b 00                	mov    (%eax),%eax
  8018ef:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018f2:	89 01                	mov    %eax,(%ecx)
  8018f4:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018f7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018fb:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018ff:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801903:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801907:	77 de                	ja     8018e7 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801909:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80190d:	74 31                	je     801940 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80190f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801912:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801915:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801918:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80191b:	eb 16                	jmp    801933 <memcpy+0x66>
			*d8++ = *s8++;
  80191d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801920:	8d 50 01             	lea    0x1(%eax),%edx
  801923:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801926:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801929:	8d 4a 01             	lea    0x1(%edx),%ecx
  80192c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80192f:	8a 12                	mov    (%edx),%dl
  801931:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801933:	8b 45 10             	mov    0x10(%ebp),%eax
  801936:	8d 50 ff             	lea    -0x1(%eax),%edx
  801939:	89 55 10             	mov    %edx,0x10(%ebp)
  80193c:	85 c0                	test   %eax,%eax
  80193e:	75 dd                	jne    80191d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801940:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801943:	c9                   	leave  
  801944:	c3                   	ret    

00801945 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801945:	55                   	push   %ebp
  801946:	89 e5                	mov    %esp,%ebp
  801948:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80194b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801951:	8b 45 08             	mov    0x8(%ebp),%eax
  801954:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801957:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80195a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80195d:	73 50                	jae    8019af <memmove+0x6a>
  80195f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801962:	8b 45 10             	mov    0x10(%ebp),%eax
  801965:	01 d0                	add    %edx,%eax
  801967:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80196a:	76 43                	jbe    8019af <memmove+0x6a>
		s += n;
  80196c:	8b 45 10             	mov    0x10(%ebp),%eax
  80196f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801972:	8b 45 10             	mov    0x10(%ebp),%eax
  801975:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801978:	eb 10                	jmp    80198a <memmove+0x45>
			*--d = *--s;
  80197a:	ff 4d f8             	decl   -0x8(%ebp)
  80197d:	ff 4d fc             	decl   -0x4(%ebp)
  801980:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801983:	8a 10                	mov    (%eax),%dl
  801985:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801988:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80198a:	8b 45 10             	mov    0x10(%ebp),%eax
  80198d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801990:	89 55 10             	mov    %edx,0x10(%ebp)
  801993:	85 c0                	test   %eax,%eax
  801995:	75 e3                	jne    80197a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801997:	eb 23                	jmp    8019bc <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801999:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80199c:	8d 50 01             	lea    0x1(%eax),%edx
  80199f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019a8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019ab:	8a 12                	mov    (%edx),%dl
  8019ad:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019af:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b5:	89 55 10             	mov    %edx,0x10(%ebp)
  8019b8:	85 c0                	test   %eax,%eax
  8019ba:	75 dd                	jne    801999 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019bc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019bf:	c9                   	leave  
  8019c0:	c3                   	ret    

008019c1 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019c1:	55                   	push   %ebp
  8019c2:	89 e5                	mov    %esp,%ebp
  8019c4:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d0:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019d3:	eb 2a                	jmp    8019ff <memcmp+0x3e>
		if (*s1 != *s2)
  8019d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d8:	8a 10                	mov    (%eax),%dl
  8019da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019dd:	8a 00                	mov    (%eax),%al
  8019df:	38 c2                	cmp    %al,%dl
  8019e1:	74 16                	je     8019f9 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019e6:	8a 00                	mov    (%eax),%al
  8019e8:	0f b6 d0             	movzbl %al,%edx
  8019eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ee:	8a 00                	mov    (%eax),%al
  8019f0:	0f b6 c0             	movzbl %al,%eax
  8019f3:	29 c2                	sub    %eax,%edx
  8019f5:	89 d0                	mov    %edx,%eax
  8019f7:	eb 18                	jmp    801a11 <memcmp+0x50>
		s1++, s2++;
  8019f9:	ff 45 fc             	incl   -0x4(%ebp)
  8019fc:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801a02:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a05:	89 55 10             	mov    %edx,0x10(%ebp)
  801a08:	85 c0                	test   %eax,%eax
  801a0a:	75 c9                	jne    8019d5 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a0c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a11:	c9                   	leave  
  801a12:	c3                   	ret    

00801a13 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a13:	55                   	push   %ebp
  801a14:	89 e5                	mov    %esp,%ebp
  801a16:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a19:	8b 55 08             	mov    0x8(%ebp),%edx
  801a1c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1f:	01 d0                	add    %edx,%eax
  801a21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a24:	eb 15                	jmp    801a3b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a26:	8b 45 08             	mov    0x8(%ebp),%eax
  801a29:	8a 00                	mov    (%eax),%al
  801a2b:	0f b6 d0             	movzbl %al,%edx
  801a2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a31:	0f b6 c0             	movzbl %al,%eax
  801a34:	39 c2                	cmp    %eax,%edx
  801a36:	74 0d                	je     801a45 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a38:	ff 45 08             	incl   0x8(%ebp)
  801a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a41:	72 e3                	jb     801a26 <memfind+0x13>
  801a43:	eb 01                	jmp    801a46 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a45:	90                   	nop
	return (void *) s;
  801a46:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a49:	c9                   	leave  
  801a4a:	c3                   	ret    

00801a4b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a4b:	55                   	push   %ebp
  801a4c:	89 e5                	mov    %esp,%ebp
  801a4e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a51:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a58:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a5f:	eb 03                	jmp    801a64 <strtol+0x19>
		s++;
  801a61:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a64:	8b 45 08             	mov    0x8(%ebp),%eax
  801a67:	8a 00                	mov    (%eax),%al
  801a69:	3c 20                	cmp    $0x20,%al
  801a6b:	74 f4                	je     801a61 <strtol+0x16>
  801a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a70:	8a 00                	mov    (%eax),%al
  801a72:	3c 09                	cmp    $0x9,%al
  801a74:	74 eb                	je     801a61 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a76:	8b 45 08             	mov    0x8(%ebp),%eax
  801a79:	8a 00                	mov    (%eax),%al
  801a7b:	3c 2b                	cmp    $0x2b,%al
  801a7d:	75 05                	jne    801a84 <strtol+0x39>
		s++;
  801a7f:	ff 45 08             	incl   0x8(%ebp)
  801a82:	eb 13                	jmp    801a97 <strtol+0x4c>
	else if (*s == '-')
  801a84:	8b 45 08             	mov    0x8(%ebp),%eax
  801a87:	8a 00                	mov    (%eax),%al
  801a89:	3c 2d                	cmp    $0x2d,%al
  801a8b:	75 0a                	jne    801a97 <strtol+0x4c>
		s++, neg = 1;
  801a8d:	ff 45 08             	incl   0x8(%ebp)
  801a90:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a97:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a9b:	74 06                	je     801aa3 <strtol+0x58>
  801a9d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801aa1:	75 20                	jne    801ac3 <strtol+0x78>
  801aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa6:	8a 00                	mov    (%eax),%al
  801aa8:	3c 30                	cmp    $0x30,%al
  801aaa:	75 17                	jne    801ac3 <strtol+0x78>
  801aac:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaf:	40                   	inc    %eax
  801ab0:	8a 00                	mov    (%eax),%al
  801ab2:	3c 78                	cmp    $0x78,%al
  801ab4:	75 0d                	jne    801ac3 <strtol+0x78>
		s += 2, base = 16;
  801ab6:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801aba:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ac1:	eb 28                	jmp    801aeb <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ac3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ac7:	75 15                	jne    801ade <strtol+0x93>
  801ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  801acc:	8a 00                	mov    (%eax),%al
  801ace:	3c 30                	cmp    $0x30,%al
  801ad0:	75 0c                	jne    801ade <strtol+0x93>
		s++, base = 8;
  801ad2:	ff 45 08             	incl   0x8(%ebp)
  801ad5:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801adc:	eb 0d                	jmp    801aeb <strtol+0xa0>
	else if (base == 0)
  801ade:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae2:	75 07                	jne    801aeb <strtol+0xa0>
		base = 10;
  801ae4:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	8a 00                	mov    (%eax),%al
  801af0:	3c 2f                	cmp    $0x2f,%al
  801af2:	7e 19                	jle    801b0d <strtol+0xc2>
  801af4:	8b 45 08             	mov    0x8(%ebp),%eax
  801af7:	8a 00                	mov    (%eax),%al
  801af9:	3c 39                	cmp    $0x39,%al
  801afb:	7f 10                	jg     801b0d <strtol+0xc2>
			dig = *s - '0';
  801afd:	8b 45 08             	mov    0x8(%ebp),%eax
  801b00:	8a 00                	mov    (%eax),%al
  801b02:	0f be c0             	movsbl %al,%eax
  801b05:	83 e8 30             	sub    $0x30,%eax
  801b08:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b0b:	eb 42                	jmp    801b4f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b10:	8a 00                	mov    (%eax),%al
  801b12:	3c 60                	cmp    $0x60,%al
  801b14:	7e 19                	jle    801b2f <strtol+0xe4>
  801b16:	8b 45 08             	mov    0x8(%ebp),%eax
  801b19:	8a 00                	mov    (%eax),%al
  801b1b:	3c 7a                	cmp    $0x7a,%al
  801b1d:	7f 10                	jg     801b2f <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b22:	8a 00                	mov    (%eax),%al
  801b24:	0f be c0             	movsbl %al,%eax
  801b27:	83 e8 57             	sub    $0x57,%eax
  801b2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b2d:	eb 20                	jmp    801b4f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b32:	8a 00                	mov    (%eax),%al
  801b34:	3c 40                	cmp    $0x40,%al
  801b36:	7e 39                	jle    801b71 <strtol+0x126>
  801b38:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3b:	8a 00                	mov    (%eax),%al
  801b3d:	3c 5a                	cmp    $0x5a,%al
  801b3f:	7f 30                	jg     801b71 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b41:	8b 45 08             	mov    0x8(%ebp),%eax
  801b44:	8a 00                	mov    (%eax),%al
  801b46:	0f be c0             	movsbl %al,%eax
  801b49:	83 e8 37             	sub    $0x37,%eax
  801b4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b52:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b55:	7d 19                	jge    801b70 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b57:	ff 45 08             	incl   0x8(%ebp)
  801b5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b5d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b61:	89 c2                	mov    %eax,%edx
  801b63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b66:	01 d0                	add    %edx,%eax
  801b68:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b6b:	e9 7b ff ff ff       	jmp    801aeb <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b70:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b71:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b75:	74 08                	je     801b7f <strtol+0x134>
		*endptr = (char *) s;
  801b77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7a:	8b 55 08             	mov    0x8(%ebp),%edx
  801b7d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b7f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b83:	74 07                	je     801b8c <strtol+0x141>
  801b85:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b88:	f7 d8                	neg    %eax
  801b8a:	eb 03                	jmp    801b8f <strtol+0x144>
  801b8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b8f:	c9                   	leave  
  801b90:	c3                   	ret    

00801b91 <ltostr>:

void
ltostr(long value, char *str)
{
  801b91:	55                   	push   %ebp
  801b92:	89 e5                	mov    %esp,%ebp
  801b94:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b9e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ba5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ba9:	79 13                	jns    801bbe <ltostr+0x2d>
	{
		neg = 1;
  801bab:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bb5:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bb8:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bbb:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc1:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801bc6:	99                   	cltd   
  801bc7:	f7 f9                	idiv   %ecx
  801bc9:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bcc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bcf:	8d 50 01             	lea    0x1(%eax),%edx
  801bd2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bd5:	89 c2                	mov    %eax,%edx
  801bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bda:	01 d0                	add    %edx,%eax
  801bdc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bdf:	83 c2 30             	add    $0x30,%edx
  801be2:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801be4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801be7:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801bec:	f7 e9                	imul   %ecx
  801bee:	c1 fa 02             	sar    $0x2,%edx
  801bf1:	89 c8                	mov    %ecx,%eax
  801bf3:	c1 f8 1f             	sar    $0x1f,%eax
  801bf6:	29 c2                	sub    %eax,%edx
  801bf8:	89 d0                	mov    %edx,%eax
  801bfa:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bfd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c01:	75 bb                	jne    801bbe <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c03:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c0a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c0d:	48                   	dec    %eax
  801c0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c11:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c15:	74 3d                	je     801c54 <ltostr+0xc3>
		start = 1 ;
  801c17:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c1e:	eb 34                	jmp    801c54 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c26:	01 d0                	add    %edx,%eax
  801c28:	8a 00                	mov    (%eax),%al
  801c2a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c2d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c33:	01 c2                	add    %eax,%edx
  801c35:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3b:	01 c8                	add    %ecx,%eax
  801c3d:	8a 00                	mov    (%eax),%al
  801c3f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c41:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c47:	01 c2                	add    %eax,%edx
  801c49:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c4c:	88 02                	mov    %al,(%edx)
		start++ ;
  801c4e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c51:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c57:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c5a:	7c c4                	jl     801c20 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c5c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c62:	01 d0                	add    %edx,%eax
  801c64:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c67:	90                   	nop
  801c68:	c9                   	leave  
  801c69:	c3                   	ret    

00801c6a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c6a:	55                   	push   %ebp
  801c6b:	89 e5                	mov    %esp,%ebp
  801c6d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c70:	ff 75 08             	pushl  0x8(%ebp)
  801c73:	e8 c4 f9 ff ff       	call   80163c <strlen>
  801c78:	83 c4 04             	add    $0x4,%esp
  801c7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c7e:	ff 75 0c             	pushl  0xc(%ebp)
  801c81:	e8 b6 f9 ff ff       	call   80163c <strlen>
  801c86:	83 c4 04             	add    $0x4,%esp
  801c89:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c8c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c93:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c9a:	eb 17                	jmp    801cb3 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c9c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c9f:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca2:	01 c2                	add    %eax,%edx
  801ca4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  801caa:	01 c8                	add    %ecx,%eax
  801cac:	8a 00                	mov    (%eax),%al
  801cae:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801cb0:	ff 45 fc             	incl   -0x4(%ebp)
  801cb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cb6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cb9:	7c e1                	jl     801c9c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cbb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cc2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801cc9:	eb 1f                	jmp    801cea <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ccb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cce:	8d 50 01             	lea    0x1(%eax),%edx
  801cd1:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cd4:	89 c2                	mov    %eax,%edx
  801cd6:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd9:	01 c2                	add    %eax,%edx
  801cdb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cde:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce1:	01 c8                	add    %ecx,%eax
  801ce3:	8a 00                	mov    (%eax),%al
  801ce5:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ce7:	ff 45 f8             	incl   -0x8(%ebp)
  801cea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ced:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cf0:	7c d9                	jl     801ccb <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cf2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cf5:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf8:	01 d0                	add    %edx,%eax
  801cfa:	c6 00 00             	movb   $0x0,(%eax)
}
  801cfd:	90                   	nop
  801cfe:	c9                   	leave  
  801cff:	c3                   	ret    

00801d00 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d00:	55                   	push   %ebp
  801d01:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d03:	8b 45 14             	mov    0x14(%ebp),%eax
  801d06:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d0c:	8b 45 14             	mov    0x14(%ebp),%eax
  801d0f:	8b 00                	mov    (%eax),%eax
  801d11:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d18:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1b:	01 d0                	add    %edx,%eax
  801d1d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d23:	eb 0c                	jmp    801d31 <strsplit+0x31>
			*string++ = 0;
  801d25:	8b 45 08             	mov    0x8(%ebp),%eax
  801d28:	8d 50 01             	lea    0x1(%eax),%edx
  801d2b:	89 55 08             	mov    %edx,0x8(%ebp)
  801d2e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d31:	8b 45 08             	mov    0x8(%ebp),%eax
  801d34:	8a 00                	mov    (%eax),%al
  801d36:	84 c0                	test   %al,%al
  801d38:	74 18                	je     801d52 <strsplit+0x52>
  801d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3d:	8a 00                	mov    (%eax),%al
  801d3f:	0f be c0             	movsbl %al,%eax
  801d42:	50                   	push   %eax
  801d43:	ff 75 0c             	pushl  0xc(%ebp)
  801d46:	e8 83 fa ff ff       	call   8017ce <strchr>
  801d4b:	83 c4 08             	add    $0x8,%esp
  801d4e:	85 c0                	test   %eax,%eax
  801d50:	75 d3                	jne    801d25 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d52:	8b 45 08             	mov    0x8(%ebp),%eax
  801d55:	8a 00                	mov    (%eax),%al
  801d57:	84 c0                	test   %al,%al
  801d59:	74 5a                	je     801db5 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d5b:	8b 45 14             	mov    0x14(%ebp),%eax
  801d5e:	8b 00                	mov    (%eax),%eax
  801d60:	83 f8 0f             	cmp    $0xf,%eax
  801d63:	75 07                	jne    801d6c <strsplit+0x6c>
		{
			return 0;
  801d65:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6a:	eb 66                	jmp    801dd2 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d6c:	8b 45 14             	mov    0x14(%ebp),%eax
  801d6f:	8b 00                	mov    (%eax),%eax
  801d71:	8d 48 01             	lea    0x1(%eax),%ecx
  801d74:	8b 55 14             	mov    0x14(%ebp),%edx
  801d77:	89 0a                	mov    %ecx,(%edx)
  801d79:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d80:	8b 45 10             	mov    0x10(%ebp),%eax
  801d83:	01 c2                	add    %eax,%edx
  801d85:	8b 45 08             	mov    0x8(%ebp),%eax
  801d88:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d8a:	eb 03                	jmp    801d8f <strsplit+0x8f>
			string++;
  801d8c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d92:	8a 00                	mov    (%eax),%al
  801d94:	84 c0                	test   %al,%al
  801d96:	74 8b                	je     801d23 <strsplit+0x23>
  801d98:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9b:	8a 00                	mov    (%eax),%al
  801d9d:	0f be c0             	movsbl %al,%eax
  801da0:	50                   	push   %eax
  801da1:	ff 75 0c             	pushl  0xc(%ebp)
  801da4:	e8 25 fa ff ff       	call   8017ce <strchr>
  801da9:	83 c4 08             	add    $0x8,%esp
  801dac:	85 c0                	test   %eax,%eax
  801dae:	74 dc                	je     801d8c <strsplit+0x8c>
			string++;
	}
  801db0:	e9 6e ff ff ff       	jmp    801d23 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801db5:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801db6:	8b 45 14             	mov    0x14(%ebp),%eax
  801db9:	8b 00                	mov    (%eax),%eax
  801dbb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dc2:	8b 45 10             	mov    0x10(%ebp),%eax
  801dc5:	01 d0                	add    %edx,%eax
  801dc7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801dcd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801dd2:	c9                   	leave  
  801dd3:	c3                   	ret    

00801dd4 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801dd4:	55                   	push   %ebp
  801dd5:	89 e5                	mov    %esp,%ebp
  801dd7:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dda:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801de0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801de7:	eb 4a                	jmp    801e33 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801de9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dec:	8b 45 08             	mov    0x8(%ebp),%eax
  801def:	01 c2                	add    %eax,%edx
  801df1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801df4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df7:	01 c8                	add    %ecx,%eax
  801df9:	8a 00                	mov    (%eax),%al
  801dfb:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801dfd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e00:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e03:	01 d0                	add    %edx,%eax
  801e05:	8a 00                	mov    (%eax),%al
  801e07:	3c 40                	cmp    $0x40,%al
  801e09:	7e 25                	jle    801e30 <str2lower+0x5c>
  801e0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e11:	01 d0                	add    %edx,%eax
  801e13:	8a 00                	mov    (%eax),%al
  801e15:	3c 5a                	cmp    $0x5a,%al
  801e17:	7f 17                	jg     801e30 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e19:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1f:	01 d0                	add    %edx,%eax
  801e21:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e24:	8b 55 08             	mov    0x8(%ebp),%edx
  801e27:	01 ca                	add    %ecx,%edx
  801e29:	8a 12                	mov    (%edx),%dl
  801e2b:	83 c2 20             	add    $0x20,%edx
  801e2e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e30:	ff 45 fc             	incl   -0x4(%ebp)
  801e33:	ff 75 0c             	pushl  0xc(%ebp)
  801e36:	e8 01 f8 ff ff       	call   80163c <strlen>
  801e3b:	83 c4 04             	add    $0x4,%esp
  801e3e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e41:	7f a6                	jg     801de9 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e43:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e46:	c9                   	leave  
  801e47:	c3                   	ret    

00801e48 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e48:	55                   	push   %ebp
  801e49:	89 e5                	mov    %esp,%ebp
  801e4b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e4e:	a1 10 50 80 00       	mov    0x805010,%eax
  801e53:	85 c0                	test   %eax,%eax
  801e55:	74 2d                	je     801e84 <uheap_init+0x3c>
	{
		buddy_init();
  801e57:	e8 38 0d 00 00       	call   802b94 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e5c:	e8 e2 0b 00 00       	call   802a43 <sys_get_uheap_strategy>
  801e61:	a3 b8 50 98 00       	mov    %eax,0x9850b8
		uheapPageAllocStart = USER_HEAP_START;
  801e66:	c7 05 a0 51 a0 00 00 	movl   $0x80000000,0xa051a0
  801e6d:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e70:	c7 05 d4 50 a0 00 00 	movl   $0x80000000,0xa050d4
  801e77:	00 00 80 
		__firstTimeFlag = 0;
  801e7a:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801e81:	00 00 00 
	}
}
  801e84:	90                   	nop
  801e85:	c9                   	leave  
  801e86:	c3                   	ret    

00801e87 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e87:	55                   	push   %ebp
  801e88:	89 e5                	mov    %esp,%ebp
  801e8a:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e90:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e93:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e96:	05 00 00 00 80       	add    $0x80000000,%eax
  801e9b:	c1 e8 0c             	shr    $0xc,%eax
  801e9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ea1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ea4:	c9                   	leave  
  801ea5:	c3                   	ret    

00801ea6 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ea6:	55                   	push   %ebp
  801ea7:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eac:	05 00 00 08 00       	add    $0x80000,%eax
  801eb1:	c1 e0 0c             	shl    $0xc,%eax
}
  801eb4:	5d                   	pop    %ebp
  801eb5:	c3                   	ret    

00801eb6 <uremgap>:

void uremgap(uint32 curgap)
{
  801eb6:	55                   	push   %ebp
  801eb7:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebc:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801ec3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ec8:	74 1d                	je     801ee7 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801eca:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecd:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801ed4:	8b 55 08             	mov    0x8(%ebp),%edx
  801ed7:	8b 14 95 a0 50 90 00 	mov    0x9050a0(,%edx,4),%edx
  801ede:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)
  801ee5:	eb 0f                	jmp    801ef6 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eea:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801ef1:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef9:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801f00:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f05:	74 1d                	je     801f24 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f07:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0a:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  801f11:	8b 55 08             	mov    0x8(%ebp),%edx
  801f14:	8b 14 95 80 50 88 00 	mov    0x885080(,%edx,4),%edx
  801f1b:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
  801f22:	eb 0f                	jmp    801f33 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f24:	8b 45 08             	mov    0x8(%ebp),%eax
  801f27:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801f2e:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f33:	8b 45 08             	mov    0x8(%ebp),%eax
  801f36:	c7 04 85 80 50 88 00 	movl   $0xa0000000,0x885080(,%eax,4)
  801f3d:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f41:	8b 45 08             	mov    0x8(%ebp),%eax
  801f44:	c7 04 85 a0 50 90 00 	movl   $0xa0000000,0x9050a0(,%eax,4)
  801f4b:	00 00 00 a0 
}
  801f4f:	90                   	nop
  801f50:	5d                   	pop    %ebp
  801f51:	c3                   	ret    

00801f52 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f55:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f58:	8b 55 08             	mov    0x8(%ebp),%edx
  801f5b:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f62:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f69:	75 1a                	jne    801f85 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f6b:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f71:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f74:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
        UFirstGap = curgap;
  801f7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7e:	a3 08 50 80 00       	mov    %eax,0x805008
  801f83:	eb 21                	jmp    801fa6 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f85:	8b 45 08             	mov    0x8(%ebp),%eax
  801f88:	8b 14 85 80 50 88 00 	mov    0x885080(,%eax,4),%edx
  801f8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f92:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
        unext[idxafter] = curgap;
  801f99:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9f:	89 14 85 80 50 88 00 	mov    %edx,0x885080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa9:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801fb0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fb5:	74 16                	je     801fcd <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fba:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  801fc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc4:	89 14 85 a0 50 90 00 	mov    %edx,0x9050a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801fcb:	eb 08                	jmp    801fd5 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd0:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801fd5:	90                   	nop
  801fd6:	5d                   	pop    %ebp
  801fd7:	c3                   	ret    

00801fd8 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
  801fdb:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801fde:	83 ec 0c             	sub    $0xc,%esp
  801fe1:	68 00 10 00 00       	push   $0x1000
  801fe6:	e8 6a 00 00 00       	call   802055 <malloc>
  801feb:	83 c4 10             	add    $0x10,%esp
  801fee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ff1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ff5:	75 07                	jne    801ffe <create_buddy_space+0x26>
  801ff7:	b8 00 00 00 00       	mov    $0x0,%eax
  801ffc:	eb 22                	jmp    802020 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801ffe:	83 ec 0c             	sub    $0xc,%esp
  802001:	ff 75 f4             	pushl  -0xc(%ebp)
  802004:	e8 7e fe ff ff       	call   801e87 <ugetindex>
  802009:	83 c4 10             	add    $0x10,%esp
  80200c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80200f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802012:	c7 04 85 c0 50 98 00 	movl   $0x1,0x9850c0(,%eax,4)
  802019:	01 00 00 00 
	return va;
  80201d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802020:	c9                   	leave  
  802021:	c3                   	ret    

00802022 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802022:	55                   	push   %ebp
  802023:	89 e5                	mov    %esp,%ebp
  802025:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802028:	ff 75 08             	pushl  0x8(%ebp)
  80202b:	e8 57 fe ff ff       	call   801e87 <ugetindex>
  802030:	83 c4 04             	add    $0x4,%esp
  802033:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802039:	c7 04 85 c0 50 98 00 	movl   $0x0,0x9850c0(,%eax,4)
  802040:	00 00 00 00 
	free(va);
  802044:	83 ec 0c             	sub    $0xc,%esp
  802047:	ff 75 08             	pushl  0x8(%ebp)
  80204a:	e8 4c 02 00 00       	call   80229b <free>
  80204f:	83 c4 10             	add    $0x10,%esp
}
  802052:	90                   	nop
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
  802058:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80205b:	e8 e8 fd ff ff       	call   801e48 <uheap_init>
	if (size == 0) return NULL ;
  802060:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802064:	75 0a                	jne    802070 <malloc+0x1b>
  802066:	b8 00 00 00 00       	mov    $0x0,%eax
  80206b:	e9 29 02 00 00       	jmp    802299 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802070:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802077:	77 13                	ja     80208c <malloc+0x37>
  802079:	83 ec 0c             	sub    $0xc,%esp
  80207c:	ff 75 08             	pushl  0x8(%ebp)
  80207f:	e8 ca 0b 00 00       	call   802c4e <alloc_block>
  802084:	83 c4 10             	add    $0x10,%esp
  802087:	e9 0d 02 00 00       	jmp    802299 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80208c:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802093:	76 0a                	jbe    80209f <malloc+0x4a>
  802095:	b8 00 00 00 00       	mov    $0x0,%eax
  80209a:	e9 fa 01 00 00       	jmp    802299 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80209f:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020a6:	8b 55 08             	mov    0x8(%ebp),%edx
  8020a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ac:	01 d0                	add    %edx,%eax
  8020ae:	48                   	dec    %eax
  8020af:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b5:	ba 00 00 00 00       	mov    $0x0,%edx
  8020ba:	f7 75 ec             	divl   -0x14(%ebp)
  8020bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c0:	29 d0                	sub    %edx,%eax
  8020c2:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8020c5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020cc:	a1 08 50 80 00       	mov    0x805008,%eax
  8020d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020d4:	eb 4b                	jmp    802121 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8020d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d9:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8020e0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020e3:	75 08                	jne    8020ed <malloc+0x98>
			mx = cur;
  8020e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020eb:	eb 3d                	jmp    80212a <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020ed:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020f4:	74 18                	je     80210e <malloc+0xb9>
  8020f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f9:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  802100:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802103:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  80210a:	39 c2                	cmp    %eax,%edx
  80210c:	73 06                	jae    802114 <malloc+0xbf>
  80210e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802111:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802114:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802117:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  80211e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802121:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802128:	75 ac                	jne    8020d6 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80212a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802131:	0f 84 a3 00 00 00    	je     8021da <malloc+0x185>
  802137:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80213a:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802141:	3b 45 08             	cmp    0x8(%ebp),%eax
  802144:	0f 86 90 00 00 00    	jbe    8021da <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80214a:	83 ec 0c             	sub    $0xc,%esp
  80214d:	ff 75 f0             	pushl  -0x10(%ebp)
  802150:	e8 51 fd ff ff       	call   801ea6 <ugetaddr>
  802155:	83 c4 10             	add    $0x10,%esp
  802158:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80215b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215e:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802165:	2b 45 08             	sub    0x8(%ebp),%eax
  802168:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80216b:	8b 45 08             	mov    0x8(%ebp),%eax
  80216e:	c1 e8 0c             	shr    $0xc,%eax
  802171:	89 c2                	mov    %eax,%edx
  802173:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802176:	01 d0                	add    %edx,%eax
  802178:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80217b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217e:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  802185:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802188:	83 ec 0c             	sub    $0xc,%esp
  80218b:	ff 75 f0             	pushl  -0x10(%ebp)
  80218e:	e8 23 fd ff ff       	call   801eb6 <uremgap>
  802193:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802196:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802199:	8b 55 08             	mov    0x8(%ebp),%edx
  80219c:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		usz[newadd] = newsz;
  8021a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021a9:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		uaddgap(prv, newadd);
  8021b0:	83 ec 08             	sub    $0x8,%esp
  8021b3:	ff 75 dc             	pushl  -0x24(%ebp)
  8021b6:	ff 75 d8             	pushl  -0x28(%ebp)
  8021b9:	e8 94 fd ff ff       	call   801f52 <uaddgap>
  8021be:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021c1:	83 ec 08             	sub    $0x8,%esp
  8021c4:	ff 75 08             	pushl  0x8(%ebp)
  8021c7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021ca:	e8 a9 09 00 00       	call   802b78 <sys_allocate_user_mem>
  8021cf:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021d5:	e9 bf 00 00 00       	jmp    802299 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021da:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021e1:	74 51                	je     802234 <malloc+0x1df>
  8021e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e6:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8021ed:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021f0:	75 42                	jne    802234 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021f2:	83 ec 0c             	sub    $0xc,%esp
  8021f5:	ff 75 f0             	pushl  -0x10(%ebp)
  8021f8:	e8 a9 fc ff ff       	call   801ea6 <ugetaddr>
  8021fd:	83 c4 10             	add    $0x10,%esp
  802200:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802203:	83 ec 0c             	sub    $0xc,%esp
  802206:	ff 75 f0             	pushl  -0x10(%ebp)
  802209:	e8 a8 fc ff ff       	call   801eb6 <uremgap>
  80220e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802211:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802214:	8b 55 08             	mov    0x8(%ebp),%edx
  802217:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80221e:	83 ec 08             	sub    $0x8,%esp
  802221:	ff 75 08             	pushl  0x8(%ebp)
  802224:	ff 75 d4             	pushl  -0x2c(%ebp)
  802227:	e8 4c 09 00 00       	call   802b78 <sys_allocate_user_mem>
  80222c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80222f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802232:	eb 65                	jmp    802299 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802234:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  802239:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80223e:	29 c2                	sub    %eax,%edx
  802240:	89 d0                	mov    %edx,%eax
  802242:	3b 45 08             	cmp    0x8(%ebp),%eax
  802245:	73 07                	jae    80224e <malloc+0x1f9>
  802247:	b8 00 00 00 00       	mov    $0x0,%eax
  80224c:	eb 4b                	jmp    802299 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80224e:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  802253:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802256:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802259:	83 ec 0c             	sub    $0xc,%esp
  80225c:	50                   	push   %eax
  80225d:	e8 25 fc ff ff       	call   801e87 <ugetindex>
  802262:	83 c4 10             	add    $0x10,%esp
  802265:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802268:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80226b:	8b 55 08             	mov    0x8(%ebp),%edx
  80226e:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
		uheapPageAllocBreak += size;
  802275:	8b 15 d4 50 a0 00    	mov    0xa050d4,%edx
  80227b:	8b 45 08             	mov    0x8(%ebp),%eax
  80227e:	01 d0                	add    %edx,%eax
  802280:	a3 d4 50 a0 00       	mov    %eax,0xa050d4
		sys_allocate_user_mem(ret, size);
  802285:	83 ec 08             	sub    $0x8,%esp
  802288:	ff 75 08             	pushl  0x8(%ebp)
  80228b:	ff 75 d0             	pushl  -0x30(%ebp)
  80228e:	e8 e5 08 00 00       	call   802b78 <sys_allocate_user_mem>
  802293:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802296:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802299:	c9                   	leave  
  80229a:	c3                   	ret    

0080229b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80229b:	55                   	push   %ebp
  80229c:	89 e5                	mov    %esp,%ebp
  80229e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022aa:	85 c0                	test   %eax,%eax
  8022ac:	0f 89 fd 01 00 00    	jns    8024af <free+0x214>
  8022b2:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  8022b7:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022ba:	0f 83 ef 01 00 00    	jae    8024af <free+0x214>
  8022c0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022c4:	0f 84 e5 01 00 00    	je     8024af <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022cd:	50                   	push   %eax
  8022ce:	e8 b4 fb ff ff       	call   801e87 <ugetindex>
  8022d3:	83 c4 04             	add    $0x4,%esp
  8022d6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022dc:	8b 04 85 c0 50 98 00 	mov    0x9850c0(,%eax,4),%eax
  8022e3:	85 c0                	test   %eax,%eax
  8022e5:	74 13                	je     8022fa <free+0x5f>
		free_block(virtual_address);
  8022e7:	83 ec 0c             	sub    $0xc,%esp
  8022ea:	ff 75 08             	pushl  0x8(%ebp)
  8022ed:	e8 12 0e 00 00       	call   803104 <free_block>
  8022f2:	83 c4 10             	add    $0x10,%esp
		return;
  8022f5:	e9 b9 01 00 00       	jmp    8024b3 <free+0x218>
	}
	uint32 size = usz[index];
  8022fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022fd:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802304:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802307:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80230a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80230d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802314:	a1 08 50 80 00       	mov    0x805008,%eax
  802319:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80231c:	eb 1b                	jmp    802339 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80231e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802321:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802324:	73 1e                	jae    802344 <free+0xa9>
  802326:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802329:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80232c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232f:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  802336:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802339:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802340:	75 dc                	jne    80231e <free+0x83>
  802342:	eb 01                	jmp    802345 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802344:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802345:	83 ec 08             	sub    $0x8,%esp
  802348:	ff 75 e0             	pushl  -0x20(%ebp)
  80234b:	ff 75 f0             	pushl  -0x10(%ebp)
  80234e:	e8 ff fb ff ff       	call   801f52 <uaddgap>
  802353:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802359:	8b 04 85 80 50 88 00 	mov    0x885080(,%eax,4),%eax
  802360:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802363:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802366:	8b 04 85 a0 50 90 00 	mov    0x9050a0(,%eax,4),%eax
  80236d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802370:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802377:	74 55                	je     8023ce <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802379:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80237c:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802383:	c1 e8 0c             	shr    $0xc,%eax
  802386:	89 c2                	mov    %eax,%edx
  802388:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80238b:	01 d0                	add    %edx,%eax
  80238d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802390:	75 3c                	jne    8023ce <free+0x133>
			usz[cur] += usz[nxt];
  802392:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802395:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  80239c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80239f:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8023a6:	01 c2                	add    %eax,%edx
  8023a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ab:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
			usz[nxt] = 0;
  8023b2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023b5:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  8023bc:	00 00 00 00 
			uremgap(nxt);
  8023c0:	83 ec 0c             	sub    $0xc,%esp
  8023c3:	ff 75 dc             	pushl  -0x24(%ebp)
  8023c6:	e8 eb fa ff ff       	call   801eb6 <uremgap>
  8023cb:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023ce:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023d5:	74 5b                	je     802432 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023d7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023da:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  8023e1:	c1 e8 0c             	shr    $0xc,%eax
  8023e4:	89 c2                	mov    %eax,%edx
  8023e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e9:	01 d0                	add    %edx,%eax
  8023eb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023ee:	75 42                	jne    802432 <free+0x197>
			usz[prv] += usz[cur];
  8023f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f3:	8b 14 85 60 50 80 00 	mov    0x805060(,%eax,4),%edx
  8023fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fd:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802404:	01 c2                	add    %eax,%edx
  802406:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802409:	89 14 85 60 50 80 00 	mov    %edx,0x805060(,%eax,4)
			usz[cur] = 0;
  802410:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802413:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  80241a:	00 00 00 00 
			uremgap(cur);
  80241e:	83 ec 0c             	sub    $0xc,%esp
  802421:	ff 75 e0             	pushl  -0x20(%ebp)
  802424:	e8 8d fa ff ff       	call   801eb6 <uremgap>
  802429:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80242c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80242f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802432:	83 ec 08             	sub    $0x8,%esp
  802435:	ff 75 e4             	pushl  -0x1c(%ebp)
  802438:	ff 75 ec             	pushl  -0x14(%ebp)
  80243b:	e8 1c 07 00 00       	call   802b5c <sys_free_user_mem>
  802440:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802443:	eb 5c                	jmp    8024a1 <free+0x206>
		uint32 tmp = ULastGap;
  802445:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80244a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80244d:	83 ec 0c             	sub    $0xc,%esp
  802450:	ff 75 d4             	pushl  -0x2c(%ebp)
  802453:	e8 4e fa ff ff       	call   801ea6 <ugetaddr>
  802458:	83 c4 10             	add    $0x10,%esp
  80245b:	89 c2                	mov    %eax,%edx
  80245d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802460:	8b 04 85 60 50 80 00 	mov    0x805060(,%eax,4),%eax
  802467:	01 c2                	add    %eax,%edx
  802469:	a1 d4 50 a0 00       	mov    0xa050d4,%eax
  80246e:	39 c2                	cmp    %eax,%edx
  802470:	75 40                	jne    8024b2 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802472:	83 ec 0c             	sub    $0xc,%esp
  802475:	ff 75 d4             	pushl  -0x2c(%ebp)
  802478:	e8 29 fa ff ff       	call   801ea6 <ugetaddr>
  80247d:	83 c4 10             	add    $0x10,%esp
  802480:	a3 d4 50 a0 00       	mov    %eax,0xa050d4
		uremgap(tmp);
  802485:	83 ec 0c             	sub    $0xc,%esp
  802488:	ff 75 d4             	pushl  -0x2c(%ebp)
  80248b:	e8 26 fa ff ff       	call   801eb6 <uremgap>
  802490:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802493:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802496:	c7 04 85 60 50 80 00 	movl   $0x0,0x805060(,%eax,4)
  80249d:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024a1:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024a6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024ab:	75 98                	jne    802445 <free+0x1aa>
  8024ad:	eb 04                	jmp    8024b3 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024af:	90                   	nop
  8024b0:	eb 01                	jmp    8024b3 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024b2:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024b3:	c9                   	leave  
  8024b4:	c3                   	ret    

008024b5 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024b5:	55                   	push   %ebp
  8024b6:	89 e5                	mov    %esp,%ebp
  8024b8:	83 ec 38             	sub    $0x38,%esp
  8024bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8024be:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c1:	e8 82 f9 ff ff       	call   801e48 <uheap_init>
	if (size == 0) return NULL ;
  8024c6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024ca:	75 0a                	jne    8024d6 <smalloc+0x21>
  8024cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8024d1:	e9 87 00 00 00       	jmp    80255d <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024d6:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024e3:	01 d0                	add    %edx,%eax
  8024e5:	48                   	dec    %eax
  8024e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8024f1:	f7 75 f4             	divl   -0xc(%ebp)
  8024f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f7:	29 d0                	sub    %edx,%eax
  8024f9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8024fc:	83 ec 0c             	sub    $0xc,%esp
  8024ff:	ff 75 ec             	pushl  -0x14(%ebp)
  802502:	e8 4e fb ff ff       	call   802055 <malloc>
  802507:	83 c4 10             	add    $0x10,%esp
  80250a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80250d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802511:	75 07                	jne    80251a <smalloc+0x65>
  802513:	b8 00 00 00 00       	mov    $0x0,%eax
  802518:	eb 43                	jmp    80255d <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80251a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80251e:	ff 75 e8             	pushl  -0x18(%ebp)
  802521:	50                   	push   %eax
  802522:	ff 75 0c             	pushl  0xc(%ebp)
  802525:	ff 75 08             	pushl  0x8(%ebp)
  802528:	e8 eb 02 00 00       	call   802818 <sys_create_shared_object>
  80252d:	83 c4 10             	add    $0x10,%esp
  802530:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802533:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802537:	74 0c                	je     802545 <smalloc+0x90>
  802539:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80253d:	74 06                	je     802545 <smalloc+0x90>
  80253f:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802543:	75 15                	jne    80255a <smalloc+0xa5>
		free(va);
  802545:	83 ec 0c             	sub    $0xc,%esp
  802548:	ff 75 e8             	pushl  -0x18(%ebp)
  80254b:	e8 4b fd ff ff       	call   80229b <free>
  802550:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802553:	b8 00 00 00 00       	mov    $0x0,%eax
  802558:	eb 03                	jmp    80255d <smalloc+0xa8>
	}
	return va;
  80255a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80255d:	c9                   	leave  
  80255e:	c3                   	ret    

0080255f <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80255f:	55                   	push   %ebp
  802560:	89 e5                	mov    %esp,%ebp
  802562:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802565:	e8 de f8 ff ff       	call   801e48 <uheap_init>
	//==============================================================
	int size = 0;
  80256a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802571:	8b 45 08             	mov    0x8(%ebp),%eax
  802574:	83 ec 04             	sub    $0x4,%esp
  802577:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80257a:	52                   	push   %edx
  80257b:	ff 75 0c             	pushl  0xc(%ebp)
  80257e:	50                   	push   %eax
  80257f:	e8 be 02 00 00       	call   802842 <sys_get_share_info>
  802584:	83 c4 10             	add    $0x10,%esp
  802587:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80258a:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80258e:	75 07                	jne    802597 <sget+0x38>
  802590:	b8 00 00 00 00       	mov    $0x0,%eax
  802595:	eb 6b                	jmp    802602 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802597:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80259e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025a1:	89 c2                	mov    %eax,%edx
  8025a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a6:	01 d0                	add    %edx,%eax
  8025a8:	48                   	dec    %eax
  8025a9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025af:	ba 00 00 00 00       	mov    $0x0,%edx
  8025b4:	f7 75 f0             	divl   -0x10(%ebp)
  8025b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ba:	29 d0                	sub    %edx,%eax
  8025bc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c2:	83 ec 0c             	sub    $0xc,%esp
  8025c5:	50                   	push   %eax
  8025c6:	e8 8a fa ff ff       	call   802055 <malloc>
  8025cb:	83 c4 10             	add    $0x10,%esp
  8025ce:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8025d1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025d5:	75 07                	jne    8025de <sget+0x7f>
  8025d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8025dc:	eb 24                	jmp    802602 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8025de:	83 ec 08             	sub    $0x8,%esp
  8025e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8025e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8025e7:	e8 74 02 00 00       	call   802860 <sys_get_shared_object>
  8025ec:	83 c4 10             	add    $0x10,%esp
  8025ef:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8025f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025f6:	75 05                	jne    8025fd <sget+0x9e>
  8025f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025fb:	eb 05                	jmp    802602 <sget+0xa3>
	else return NULL;
  8025fd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802602:	c9                   	leave  
  802603:	c3                   	ret    

00802604 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802604:	55                   	push   %ebp
  802605:	89 e5                	mov    %esp,%ebp
  802607:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80260a:	83 ec 04             	sub    $0x4,%esp
  80260d:	68 fc 3e 80 00       	push   $0x803efc
  802612:	68 0b 01 00 00       	push   $0x10b
  802617:	68 20 3f 80 00       	push   $0x803f20
  80261c:	e8 1f 0d 00 00       	call   803340 <_panic>

00802621 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802621:	55                   	push   %ebp
  802622:	89 e5                	mov    %esp,%ebp
  802624:	57                   	push   %edi
  802625:	56                   	push   %esi
  802626:	53                   	push   %ebx
  802627:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802630:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802633:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802636:	8b 7d 18             	mov    0x18(%ebp),%edi
  802639:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80263c:	cd 30                	int    $0x30
  80263e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802641:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802644:	83 c4 10             	add    $0x10,%esp
  802647:	5b                   	pop    %ebx
  802648:	5e                   	pop    %esi
  802649:	5f                   	pop    %edi
  80264a:	5d                   	pop    %ebp
  80264b:	c3                   	ret    

0080264c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80264c:	55                   	push   %ebp
  80264d:	89 e5                	mov    %esp,%ebp
  80264f:	83 ec 04             	sub    $0x4,%esp
  802652:	8b 45 10             	mov    0x10(%ebp),%eax
  802655:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802658:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80265b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80265f:	8b 45 08             	mov    0x8(%ebp),%eax
  802662:	6a 00                	push   $0x0
  802664:	51                   	push   %ecx
  802665:	52                   	push   %edx
  802666:	ff 75 0c             	pushl  0xc(%ebp)
  802669:	50                   	push   %eax
  80266a:	6a 00                	push   $0x0
  80266c:	e8 b0 ff ff ff       	call   802621 <syscall>
  802671:	83 c4 18             	add    $0x18,%esp
}
  802674:	90                   	nop
  802675:	c9                   	leave  
  802676:	c3                   	ret    

00802677 <sys_cgetc>:

int
sys_cgetc(void)
{
  802677:	55                   	push   %ebp
  802678:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	6a 00                	push   $0x0
  802684:	6a 02                	push   $0x2
  802686:	e8 96 ff ff ff       	call   802621 <syscall>
  80268b:	83 c4 18             	add    $0x18,%esp
}
  80268e:	c9                   	leave  
  80268f:	c3                   	ret    

00802690 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802690:	55                   	push   %ebp
  802691:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802693:	6a 00                	push   $0x0
  802695:	6a 00                	push   $0x0
  802697:	6a 00                	push   $0x0
  802699:	6a 00                	push   $0x0
  80269b:	6a 00                	push   $0x0
  80269d:	6a 03                	push   $0x3
  80269f:	e8 7d ff ff ff       	call   802621 <syscall>
  8026a4:	83 c4 18             	add    $0x18,%esp
}
  8026a7:	90                   	nop
  8026a8:	c9                   	leave  
  8026a9:	c3                   	ret    

008026aa <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026aa:	55                   	push   %ebp
  8026ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 04                	push   $0x4
  8026b9:	e8 63 ff ff ff       	call   802621 <syscall>
  8026be:	83 c4 18             	add    $0x18,%esp
}
  8026c1:	90                   	nop
  8026c2:	c9                   	leave  
  8026c3:	c3                   	ret    

008026c4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8026c4:	55                   	push   %ebp
  8026c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8026c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	52                   	push   %edx
  8026d4:	50                   	push   %eax
  8026d5:	6a 08                	push   $0x8
  8026d7:	e8 45 ff ff ff       	call   802621 <syscall>
  8026dc:	83 c4 18             	add    $0x18,%esp
}
  8026df:	c9                   	leave  
  8026e0:	c3                   	ret    

008026e1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026e1:	55                   	push   %ebp
  8026e2:	89 e5                	mov    %esp,%ebp
  8026e4:	56                   	push   %esi
  8026e5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026e6:	8b 75 18             	mov    0x18(%ebp),%esi
  8026e9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f5:	56                   	push   %esi
  8026f6:	53                   	push   %ebx
  8026f7:	51                   	push   %ecx
  8026f8:	52                   	push   %edx
  8026f9:	50                   	push   %eax
  8026fa:	6a 09                	push   $0x9
  8026fc:	e8 20 ff ff ff       	call   802621 <syscall>
  802701:	83 c4 18             	add    $0x18,%esp
}
  802704:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802707:	5b                   	pop    %ebx
  802708:	5e                   	pop    %esi
  802709:	5d                   	pop    %ebp
  80270a:	c3                   	ret    

0080270b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80270b:	55                   	push   %ebp
  80270c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	ff 75 08             	pushl  0x8(%ebp)
  802719:	6a 0a                	push   $0xa
  80271b:	e8 01 ff ff ff       	call   802621 <syscall>
  802720:	83 c4 18             	add    $0x18,%esp
}
  802723:	c9                   	leave  
  802724:	c3                   	ret    

00802725 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802725:	55                   	push   %ebp
  802726:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	ff 75 0c             	pushl  0xc(%ebp)
  802731:	ff 75 08             	pushl  0x8(%ebp)
  802734:	6a 0b                	push   $0xb
  802736:	e8 e6 fe ff ff       	call   802621 <syscall>
  80273b:	83 c4 18             	add    $0x18,%esp
}
  80273e:	c9                   	leave  
  80273f:	c3                   	ret    

00802740 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802740:	55                   	push   %ebp
  802741:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 0c                	push   $0xc
  80274f:	e8 cd fe ff ff       	call   802621 <syscall>
  802754:	83 c4 18             	add    $0x18,%esp
}
  802757:	c9                   	leave  
  802758:	c3                   	ret    

00802759 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802759:	55                   	push   %ebp
  80275a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80275c:	6a 00                	push   $0x0
  80275e:	6a 00                	push   $0x0
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 0d                	push   $0xd
  802768:	e8 b4 fe ff ff       	call   802621 <syscall>
  80276d:	83 c4 18             	add    $0x18,%esp
}
  802770:	c9                   	leave  
  802771:	c3                   	ret    

00802772 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802772:	55                   	push   %ebp
  802773:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802775:	6a 00                	push   $0x0
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	6a 0e                	push   $0xe
  802781:	e8 9b fe ff ff       	call   802621 <syscall>
  802786:	83 c4 18             	add    $0x18,%esp
}
  802789:	c9                   	leave  
  80278a:	c3                   	ret    

0080278b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80278b:	55                   	push   %ebp
  80278c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 0f                	push   $0xf
  80279a:	e8 82 fe ff ff       	call   802621 <syscall>
  80279f:	83 c4 18             	add    $0x18,%esp
}
  8027a2:	c9                   	leave  
  8027a3:	c3                   	ret    

008027a4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027a7:	6a 00                	push   $0x0
  8027a9:	6a 00                	push   $0x0
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	ff 75 08             	pushl  0x8(%ebp)
  8027b2:	6a 10                	push   $0x10
  8027b4:	e8 68 fe ff ff       	call   802621 <syscall>
  8027b9:	83 c4 18             	add    $0x18,%esp
}
  8027bc:	c9                   	leave  
  8027bd:	c3                   	ret    

008027be <sys_scarce_memory>:

void sys_scarce_memory()
{
  8027be:	55                   	push   %ebp
  8027bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8027c1:	6a 00                	push   $0x0
  8027c3:	6a 00                	push   $0x0
  8027c5:	6a 00                	push   $0x0
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 11                	push   $0x11
  8027cd:	e8 4f fe ff ff       	call   802621 <syscall>
  8027d2:	83 c4 18             	add    $0x18,%esp
}
  8027d5:	90                   	nop
  8027d6:	c9                   	leave  
  8027d7:	c3                   	ret    

008027d8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8027d8:	55                   	push   %ebp
  8027d9:	89 e5                	mov    %esp,%ebp
  8027db:	83 ec 04             	sub    $0x4,%esp
  8027de:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027e4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 00                	push   $0x0
  8027f0:	50                   	push   %eax
  8027f1:	6a 01                	push   $0x1
  8027f3:	e8 29 fe ff ff       	call   802621 <syscall>
  8027f8:	83 c4 18             	add    $0x18,%esp
}
  8027fb:	90                   	nop
  8027fc:	c9                   	leave  
  8027fd:	c3                   	ret    

008027fe <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027fe:	55                   	push   %ebp
  8027ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 14                	push   $0x14
  80280d:	e8 0f fe ff ff       	call   802621 <syscall>
  802812:	83 c4 18             	add    $0x18,%esp
}
  802815:	90                   	nop
  802816:	c9                   	leave  
  802817:	c3                   	ret    

00802818 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802818:	55                   	push   %ebp
  802819:	89 e5                	mov    %esp,%ebp
  80281b:	83 ec 04             	sub    $0x4,%esp
  80281e:	8b 45 10             	mov    0x10(%ebp),%eax
  802821:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802824:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802827:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80282b:	8b 45 08             	mov    0x8(%ebp),%eax
  80282e:	6a 00                	push   $0x0
  802830:	51                   	push   %ecx
  802831:	52                   	push   %edx
  802832:	ff 75 0c             	pushl  0xc(%ebp)
  802835:	50                   	push   %eax
  802836:	6a 15                	push   $0x15
  802838:	e8 e4 fd ff ff       	call   802621 <syscall>
  80283d:	83 c4 18             	add    $0x18,%esp
}
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802845:	8b 55 10             	mov    0x10(%ebp),%edx
  802848:	8b 45 0c             	mov    0xc(%ebp),%eax
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	52                   	push   %edx
  802850:	50                   	push   %eax
  802851:	ff 75 08             	pushl  0x8(%ebp)
  802854:	6a 16                	push   $0x16
  802856:	e8 c6 fd ff ff       	call   802621 <syscall>
  80285b:	83 c4 18             	add    $0x18,%esp
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802863:	8b 55 0c             	mov    0xc(%ebp),%edx
  802866:	8b 45 08             	mov    0x8(%ebp),%eax
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 00                	push   $0x0
  80286f:	52                   	push   %edx
  802870:	50                   	push   %eax
  802871:	6a 17                	push   $0x17
  802873:	e8 a9 fd ff ff       	call   802621 <syscall>
  802878:	83 c4 18             	add    $0x18,%esp
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802880:	8b 55 0c             	mov    0xc(%ebp),%edx
  802883:	8b 45 08             	mov    0x8(%ebp),%eax
  802886:	6a 00                	push   $0x0
  802888:	6a 00                	push   $0x0
  80288a:	6a 00                	push   $0x0
  80288c:	52                   	push   %edx
  80288d:	50                   	push   %eax
  80288e:	6a 18                	push   $0x18
  802890:	e8 8c fd ff ff       	call   802621 <syscall>
  802895:	83 c4 18             	add    $0x18,%esp
}
  802898:	c9                   	leave  
  802899:	c3                   	ret    

0080289a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80289a:	55                   	push   %ebp
  80289b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80289d:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a0:	6a 00                	push   $0x0
  8028a2:	ff 75 14             	pushl  0x14(%ebp)
  8028a5:	ff 75 10             	pushl  0x10(%ebp)
  8028a8:	ff 75 0c             	pushl  0xc(%ebp)
  8028ab:	50                   	push   %eax
  8028ac:	6a 19                	push   $0x19
  8028ae:	e8 6e fd ff ff       	call   802621 <syscall>
  8028b3:	83 c4 18             	add    $0x18,%esp
}
  8028b6:	c9                   	leave  
  8028b7:	c3                   	ret    

008028b8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8028b8:	55                   	push   %ebp
  8028b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8028bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028be:	6a 00                	push   $0x0
  8028c0:	6a 00                	push   $0x0
  8028c2:	6a 00                	push   $0x0
  8028c4:	6a 00                	push   $0x0
  8028c6:	50                   	push   %eax
  8028c7:	6a 1a                	push   $0x1a
  8028c9:	e8 53 fd ff ff       	call   802621 <syscall>
  8028ce:	83 c4 18             	add    $0x18,%esp
}
  8028d1:	90                   	nop
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028da:	6a 00                	push   $0x0
  8028dc:	6a 00                	push   $0x0
  8028de:	6a 00                	push   $0x0
  8028e0:	6a 00                	push   $0x0
  8028e2:	50                   	push   %eax
  8028e3:	6a 1b                	push   $0x1b
  8028e5:	e8 37 fd ff ff       	call   802621 <syscall>
  8028ea:	83 c4 18             	add    $0x18,%esp
}
  8028ed:	c9                   	leave  
  8028ee:	c3                   	ret    

008028ef <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028ef:	55                   	push   %ebp
  8028f0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028f2:	6a 00                	push   $0x0
  8028f4:	6a 00                	push   $0x0
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 05                	push   $0x5
  8028fe:	e8 1e fd ff ff       	call   802621 <syscall>
  802903:	83 c4 18             	add    $0x18,%esp
}
  802906:	c9                   	leave  
  802907:	c3                   	ret    

00802908 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802908:	55                   	push   %ebp
  802909:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80290b:	6a 00                	push   $0x0
  80290d:	6a 00                	push   $0x0
  80290f:	6a 00                	push   $0x0
  802911:	6a 00                	push   $0x0
  802913:	6a 00                	push   $0x0
  802915:	6a 06                	push   $0x6
  802917:	e8 05 fd ff ff       	call   802621 <syscall>
  80291c:	83 c4 18             	add    $0x18,%esp
}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 07                	push   $0x7
  802930:	e8 ec fc ff ff       	call   802621 <syscall>
  802935:	83 c4 18             	add    $0x18,%esp
}
  802938:	c9                   	leave  
  802939:	c3                   	ret    

0080293a <sys_exit_env>:


void sys_exit_env(void)
{
  80293a:	55                   	push   %ebp
  80293b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80293d:	6a 00                	push   $0x0
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 1c                	push   $0x1c
  802949:	e8 d3 fc ff ff       	call   802621 <syscall>
  80294e:	83 c4 18             	add    $0x18,%esp
}
  802951:	90                   	nop
  802952:	c9                   	leave  
  802953:	c3                   	ret    

00802954 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802954:	55                   	push   %ebp
  802955:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802957:	6a 00                	push   $0x0
  802959:	6a 00                	push   $0x0
  80295b:	ff 75 10             	pushl  0x10(%ebp)
  80295e:	ff 75 0c             	pushl  0xc(%ebp)
  802961:	ff 75 08             	pushl  0x8(%ebp)
  802964:	6a 13                	push   $0x13
  802966:	e8 b6 fc ff ff       	call   802621 <syscall>
  80296b:	83 c4 18             	add    $0x18,%esp
	return ;
  80296e:	90                   	nop
}
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <sys_rcr2>:
uint32 sys_rcr2()
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802974:	6a 00                	push   $0x0
  802976:	6a 00                	push   $0x0
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 1e                	push   $0x1e
  802980:	e8 9c fc ff ff       	call   802621 <syscall>
  802985:	83 c4 18             	add    $0x18,%esp
}
  802988:	c9                   	leave  
  802989:	c3                   	ret    

0080298a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80298a:	55                   	push   %ebp
  80298b:	89 e5                	mov    %esp,%ebp
  80298d:	83 ec 04             	sub    $0x4,%esp
  802990:	8b 45 08             	mov    0x8(%ebp),%eax
  802993:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802996:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80299a:	6a 00                	push   $0x0
  80299c:	6a 00                	push   $0x0
  80299e:	6a 00                	push   $0x0
  8029a0:	6a 00                	push   $0x0
  8029a2:	50                   	push   %eax
  8029a3:	6a 1f                	push   $0x1f
  8029a5:	e8 77 fc ff ff       	call   802621 <syscall>
  8029aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8029ad:	90                   	nop
}
  8029ae:	c9                   	leave  
  8029af:	c3                   	ret    

008029b0 <rsttst>:
void rsttst()
{
  8029b0:	55                   	push   %ebp
  8029b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8029b3:	6a 00                	push   $0x0
  8029b5:	6a 00                	push   $0x0
  8029b7:	6a 00                	push   $0x0
  8029b9:	6a 00                	push   $0x0
  8029bb:	6a 00                	push   $0x0
  8029bd:	6a 21                	push   $0x21
  8029bf:	e8 5d fc ff ff       	call   802621 <syscall>
  8029c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c7:	90                   	nop
}
  8029c8:	c9                   	leave  
  8029c9:	c3                   	ret    

008029ca <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8029ca:	55                   	push   %ebp
  8029cb:	89 e5                	mov    %esp,%ebp
  8029cd:	83 ec 04             	sub    $0x4,%esp
  8029d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8029d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029d6:	8b 55 18             	mov    0x18(%ebp),%edx
  8029d9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029dd:	52                   	push   %edx
  8029de:	50                   	push   %eax
  8029df:	ff 75 10             	pushl  0x10(%ebp)
  8029e2:	ff 75 0c             	pushl  0xc(%ebp)
  8029e5:	ff 75 08             	pushl  0x8(%ebp)
  8029e8:	6a 20                	push   $0x20
  8029ea:	e8 32 fc ff ff       	call   802621 <syscall>
  8029ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f2:	90                   	nop
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <chktst>:
void chktst(uint32 n)
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	ff 75 08             	pushl  0x8(%ebp)
  802a03:	6a 22                	push   $0x22
  802a05:	e8 17 fc ff ff       	call   802621 <syscall>
  802a0a:	83 c4 18             	add    $0x18,%esp
	return ;
  802a0d:	90                   	nop
}
  802a0e:	c9                   	leave  
  802a0f:	c3                   	ret    

00802a10 <inctst>:

void inctst()
{
  802a10:	55                   	push   %ebp
  802a11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	6a 00                	push   $0x0
  802a19:	6a 00                	push   $0x0
  802a1b:	6a 00                	push   $0x0
  802a1d:	6a 23                	push   $0x23
  802a1f:	e8 fd fb ff ff       	call   802621 <syscall>
  802a24:	83 c4 18             	add    $0x18,%esp
	return ;
  802a27:	90                   	nop
}
  802a28:	c9                   	leave  
  802a29:	c3                   	ret    

00802a2a <gettst>:
uint32 gettst()
{
  802a2a:	55                   	push   %ebp
  802a2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a2d:	6a 00                	push   $0x0
  802a2f:	6a 00                	push   $0x0
  802a31:	6a 00                	push   $0x0
  802a33:	6a 00                	push   $0x0
  802a35:	6a 00                	push   $0x0
  802a37:	6a 24                	push   $0x24
  802a39:	e8 e3 fb ff ff       	call   802621 <syscall>
  802a3e:	83 c4 18             	add    $0x18,%esp
}
  802a41:	c9                   	leave  
  802a42:	c3                   	ret    

00802a43 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a43:	55                   	push   %ebp
  802a44:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a46:	6a 00                	push   $0x0
  802a48:	6a 00                	push   $0x0
  802a4a:	6a 00                	push   $0x0
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 25                	push   $0x25
  802a52:	e8 ca fb ff ff       	call   802621 <syscall>
  802a57:	83 c4 18             	add    $0x18,%esp
  802a5a:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	return uheapPlaceStrategy ;
  802a5f:	a1 b8 50 98 00       	mov    0x9850b8,%eax
}
  802a64:	c9                   	leave  
  802a65:	c3                   	ret    

00802a66 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a66:	55                   	push   %ebp
  802a67:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a69:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6c:	a3 b8 50 98 00       	mov    %eax,0x9850b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	6a 00                	push   $0x0
  802a77:	6a 00                	push   $0x0
  802a79:	ff 75 08             	pushl  0x8(%ebp)
  802a7c:	6a 26                	push   $0x26
  802a7e:	e8 9e fb ff ff       	call   802621 <syscall>
  802a83:	83 c4 18             	add    $0x18,%esp
	return ;
  802a86:	90                   	nop
}
  802a87:	c9                   	leave  
  802a88:	c3                   	ret    

00802a89 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a89:	55                   	push   %ebp
  802a8a:	89 e5                	mov    %esp,%ebp
  802a8c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a8d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a90:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a93:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a96:	8b 45 08             	mov    0x8(%ebp),%eax
  802a99:	6a 00                	push   $0x0
  802a9b:	53                   	push   %ebx
  802a9c:	51                   	push   %ecx
  802a9d:	52                   	push   %edx
  802a9e:	50                   	push   %eax
  802a9f:	6a 27                	push   $0x27
  802aa1:	e8 7b fb ff ff       	call   802621 <syscall>
  802aa6:	83 c4 18             	add    $0x18,%esp
}
  802aa9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802aac:	c9                   	leave  
  802aad:	c3                   	ret    

00802aae <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802aae:	55                   	push   %ebp
  802aaf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802ab1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab7:	6a 00                	push   $0x0
  802ab9:	6a 00                	push   $0x0
  802abb:	6a 00                	push   $0x0
  802abd:	52                   	push   %edx
  802abe:	50                   	push   %eax
  802abf:	6a 28                	push   $0x28
  802ac1:	e8 5b fb ff ff       	call   802621 <syscall>
  802ac6:	83 c4 18             	add    $0x18,%esp
}
  802ac9:	c9                   	leave  
  802aca:	c3                   	ret    

00802acb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802acb:	55                   	push   %ebp
  802acc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802ace:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ad1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad7:	6a 00                	push   $0x0
  802ad9:	51                   	push   %ecx
  802ada:	ff 75 10             	pushl  0x10(%ebp)
  802add:	52                   	push   %edx
  802ade:	50                   	push   %eax
  802adf:	6a 29                	push   $0x29
  802ae1:	e8 3b fb ff ff       	call   802621 <syscall>
  802ae6:	83 c4 18             	add    $0x18,%esp
}
  802ae9:	c9                   	leave  
  802aea:	c3                   	ret    

00802aeb <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802aeb:	55                   	push   %ebp
  802aec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802aee:	6a 00                	push   $0x0
  802af0:	6a 00                	push   $0x0
  802af2:	ff 75 10             	pushl  0x10(%ebp)
  802af5:	ff 75 0c             	pushl  0xc(%ebp)
  802af8:	ff 75 08             	pushl  0x8(%ebp)
  802afb:	6a 12                	push   $0x12
  802afd:	e8 1f fb ff ff       	call   802621 <syscall>
  802b02:	83 c4 18             	add    $0x18,%esp
	return ;
  802b05:	90                   	nop
}
  802b06:	c9                   	leave  
  802b07:	c3                   	ret    

00802b08 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b08:	55                   	push   %ebp
  802b09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b11:	6a 00                	push   $0x0
  802b13:	6a 00                	push   $0x0
  802b15:	6a 00                	push   $0x0
  802b17:	52                   	push   %edx
  802b18:	50                   	push   %eax
  802b19:	6a 2a                	push   $0x2a
  802b1b:	e8 01 fb ff ff       	call   802621 <syscall>
  802b20:	83 c4 18             	add    $0x18,%esp
	return;
  802b23:	90                   	nop
}
  802b24:	c9                   	leave  
  802b25:	c3                   	ret    

00802b26 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b26:	55                   	push   %ebp
  802b27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b29:	6a 00                	push   $0x0
  802b2b:	6a 00                	push   $0x0
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 00                	push   $0x0
  802b31:	6a 00                	push   $0x0
  802b33:	6a 2b                	push   $0x2b
  802b35:	e8 e7 fa ff ff       	call   802621 <syscall>
  802b3a:	83 c4 18             	add    $0x18,%esp
}
  802b3d:	c9                   	leave  
  802b3e:	c3                   	ret    

00802b3f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b3f:	55                   	push   %ebp
  802b40:	89 e5                	mov    %esp,%ebp
  802b42:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b45:	83 ec 04             	sub    $0x4,%esp
  802b48:	68 2c 3f 80 00       	push   $0x803f2c
  802b4d:	68 0a 01 00 00       	push   $0x10a
  802b52:	68 3c 3f 80 00       	push   $0x803f3c
  802b57:	e8 e4 07 00 00       	call   803340 <_panic>

00802b5c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b5c:	55                   	push   %ebp
  802b5d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b5f:	6a 00                	push   $0x0
  802b61:	6a 00                	push   $0x0
  802b63:	6a 00                	push   $0x0
  802b65:	ff 75 0c             	pushl  0xc(%ebp)
  802b68:	ff 75 08             	pushl  0x8(%ebp)
  802b6b:	6a 33                	push   $0x33
  802b6d:	e8 af fa ff ff       	call   802621 <syscall>
  802b72:	83 c4 18             	add    $0x18,%esp
	return;
  802b75:	90                   	nop
}
  802b76:	c9                   	leave  
  802b77:	c3                   	ret    

00802b78 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b78:	55                   	push   %ebp
  802b79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b7b:	6a 00                	push   $0x0
  802b7d:	6a 00                	push   $0x0
  802b7f:	6a 00                	push   $0x0
  802b81:	ff 75 0c             	pushl  0xc(%ebp)
  802b84:	ff 75 08             	pushl  0x8(%ebp)
  802b87:	6a 34                	push   $0x34
  802b89:	e8 93 fa ff ff       	call   802621 <syscall>
  802b8e:	83 c4 18             	add    $0x18,%esp
	return ;
  802b91:	90                   	nop
}
  802b92:	c9                   	leave  
  802b93:	c3                   	ret    

00802b94 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b94:	55                   	push   %ebp
  802b95:	89 e5                	mov    %esp,%ebp
  802b97:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b9a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ba1:	eb 36                	jmp    802bd9 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ba3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ba6:	c1 e0 04             	shl    $0x4,%eax
  802ba9:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802bae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bb7:	c1 e0 04             	shl    $0x4,%eax
  802bba:	05 e4 50 a0 00       	add    $0xa050e4,%eax
  802bbf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bc5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bc8:	c1 e0 04             	shl    $0x4,%eax
  802bcb:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802bd0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bd6:	ff 45 fc             	incl   -0x4(%ebp)
  802bd9:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802bdd:	7e c4                	jle    802ba3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802bdf:	90                   	nop
  802be0:	c9                   	leave  
  802be1:	c3                   	ret    

00802be2 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802be2:	55                   	push   %ebp
  802be3:	89 e5                	mov    %esp,%ebp
  802be5:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802be8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bef:	eb 24                	jmp    802c15 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bf1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bf4:	c1 e0 04             	shl    $0x4,%eax
  802bf7:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802bfc:	8b 00                	mov    (%eax),%eax
  802bfe:	83 ec 04             	sub    $0x4,%esp
  802c01:	50                   	push   %eax
  802c02:	ff 75 f4             	pushl  -0xc(%ebp)
  802c05:	68 4c 3f 80 00       	push   $0x803f4c
  802c0a:	e8 4c e1 ff ff       	call   800d5b <cprintf>
  802c0f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c12:	ff 45 f4             	incl   -0xc(%ebp)
  802c15:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c19:	7e d6                	jle    802bf1 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c1b:	90                   	nop
  802c1c:	c9                   	leave  
  802c1d:	c3                   	ret    

00802c1e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802c1e:	55                   	push   %ebp
  802c1f:	89 e5                	mov    %esp,%ebp
  802c21:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c24:	8b 45 08             	mov    0x8(%ebp),%eax
  802c27:	83 e8 0a             	sub    $0xa,%eax
  802c2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c30:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c33:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c36:	8a 00                	mov    (%eax),%al
  802c38:	0f b6 c0             	movzbl %al,%eax
  802c3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802c3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c41:	ba 01 00 00 00       	mov    $0x1,%edx
  802c46:	88 c1                	mov    %al,%cl
  802c48:	d3 e2                	shl    %cl,%edx
  802c4a:	89 d0                	mov    %edx,%eax

}
  802c4c:	c9                   	leave  
  802c4d:	c3                   	ret    

00802c4e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c4e:	55                   	push   %ebp
  802c4f:	89 e5                	mov    %esp,%ebp
  802c51:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c54:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c58:	75 0a                	jne    802c64 <alloc_block+0x16>
  802c5a:	b8 00 00 00 00       	mov    $0x0,%eax
  802c5f:	e9 9e 04 00 00       	jmp    803102 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c64:	8b 45 08             	mov    0x8(%ebp),%eax
  802c67:	83 c0 0a             	add    $0xa,%eax
  802c6a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c6d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c74:	eb 1e                	jmp    802c94 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c79:	ba 01 00 00 00       	mov    $0x1,%edx
  802c7e:	88 c1                	mov    %al,%cl
  802c80:	d3 e2                	shl    %cl,%edx
  802c82:	89 d0                	mov    %edx,%eax
  802c84:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802c87:	72 08                	jb     802c91 <alloc_block+0x43>
			level=i;
  802c89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c8f:	eb 09                	jmp    802c9a <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c91:	ff 45 f0             	incl   -0x10(%ebp)
  802c94:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c98:	7e dc                	jle    802c76 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802c9a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ca1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802ca7:	eb 23                	jmp    802ccc <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802ca9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cac:	c1 e0 04             	shl    $0x4,%eax
  802caf:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802cb4:	8b 00                	mov    (%eax),%eax
  802cb6:	85 c0                	test   %eax,%eax
  802cb8:	74 0f                	je     802cc9 <alloc_block+0x7b>
			found = 1;
  802cba:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802cc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802cc7:	eb 09                	jmp    802cd2 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802cc9:	ff 45 e4             	incl   -0x1c(%ebp)
  802ccc:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802cd0:	7e d7                	jle    802ca9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802cd2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802cd6:	0f 85 4e 03 00 00    	jne    80302a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802cdc:	e8 f7 f2 ff ff       	call   801fd8 <create_buddy_space>
  802ce1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ce4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ce8:	75 0a                	jne    802cf4 <alloc_block+0xa6>
  802cea:	b8 00 00 00 00       	mov    $0x0,%eax
  802cef:	e9 0e 04 00 00       	jmp    803102 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802cf4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cf7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802cfa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cfd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d00:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d03:	05 00 08 00 00       	add    $0x800,%eax
  802d08:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d0b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d0e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d14:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d1b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802d1e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d21:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d25:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d28:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d2b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d2f:	75 14                	jne    802d45 <alloc_block+0xf7>
  802d31:	83 ec 04             	sub    $0x4,%esp
  802d34:	68 5c 3f 80 00       	push   $0x803f5c
  802d39:	6a 5a                	push   $0x5a
  802d3b:	68 7f 3f 80 00       	push   $0x803f7f
  802d40:	e8 fb 05 00 00       	call   803340 <_panic>
  802d45:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802d4b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d4e:	89 50 02             	mov    %edx,0x2(%eax)
  802d51:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d54:	8b 40 02             	mov    0x2(%eax),%eax
  802d57:	85 c0                	test   %eax,%eax
  802d59:	74 0d                	je     802d68 <alloc_block+0x11a>
  802d5b:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802d60:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d63:	89 50 06             	mov    %edx,0x6(%eax)
  802d66:	eb 08                	jmp    802d70 <alloc_block+0x122>
  802d68:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d6b:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802d70:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d73:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802d78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d7b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d82:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802d87:	40                   	inc    %eax
  802d88:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802d8d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d91:	75 14                	jne    802da7 <alloc_block+0x159>
  802d93:	83 ec 04             	sub    $0x4,%esp
  802d96:	68 5c 3f 80 00       	push   $0x803f5c
  802d9b:	6a 5b                	push   $0x5b
  802d9d:	68 7f 3f 80 00       	push   $0x803f7f
  802da2:	e8 99 05 00 00       	call   803340 <_panic>
  802da7:	8b 15 90 51 a0 00    	mov    0xa05190,%edx
  802dad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db0:	89 50 02             	mov    %edx,0x2(%eax)
  802db3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db6:	8b 40 02             	mov    0x2(%eax),%eax
  802db9:	85 c0                	test   %eax,%eax
  802dbb:	74 0d                	je     802dca <alloc_block+0x17c>
  802dbd:	a1 90 51 a0 00       	mov    0xa05190,%eax
  802dc2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802dc5:	89 50 06             	mov    %edx,0x6(%eax)
  802dc8:	eb 08                	jmp    802dd2 <alloc_block+0x184>
  802dca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dcd:	a3 94 51 a0 00       	mov    %eax,0xa05194
  802dd2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd5:	a3 90 51 a0 00       	mov    %eax,0xa05190
  802dda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ddd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802de4:	a1 9c 51 a0 00       	mov    0xa0519c,%eax
  802de9:	40                   	inc    %eax
  802dea:	a3 9c 51 a0 00       	mov    %eax,0xa0519c
		first_free_level=BUDDY_UPPER_LEVEL;
  802def:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802df6:	e9 2f 02 00 00       	jmp    80302a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802dfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dfe:	c1 e0 04             	shl    $0x4,%eax
  802e01:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802e06:	8b 00                	mov    (%eax),%eax
  802e08:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e0b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e0f:	75 14                	jne    802e25 <alloc_block+0x1d7>
  802e11:	83 ec 04             	sub    $0x4,%esp
  802e14:	68 97 3f 80 00       	push   $0x803f97
  802e19:	6a 62                	push   $0x62
  802e1b:	68 7f 3f 80 00       	push   $0x803f7f
  802e20:	e8 1b 05 00 00       	call   803340 <_panic>
  802e25:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e28:	8b 40 02             	mov    0x2(%eax),%eax
  802e2b:	85 c0                	test   %eax,%eax
  802e2d:	74 11                	je     802e40 <alloc_block+0x1f2>
  802e2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e32:	8b 40 02             	mov    0x2(%eax),%eax
  802e35:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e38:	8b 52 06             	mov    0x6(%edx),%edx
  802e3b:	89 50 06             	mov    %edx,0x6(%eax)
  802e3e:	eb 14                	jmp    802e54 <alloc_block+0x206>
  802e40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e43:	8b 40 06             	mov    0x6(%eax),%eax
  802e46:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e49:	c1 e2 04             	shl    $0x4,%edx
  802e4c:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  802e52:	89 02                	mov    %eax,(%edx)
  802e54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e57:	8b 40 06             	mov    0x6(%eax),%eax
  802e5a:	85 c0                	test   %eax,%eax
  802e5c:	74 11                	je     802e6f <alloc_block+0x221>
  802e5e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e61:	8b 40 06             	mov    0x6(%eax),%eax
  802e64:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e67:	8b 52 02             	mov    0x2(%edx),%edx
  802e6a:	89 50 02             	mov    %edx,0x2(%eax)
  802e6d:	eb 14                	jmp    802e83 <alloc_block+0x235>
  802e6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e72:	8b 40 02             	mov    0x2(%eax),%eax
  802e75:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e78:	c1 e2 04             	shl    $0x4,%edx
  802e7b:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  802e81:	89 02                	mov    %eax,(%edx)
  802e83:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e86:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e8d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e90:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e9a:	c1 e0 04             	shl    $0x4,%eax
  802e9d:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802ea2:	8b 00                	mov    (%eax),%eax
  802ea4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ea7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eaa:	c1 e0 04             	shl    $0x4,%eax
  802ead:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802eb2:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802eb4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb7:	48                   	dec    %eax
  802eb8:	ba 01 00 00 00       	mov    $0x1,%edx
  802ebd:	88 c1                	mov    %al,%cl
  802ebf:	d3 e2                	shl    %cl,%edx
  802ec1:	89 d0                	mov    %edx,%eax
  802ec3:	89 c2                	mov    %eax,%edx
  802ec5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec8:	31 d0                	xor    %edx,%eax
  802eca:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ecd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ed0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802ed3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802edc:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ede:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ee1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ee5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802eec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ef2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ef5:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ef7:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802efb:	75 14                	jne    802f11 <alloc_block+0x2c3>
  802efd:	83 ec 04             	sub    $0x4,%esp
  802f00:	68 5c 3f 80 00       	push   $0x803f5c
  802f05:	6a 69                	push   $0x69
  802f07:	68 7f 3f 80 00       	push   $0x803f7f
  802f0c:	e8 2f 04 00 00       	call   803340 <_panic>
  802f11:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f14:	48                   	dec    %eax
  802f15:	c1 e0 04             	shl    $0x4,%eax
  802f18:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802f1d:	8b 10                	mov    (%eax),%edx
  802f1f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f22:	89 50 02             	mov    %edx,0x2(%eax)
  802f25:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f28:	8b 40 02             	mov    0x2(%eax),%eax
  802f2b:	85 c0                	test   %eax,%eax
  802f2d:	74 16                	je     802f45 <alloc_block+0x2f7>
  802f2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f32:	48                   	dec    %eax
  802f33:	c1 e0 04             	shl    $0x4,%eax
  802f36:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802f3b:	8b 00                	mov    (%eax),%eax
  802f3d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802f40:	89 50 06             	mov    %edx,0x6(%eax)
  802f43:	eb 12                	jmp    802f57 <alloc_block+0x309>
  802f45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f48:	48                   	dec    %eax
  802f49:	c1 e0 04             	shl    $0x4,%eax
  802f4c:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802f52:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f55:	89 02                	mov    %eax,(%edx)
  802f57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f5a:	48                   	dec    %eax
  802f5b:	c1 e0 04             	shl    $0x4,%eax
  802f5e:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802f64:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f67:	89 02                	mov    %eax,(%edx)
  802f69:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f6c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f76:	48                   	dec    %eax
  802f77:	89 c2                	mov    %eax,%edx
  802f79:	c1 e2 04             	shl    $0x4,%edx
  802f7c:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  802f82:	8b 12                	mov    (%edx),%edx
  802f84:	42                   	inc    %edx
  802f85:	c1 e0 04             	shl    $0x4,%eax
  802f88:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  802f8d:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802f8f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f93:	75 14                	jne    802fa9 <alloc_block+0x35b>
  802f95:	83 ec 04             	sub    $0x4,%esp
  802f98:	68 5c 3f 80 00       	push   $0x803f5c
  802f9d:	6a 6a                	push   $0x6a
  802f9f:	68 7f 3f 80 00       	push   $0x803f7f
  802fa4:	e8 97 03 00 00       	call   803340 <_panic>
  802fa9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fac:	48                   	dec    %eax
  802fad:	c1 e0 04             	shl    $0x4,%eax
  802fb0:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802fb5:	8b 10                	mov    (%eax),%edx
  802fb7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fba:	89 50 02             	mov    %edx,0x2(%eax)
  802fbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fc0:	8b 40 02             	mov    0x2(%eax),%eax
  802fc3:	85 c0                	test   %eax,%eax
  802fc5:	74 16                	je     802fdd <alloc_block+0x38f>
  802fc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fca:	48                   	dec    %eax
  802fcb:	c1 e0 04             	shl    $0x4,%eax
  802fce:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  802fd3:	8b 00                	mov    (%eax),%eax
  802fd5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802fd8:	89 50 06             	mov    %edx,0x6(%eax)
  802fdb:	eb 12                	jmp    802fef <alloc_block+0x3a1>
  802fdd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe0:	48                   	dec    %eax
  802fe1:	c1 e0 04             	shl    $0x4,%eax
  802fe4:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  802fea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fed:	89 02                	mov    %eax,(%edx)
  802fef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ff2:	48                   	dec    %eax
  802ff3:	c1 e0 04             	shl    $0x4,%eax
  802ff6:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  802ffc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fff:	89 02                	mov    %eax,(%edx)
  803001:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803004:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80300b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80300e:	48                   	dec    %eax
  80300f:	89 c2                	mov    %eax,%edx
  803011:	c1 e2 04             	shl    $0x4,%edx
  803014:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  80301a:	8b 12                	mov    (%edx),%edx
  80301c:	42                   	inc    %edx
  80301d:	c1 e0 04             	shl    $0x4,%eax
  803020:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  803025:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803027:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80302a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80302d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803030:	0f 87 c5 fd ff ff    	ja     802dfb <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803039:	c1 e0 04             	shl    $0x4,%eax
  80303c:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  803041:	8b 00                	mov    (%eax),%eax
  803043:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803046:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80304a:	75 14                	jne    803060 <alloc_block+0x412>
  80304c:	83 ec 04             	sub    $0x4,%esp
  80304f:	68 97 3f 80 00       	push   $0x803f97
  803054:	6a 6e                	push   $0x6e
  803056:	68 7f 3f 80 00       	push   $0x803f7f
  80305b:	e8 e0 02 00 00       	call   803340 <_panic>
  803060:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803063:	8b 40 02             	mov    0x2(%eax),%eax
  803066:	85 c0                	test   %eax,%eax
  803068:	74 11                	je     80307b <alloc_block+0x42d>
  80306a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80306d:	8b 40 02             	mov    0x2(%eax),%eax
  803070:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803073:	8b 52 06             	mov    0x6(%edx),%edx
  803076:	89 50 06             	mov    %edx,0x6(%eax)
  803079:	eb 14                	jmp    80308f <alloc_block+0x441>
  80307b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80307e:	8b 40 06             	mov    0x6(%eax),%eax
  803081:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803084:	c1 e2 04             	shl    $0x4,%edx
  803087:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  80308d:	89 02                	mov    %eax,(%edx)
  80308f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803092:	8b 40 06             	mov    0x6(%eax),%eax
  803095:	85 c0                	test   %eax,%eax
  803097:	74 11                	je     8030aa <alloc_block+0x45c>
  803099:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80309c:	8b 40 06             	mov    0x6(%eax),%eax
  80309f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030a2:	8b 52 02             	mov    0x2(%edx),%edx
  8030a5:	89 50 02             	mov    %edx,0x2(%eax)
  8030a8:	eb 14                	jmp    8030be <alloc_block+0x470>
  8030aa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030ad:	8b 40 02             	mov    0x2(%eax),%eax
  8030b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030b3:	c1 e2 04             	shl    $0x4,%edx
  8030b6:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  8030bc:	89 02                	mov    %eax,(%edx)
  8030be:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030c1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030cb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d5:	c1 e0 04             	shl    $0x4,%eax
  8030d8:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  8030dd:	8b 00                	mov    (%eax),%eax
  8030df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e5:	c1 e0 04             	shl    $0x4,%eax
  8030e8:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  8030ed:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8030ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8030f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f9:	83 c0 0a             	add    $0xa,%eax
  8030fc:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8030ff:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803102:	c9                   	leave  
  803103:	c3                   	ret    

00803104 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803104:	55                   	push   %ebp
  803105:	89 e5                	mov    %esp,%ebp
  803107:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80310a:	8b 45 08             	mov    0x8(%ebp),%eax
  80310d:	83 e8 0a             	sub    $0xa,%eax
  803110:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803113:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803119:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80311c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803120:	e9 1a 01 00 00       	jmp    80323f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803125:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803128:	83 c0 0a             	add    $0xa,%eax
  80312b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80312e:	ff 75 ec             	pushl  -0x14(%ebp)
  803131:	e8 e8 fa ff ff       	call   802c1e <get_block_size>
  803136:	83 c4 04             	add    $0x4,%esp
  803139:	33 45 f4             	xor    -0xc(%ebp),%eax
  80313c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80313f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803142:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803145:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803148:	8a 40 01             	mov    0x1(%eax),%al
  80314b:	3c 01                	cmp    $0x1,%al
  80314d:	0f 85 f9 00 00 00    	jne    80324c <free_block+0x148>
  803153:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803156:	8a 10                	mov    (%eax),%dl
  803158:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315b:	8a 00                	mov    (%eax),%al
  80315d:	38 c2                	cmp    %al,%dl
  80315f:	0f 85 e7 00 00 00    	jne    80324c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803165:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803168:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80316b:	73 06                	jae    803173 <free_block+0x6f>
  80316d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803170:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803173:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803177:	75 17                	jne    803190 <free_block+0x8c>
  803179:	83 ec 04             	sub    $0x4,%esp
  80317c:	68 97 3f 80 00       	push   $0x803f97
  803181:	68 83 00 00 00       	push   $0x83
  803186:	68 7f 3f 80 00       	push   $0x803f7f
  80318b:	e8 b0 01 00 00       	call   803340 <_panic>
  803190:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803193:	8b 40 02             	mov    0x2(%eax),%eax
  803196:	85 c0                	test   %eax,%eax
  803198:	74 11                	je     8031ab <free_block+0xa7>
  80319a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80319d:	8b 40 02             	mov    0x2(%eax),%eax
  8031a0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031a3:	8b 52 06             	mov    0x6(%edx),%edx
  8031a6:	89 50 06             	mov    %edx,0x6(%eax)
  8031a9:	eb 19                	jmp    8031c4 <free_block+0xc0>
  8031ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ae:	8a 00                	mov    (%eax),%al
  8031b0:	0f b6 d0             	movzbl %al,%edx
  8031b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b6:	8b 40 06             	mov    0x6(%eax),%eax
  8031b9:	c1 e2 04             	shl    $0x4,%edx
  8031bc:	81 c2 e4 50 a0 00    	add    $0xa050e4,%edx
  8031c2:	89 02                	mov    %eax,(%edx)
  8031c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031c7:	8b 40 06             	mov    0x6(%eax),%eax
  8031ca:	85 c0                	test   %eax,%eax
  8031cc:	74 11                	je     8031df <free_block+0xdb>
  8031ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031d1:	8b 40 06             	mov    0x6(%eax),%eax
  8031d4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031d7:	8b 52 02             	mov    0x2(%edx),%edx
  8031da:	89 50 02             	mov    %edx,0x2(%eax)
  8031dd:	eb 19                	jmp    8031f8 <free_block+0xf4>
  8031df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e2:	8a 00                	mov    (%eax),%al
  8031e4:	0f b6 d0             	movzbl %al,%edx
  8031e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ea:	8b 40 02             	mov    0x2(%eax),%eax
  8031ed:	c1 e2 04             	shl    $0x4,%edx
  8031f0:	81 c2 e0 50 a0 00    	add    $0xa050e0,%edx
  8031f6:	89 02                	mov    %eax,(%edx)
  8031f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031fb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803202:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803205:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80320c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320f:	8a 00                	mov    (%eax),%al
  803211:	0f b6 c0             	movzbl %al,%eax
  803214:	89 c2                	mov    %eax,%edx
  803216:	c1 e2 04             	shl    $0x4,%edx
  803219:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  80321f:	8b 12                	mov    (%edx),%edx
  803221:	4a                   	dec    %edx
  803222:	c1 e0 04             	shl    $0x4,%eax
  803225:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  80322a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80322c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80322f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803232:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803235:	8a 00                	mov    (%eax),%al
  803237:	8d 50 01             	lea    0x1(%eax),%edx
  80323a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80323d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80323f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803242:	8a 00                	mov    (%eax),%al
  803244:	3c 0b                	cmp    $0xb,%al
  803246:	0f 86 d9 fe ff ff    	jbe    803125 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80324c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80324f:	8a 00                	mov    (%eax),%al
  803251:	3c 0b                	cmp    $0xb,%al
  803253:	76 1c                	jbe    803271 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803255:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803258:	83 c0 0a             	add    $0xa,%eax
  80325b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80325e:	83 ec 0c             	sub    $0xc,%esp
  803261:	ff 75 e0             	pushl  -0x20(%ebp)
  803264:	e8 b9 ed ff ff       	call   802022 <delete_buddy_space>
  803269:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80326c:	e9 af 00 00 00       	jmp    803320 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803271:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803275:	75 17                	jne    80328e <free_block+0x18a>
  803277:	83 ec 04             	sub    $0x4,%esp
  80327a:	68 5c 3f 80 00       	push   $0x803f5c
  80327f:	68 8d 00 00 00       	push   $0x8d
  803284:	68 7f 3f 80 00       	push   $0x803f7f
  803289:	e8 b2 00 00 00       	call   803340 <_panic>
  80328e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803291:	8a 00                	mov    (%eax),%al
  803293:	0f b6 c0             	movzbl %al,%eax
  803296:	c1 e0 04             	shl    $0x4,%eax
  803299:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  80329e:	8b 10                	mov    (%eax),%edx
  8032a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a3:	89 50 02             	mov    %edx,0x2(%eax)
  8032a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a9:	8b 40 02             	mov    0x2(%eax),%eax
  8032ac:	85 c0                	test   %eax,%eax
  8032ae:	74 1a                	je     8032ca <free_block+0x1c6>
  8032b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032b3:	8a 00                	mov    (%eax),%al
  8032b5:	0f b6 c0             	movzbl %al,%eax
  8032b8:	c1 e0 04             	shl    $0x4,%eax
  8032bb:	05 e0 50 a0 00       	add    $0xa050e0,%eax
  8032c0:	8b 00                	mov    (%eax),%eax
  8032c2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032c5:	89 50 06             	mov    %edx,0x6(%eax)
  8032c8:	eb 16                	jmp    8032e0 <free_block+0x1dc>
  8032ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032cd:	8a 00                	mov    (%eax),%al
  8032cf:	0f b6 c0             	movzbl %al,%eax
  8032d2:	c1 e0 04             	shl    $0x4,%eax
  8032d5:	8d 90 e4 50 a0 00    	lea    0xa050e4(%eax),%edx
  8032db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032de:	89 02                	mov    %eax,(%edx)
  8032e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e3:	8a 00                	mov    (%eax),%al
  8032e5:	0f b6 c0             	movzbl %al,%eax
  8032e8:	c1 e0 04             	shl    $0x4,%eax
  8032eb:	8d 90 e0 50 a0 00    	lea    0xa050e0(%eax),%edx
  8032f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f4:	89 02                	mov    %eax,(%edx)
  8032f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803300:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803303:	8a 00                	mov    (%eax),%al
  803305:	0f b6 c0             	movzbl %al,%eax
  803308:	89 c2                	mov    %eax,%edx
  80330a:	c1 e2 04             	shl    $0x4,%edx
  80330d:	81 c2 ec 50 a0 00    	add    $0xa050ec,%edx
  803313:	8b 12                	mov    (%edx),%edx
  803315:	42                   	inc    %edx
  803316:	c1 e0 04             	shl    $0x4,%eax
  803319:	05 ec 50 a0 00       	add    $0xa050ec,%eax
  80331e:	89 10                	mov    %edx,(%eax)
}
  803320:	90                   	nop
  803321:	c9                   	leave  
  803322:	c3                   	ret    

00803323 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803323:	55                   	push   %ebp
  803324:	89 e5                	mov    %esp,%ebp
  803326:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803329:	83 ec 04             	sub    $0x4,%esp
  80332c:	68 b8 3f 80 00       	push   $0x803fb8
  803331:	68 9c 00 00 00       	push   $0x9c
  803336:	68 7f 3f 80 00       	push   $0x803f7f
  80333b:	e8 00 00 00 00       	call   803340 <_panic>

00803340 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803340:	55                   	push   %ebp
  803341:	89 e5                	mov    %esp,%ebp
  803343:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803346:	8d 45 10             	lea    0x10(%ebp),%eax
  803349:	83 c0 04             	add    $0x4,%eax
  80334c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80334f:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  803354:	85 c0                	test   %eax,%eax
  803356:	74 16                	je     80336e <_panic+0x2e>
		cprintf("%s: ", argv0);
  803358:	a1 ac 51 a0 00       	mov    0xa051ac,%eax
  80335d:	83 ec 08             	sub    $0x8,%esp
  803360:	50                   	push   %eax
  803361:	68 dc 3f 80 00       	push   $0x803fdc
  803366:	e8 f0 d9 ff ff       	call   800d5b <cprintf>
  80336b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80336e:	a1 04 50 80 00       	mov    0x805004,%eax
  803373:	83 ec 0c             	sub    $0xc,%esp
  803376:	ff 75 0c             	pushl  0xc(%ebp)
  803379:	ff 75 08             	pushl  0x8(%ebp)
  80337c:	50                   	push   %eax
  80337d:	68 e4 3f 80 00       	push   $0x803fe4
  803382:	6a 74                	push   $0x74
  803384:	e8 ff d9 ff ff       	call   800d88 <cprintf_colored>
  803389:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80338c:	8b 45 10             	mov    0x10(%ebp),%eax
  80338f:	83 ec 08             	sub    $0x8,%esp
  803392:	ff 75 f4             	pushl  -0xc(%ebp)
  803395:	50                   	push   %eax
  803396:	e8 51 d9 ff ff       	call   800cec <vcprintf>
  80339b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80339e:	83 ec 08             	sub    $0x8,%esp
  8033a1:	6a 00                	push   $0x0
  8033a3:	68 0c 40 80 00       	push   $0x80400c
  8033a8:	e8 3f d9 ff ff       	call   800cec <vcprintf>
  8033ad:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8033b0:	e8 b8 d8 ff ff       	call   800c6d <exit>

	// should not return here
	while (1) ;
  8033b5:	eb fe                	jmp    8033b5 <_panic+0x75>

008033b7 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8033b7:	55                   	push   %ebp
  8033b8:	89 e5                	mov    %esp,%ebp
  8033ba:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8033bd:	a1 20 50 80 00       	mov    0x805020,%eax
  8033c2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8033c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033cb:	39 c2                	cmp    %eax,%edx
  8033cd:	74 14                	je     8033e3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8033cf:	83 ec 04             	sub    $0x4,%esp
  8033d2:	68 10 40 80 00       	push   $0x804010
  8033d7:	6a 26                	push   $0x26
  8033d9:	68 5c 40 80 00       	push   $0x80405c
  8033de:	e8 5d ff ff ff       	call   803340 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8033e3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8033ea:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8033f1:	e9 c5 00 00 00       	jmp    8034bb <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8033f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803400:	8b 45 08             	mov    0x8(%ebp),%eax
  803403:	01 d0                	add    %edx,%eax
  803405:	8b 00                	mov    (%eax),%eax
  803407:	85 c0                	test   %eax,%eax
  803409:	75 08                	jne    803413 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80340b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80340e:	e9 a5 00 00 00       	jmp    8034b8 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803413:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80341a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803421:	eb 69                	jmp    80348c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803423:	a1 20 50 80 00       	mov    0x805020,%eax
  803428:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80342e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803431:	89 d0                	mov    %edx,%eax
  803433:	01 c0                	add    %eax,%eax
  803435:	01 d0                	add    %edx,%eax
  803437:	c1 e0 03             	shl    $0x3,%eax
  80343a:	01 c8                	add    %ecx,%eax
  80343c:	8a 40 04             	mov    0x4(%eax),%al
  80343f:	84 c0                	test   %al,%al
  803441:	75 46                	jne    803489 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803443:	a1 20 50 80 00       	mov    0x805020,%eax
  803448:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80344e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803451:	89 d0                	mov    %edx,%eax
  803453:	01 c0                	add    %eax,%eax
  803455:	01 d0                	add    %edx,%eax
  803457:	c1 e0 03             	shl    $0x3,%eax
  80345a:	01 c8                	add    %ecx,%eax
  80345c:	8b 00                	mov    (%eax),%eax
  80345e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803461:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803464:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803469:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80346b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803475:	8b 45 08             	mov    0x8(%ebp),%eax
  803478:	01 c8                	add    %ecx,%eax
  80347a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80347c:	39 c2                	cmp    %eax,%edx
  80347e:	75 09                	jne    803489 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803480:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803487:	eb 15                	jmp    80349e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803489:	ff 45 e8             	incl   -0x18(%ebp)
  80348c:	a1 20 50 80 00       	mov    0x805020,%eax
  803491:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803497:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80349a:	39 c2                	cmp    %eax,%edx
  80349c:	77 85                	ja     803423 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80349e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8034a2:	75 14                	jne    8034b8 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8034a4:	83 ec 04             	sub    $0x4,%esp
  8034a7:	68 68 40 80 00       	push   $0x804068
  8034ac:	6a 3a                	push   $0x3a
  8034ae:	68 5c 40 80 00       	push   $0x80405c
  8034b3:	e8 88 fe ff ff       	call   803340 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8034b8:	ff 45 f0             	incl   -0x10(%ebp)
  8034bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034be:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8034c1:	0f 8c 2f ff ff ff    	jl     8033f6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8034c7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8034ce:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8034d5:	eb 26                	jmp    8034fd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8034d7:	a1 20 50 80 00       	mov    0x805020,%eax
  8034dc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8034e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034e5:	89 d0                	mov    %edx,%eax
  8034e7:	01 c0                	add    %eax,%eax
  8034e9:	01 d0                	add    %edx,%eax
  8034eb:	c1 e0 03             	shl    $0x3,%eax
  8034ee:	01 c8                	add    %ecx,%eax
  8034f0:	8a 40 04             	mov    0x4(%eax),%al
  8034f3:	3c 01                	cmp    $0x1,%al
  8034f5:	75 03                	jne    8034fa <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8034f7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8034fa:	ff 45 e0             	incl   -0x20(%ebp)
  8034fd:	a1 20 50 80 00       	mov    0x805020,%eax
  803502:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803508:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80350b:	39 c2                	cmp    %eax,%edx
  80350d:	77 c8                	ja     8034d7 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80350f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803512:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803515:	74 14                	je     80352b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803517:	83 ec 04             	sub    $0x4,%esp
  80351a:	68 bc 40 80 00       	push   $0x8040bc
  80351f:	6a 44                	push   $0x44
  803521:	68 5c 40 80 00       	push   $0x80405c
  803526:	e8 15 fe ff ff       	call   803340 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80352b:	90                   	nop
  80352c:	c9                   	leave  
  80352d:	c3                   	ret    
  80352e:	66 90                	xchg   %ax,%ax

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
