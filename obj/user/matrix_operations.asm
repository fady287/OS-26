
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
  80005e:	e8 49 26 00 00       	call   8026ac <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 20 3b 80 00       	push   $0x803b20
  80006b:	e8 07 0d 00 00       	call   800d77 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 24 3b 80 00       	push   $0x803b24
  80007b:	e8 f7 0c 00 00       	call   800d77 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 48 3b 80 00       	push   $0x803b48
  80008b:	e8 e7 0c 00 00       	call   800d77 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 24 3b 80 00       	push   $0x803b24
  80009b:	e8 d7 0c 00 00       	call   800d77 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 20 3b 80 00       	push   $0x803b20
  8000ab:	e8 c7 0c 00 00       	call   800d77 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 6c 3b 80 00       	push   $0x803b6c
  8000c2:	e8 89 13 00 00       	call   801450 <readline>
  8000c7:	83 c4 10             	add    $0x10,%esp
		NumOfElements = strtol(Line, NULL, 10) ;
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 0a                	push   $0xa
  8000cf:	6a 00                	push   $0x0
  8000d1:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000d7:	50                   	push   %eax
  8000d8:	e8 8a 19 00 00       	call   801a67 <strtol>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8000e3:	83 ec 0c             	sub    $0xc,%esp
  8000e6:	68 8c 3b 80 00       	push   $0x803b8c
  8000eb:	e8 87 0c 00 00       	call   800d77 <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 ae 3b 80 00       	push   $0x803bae
  8000fb:	e8 77 0c 00 00       	call   800d77 <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 bc 3b 80 00       	push   $0x803bbc
  80010b:	e8 67 0c 00 00       	call   800d77 <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 ca 3b 80 00       	push   $0x803bca
  80011b:	e8 57 0c 00 00       	call   800d77 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 da 3b 80 00       	push   $0x803bda
  80012b:	e8 47 0c 00 00       	call   800d77 <cprintf>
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
  80017a:	68 e4 3b 80 00       	push   $0x803be4
  80017f:	e8 cc 12 00 00       	call   801450 <readline>
  800184:	83 c4 10             	add    $0x10,%esp
			val = strtol(Line, NULL, 10) ;
  800187:	83 ec 04             	sub    $0x4,%esp
  80018a:	6a 0a                	push   $0xa
  80018c:	6a 00                	push   $0x0
  80018e:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	e8 cd 18 00 00       	call   801a67 <strtol>
  80019a:	83 c4 10             	add    $0x10,%esp
  80019d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  8001a0:	e8 21 25 00 00       	call   8026c6 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 bd 1e 00 00       	call   802071 <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 a8 1e 00 00       	call   802071 <malloc>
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
  8001f2:	e8 7a 1e 00 00       	call   802071 <malloc>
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
  800216:	e8 56 1e 00 00       	call   802071 <malloc>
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
  8002d2:	e8 d5 23 00 00       	call   8026ac <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 08 3c 80 00       	push   $0x803c08
  8002df:	e8 93 0a 00 00       	call   800d77 <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 26 3c 80 00       	push   $0x803c26
  8002ef:	e8 83 0a 00 00       	call   800d77 <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 3d 3c 80 00       	push   $0x803c3d
  8002ff:	e8 73 0a 00 00       	call   800d77 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 54 3c 80 00       	push   $0x803c54
  80030f:	e8 63 0a 00 00       	call   800d77 <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 da 3b 80 00       	push   $0x803bda
  80031f:	e8 53 0a 00 00       	call   800d77 <cprintf>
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
  80035e:	e8 63 23 00 00       	call   8026c6 <sys_unlock_cons>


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
  8003df:	e8 c8 22 00 00       	call   8026ac <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 6b 3c 80 00       	push   $0x803c6b
  8003ec:	e8 86 09 00 00       	call   800d77 <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 cd 22 00 00       	call   8026c6 <sys_unlock_cons>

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
  800417:	e8 9b 1e 00 00       	call   8022b7 <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 7e 1e 00 00       	call   8022b7 <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 61 1e 00 00       	call   8022b7 <free>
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
  80046a:	e8 48 1e 00 00       	call   8022b7 <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 3a 1e 00 00       	call   8022b7 <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 2c 1e 00 00       	call   8022b7 <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 19 22 00 00       	call   8026ac <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 84 3c 80 00       	push   $0x803c84
  80049b:	e8 d7 08 00 00       	call   800d77 <cprintf>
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
  8004c8:	e8 f9 21 00 00       	call   8026c6 <sys_unlock_cons>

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
  8004f0:	e8 7c 1b 00 00       	call   802071 <malloc>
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
  80051e:	e8 4e 1b 00 00       	call   802071 <malloc>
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
  80063e:	e8 2e 1a 00 00       	call   802071 <malloc>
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
  80066c:	e8 00 1a 00 00       	call   802071 <malloc>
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
  80071a:	e8 52 19 00 00       	call   802071 <malloc>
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
  800748:	e8 24 19 00 00       	call   802071 <malloc>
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
  800931:	68 a2 3c 80 00       	push   $0x803ca2
  800936:	e8 3c 04 00 00       	call   800d77 <cprintf>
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
  80094c:	68 a9 3c 80 00       	push   $0x803ca9
  800951:	e8 21 04 00 00       	call   800d77 <cprintf>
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
  8009a2:	68 ad 3c 80 00       	push   $0x803cad
  8009a7:	e8 cb 03 00 00       	call   800d77 <cprintf>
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
  8009bd:	68 a9 3c 80 00       	push   $0x803ca9
  8009c2:	e8 b0 03 00 00       	call   800d77 <cprintf>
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
  8009ec:	e8 03 1e 00 00       	call   8027f4 <sys_cputc>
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
  8009fd:	e8 91 1c 00 00       	call   802693 <sys_cgetc>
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
  800a26:	e8 f9 1e 00 00       	call   802924 <sys_getenvindex>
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
  800a8b:	0f 84 d4 01 00 00    	je     800c65 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a91:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a97:	bb 33 3e 80 00       	mov    $0x803e33,%ebx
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
  800acf:	e8 50 20 00 00       	call   802b24 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 d0 1b 00 00       	call   8026ac <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 d0 3c 80 00       	push   $0x803cd0
  800ae4:	e8 8e 02 00 00       	call   800d77 <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 4a 20 00 00       	call   802b42 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb 97 3e 80 00       	mov    $0x803e97,%ebx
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
  800b2e:	e8 f1 1f 00 00       	call   802b24 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 f8 3c 80 00       	push   $0x803cf8
  800b41:	e8 31 02 00 00       	call   800d77 <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b50:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800b56:	a1 20 50 80 00       	mov    0x805020,%eax
  800b5b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 1c 3d 80 00       	push   $0x803d1c
  800b6b:	e8 07 02 00 00       	call   800d77 <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 50 80 00       	mov    0x805020,%eax
  800b78:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800b7e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b83:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800b89:	a1 20 50 80 00       	mov    0x805020,%eax
  800b8e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 48 3d 80 00       	push   $0x803d48
  800b9c:	e8 d6 01 00 00       	call   800d77 <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 a5 3d 80 00       	push   $0x803da5
  800bb8:	e8 ba 01 00 00       	call   800d77 <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 be 3d 80 00       	push   $0x803dbe
  800bc8:	e8 aa 01 00 00       	call   800d77 <cprintf>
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
  800bf2:	68 da 3d 80 00       	push   $0x803dda
  800bf7:	e8 7b 01 00 00       	call   800d77 <cprintf>
  800bfc:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bff:	ff 45 e4             	incl   -0x1c(%ebp)
  800c02:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c06:	7e d1                	jle    800bd9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c08:	83 ec 0c             	sub    $0xc,%esp
  800c0b:	68 e9 3d 80 00       	push   $0x803de9
  800c10:	e8 62 01 00 00       	call   800d77 <cprintf>
  800c15:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c18:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c23:	83 ec 08             	sub    $0x8,%esp
  800c26:	50                   	push   %eax
  800c27:	68 f0 3d 80 00       	push   $0x803df0
  800c2c:	e8 46 01 00 00       	call   800d77 <cprintf>
  800c31:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c34:	a1 20 50 80 00       	mov    0x805020,%eax
  800c39:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c3f:	83 ec 08             	sub    $0x8,%esp
  800c42:	50                   	push   %eax
  800c43:	68 10 3e 80 00       	push   $0x803e10
  800c48:	e8 2a 01 00 00       	call   800d77 <cprintf>
  800c4d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c50:	83 ec 0c             	sub    $0xc,%esp
  800c53:	68 d0 3c 80 00       	push   $0x803cd0
  800c58:	e8 1a 01 00 00       	call   800d77 <cprintf>
  800c5d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c60:	e8 61 1a 00 00       	call   8026c6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c65:	e8 1f 00 00 00       	call   800c89 <exit>
}
  800c6a:	90                   	nop
  800c6b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c6e:	5b                   	pop    %ebx
  800c6f:	5e                   	pop    %esi
  800c70:	5f                   	pop    %edi
  800c71:	5d                   	pop    %ebp
  800c72:	c3                   	ret    

00800c73 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c73:	55                   	push   %ebp
  800c74:	89 e5                	mov    %esp,%ebp
  800c76:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c79:	83 ec 0c             	sub    $0xc,%esp
  800c7c:	6a 00                	push   $0x0
  800c7e:	e8 6d 1c 00 00       	call   8028f0 <sys_destroy_env>
  800c83:	83 c4 10             	add    $0x10,%esp
}
  800c86:	90                   	nop
  800c87:	c9                   	leave  
  800c88:	c3                   	ret    

00800c89 <exit>:

void
exit(void)
{
  800c89:	55                   	push   %ebp
  800c8a:	89 e5                	mov    %esp,%ebp
  800c8c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c8f:	e8 c2 1c 00 00       	call   802956 <sys_exit_env>
}
  800c94:	90                   	nop
  800c95:	c9                   	leave  
  800c96:	c3                   	ret    

00800c97 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
  800c9a:	53                   	push   %ebx
  800c9b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca1:	8b 00                	mov    (%eax),%eax
  800ca3:	8d 48 01             	lea    0x1(%eax),%ecx
  800ca6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca9:	89 0a                	mov    %ecx,(%edx)
  800cab:	8b 55 08             	mov    0x8(%ebp),%edx
  800cae:	88 d1                	mov    %dl,%cl
  800cb0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	8b 00                	mov    (%eax),%eax
  800cbc:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc1:	75 30                	jne    800cf3 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc3:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800cc9:	a0 40 50 80 00       	mov    0x805040,%al
  800cce:	0f b6 c0             	movzbl %al,%eax
  800cd1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd4:	8b 09                	mov    (%ecx),%ecx
  800cd6:	89 cb                	mov    %ecx,%ebx
  800cd8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cdb:	83 c1 08             	add    $0x8,%ecx
  800cde:	52                   	push   %edx
  800cdf:	50                   	push   %eax
  800ce0:	53                   	push   %ebx
  800ce1:	51                   	push   %ecx
  800ce2:	e8 81 19 00 00       	call   802668 <sys_cputs>
  800ce7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ced:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf6:	8b 40 04             	mov    0x4(%eax),%eax
  800cf9:	8d 50 01             	lea    0x1(%eax),%edx
  800cfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cff:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d02:	90                   	nop
  800d03:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d06:	c9                   	leave  
  800d07:	c3                   	ret    

00800d08 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d08:	55                   	push   %ebp
  800d09:	89 e5                	mov    %esp,%ebp
  800d0b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d11:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d18:	00 00 00 
	b.cnt = 0;
  800d1b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d22:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d25:	ff 75 0c             	pushl  0xc(%ebp)
  800d28:	ff 75 08             	pushl  0x8(%ebp)
  800d2b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d31:	50                   	push   %eax
  800d32:	68 97 0c 80 00       	push   $0x800c97
  800d37:	e8 5a 02 00 00       	call   800f96 <vprintfmt>
  800d3c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d3f:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800d45:	a0 40 50 80 00       	mov    0x805040,%al
  800d4a:	0f b6 c0             	movzbl %al,%eax
  800d4d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d53:	52                   	push   %edx
  800d54:	50                   	push   %eax
  800d55:	51                   	push   %ecx
  800d56:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d5c:	83 c0 08             	add    $0x8,%eax
  800d5f:	50                   	push   %eax
  800d60:	e8 03 19 00 00       	call   802668 <sys_cputs>
  800d65:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d68:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d6f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d75:	c9                   	leave  
  800d76:	c3                   	ret    

00800d77 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d77:	55                   	push   %ebp
  800d78:	89 e5                	mov    %esp,%ebp
  800d7a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d7d:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d84:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	83 ec 08             	sub    $0x8,%esp
  800d90:	ff 75 f4             	pushl  -0xc(%ebp)
  800d93:	50                   	push   %eax
  800d94:	e8 6f ff ff ff       	call   800d08 <vcprintf>
  800d99:	83 c4 10             	add    $0x10,%esp
  800d9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da2:	c9                   	leave  
  800da3:	c3                   	ret    

00800da4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da4:	55                   	push   %ebp
  800da5:	89 e5                	mov    %esp,%ebp
  800da7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800daa:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db1:	8b 45 08             	mov    0x8(%ebp),%eax
  800db4:	c1 e0 08             	shl    $0x8,%eax
  800db7:	a3 28 51 80 00       	mov    %eax,0x805128
	va_start(ap, fmt);
  800dbc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dbf:	83 c0 04             	add    $0x4,%eax
  800dc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc8:	83 ec 08             	sub    $0x8,%esp
  800dcb:	ff 75 f4             	pushl  -0xc(%ebp)
  800dce:	50                   	push   %eax
  800dcf:	e8 34 ff ff ff       	call   800d08 <vcprintf>
  800dd4:	83 c4 10             	add    $0x10,%esp
  800dd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dda:	c7 05 28 51 80 00 00 	movl   $0x700,0x805128
  800de1:	07 00 00 

	return cnt;
  800de4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800de7:	c9                   	leave  
  800de8:	c3                   	ret    

00800de9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800de9:	55                   	push   %ebp
  800dea:	89 e5                	mov    %esp,%ebp
  800dec:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800def:	e8 b8 18 00 00       	call   8026ac <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df4:	8d 45 0c             	lea    0xc(%ebp),%eax
  800df7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfd:	83 ec 08             	sub    $0x8,%esp
  800e00:	ff 75 f4             	pushl  -0xc(%ebp)
  800e03:	50                   	push   %eax
  800e04:	e8 ff fe ff ff       	call   800d08 <vcprintf>
  800e09:	83 c4 10             	add    $0x10,%esp
  800e0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e0f:	e8 b2 18 00 00       	call   8026c6 <sys_unlock_cons>
	return cnt;
  800e14:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e17:	c9                   	leave  
  800e18:	c3                   	ret    

00800e19 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e19:	55                   	push   %ebp
  800e1a:	89 e5                	mov    %esp,%ebp
  800e1c:	53                   	push   %ebx
  800e1d:	83 ec 14             	sub    $0x14,%esp
  800e20:	8b 45 10             	mov    0x10(%ebp),%eax
  800e23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e26:	8b 45 14             	mov    0x14(%ebp),%eax
  800e29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e2c:	8b 45 18             	mov    0x18(%ebp),%eax
  800e2f:	ba 00 00 00 00       	mov    $0x0,%edx
  800e34:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e37:	77 55                	ja     800e8e <printnum+0x75>
  800e39:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3c:	72 05                	jb     800e43 <printnum+0x2a>
  800e3e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e41:	77 4b                	ja     800e8e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e43:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e46:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e49:	8b 45 18             	mov    0x18(%ebp),%eax
  800e4c:	ba 00 00 00 00       	mov    $0x0,%edx
  800e51:	52                   	push   %edx
  800e52:	50                   	push   %eax
  800e53:	ff 75 f4             	pushl  -0xc(%ebp)
  800e56:	ff 75 f0             	pushl  -0x10(%ebp)
  800e59:	e8 4a 2a 00 00       	call   8038a8 <__udivdi3>
  800e5e:	83 c4 10             	add    $0x10,%esp
  800e61:	83 ec 04             	sub    $0x4,%esp
  800e64:	ff 75 20             	pushl  0x20(%ebp)
  800e67:	53                   	push   %ebx
  800e68:	ff 75 18             	pushl  0x18(%ebp)
  800e6b:	52                   	push   %edx
  800e6c:	50                   	push   %eax
  800e6d:	ff 75 0c             	pushl  0xc(%ebp)
  800e70:	ff 75 08             	pushl  0x8(%ebp)
  800e73:	e8 a1 ff ff ff       	call   800e19 <printnum>
  800e78:	83 c4 20             	add    $0x20,%esp
  800e7b:	eb 1a                	jmp    800e97 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e7d:	83 ec 08             	sub    $0x8,%esp
  800e80:	ff 75 0c             	pushl  0xc(%ebp)
  800e83:	ff 75 20             	pushl  0x20(%ebp)
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	ff d0                	call   *%eax
  800e8b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e8e:	ff 4d 1c             	decl   0x1c(%ebp)
  800e91:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e95:	7f e6                	jg     800e7d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e97:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e9a:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea5:	53                   	push   %ebx
  800ea6:	51                   	push   %ecx
  800ea7:	52                   	push   %edx
  800ea8:	50                   	push   %eax
  800ea9:	e8 0a 2b 00 00       	call   8039b8 <__umoddi3>
  800eae:	83 c4 10             	add    $0x10,%esp
  800eb1:	05 14 41 80 00       	add    $0x804114,%eax
  800eb6:	8a 00                	mov    (%eax),%al
  800eb8:	0f be c0             	movsbl %al,%eax
  800ebb:	83 ec 08             	sub    $0x8,%esp
  800ebe:	ff 75 0c             	pushl  0xc(%ebp)
  800ec1:	50                   	push   %eax
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	ff d0                	call   *%eax
  800ec7:	83 c4 10             	add    $0x10,%esp
}
  800eca:	90                   	nop
  800ecb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ece:	c9                   	leave  
  800ecf:	c3                   	ret    

00800ed0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ed0:	55                   	push   %ebp
  800ed1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ed7:	7e 1c                	jle    800ef5 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ed9:	8b 45 08             	mov    0x8(%ebp),%eax
  800edc:	8b 00                	mov    (%eax),%eax
  800ede:	8d 50 08             	lea    0x8(%eax),%edx
  800ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee4:	89 10                	mov    %edx,(%eax)
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8b 00                	mov    (%eax),%eax
  800eeb:	83 e8 08             	sub    $0x8,%eax
  800eee:	8b 50 04             	mov    0x4(%eax),%edx
  800ef1:	8b 00                	mov    (%eax),%eax
  800ef3:	eb 40                	jmp    800f35 <getuint+0x65>
	else if (lflag)
  800ef5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ef9:	74 1e                	je     800f19 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8b 00                	mov    (%eax),%eax
  800f00:	8d 50 04             	lea    0x4(%eax),%edx
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	89 10                	mov    %edx,(%eax)
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	8b 00                	mov    (%eax),%eax
  800f0d:	83 e8 04             	sub    $0x4,%eax
  800f10:	8b 00                	mov    (%eax),%eax
  800f12:	ba 00 00 00 00       	mov    $0x0,%edx
  800f17:	eb 1c                	jmp    800f35 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8b 00                	mov    (%eax),%eax
  800f1e:	8d 50 04             	lea    0x4(%eax),%edx
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	89 10                	mov    %edx,(%eax)
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8b 00                	mov    (%eax),%eax
  800f2b:	83 e8 04             	sub    $0x4,%eax
  800f2e:	8b 00                	mov    (%eax),%eax
  800f30:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f35:	5d                   	pop    %ebp
  800f36:	c3                   	ret    

00800f37 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f37:	55                   	push   %ebp
  800f38:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f3a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f3e:	7e 1c                	jle    800f5c <getint+0x25>
		return va_arg(*ap, long long);
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8b 00                	mov    (%eax),%eax
  800f45:	8d 50 08             	lea    0x8(%eax),%edx
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	89 10                	mov    %edx,(%eax)
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	8b 00                	mov    (%eax),%eax
  800f52:	83 e8 08             	sub    $0x8,%eax
  800f55:	8b 50 04             	mov    0x4(%eax),%edx
  800f58:	8b 00                	mov    (%eax),%eax
  800f5a:	eb 38                	jmp    800f94 <getint+0x5d>
	else if (lflag)
  800f5c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f60:	74 1a                	je     800f7c <getint+0x45>
		return va_arg(*ap, long);
  800f62:	8b 45 08             	mov    0x8(%ebp),%eax
  800f65:	8b 00                	mov    (%eax),%eax
  800f67:	8d 50 04             	lea    0x4(%eax),%edx
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	89 10                	mov    %edx,(%eax)
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8b 00                	mov    (%eax),%eax
  800f74:	83 e8 04             	sub    $0x4,%eax
  800f77:	8b 00                	mov    (%eax),%eax
  800f79:	99                   	cltd   
  800f7a:	eb 18                	jmp    800f94 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8b 00                	mov    (%eax),%eax
  800f81:	8d 50 04             	lea    0x4(%eax),%edx
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	89 10                	mov    %edx,(%eax)
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	8b 00                	mov    (%eax),%eax
  800f8e:	83 e8 04             	sub    $0x4,%eax
  800f91:	8b 00                	mov    (%eax),%eax
  800f93:	99                   	cltd   
}
  800f94:	5d                   	pop    %ebp
  800f95:	c3                   	ret    

00800f96 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f96:	55                   	push   %ebp
  800f97:	89 e5                	mov    %esp,%ebp
  800f99:	56                   	push   %esi
  800f9a:	53                   	push   %ebx
  800f9b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f9e:	eb 17                	jmp    800fb7 <vprintfmt+0x21>
			if (ch == '\0')
  800fa0:	85 db                	test   %ebx,%ebx
  800fa2:	0f 84 c1 03 00 00    	je     801369 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fa8:	83 ec 08             	sub    $0x8,%esp
  800fab:	ff 75 0c             	pushl  0xc(%ebp)
  800fae:	53                   	push   %ebx
  800faf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb2:	ff d0                	call   *%eax
  800fb4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fb7:	8b 45 10             	mov    0x10(%ebp),%eax
  800fba:	8d 50 01             	lea    0x1(%eax),%edx
  800fbd:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc0:	8a 00                	mov    (%eax),%al
  800fc2:	0f b6 d8             	movzbl %al,%ebx
  800fc5:	83 fb 25             	cmp    $0x25,%ebx
  800fc8:	75 d6                	jne    800fa0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fca:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fce:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fd5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fdc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fea:	8b 45 10             	mov    0x10(%ebp),%eax
  800fed:	8d 50 01             	lea    0x1(%eax),%edx
  800ff0:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff3:	8a 00                	mov    (%eax),%al
  800ff5:	0f b6 d8             	movzbl %al,%ebx
  800ff8:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ffb:	83 f8 5b             	cmp    $0x5b,%eax
  800ffe:	0f 87 3d 03 00 00    	ja     801341 <vprintfmt+0x3ab>
  801004:	8b 04 85 38 41 80 00 	mov    0x804138(,%eax,4),%eax
  80100b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80100d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801011:	eb d7                	jmp    800fea <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801013:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801017:	eb d1                	jmp    800fea <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801019:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801020:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801023:	89 d0                	mov    %edx,%eax
  801025:	c1 e0 02             	shl    $0x2,%eax
  801028:	01 d0                	add    %edx,%eax
  80102a:	01 c0                	add    %eax,%eax
  80102c:	01 d8                	add    %ebx,%eax
  80102e:	83 e8 30             	sub    $0x30,%eax
  801031:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801034:	8b 45 10             	mov    0x10(%ebp),%eax
  801037:	8a 00                	mov    (%eax),%al
  801039:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80103c:	83 fb 2f             	cmp    $0x2f,%ebx
  80103f:	7e 3e                	jle    80107f <vprintfmt+0xe9>
  801041:	83 fb 39             	cmp    $0x39,%ebx
  801044:	7f 39                	jg     80107f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801046:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801049:	eb d5                	jmp    801020 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80104b:	8b 45 14             	mov    0x14(%ebp),%eax
  80104e:	83 c0 04             	add    $0x4,%eax
  801051:	89 45 14             	mov    %eax,0x14(%ebp)
  801054:	8b 45 14             	mov    0x14(%ebp),%eax
  801057:	83 e8 04             	sub    $0x4,%eax
  80105a:	8b 00                	mov    (%eax),%eax
  80105c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80105f:	eb 1f                	jmp    801080 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801061:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801065:	79 83                	jns    800fea <vprintfmt+0x54>
				width = 0;
  801067:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80106e:	e9 77 ff ff ff       	jmp    800fea <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801073:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80107a:	e9 6b ff ff ff       	jmp    800fea <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80107f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801080:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801084:	0f 89 60 ff ff ff    	jns    800fea <vprintfmt+0x54>
				width = precision, precision = -1;
  80108a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80108d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801090:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801097:	e9 4e ff ff ff       	jmp    800fea <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80109c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80109f:	e9 46 ff ff ff       	jmp    800fea <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a7:	83 c0 04             	add    $0x4,%eax
  8010aa:	89 45 14             	mov    %eax,0x14(%ebp)
  8010ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b0:	83 e8 04             	sub    $0x4,%eax
  8010b3:	8b 00                	mov    (%eax),%eax
  8010b5:	83 ec 08             	sub    $0x8,%esp
  8010b8:	ff 75 0c             	pushl  0xc(%ebp)
  8010bb:	50                   	push   %eax
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	ff d0                	call   *%eax
  8010c1:	83 c4 10             	add    $0x10,%esp
			break;
  8010c4:	e9 9b 02 00 00       	jmp    801364 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8010cc:	83 c0 04             	add    $0x4,%eax
  8010cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d5:	83 e8 04             	sub    $0x4,%eax
  8010d8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010da:	85 db                	test   %ebx,%ebx
  8010dc:	79 02                	jns    8010e0 <vprintfmt+0x14a>
				err = -err;
  8010de:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010e0:	83 fb 64             	cmp    $0x64,%ebx
  8010e3:	7f 0b                	jg     8010f0 <vprintfmt+0x15a>
  8010e5:	8b 34 9d 80 3f 80 00 	mov    0x803f80(,%ebx,4),%esi
  8010ec:	85 f6                	test   %esi,%esi
  8010ee:	75 19                	jne    801109 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f0:	53                   	push   %ebx
  8010f1:	68 25 41 80 00       	push   $0x804125
  8010f6:	ff 75 0c             	pushl  0xc(%ebp)
  8010f9:	ff 75 08             	pushl  0x8(%ebp)
  8010fc:	e8 70 02 00 00       	call   801371 <printfmt>
  801101:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801104:	e9 5b 02 00 00       	jmp    801364 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801109:	56                   	push   %esi
  80110a:	68 2e 41 80 00       	push   $0x80412e
  80110f:	ff 75 0c             	pushl  0xc(%ebp)
  801112:	ff 75 08             	pushl  0x8(%ebp)
  801115:	e8 57 02 00 00       	call   801371 <printfmt>
  80111a:	83 c4 10             	add    $0x10,%esp
			break;
  80111d:	e9 42 02 00 00       	jmp    801364 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801122:	8b 45 14             	mov    0x14(%ebp),%eax
  801125:	83 c0 04             	add    $0x4,%eax
  801128:	89 45 14             	mov    %eax,0x14(%ebp)
  80112b:	8b 45 14             	mov    0x14(%ebp),%eax
  80112e:	83 e8 04             	sub    $0x4,%eax
  801131:	8b 30                	mov    (%eax),%esi
  801133:	85 f6                	test   %esi,%esi
  801135:	75 05                	jne    80113c <vprintfmt+0x1a6>
				p = "(null)";
  801137:	be 31 41 80 00       	mov    $0x804131,%esi
			if (width > 0 && padc != '-')
  80113c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801140:	7e 6d                	jle    8011af <vprintfmt+0x219>
  801142:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801146:	74 67                	je     8011af <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801148:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80114b:	83 ec 08             	sub    $0x8,%esp
  80114e:	50                   	push   %eax
  80114f:	56                   	push   %esi
  801150:	e8 26 05 00 00       	call   80167b <strnlen>
  801155:	83 c4 10             	add    $0x10,%esp
  801158:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80115b:	eb 16                	jmp    801173 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80115d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801161:	83 ec 08             	sub    $0x8,%esp
  801164:	ff 75 0c             	pushl  0xc(%ebp)
  801167:	50                   	push   %eax
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	ff d0                	call   *%eax
  80116d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801170:	ff 4d e4             	decl   -0x1c(%ebp)
  801173:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801177:	7f e4                	jg     80115d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801179:	eb 34                	jmp    8011af <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80117b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80117f:	74 1c                	je     80119d <vprintfmt+0x207>
  801181:	83 fb 1f             	cmp    $0x1f,%ebx
  801184:	7e 05                	jle    80118b <vprintfmt+0x1f5>
  801186:	83 fb 7e             	cmp    $0x7e,%ebx
  801189:	7e 12                	jle    80119d <vprintfmt+0x207>
					putch('?', putdat);
  80118b:	83 ec 08             	sub    $0x8,%esp
  80118e:	ff 75 0c             	pushl  0xc(%ebp)
  801191:	6a 3f                	push   $0x3f
  801193:	8b 45 08             	mov    0x8(%ebp),%eax
  801196:	ff d0                	call   *%eax
  801198:	83 c4 10             	add    $0x10,%esp
  80119b:	eb 0f                	jmp    8011ac <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80119d:	83 ec 08             	sub    $0x8,%esp
  8011a0:	ff 75 0c             	pushl  0xc(%ebp)
  8011a3:	53                   	push   %ebx
  8011a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a7:	ff d0                	call   *%eax
  8011a9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011ac:	ff 4d e4             	decl   -0x1c(%ebp)
  8011af:	89 f0                	mov    %esi,%eax
  8011b1:	8d 70 01             	lea    0x1(%eax),%esi
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	0f be d8             	movsbl %al,%ebx
  8011b9:	85 db                	test   %ebx,%ebx
  8011bb:	74 24                	je     8011e1 <vprintfmt+0x24b>
  8011bd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c1:	78 b8                	js     80117b <vprintfmt+0x1e5>
  8011c3:	ff 4d e0             	decl   -0x20(%ebp)
  8011c6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011ca:	79 af                	jns    80117b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011cc:	eb 13                	jmp    8011e1 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011ce:	83 ec 08             	sub    $0x8,%esp
  8011d1:	ff 75 0c             	pushl  0xc(%ebp)
  8011d4:	6a 20                	push   $0x20
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d9:	ff d0                	call   *%eax
  8011db:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011de:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011e5:	7f e7                	jg     8011ce <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011e7:	e9 78 01 00 00       	jmp    801364 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011ec:	83 ec 08             	sub    $0x8,%esp
  8011ef:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f2:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f5:	50                   	push   %eax
  8011f6:	e8 3c fd ff ff       	call   800f37 <getint>
  8011fb:	83 c4 10             	add    $0x10,%esp
  8011fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801201:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801204:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801207:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80120a:	85 d2                	test   %edx,%edx
  80120c:	79 23                	jns    801231 <vprintfmt+0x29b>
				putch('-', putdat);
  80120e:	83 ec 08             	sub    $0x8,%esp
  801211:	ff 75 0c             	pushl  0xc(%ebp)
  801214:	6a 2d                	push   $0x2d
  801216:	8b 45 08             	mov    0x8(%ebp),%eax
  801219:	ff d0                	call   *%eax
  80121b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80121e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801221:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801224:	f7 d8                	neg    %eax
  801226:	83 d2 00             	adc    $0x0,%edx
  801229:	f7 da                	neg    %edx
  80122b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801231:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801238:	e9 bc 00 00 00       	jmp    8012f9 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80123d:	83 ec 08             	sub    $0x8,%esp
  801240:	ff 75 e8             	pushl  -0x18(%ebp)
  801243:	8d 45 14             	lea    0x14(%ebp),%eax
  801246:	50                   	push   %eax
  801247:	e8 84 fc ff ff       	call   800ed0 <getuint>
  80124c:	83 c4 10             	add    $0x10,%esp
  80124f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801252:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801255:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80125c:	e9 98 00 00 00       	jmp    8012f9 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801261:	83 ec 08             	sub    $0x8,%esp
  801264:	ff 75 0c             	pushl  0xc(%ebp)
  801267:	6a 58                	push   $0x58
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	ff d0                	call   *%eax
  80126e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801271:	83 ec 08             	sub    $0x8,%esp
  801274:	ff 75 0c             	pushl  0xc(%ebp)
  801277:	6a 58                	push   $0x58
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
  80127c:	ff d0                	call   *%eax
  80127e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801281:	83 ec 08             	sub    $0x8,%esp
  801284:	ff 75 0c             	pushl  0xc(%ebp)
  801287:	6a 58                	push   $0x58
  801289:	8b 45 08             	mov    0x8(%ebp),%eax
  80128c:	ff d0                	call   *%eax
  80128e:	83 c4 10             	add    $0x10,%esp
			break;
  801291:	e9 ce 00 00 00       	jmp    801364 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801296:	83 ec 08             	sub    $0x8,%esp
  801299:	ff 75 0c             	pushl  0xc(%ebp)
  80129c:	6a 30                	push   $0x30
  80129e:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a1:	ff d0                	call   *%eax
  8012a3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012a6:	83 ec 08             	sub    $0x8,%esp
  8012a9:	ff 75 0c             	pushl  0xc(%ebp)
  8012ac:	6a 78                	push   $0x78
  8012ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b1:	ff d0                	call   *%eax
  8012b3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b9:	83 c0 04             	add    $0x4,%eax
  8012bc:	89 45 14             	mov    %eax,0x14(%ebp)
  8012bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c2:	83 e8 04             	sub    $0x4,%eax
  8012c5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012d8:	eb 1f                	jmp    8012f9 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012da:	83 ec 08             	sub    $0x8,%esp
  8012dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8012e0:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e3:	50                   	push   %eax
  8012e4:	e8 e7 fb ff ff       	call   800ed0 <getuint>
  8012e9:	83 c4 10             	add    $0x10,%esp
  8012ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012f9:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801300:	83 ec 04             	sub    $0x4,%esp
  801303:	52                   	push   %edx
  801304:	ff 75 e4             	pushl  -0x1c(%ebp)
  801307:	50                   	push   %eax
  801308:	ff 75 f4             	pushl  -0xc(%ebp)
  80130b:	ff 75 f0             	pushl  -0x10(%ebp)
  80130e:	ff 75 0c             	pushl  0xc(%ebp)
  801311:	ff 75 08             	pushl  0x8(%ebp)
  801314:	e8 00 fb ff ff       	call   800e19 <printnum>
  801319:	83 c4 20             	add    $0x20,%esp
			break;
  80131c:	eb 46                	jmp    801364 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80131e:	83 ec 08             	sub    $0x8,%esp
  801321:	ff 75 0c             	pushl  0xc(%ebp)
  801324:	53                   	push   %ebx
  801325:	8b 45 08             	mov    0x8(%ebp),%eax
  801328:	ff d0                	call   *%eax
  80132a:	83 c4 10             	add    $0x10,%esp
			break;
  80132d:	eb 35                	jmp    801364 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80132f:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801336:	eb 2c                	jmp    801364 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801338:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80133f:	eb 23                	jmp    801364 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801341:	83 ec 08             	sub    $0x8,%esp
  801344:	ff 75 0c             	pushl  0xc(%ebp)
  801347:	6a 25                	push   $0x25
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	ff d0                	call   *%eax
  80134e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801351:	ff 4d 10             	decl   0x10(%ebp)
  801354:	eb 03                	jmp    801359 <vprintfmt+0x3c3>
  801356:	ff 4d 10             	decl   0x10(%ebp)
  801359:	8b 45 10             	mov    0x10(%ebp),%eax
  80135c:	48                   	dec    %eax
  80135d:	8a 00                	mov    (%eax),%al
  80135f:	3c 25                	cmp    $0x25,%al
  801361:	75 f3                	jne    801356 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801363:	90                   	nop
		}
	}
  801364:	e9 35 fc ff ff       	jmp    800f9e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801369:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80136a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80136d:	5b                   	pop    %ebx
  80136e:	5e                   	pop    %esi
  80136f:	5d                   	pop    %ebp
  801370:	c3                   	ret    

00801371 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801371:	55                   	push   %ebp
  801372:	89 e5                	mov    %esp,%ebp
  801374:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801377:	8d 45 10             	lea    0x10(%ebp),%eax
  80137a:	83 c0 04             	add    $0x4,%eax
  80137d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801380:	8b 45 10             	mov    0x10(%ebp),%eax
  801383:	ff 75 f4             	pushl  -0xc(%ebp)
  801386:	50                   	push   %eax
  801387:	ff 75 0c             	pushl  0xc(%ebp)
  80138a:	ff 75 08             	pushl  0x8(%ebp)
  80138d:	e8 04 fc ff ff       	call   800f96 <vprintfmt>
  801392:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801395:	90                   	nop
  801396:	c9                   	leave  
  801397:	c3                   	ret    

00801398 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801398:	55                   	push   %ebp
  801399:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80139b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139e:	8b 40 08             	mov    0x8(%eax),%eax
  8013a1:	8d 50 01             	lea    0x1(%eax),%edx
  8013a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ad:	8b 10                	mov    (%eax),%edx
  8013af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b2:	8b 40 04             	mov    0x4(%eax),%eax
  8013b5:	39 c2                	cmp    %eax,%edx
  8013b7:	73 12                	jae    8013cb <sprintputch+0x33>
		*b->buf++ = ch;
  8013b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bc:	8b 00                	mov    (%eax),%eax
  8013be:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c4:	89 0a                	mov    %ecx,(%edx)
  8013c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8013c9:	88 10                	mov    %dl,(%eax)
}
  8013cb:	90                   	nop
  8013cc:	5d                   	pop    %ebp
  8013cd:	c3                   	ret    

008013ce <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013ce:	55                   	push   %ebp
  8013cf:	89 e5                	mov    %esp,%ebp
  8013d1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e3:	01 d0                	add    %edx,%eax
  8013e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013e8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013ef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f3:	74 06                	je     8013fb <vsnprintf+0x2d>
  8013f5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013f9:	7f 07                	jg     801402 <vsnprintf+0x34>
		return -E_INVAL;
  8013fb:	b8 03 00 00 00       	mov    $0x3,%eax
  801400:	eb 20                	jmp    801422 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801402:	ff 75 14             	pushl  0x14(%ebp)
  801405:	ff 75 10             	pushl  0x10(%ebp)
  801408:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80140b:	50                   	push   %eax
  80140c:	68 98 13 80 00       	push   $0x801398
  801411:	e8 80 fb ff ff       	call   800f96 <vprintfmt>
  801416:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801419:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80141c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80141f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801422:	c9                   	leave  
  801423:	c3                   	ret    

00801424 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801424:	55                   	push   %ebp
  801425:	89 e5                	mov    %esp,%ebp
  801427:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80142a:	8d 45 10             	lea    0x10(%ebp),%eax
  80142d:	83 c0 04             	add    $0x4,%eax
  801430:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801433:	8b 45 10             	mov    0x10(%ebp),%eax
  801436:	ff 75 f4             	pushl  -0xc(%ebp)
  801439:	50                   	push   %eax
  80143a:	ff 75 0c             	pushl  0xc(%ebp)
  80143d:	ff 75 08             	pushl  0x8(%ebp)
  801440:	e8 89 ff ff ff       	call   8013ce <vsnprintf>
  801445:	83 c4 10             	add    $0x10,%esp
  801448:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80144b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80144e:	c9                   	leave  
  80144f:	c3                   	ret    

00801450 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801450:	55                   	push   %ebp
  801451:	89 e5                	mov    %esp,%ebp
  801453:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801456:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80145a:	74 13                	je     80146f <readline+0x1f>
		cprintf("%s", prompt);
  80145c:	83 ec 08             	sub    $0x8,%esp
  80145f:	ff 75 08             	pushl  0x8(%ebp)
  801462:	68 a8 42 80 00       	push   $0x8042a8
  801467:	e8 0b f9 ff ff       	call   800d77 <cprintf>
  80146c:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80146f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801476:	83 ec 0c             	sub    $0xc,%esp
  801479:	6a 00                	push   $0x0
  80147b:	e8 90 f5 ff ff       	call   800a10 <iscons>
  801480:	83 c4 10             	add    $0x10,%esp
  801483:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801486:	e8 6c f5 ff ff       	call   8009f7 <getchar>
  80148b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80148e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801492:	79 22                	jns    8014b6 <readline+0x66>
			if (c != -E_EOF)
  801494:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801498:	0f 84 ad 00 00 00    	je     80154b <readline+0xfb>
				cprintf("read error: %e\n", c);
  80149e:	83 ec 08             	sub    $0x8,%esp
  8014a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8014a4:	68 ab 42 80 00       	push   $0x8042ab
  8014a9:	e8 c9 f8 ff ff       	call   800d77 <cprintf>
  8014ae:	83 c4 10             	add    $0x10,%esp
			break;
  8014b1:	e9 95 00 00 00       	jmp    80154b <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8014b6:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014ba:	7e 34                	jle    8014f0 <readline+0xa0>
  8014bc:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014c3:	7f 2b                	jg     8014f0 <readline+0xa0>
			if (echoing)
  8014c5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c9:	74 0e                	je     8014d9 <readline+0x89>
				cputchar(c);
  8014cb:	83 ec 0c             	sub    $0xc,%esp
  8014ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8014d1:	e8 02 f5 ff ff       	call   8009d8 <cputchar>
  8014d6:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8014d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014dc:	8d 50 01             	lea    0x1(%eax),%edx
  8014df:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014e2:	89 c2                	mov    %eax,%edx
  8014e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e7:	01 d0                	add    %edx,%eax
  8014e9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014ec:	88 10                	mov    %dl,(%eax)
  8014ee:	eb 56                	jmp    801546 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014f0:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014f4:	75 1f                	jne    801515 <readline+0xc5>
  8014f6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014fa:	7e 19                	jle    801515 <readline+0xc5>
			if (echoing)
  8014fc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801500:	74 0e                	je     801510 <readline+0xc0>
				cputchar(c);
  801502:	83 ec 0c             	sub    $0xc,%esp
  801505:	ff 75 ec             	pushl  -0x14(%ebp)
  801508:	e8 cb f4 ff ff       	call   8009d8 <cputchar>
  80150d:	83 c4 10             	add    $0x10,%esp

			i--;
  801510:	ff 4d f4             	decl   -0xc(%ebp)
  801513:	eb 31                	jmp    801546 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801515:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801519:	74 0a                	je     801525 <readline+0xd5>
  80151b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  80151f:	0f 85 61 ff ff ff    	jne    801486 <readline+0x36>
			if (echoing)
  801525:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801529:	74 0e                	je     801539 <readline+0xe9>
				cputchar(c);
  80152b:	83 ec 0c             	sub    $0xc,%esp
  80152e:	ff 75 ec             	pushl  -0x14(%ebp)
  801531:	e8 a2 f4 ff ff       	call   8009d8 <cputchar>
  801536:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801539:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80153c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153f:	01 d0                	add    %edx,%eax
  801541:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801544:	eb 06                	jmp    80154c <readline+0xfc>
		}
	}
  801546:	e9 3b ff ff ff       	jmp    801486 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80154b:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80154c:	90                   	nop
  80154d:	c9                   	leave  
  80154e:	c3                   	ret    

0080154f <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80154f:	55                   	push   %ebp
  801550:	89 e5                	mov    %esp,%ebp
  801552:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801555:	e8 52 11 00 00       	call   8026ac <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80155a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155e:	74 13                	je     801573 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801560:	83 ec 08             	sub    $0x8,%esp
  801563:	ff 75 08             	pushl  0x8(%ebp)
  801566:	68 a8 42 80 00       	push   $0x8042a8
  80156b:	e8 07 f8 ff ff       	call   800d77 <cprintf>
  801570:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801573:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80157a:	83 ec 0c             	sub    $0xc,%esp
  80157d:	6a 00                	push   $0x0
  80157f:	e8 8c f4 ff ff       	call   800a10 <iscons>
  801584:	83 c4 10             	add    $0x10,%esp
  801587:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80158a:	e8 68 f4 ff ff       	call   8009f7 <getchar>
  80158f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801592:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801596:	79 22                	jns    8015ba <atomic_readline+0x6b>
				if (c != -E_EOF)
  801598:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80159c:	0f 84 ad 00 00 00    	je     80164f <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8015a2:	83 ec 08             	sub    $0x8,%esp
  8015a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8015a8:	68 ab 42 80 00       	push   $0x8042ab
  8015ad:	e8 c5 f7 ff ff       	call   800d77 <cprintf>
  8015b2:	83 c4 10             	add    $0x10,%esp
				break;
  8015b5:	e9 95 00 00 00       	jmp    80164f <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8015ba:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8015be:	7e 34                	jle    8015f4 <atomic_readline+0xa5>
  8015c0:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8015c7:	7f 2b                	jg     8015f4 <atomic_readline+0xa5>
				if (echoing)
  8015c9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015cd:	74 0e                	je     8015dd <atomic_readline+0x8e>
					cputchar(c);
  8015cf:	83 ec 0c             	sub    $0xc,%esp
  8015d2:	ff 75 ec             	pushl  -0x14(%ebp)
  8015d5:	e8 fe f3 ff ff       	call   8009d8 <cputchar>
  8015da:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8015dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015e0:	8d 50 01             	lea    0x1(%eax),%edx
  8015e3:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8015e6:	89 c2                	mov    %eax,%edx
  8015e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015eb:	01 d0                	add    %edx,%eax
  8015ed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015f0:	88 10                	mov    %dl,(%eax)
  8015f2:	eb 56                	jmp    80164a <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015f4:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015f8:	75 1f                	jne    801619 <atomic_readline+0xca>
  8015fa:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015fe:	7e 19                	jle    801619 <atomic_readline+0xca>
				if (echoing)
  801600:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801604:	74 0e                	je     801614 <atomic_readline+0xc5>
					cputchar(c);
  801606:	83 ec 0c             	sub    $0xc,%esp
  801609:	ff 75 ec             	pushl  -0x14(%ebp)
  80160c:	e8 c7 f3 ff ff       	call   8009d8 <cputchar>
  801611:	83 c4 10             	add    $0x10,%esp
				i--;
  801614:	ff 4d f4             	decl   -0xc(%ebp)
  801617:	eb 31                	jmp    80164a <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  801619:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80161d:	74 0a                	je     801629 <atomic_readline+0xda>
  80161f:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801623:	0f 85 61 ff ff ff    	jne    80158a <atomic_readline+0x3b>
				if (echoing)
  801629:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80162d:	74 0e                	je     80163d <atomic_readline+0xee>
					cputchar(c);
  80162f:	83 ec 0c             	sub    $0xc,%esp
  801632:	ff 75 ec             	pushl  -0x14(%ebp)
  801635:	e8 9e f3 ff ff       	call   8009d8 <cputchar>
  80163a:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80163d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801640:	8b 45 0c             	mov    0xc(%ebp),%eax
  801643:	01 d0                	add    %edx,%eax
  801645:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801648:	eb 06                	jmp    801650 <atomic_readline+0x101>
			}
		}
  80164a:	e9 3b ff ff ff       	jmp    80158a <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80164f:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801650:	e8 71 10 00 00       	call   8026c6 <sys_unlock_cons>
}
  801655:	90                   	nop
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
  80165b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80165e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801665:	eb 06                	jmp    80166d <strlen+0x15>
		n++;
  801667:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80166a:	ff 45 08             	incl   0x8(%ebp)
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	8a 00                	mov    (%eax),%al
  801672:	84 c0                	test   %al,%al
  801674:	75 f1                	jne    801667 <strlen+0xf>
		n++;
	return n;
  801676:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801679:	c9                   	leave  
  80167a:	c3                   	ret    

0080167b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80167b:	55                   	push   %ebp
  80167c:	89 e5                	mov    %esp,%ebp
  80167e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801681:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801688:	eb 09                	jmp    801693 <strnlen+0x18>
		n++;
  80168a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80168d:	ff 45 08             	incl   0x8(%ebp)
  801690:	ff 4d 0c             	decl   0xc(%ebp)
  801693:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801697:	74 09                	je     8016a2 <strnlen+0x27>
  801699:	8b 45 08             	mov    0x8(%ebp),%eax
  80169c:	8a 00                	mov    (%eax),%al
  80169e:	84 c0                	test   %al,%al
  8016a0:	75 e8                	jne    80168a <strnlen+0xf>
		n++;
	return n;
  8016a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
  8016aa:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8016b3:	90                   	nop
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b7:	8d 50 01             	lea    0x1(%eax),%edx
  8016ba:	89 55 08             	mov    %edx,0x8(%ebp)
  8016bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016c6:	8a 12                	mov    (%edx),%dl
  8016c8:	88 10                	mov    %dl,(%eax)
  8016ca:	8a 00                	mov    (%eax),%al
  8016cc:	84 c0                	test   %al,%al
  8016ce:	75 e4                	jne    8016b4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016d3:	c9                   	leave  
  8016d4:	c3                   	ret    

008016d5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016d5:	55                   	push   %ebp
  8016d6:	89 e5                	mov    %esp,%ebp
  8016d8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016e1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016e8:	eb 1f                	jmp    801709 <strncpy+0x34>
		*dst++ = *src;
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	8d 50 01             	lea    0x1(%eax),%edx
  8016f0:	89 55 08             	mov    %edx,0x8(%ebp)
  8016f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f6:	8a 12                	mov    (%edx),%dl
  8016f8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fd:	8a 00                	mov    (%eax),%al
  8016ff:	84 c0                	test   %al,%al
  801701:	74 03                	je     801706 <strncpy+0x31>
			src++;
  801703:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801706:	ff 45 fc             	incl   -0x4(%ebp)
  801709:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80170f:	72 d9                	jb     8016ea <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801711:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801714:	c9                   	leave  
  801715:	c3                   	ret    

00801716 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801716:	55                   	push   %ebp
  801717:	89 e5                	mov    %esp,%ebp
  801719:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80171c:	8b 45 08             	mov    0x8(%ebp),%eax
  80171f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801722:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801726:	74 30                	je     801758 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801728:	eb 16                	jmp    801740 <strlcpy+0x2a>
			*dst++ = *src++;
  80172a:	8b 45 08             	mov    0x8(%ebp),%eax
  80172d:	8d 50 01             	lea    0x1(%eax),%edx
  801730:	89 55 08             	mov    %edx,0x8(%ebp)
  801733:	8b 55 0c             	mov    0xc(%ebp),%edx
  801736:	8d 4a 01             	lea    0x1(%edx),%ecx
  801739:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80173c:	8a 12                	mov    (%edx),%dl
  80173e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801740:	ff 4d 10             	decl   0x10(%ebp)
  801743:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801747:	74 09                	je     801752 <strlcpy+0x3c>
  801749:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174c:	8a 00                	mov    (%eax),%al
  80174e:	84 c0                	test   %al,%al
  801750:	75 d8                	jne    80172a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801758:	8b 55 08             	mov    0x8(%ebp),%edx
  80175b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175e:	29 c2                	sub    %eax,%edx
  801760:	89 d0                	mov    %edx,%eax
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801767:	eb 06                	jmp    80176f <strcmp+0xb>
		p++, q++;
  801769:	ff 45 08             	incl   0x8(%ebp)
  80176c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8a 00                	mov    (%eax),%al
  801774:	84 c0                	test   %al,%al
  801776:	74 0e                	je     801786 <strcmp+0x22>
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	8a 10                	mov    (%eax),%dl
  80177d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801780:	8a 00                	mov    (%eax),%al
  801782:	38 c2                	cmp    %al,%dl
  801784:	74 e3                	je     801769 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	8a 00                	mov    (%eax),%al
  80178b:	0f b6 d0             	movzbl %al,%edx
  80178e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801791:	8a 00                	mov    (%eax),%al
  801793:	0f b6 c0             	movzbl %al,%eax
  801796:	29 c2                	sub    %eax,%edx
  801798:	89 d0                	mov    %edx,%eax
}
  80179a:	5d                   	pop    %ebp
  80179b:	c3                   	ret    

0080179c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80179c:	55                   	push   %ebp
  80179d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80179f:	eb 09                	jmp    8017aa <strncmp+0xe>
		n--, p++, q++;
  8017a1:	ff 4d 10             	decl   0x10(%ebp)
  8017a4:	ff 45 08             	incl   0x8(%ebp)
  8017a7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017aa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ae:	74 17                	je     8017c7 <strncmp+0x2b>
  8017b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b3:	8a 00                	mov    (%eax),%al
  8017b5:	84 c0                	test   %al,%al
  8017b7:	74 0e                	je     8017c7 <strncmp+0x2b>
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bc:	8a 10                	mov    (%eax),%dl
  8017be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c1:	8a 00                	mov    (%eax),%al
  8017c3:	38 c2                	cmp    %al,%dl
  8017c5:	74 da                	je     8017a1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017c7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017cb:	75 07                	jne    8017d4 <strncmp+0x38>
		return 0;
  8017cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d2:	eb 14                	jmp    8017e8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d7:	8a 00                	mov    (%eax),%al
  8017d9:	0f b6 d0             	movzbl %al,%edx
  8017dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017df:	8a 00                	mov    (%eax),%al
  8017e1:	0f b6 c0             	movzbl %al,%eax
  8017e4:	29 c2                	sub    %eax,%edx
  8017e6:	89 d0                	mov    %edx,%eax
}
  8017e8:	5d                   	pop    %ebp
  8017e9:	c3                   	ret    

008017ea <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
  8017ed:	83 ec 04             	sub    $0x4,%esp
  8017f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017f6:	eb 12                	jmp    80180a <strchr+0x20>
		if (*s == c)
  8017f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fb:	8a 00                	mov    (%eax),%al
  8017fd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801800:	75 05                	jne    801807 <strchr+0x1d>
			return (char *) s;
  801802:	8b 45 08             	mov    0x8(%ebp),%eax
  801805:	eb 11                	jmp    801818 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801807:	ff 45 08             	incl   0x8(%ebp)
  80180a:	8b 45 08             	mov    0x8(%ebp),%eax
  80180d:	8a 00                	mov    (%eax),%al
  80180f:	84 c0                	test   %al,%al
  801811:	75 e5                	jne    8017f8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801813:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801818:	c9                   	leave  
  801819:	c3                   	ret    

0080181a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80181a:	55                   	push   %ebp
  80181b:	89 e5                	mov    %esp,%ebp
  80181d:	83 ec 04             	sub    $0x4,%esp
  801820:	8b 45 0c             	mov    0xc(%ebp),%eax
  801823:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801826:	eb 0d                	jmp    801835 <strfind+0x1b>
		if (*s == c)
  801828:	8b 45 08             	mov    0x8(%ebp),%eax
  80182b:	8a 00                	mov    (%eax),%al
  80182d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801830:	74 0e                	je     801840 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801832:	ff 45 08             	incl   0x8(%ebp)
  801835:	8b 45 08             	mov    0x8(%ebp),%eax
  801838:	8a 00                	mov    (%eax),%al
  80183a:	84 c0                	test   %al,%al
  80183c:	75 ea                	jne    801828 <strfind+0xe>
  80183e:	eb 01                	jmp    801841 <strfind+0x27>
		if (*s == c)
			break;
  801840:	90                   	nop
	return (char *) s;
  801841:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801844:	c9                   	leave  
  801845:	c3                   	ret    

00801846 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801846:	55                   	push   %ebp
  801847:	89 e5                	mov    %esp,%ebp
  801849:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80184c:	8b 45 08             	mov    0x8(%ebp),%eax
  80184f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801852:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801856:	76 63                	jbe    8018bb <memset+0x75>
		uint64 data_block = c;
  801858:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185b:	99                   	cltd   
  80185c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80185f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801862:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801865:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801868:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80186c:	c1 e0 08             	shl    $0x8,%eax
  80186f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801872:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801875:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801878:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80187b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80187f:	c1 e0 10             	shl    $0x10,%eax
  801882:	09 45 f0             	or     %eax,-0x10(%ebp)
  801885:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801888:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80188e:	89 c2                	mov    %eax,%edx
  801890:	b8 00 00 00 00       	mov    $0x0,%eax
  801895:	09 45 f0             	or     %eax,-0x10(%ebp)
  801898:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80189b:	eb 18                	jmp    8018b5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80189d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018a0:	8d 41 08             	lea    0x8(%ecx),%eax
  8018a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018ac:	89 01                	mov    %eax,(%ecx)
  8018ae:	89 51 04             	mov    %edx,0x4(%ecx)
  8018b1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b9:	77 e2                	ja     80189d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018bf:	74 23                	je     8018e4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018c7:	eb 0e                	jmp    8018d7 <memset+0x91>
			*p8++ = (uint8)c;
  8018c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cc:	8d 50 01             	lea    0x1(%eax),%edx
  8018cf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018d5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e0:	85 c0                	test   %eax,%eax
  8018e2:	75 e5                	jne    8018c9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018e7:	c9                   	leave  
  8018e8:	c3                   	ret    

008018e9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018e9:	55                   	push   %ebp
  8018ea:	89 e5                	mov    %esp,%ebp
  8018ec:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018fb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018ff:	76 24                	jbe    801925 <memcpy+0x3c>
		while(n >= 8){
  801901:	eb 1c                	jmp    80191f <memcpy+0x36>
			*d64 = *s64;
  801903:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801906:	8b 50 04             	mov    0x4(%eax),%edx
  801909:	8b 00                	mov    (%eax),%eax
  80190b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80190e:	89 01                	mov    %eax,(%ecx)
  801910:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801913:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801917:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80191b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80191f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801923:	77 de                	ja     801903 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801925:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801929:	74 31                	je     80195c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80192b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80192e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801931:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801934:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801937:	eb 16                	jmp    80194f <memcpy+0x66>
			*d8++ = *s8++;
  801939:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193c:	8d 50 01             	lea    0x1(%eax),%edx
  80193f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801942:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801945:	8d 4a 01             	lea    0x1(%edx),%ecx
  801948:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80194b:	8a 12                	mov    (%edx),%dl
  80194d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80194f:	8b 45 10             	mov    0x10(%ebp),%eax
  801952:	8d 50 ff             	lea    -0x1(%eax),%edx
  801955:	89 55 10             	mov    %edx,0x10(%ebp)
  801958:	85 c0                	test   %eax,%eax
  80195a:	75 dd                	jne    801939 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80195c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
  801964:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801967:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80196d:	8b 45 08             	mov    0x8(%ebp),%eax
  801970:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801973:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801976:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801979:	73 50                	jae    8019cb <memmove+0x6a>
  80197b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80197e:	8b 45 10             	mov    0x10(%ebp),%eax
  801981:	01 d0                	add    %edx,%eax
  801983:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801986:	76 43                	jbe    8019cb <memmove+0x6a>
		s += n;
  801988:	8b 45 10             	mov    0x10(%ebp),%eax
  80198b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80198e:	8b 45 10             	mov    0x10(%ebp),%eax
  801991:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801994:	eb 10                	jmp    8019a6 <memmove+0x45>
			*--d = *--s;
  801996:	ff 4d f8             	decl   -0x8(%ebp)
  801999:	ff 4d fc             	decl   -0x4(%ebp)
  80199c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80199f:	8a 10                	mov    (%eax),%dl
  8019a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019ac:	89 55 10             	mov    %edx,0x10(%ebp)
  8019af:	85 c0                	test   %eax,%eax
  8019b1:	75 e3                	jne    801996 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8019b3:	eb 23                	jmp    8019d8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b8:	8d 50 01             	lea    0x1(%eax),%edx
  8019bb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019c4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019c7:	8a 12                	mov    (%edx),%dl
  8019c9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ce:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d1:	89 55 10             	mov    %edx,0x10(%ebp)
  8019d4:	85 c0                	test   %eax,%eax
  8019d6:	75 dd                	jne    8019b5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019db:	c9                   	leave  
  8019dc:	c3                   	ret    

008019dd <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019dd:	55                   	push   %ebp
  8019de:	89 e5                	mov    %esp,%ebp
  8019e0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019ec:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019ef:	eb 2a                	jmp    801a1b <memcmp+0x3e>
		if (*s1 != *s2)
  8019f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f4:	8a 10                	mov    (%eax),%dl
  8019f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f9:	8a 00                	mov    (%eax),%al
  8019fb:	38 c2                	cmp    %al,%dl
  8019fd:	74 16                	je     801a15 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a02:	8a 00                	mov    (%eax),%al
  801a04:	0f b6 d0             	movzbl %al,%edx
  801a07:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0a:	8a 00                	mov    (%eax),%al
  801a0c:	0f b6 c0             	movzbl %al,%eax
  801a0f:	29 c2                	sub    %eax,%edx
  801a11:	89 d0                	mov    %edx,%eax
  801a13:	eb 18                	jmp    801a2d <memcmp+0x50>
		s1++, s2++;
  801a15:	ff 45 fc             	incl   -0x4(%ebp)
  801a18:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a1b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a21:	89 55 10             	mov    %edx,0x10(%ebp)
  801a24:	85 c0                	test   %eax,%eax
  801a26:	75 c9                	jne    8019f1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a28:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a2d:	c9                   	leave  
  801a2e:	c3                   	ret    

00801a2f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a2f:	55                   	push   %ebp
  801a30:	89 e5                	mov    %esp,%ebp
  801a32:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a35:	8b 55 08             	mov    0x8(%ebp),%edx
  801a38:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3b:	01 d0                	add    %edx,%eax
  801a3d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a40:	eb 15                	jmp    801a57 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a42:	8b 45 08             	mov    0x8(%ebp),%eax
  801a45:	8a 00                	mov    (%eax),%al
  801a47:	0f b6 d0             	movzbl %al,%edx
  801a4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4d:	0f b6 c0             	movzbl %al,%eax
  801a50:	39 c2                	cmp    %eax,%edx
  801a52:	74 0d                	je     801a61 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a54:	ff 45 08             	incl   0x8(%ebp)
  801a57:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a5d:	72 e3                	jb     801a42 <memfind+0x13>
  801a5f:	eb 01                	jmp    801a62 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a61:	90                   	nop
	return (void *) s;
  801a62:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
  801a6a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a6d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a74:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a7b:	eb 03                	jmp    801a80 <strtol+0x19>
		s++;
  801a7d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a80:	8b 45 08             	mov    0x8(%ebp),%eax
  801a83:	8a 00                	mov    (%eax),%al
  801a85:	3c 20                	cmp    $0x20,%al
  801a87:	74 f4                	je     801a7d <strtol+0x16>
  801a89:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8c:	8a 00                	mov    (%eax),%al
  801a8e:	3c 09                	cmp    $0x9,%al
  801a90:	74 eb                	je     801a7d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a92:	8b 45 08             	mov    0x8(%ebp),%eax
  801a95:	8a 00                	mov    (%eax),%al
  801a97:	3c 2b                	cmp    $0x2b,%al
  801a99:	75 05                	jne    801aa0 <strtol+0x39>
		s++;
  801a9b:	ff 45 08             	incl   0x8(%ebp)
  801a9e:	eb 13                	jmp    801ab3 <strtol+0x4c>
	else if (*s == '-')
  801aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa3:	8a 00                	mov    (%eax),%al
  801aa5:	3c 2d                	cmp    $0x2d,%al
  801aa7:	75 0a                	jne    801ab3 <strtol+0x4c>
		s++, neg = 1;
  801aa9:	ff 45 08             	incl   0x8(%ebp)
  801aac:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801ab3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ab7:	74 06                	je     801abf <strtol+0x58>
  801ab9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801abd:	75 20                	jne    801adf <strtol+0x78>
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	8a 00                	mov    (%eax),%al
  801ac4:	3c 30                	cmp    $0x30,%al
  801ac6:	75 17                	jne    801adf <strtol+0x78>
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	40                   	inc    %eax
  801acc:	8a 00                	mov    (%eax),%al
  801ace:	3c 78                	cmp    $0x78,%al
  801ad0:	75 0d                	jne    801adf <strtol+0x78>
		s += 2, base = 16;
  801ad2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ad6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801add:	eb 28                	jmp    801b07 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801adf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae3:	75 15                	jne    801afa <strtol+0x93>
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	8a 00                	mov    (%eax),%al
  801aea:	3c 30                	cmp    $0x30,%al
  801aec:	75 0c                	jne    801afa <strtol+0x93>
		s++, base = 8;
  801aee:	ff 45 08             	incl   0x8(%ebp)
  801af1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801af8:	eb 0d                	jmp    801b07 <strtol+0xa0>
	else if (base == 0)
  801afa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801afe:	75 07                	jne    801b07 <strtol+0xa0>
		base = 10;
  801b00:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b07:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0a:	8a 00                	mov    (%eax),%al
  801b0c:	3c 2f                	cmp    $0x2f,%al
  801b0e:	7e 19                	jle    801b29 <strtol+0xc2>
  801b10:	8b 45 08             	mov    0x8(%ebp),%eax
  801b13:	8a 00                	mov    (%eax),%al
  801b15:	3c 39                	cmp    $0x39,%al
  801b17:	7f 10                	jg     801b29 <strtol+0xc2>
			dig = *s - '0';
  801b19:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1c:	8a 00                	mov    (%eax),%al
  801b1e:	0f be c0             	movsbl %al,%eax
  801b21:	83 e8 30             	sub    $0x30,%eax
  801b24:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b27:	eb 42                	jmp    801b6b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b29:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2c:	8a 00                	mov    (%eax),%al
  801b2e:	3c 60                	cmp    $0x60,%al
  801b30:	7e 19                	jle    801b4b <strtol+0xe4>
  801b32:	8b 45 08             	mov    0x8(%ebp),%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	3c 7a                	cmp    $0x7a,%al
  801b39:	7f 10                	jg     801b4b <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3e:	8a 00                	mov    (%eax),%al
  801b40:	0f be c0             	movsbl %al,%eax
  801b43:	83 e8 57             	sub    $0x57,%eax
  801b46:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b49:	eb 20                	jmp    801b6b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4e:	8a 00                	mov    (%eax),%al
  801b50:	3c 40                	cmp    $0x40,%al
  801b52:	7e 39                	jle    801b8d <strtol+0x126>
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	8a 00                	mov    (%eax),%al
  801b59:	3c 5a                	cmp    $0x5a,%al
  801b5b:	7f 30                	jg     801b8d <strtol+0x126>
			dig = *s - 'A' + 10;
  801b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b60:	8a 00                	mov    (%eax),%al
  801b62:	0f be c0             	movsbl %al,%eax
  801b65:	83 e8 37             	sub    $0x37,%eax
  801b68:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b71:	7d 19                	jge    801b8c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b73:	ff 45 08             	incl   0x8(%ebp)
  801b76:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b79:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b7d:	89 c2                	mov    %eax,%edx
  801b7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b82:	01 d0                	add    %edx,%eax
  801b84:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b87:	e9 7b ff ff ff       	jmp    801b07 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b8c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b8d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b91:	74 08                	je     801b9b <strtol+0x134>
		*endptr = (char *) s;
  801b93:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b96:	8b 55 08             	mov    0x8(%ebp),%edx
  801b99:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b9b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b9f:	74 07                	je     801ba8 <strtol+0x141>
  801ba1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ba4:	f7 d8                	neg    %eax
  801ba6:	eb 03                	jmp    801bab <strtol+0x144>
  801ba8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bab:	c9                   	leave  
  801bac:	c3                   	ret    

00801bad <ltostr>:

void
ltostr(long value, char *str)
{
  801bad:	55                   	push   %ebp
  801bae:	89 e5                	mov    %esp,%ebp
  801bb0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801bb3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801bba:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bc1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bc5:	79 13                	jns    801bda <ltostr+0x2d>
	{
		neg = 1;
  801bc7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bce:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bd4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bd7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bda:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdd:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801be2:	99                   	cltd   
  801be3:	f7 f9                	idiv   %ecx
  801be5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801be8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801beb:	8d 50 01             	lea    0x1(%eax),%edx
  801bee:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bf1:	89 c2                	mov    %eax,%edx
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bfb:	83 c2 30             	add    $0x30,%edx
  801bfe:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801c00:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c03:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c08:	f7 e9                	imul   %ecx
  801c0a:	c1 fa 02             	sar    $0x2,%edx
  801c0d:	89 c8                	mov    %ecx,%eax
  801c0f:	c1 f8 1f             	sar    $0x1f,%eax
  801c12:	29 c2                	sub    %eax,%edx
  801c14:	89 d0                	mov    %edx,%eax
  801c16:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c19:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c1d:	75 bb                	jne    801bda <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c1f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c26:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c29:	48                   	dec    %eax
  801c2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c2d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c31:	74 3d                	je     801c70 <ltostr+0xc3>
		start = 1 ;
  801c33:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c3a:	eb 34                	jmp    801c70 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c42:	01 d0                	add    %edx,%eax
  801c44:	8a 00                	mov    (%eax),%al
  801c46:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c49:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4f:	01 c2                	add    %eax,%edx
  801c51:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c57:	01 c8                	add    %ecx,%eax
  801c59:	8a 00                	mov    (%eax),%al
  801c5b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c5d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c63:	01 c2                	add    %eax,%edx
  801c65:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c68:	88 02                	mov    %al,(%edx)
		start++ ;
  801c6a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c6d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c73:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c76:	7c c4                	jl     801c3c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c78:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7e:	01 d0                	add    %edx,%eax
  801c80:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c83:	90                   	nop
  801c84:	c9                   	leave  
  801c85:	c3                   	ret    

00801c86 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c86:	55                   	push   %ebp
  801c87:	89 e5                	mov    %esp,%ebp
  801c89:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c8c:	ff 75 08             	pushl  0x8(%ebp)
  801c8f:	e8 c4 f9 ff ff       	call   801658 <strlen>
  801c94:	83 c4 04             	add    $0x4,%esp
  801c97:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c9a:	ff 75 0c             	pushl  0xc(%ebp)
  801c9d:	e8 b6 f9 ff ff       	call   801658 <strlen>
  801ca2:	83 c4 04             	add    $0x4,%esp
  801ca5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801ca8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801caf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cb6:	eb 17                	jmp    801ccf <strcconcat+0x49>
		final[s] = str1[s] ;
  801cb8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cbb:	8b 45 10             	mov    0x10(%ebp),%eax
  801cbe:	01 c2                	add    %eax,%edx
  801cc0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc6:	01 c8                	add    %ecx,%eax
  801cc8:	8a 00                	mov    (%eax),%al
  801cca:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ccc:	ff 45 fc             	incl   -0x4(%ebp)
  801ccf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cd5:	7c e1                	jl     801cb8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cd7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cde:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ce5:	eb 1f                	jmp    801d06 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ce7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cea:	8d 50 01             	lea    0x1(%eax),%edx
  801ced:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cf0:	89 c2                	mov    %eax,%edx
  801cf2:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf5:	01 c2                	add    %eax,%edx
  801cf7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfd:	01 c8                	add    %ecx,%eax
  801cff:	8a 00                	mov    (%eax),%al
  801d01:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d03:	ff 45 f8             	incl   -0x8(%ebp)
  801d06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d09:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d0c:	7c d9                	jl     801ce7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d0e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d11:	8b 45 10             	mov    0x10(%ebp),%eax
  801d14:	01 d0                	add    %edx,%eax
  801d16:	c6 00 00             	movb   $0x0,(%eax)
}
  801d19:	90                   	nop
  801d1a:	c9                   	leave  
  801d1b:	c3                   	ret    

00801d1c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d1c:	55                   	push   %ebp
  801d1d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d1f:	8b 45 14             	mov    0x14(%ebp),%eax
  801d22:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d28:	8b 45 14             	mov    0x14(%ebp),%eax
  801d2b:	8b 00                	mov    (%eax),%eax
  801d2d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d34:	8b 45 10             	mov    0x10(%ebp),%eax
  801d37:	01 d0                	add    %edx,%eax
  801d39:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d3f:	eb 0c                	jmp    801d4d <strsplit+0x31>
			*string++ = 0;
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	8d 50 01             	lea    0x1(%eax),%edx
  801d47:	89 55 08             	mov    %edx,0x8(%ebp)
  801d4a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d50:	8a 00                	mov    (%eax),%al
  801d52:	84 c0                	test   %al,%al
  801d54:	74 18                	je     801d6e <strsplit+0x52>
  801d56:	8b 45 08             	mov    0x8(%ebp),%eax
  801d59:	8a 00                	mov    (%eax),%al
  801d5b:	0f be c0             	movsbl %al,%eax
  801d5e:	50                   	push   %eax
  801d5f:	ff 75 0c             	pushl  0xc(%ebp)
  801d62:	e8 83 fa ff ff       	call   8017ea <strchr>
  801d67:	83 c4 08             	add    $0x8,%esp
  801d6a:	85 c0                	test   %eax,%eax
  801d6c:	75 d3                	jne    801d41 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d71:	8a 00                	mov    (%eax),%al
  801d73:	84 c0                	test   %al,%al
  801d75:	74 5a                	je     801dd1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d77:	8b 45 14             	mov    0x14(%ebp),%eax
  801d7a:	8b 00                	mov    (%eax),%eax
  801d7c:	83 f8 0f             	cmp    $0xf,%eax
  801d7f:	75 07                	jne    801d88 <strsplit+0x6c>
		{
			return 0;
  801d81:	b8 00 00 00 00       	mov    $0x0,%eax
  801d86:	eb 66                	jmp    801dee <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d88:	8b 45 14             	mov    0x14(%ebp),%eax
  801d8b:	8b 00                	mov    (%eax),%eax
  801d8d:	8d 48 01             	lea    0x1(%eax),%ecx
  801d90:	8b 55 14             	mov    0x14(%ebp),%edx
  801d93:	89 0a                	mov    %ecx,(%edx)
  801d95:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d9c:	8b 45 10             	mov    0x10(%ebp),%eax
  801d9f:	01 c2                	add    %eax,%edx
  801da1:	8b 45 08             	mov    0x8(%ebp),%eax
  801da4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801da6:	eb 03                	jmp    801dab <strsplit+0x8f>
			string++;
  801da8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801dab:	8b 45 08             	mov    0x8(%ebp),%eax
  801dae:	8a 00                	mov    (%eax),%al
  801db0:	84 c0                	test   %al,%al
  801db2:	74 8b                	je     801d3f <strsplit+0x23>
  801db4:	8b 45 08             	mov    0x8(%ebp),%eax
  801db7:	8a 00                	mov    (%eax),%al
  801db9:	0f be c0             	movsbl %al,%eax
  801dbc:	50                   	push   %eax
  801dbd:	ff 75 0c             	pushl  0xc(%ebp)
  801dc0:	e8 25 fa ff ff       	call   8017ea <strchr>
  801dc5:	83 c4 08             	add    $0x8,%esp
  801dc8:	85 c0                	test   %eax,%eax
  801dca:	74 dc                	je     801da8 <strsplit+0x8c>
			string++;
	}
  801dcc:	e9 6e ff ff ff       	jmp    801d3f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dd1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dd2:	8b 45 14             	mov    0x14(%ebp),%eax
  801dd5:	8b 00                	mov    (%eax),%eax
  801dd7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dde:	8b 45 10             	mov    0x10(%ebp),%eax
  801de1:	01 d0                	add    %edx,%eax
  801de3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801de9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801dee:	c9                   	leave  
  801def:	c3                   	ret    

00801df0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801df0:	55                   	push   %ebp
  801df1:	89 e5                	mov    %esp,%ebp
  801df3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801df6:	8b 45 08             	mov    0x8(%ebp),%eax
  801df9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801dfc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e03:	eb 4a                	jmp    801e4f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e05:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e08:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0b:	01 c2                	add    %eax,%edx
  801e0d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e13:	01 c8                	add    %ecx,%eax
  801e15:	8a 00                	mov    (%eax),%al
  801e17:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e19:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1f:	01 d0                	add    %edx,%eax
  801e21:	8a 00                	mov    (%eax),%al
  801e23:	3c 40                	cmp    $0x40,%al
  801e25:	7e 25                	jle    801e4c <str2lower+0x5c>
  801e27:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2d:	01 d0                	add    %edx,%eax
  801e2f:	8a 00                	mov    (%eax),%al
  801e31:	3c 5a                	cmp    $0x5a,%al
  801e33:	7f 17                	jg     801e4c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e35:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	01 d0                	add    %edx,%eax
  801e3d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e40:	8b 55 08             	mov    0x8(%ebp),%edx
  801e43:	01 ca                	add    %ecx,%edx
  801e45:	8a 12                	mov    (%edx),%dl
  801e47:	83 c2 20             	add    $0x20,%edx
  801e4a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e4c:	ff 45 fc             	incl   -0x4(%ebp)
  801e4f:	ff 75 0c             	pushl  0xc(%ebp)
  801e52:	e8 01 f8 ff ff       	call   801658 <strlen>
  801e57:	83 c4 04             	add    $0x4,%esp
  801e5a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e5d:	7f a6                	jg     801e05 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e62:	c9                   	leave  
  801e63:	c3                   	ret    

00801e64 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e64:	55                   	push   %ebp
  801e65:	89 e5                	mov    %esp,%ebp
  801e67:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e6a:	a1 10 50 80 00       	mov    0x805010,%eax
  801e6f:	85 c0                	test   %eax,%eax
  801e71:	74 2d                	je     801ea0 <uheap_init+0x3c>
	{
		buddy_init();
  801e73:	e8 38 0d 00 00       	call   802bb0 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e78:	e8 e2 0b 00 00       	call   802a5f <sys_get_uheap_strategy>
  801e7d:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801e82:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801e89:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e8c:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801e93:	00 00 80 
		__firstTimeFlag = 0;
  801e96:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801e9d:	00 00 00 
	}
}
  801ea0:	90                   	nop
  801ea1:	c9                   	leave  
  801ea2:	c3                   	ret    

00801ea3 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801ea3:	55                   	push   %ebp
  801ea4:	89 e5                	mov    %esp,%ebp
  801ea6:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801eaf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801eb2:	05 00 00 00 80       	add    $0x80000000,%eax
  801eb7:	c1 e8 0c             	shr    $0xc,%eax
  801eba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ebd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ec0:	c9                   	leave  
  801ec1:	c3                   	ret    

00801ec2 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ec2:	55                   	push   %ebp
  801ec3:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec8:	05 00 00 08 00       	add    $0x80000,%eax
  801ecd:	c1 e0 0c             	shl    $0xc,%eax
}
  801ed0:	5d                   	pop    %ebp
  801ed1:	c3                   	ret    

00801ed2 <uremgap>:

void uremgap(uint32 curgap)
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801edf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ee4:	74 1d                	je     801f03 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ef0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ef3:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801efa:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801f01:	eb 0f                	jmp    801f12 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801f03:	8b 45 08             	mov    0x8(%ebp),%eax
  801f06:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f0d:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801f12:	8b 45 08             	mov    0x8(%ebp),%eax
  801f15:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f1c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f21:	74 1d                	je     801f40 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f30:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801f37:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801f3e:	eb 0f                	jmp    801f4f <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f4a:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f52:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801f59:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f60:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801f67:	00 00 00 a0 
}
  801f6b:	90                   	nop
  801f6c:	5d                   	pop    %ebp
  801f6d:	c3                   	ret    

00801f6e <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f6e:	55                   	push   %ebp
  801f6f:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f71:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f74:	8b 55 08             	mov    0x8(%ebp),%edx
  801f77:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801f7e:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f85:	75 1a                	jne    801fa1 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f87:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f90:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9a:	a3 08 50 80 00       	mov    %eax,0x805008
  801f9f:	eb 21                	jmp    801fc2 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa4:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801fab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fae:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fbb:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fcc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fd1:	74 16                	je     801fe9 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe0:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    else
        ULastGap = curgap;
}
  801fe7:	eb 08                	jmp    801ff1 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fe9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fec:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801ff1:	90                   	nop
  801ff2:	5d                   	pop    %ebp
  801ff3:	c3                   	ret    

00801ff4 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
  801ff7:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801ffa:	83 ec 0c             	sub    $0xc,%esp
  801ffd:	68 00 10 00 00       	push   $0x1000
  802002:	e8 6a 00 00 00       	call   802071 <malloc>
  802007:	83 c4 10             	add    $0x10,%esp
  80200a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80200d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802011:	75 07                	jne    80201a <create_buddy_space+0x26>
  802013:	b8 00 00 00 00       	mov    $0x0,%eax
  802018:	eb 22                	jmp    80203c <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80201a:	83 ec 0c             	sub    $0xc,%esp
  80201d:	ff 75 f4             	pushl  -0xc(%ebp)
  802020:	e8 7e fe ff ff       	call   801ea3 <ugetindex>
  802025:	83 c4 10             	add    $0x10,%esp
  802028:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80202b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80202e:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
  802035:	01 00 00 00 
	return va;
  802039:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80203c:	c9                   	leave  
  80203d:	c3                   	ret    

0080203e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80203e:	55                   	push   %ebp
  80203f:	89 e5                	mov    %esp,%ebp
  802041:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802044:	ff 75 08             	pushl  0x8(%ebp)
  802047:	e8 57 fe ff ff       	call   801ea3 <ugetindex>
  80204c:	83 c4 04             	add    $0x4,%esp
  80204f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802055:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  80205c:	00 00 00 00 
	free(va);
  802060:	83 ec 0c             	sub    $0xc,%esp
  802063:	ff 75 08             	pushl  0x8(%ebp)
  802066:	e8 4c 02 00 00       	call   8022b7 <free>
  80206b:	83 c4 10             	add    $0x10,%esp
}
  80206e:	90                   	nop
  80206f:	c9                   	leave  
  802070:	c3                   	ret    

00802071 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802071:	55                   	push   %ebp
  802072:	89 e5                	mov    %esp,%ebp
  802074:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802077:	e8 e8 fd ff ff       	call   801e64 <uheap_init>
	if (size == 0) return NULL ;
  80207c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802080:	75 0a                	jne    80208c <malloc+0x1b>
  802082:	b8 00 00 00 00       	mov    $0x0,%eax
  802087:	e9 29 02 00 00       	jmp    8022b5 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80208c:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802093:	77 13                	ja     8020a8 <malloc+0x37>
  802095:	83 ec 0c             	sub    $0xc,%esp
  802098:	ff 75 08             	pushl  0x8(%ebp)
  80209b:	e8 ca 0b 00 00       	call   802c6a <alloc_block>
  8020a0:	83 c4 10             	add    $0x10,%esp
  8020a3:	e9 0d 02 00 00       	jmp    8022b5 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8020a8:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8020af:	76 0a                	jbe    8020bb <malloc+0x4a>
  8020b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8020b6:	e9 fa 01 00 00       	jmp    8022b5 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8020bb:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020c2:	8b 55 08             	mov    0x8(%ebp),%edx
  8020c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020c8:	01 d0                	add    %edx,%eax
  8020ca:	48                   	dec    %eax
  8020cb:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d1:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d6:	f7 75 ec             	divl   -0x14(%ebp)
  8020d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020dc:	29 d0                	sub    %edx,%eax
  8020de:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8020e1:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020e8:	a1 08 50 80 00       	mov    0x805008,%eax
  8020ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020f0:	eb 4b                	jmp    80213d <malloc+0xcc>
	{
		if(usz[cur] == size){
  8020f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f5:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020fc:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020ff:	75 08                	jne    802109 <malloc+0x98>
			mx = cur;
  802101:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802104:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802107:	eb 3d                	jmp    802146 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802109:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802110:	74 18                	je     80212a <malloc+0xb9>
  802112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802115:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80211c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802126:	39 c2                	cmp    %eax,%edx
  802128:	73 06                	jae    802130 <malloc+0xbf>
  80212a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802130:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802133:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80213a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80213d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802144:	75 ac                	jne    8020f2 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802146:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80214d:	0f 84 a3 00 00 00    	je     8021f6 <malloc+0x185>
  802153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802156:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80215d:	3b 45 08             	cmp    0x8(%ebp),%eax
  802160:	0f 86 90 00 00 00    	jbe    8021f6 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802166:	83 ec 0c             	sub    $0xc,%esp
  802169:	ff 75 f0             	pushl  -0x10(%ebp)
  80216c:	e8 51 fd ff ff       	call   801ec2 <ugetaddr>
  802171:	83 c4 10             	add    $0x10,%esp
  802174:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802177:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217a:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802181:	2b 45 08             	sub    0x8(%ebp),%eax
  802184:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802187:	8b 45 08             	mov    0x8(%ebp),%eax
  80218a:	c1 e8 0c             	shr    $0xc,%eax
  80218d:	89 c2                	mov    %eax,%edx
  80218f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802192:	01 d0                	add    %edx,%eax
  802194:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802197:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80219a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8021a1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8021a4:	83 ec 0c             	sub    $0xc,%esp
  8021a7:	ff 75 f0             	pushl  -0x10(%ebp)
  8021aa:	e8 23 fd ff ff       	call   801ed2 <uremgap>
  8021af:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8021b8:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  8021bf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021c2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021c5:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  8021cc:	83 ec 08             	sub    $0x8,%esp
  8021cf:	ff 75 dc             	pushl  -0x24(%ebp)
  8021d2:	ff 75 d8             	pushl  -0x28(%ebp)
  8021d5:	e8 94 fd ff ff       	call   801f6e <uaddgap>
  8021da:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021dd:	83 ec 08             	sub    $0x8,%esp
  8021e0:	ff 75 08             	pushl  0x8(%ebp)
  8021e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021e6:	e8 a9 09 00 00       	call   802b94 <sys_allocate_user_mem>
  8021eb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021f1:	e9 bf 00 00 00       	jmp    8022b5 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021f6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021fd:	74 51                	je     802250 <malloc+0x1df>
  8021ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802202:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802209:	3b 45 08             	cmp    0x8(%ebp),%eax
  80220c:	75 42                	jne    802250 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80220e:	83 ec 0c             	sub    $0xc,%esp
  802211:	ff 75 f0             	pushl  -0x10(%ebp)
  802214:	e8 a9 fc ff ff       	call   801ec2 <ugetaddr>
  802219:	83 c4 10             	add    $0x10,%esp
  80221c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80221f:	83 ec 0c             	sub    $0xc,%esp
  802222:	ff 75 f0             	pushl  -0x10(%ebp)
  802225:	e8 a8 fc ff ff       	call   801ed2 <uremgap>
  80222a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80222d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802230:	8b 55 08             	mov    0x8(%ebp),%edx
  802233:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80223a:	83 ec 08             	sub    $0x8,%esp
  80223d:	ff 75 08             	pushl  0x8(%ebp)
  802240:	ff 75 d4             	pushl  -0x2c(%ebp)
  802243:	e8 4c 09 00 00       	call   802b94 <sys_allocate_user_mem>
  802248:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80224b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80224e:	eb 65                	jmp    8022b5 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802250:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802255:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80225a:	29 c2                	sub    %eax,%edx
  80225c:	89 d0                	mov    %edx,%eax
  80225e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802261:	73 07                	jae    80226a <malloc+0x1f9>
  802263:	b8 00 00 00 00       	mov    $0x0,%eax
  802268:	eb 4b                	jmp    8022b5 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80226a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80226f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802272:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802275:	83 ec 0c             	sub    $0xc,%esp
  802278:	50                   	push   %eax
  802279:	e8 25 fc ff ff       	call   801ea3 <ugetindex>
  80227e:	83 c4 10             	add    $0x10,%esp
  802281:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802284:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802287:	8b 55 08             	mov    0x8(%ebp),%edx
  80228a:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  802291:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802297:	8b 45 08             	mov    0x8(%ebp),%eax
  80229a:	01 d0                	add    %edx,%eax
  80229c:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8022a1:	83 ec 08             	sub    $0x8,%esp
  8022a4:	ff 75 08             	pushl  0x8(%ebp)
  8022a7:	ff 75 d0             	pushl  -0x30(%ebp)
  8022aa:	e8 e5 08 00 00       	call   802b94 <sys_allocate_user_mem>
  8022af:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8022b2:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8022b5:	c9                   	leave  
  8022b6:	c3                   	ret    

008022b7 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8022b7:	55                   	push   %ebp
  8022b8:	89 e5                	mov    %esp,%ebp
  8022ba:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c6:	85 c0                	test   %eax,%eax
  8022c8:	0f 89 fd 01 00 00    	jns    8024cb <free+0x214>
  8022ce:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022d3:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022d6:	0f 83 ef 01 00 00    	jae    8024cb <free+0x214>
  8022dc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022e0:	0f 84 e5 01 00 00    	je     8024cb <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e9:	50                   	push   %eax
  8022ea:	e8 b4 fb ff ff       	call   801ea3 <ugetindex>
  8022ef:	83 c4 04             	add    $0x4,%esp
  8022f2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022f8:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8022ff:	85 c0                	test   %eax,%eax
  802301:	74 13                	je     802316 <free+0x5f>
		free_block(virtual_address);
  802303:	83 ec 0c             	sub    $0xc,%esp
  802306:	ff 75 08             	pushl  0x8(%ebp)
  802309:	e8 12 0e 00 00       	call   803120 <free_block>
  80230e:	83 c4 10             	add    $0x10,%esp
		return;
  802311:	e9 b9 01 00 00       	jmp    8024cf <free+0x218>
	}
	uint32 size = usz[index];
  802316:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802319:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802320:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802323:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802326:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802329:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802330:	a1 08 50 80 00       	mov    0x805008,%eax
  802335:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802338:	eb 1b                	jmp    802355 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80233a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80233d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802340:	73 1e                	jae    802360 <free+0xa9>
  802342:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802345:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802348:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80234b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802352:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802355:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80235c:	75 dc                	jne    80233a <free+0x83>
  80235e:	eb 01                	jmp    802361 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802360:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802361:	83 ec 08             	sub    $0x8,%esp
  802364:	ff 75 e0             	pushl  -0x20(%ebp)
  802367:	ff 75 f0             	pushl  -0x10(%ebp)
  80236a:	e8 ff fb ff ff       	call   801f6e <uaddgap>
  80236f:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802372:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802375:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80237c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80237f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802382:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802389:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80238c:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802393:	74 55                	je     8023ea <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802395:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802398:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80239f:	c1 e8 0c             	shr    $0xc,%eax
  8023a2:	89 c2                	mov    %eax,%edx
  8023a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a7:	01 d0                	add    %edx,%eax
  8023a9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8023ac:	75 3c                	jne    8023ea <free+0x133>
			usz[cur] += usz[nxt];
  8023ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b1:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8023b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023bb:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023c2:	01 c2                	add    %eax,%edx
  8023c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c7:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  8023ce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023d1:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023d8:	00 00 00 00 
			uremgap(nxt);
  8023dc:	83 ec 0c             	sub    $0xc,%esp
  8023df:	ff 75 dc             	pushl  -0x24(%ebp)
  8023e2:	e8 eb fa ff ff       	call   801ed2 <uremgap>
  8023e7:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023ea:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023f1:	74 5b                	je     80244e <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023f3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f6:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023fd:	c1 e8 0c             	shr    $0xc,%eax
  802400:	89 c2                	mov    %eax,%edx
  802402:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802405:	01 d0                	add    %edx,%eax
  802407:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80240a:	75 42                	jne    80244e <free+0x197>
			usz[prv] += usz[cur];
  80240c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80240f:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802416:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802419:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802420:	01 c2                	add    %eax,%edx
  802422:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802425:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  80242c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80242f:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802436:	00 00 00 00 
			uremgap(cur);
  80243a:	83 ec 0c             	sub    $0xc,%esp
  80243d:	ff 75 e0             	pushl  -0x20(%ebp)
  802440:	e8 8d fa ff ff       	call   801ed2 <uremgap>
  802445:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802448:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80244b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80244e:	83 ec 08             	sub    $0x8,%esp
  802451:	ff 75 e4             	pushl  -0x1c(%ebp)
  802454:	ff 75 ec             	pushl  -0x14(%ebp)
  802457:	e8 1c 07 00 00       	call   802b78 <sys_free_user_mem>
  80245c:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80245f:	eb 5c                	jmp    8024bd <free+0x206>
		uint32 tmp = ULastGap;
  802461:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802466:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802469:	83 ec 0c             	sub    $0xc,%esp
  80246c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80246f:	e8 4e fa ff ff       	call   801ec2 <ugetaddr>
  802474:	83 c4 10             	add    $0x10,%esp
  802477:	89 c2                	mov    %eax,%edx
  802479:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80247c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802483:	01 c2                	add    %eax,%edx
  802485:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80248a:	39 c2                	cmp    %eax,%edx
  80248c:	75 40                	jne    8024ce <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80248e:	83 ec 0c             	sub    $0xc,%esp
  802491:	ff 75 d4             	pushl  -0x2c(%ebp)
  802494:	e8 29 fa ff ff       	call   801ec2 <ugetaddr>
  802499:	83 c4 10             	add    $0x10,%esp
  80249c:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8024a1:	83 ec 0c             	sub    $0xc,%esp
  8024a4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024a7:	e8 26 fa ff ff       	call   801ed2 <uremgap>
  8024ac:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8024af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024b2:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024b9:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024bd:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024c2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024c7:	75 98                	jne    802461 <free+0x1aa>
  8024c9:	eb 04                	jmp    8024cf <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024cb:	90                   	nop
  8024cc:	eb 01                	jmp    8024cf <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024ce:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024cf:	c9                   	leave  
  8024d0:	c3                   	ret    

008024d1 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024d1:	55                   	push   %ebp
  8024d2:	89 e5                	mov    %esp,%ebp
  8024d4:	83 ec 38             	sub    $0x38,%esp
  8024d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8024da:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024dd:	e8 82 f9 ff ff       	call   801e64 <uheap_init>
	if (size == 0) return NULL ;
  8024e2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024e6:	75 0a                	jne    8024f2 <smalloc+0x21>
  8024e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8024ed:	e9 87 00 00 00       	jmp    802579 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024f2:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ff:	01 d0                	add    %edx,%eax
  802501:	48                   	dec    %eax
  802502:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802505:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802508:	ba 00 00 00 00       	mov    $0x0,%edx
  80250d:	f7 75 f4             	divl   -0xc(%ebp)
  802510:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802513:	29 d0                	sub    %edx,%eax
  802515:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802518:	83 ec 0c             	sub    $0xc,%esp
  80251b:	ff 75 ec             	pushl  -0x14(%ebp)
  80251e:	e8 4e fb ff ff       	call   802071 <malloc>
  802523:	83 c4 10             	add    $0x10,%esp
  802526:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802529:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80252d:	75 07                	jne    802536 <smalloc+0x65>
  80252f:	b8 00 00 00 00       	mov    $0x0,%eax
  802534:	eb 43                	jmp    802579 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802536:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80253a:	ff 75 e8             	pushl  -0x18(%ebp)
  80253d:	50                   	push   %eax
  80253e:	ff 75 0c             	pushl  0xc(%ebp)
  802541:	ff 75 08             	pushl  0x8(%ebp)
  802544:	e8 eb 02 00 00       	call   802834 <sys_create_shared_object>
  802549:	83 c4 10             	add    $0x10,%esp
  80254c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80254f:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802553:	74 0c                	je     802561 <smalloc+0x90>
  802555:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802559:	74 06                	je     802561 <smalloc+0x90>
  80255b:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80255f:	75 15                	jne    802576 <smalloc+0xa5>
		free(va);
  802561:	83 ec 0c             	sub    $0xc,%esp
  802564:	ff 75 e8             	pushl  -0x18(%ebp)
  802567:	e8 4b fd ff ff       	call   8022b7 <free>
  80256c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80256f:	b8 00 00 00 00       	mov    $0x0,%eax
  802574:	eb 03                	jmp    802579 <smalloc+0xa8>
	}
	return va;
  802576:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802579:	c9                   	leave  
  80257a:	c3                   	ret    

0080257b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80257b:	55                   	push   %ebp
  80257c:	89 e5                	mov    %esp,%ebp
  80257e:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802581:	e8 de f8 ff ff       	call   801e64 <uheap_init>
	//==============================================================
	int size = 0;
  802586:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80258d:	8b 45 08             	mov    0x8(%ebp),%eax
  802590:	83 ec 04             	sub    $0x4,%esp
  802593:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802596:	52                   	push   %edx
  802597:	ff 75 0c             	pushl  0xc(%ebp)
  80259a:	50                   	push   %eax
  80259b:	e8 be 02 00 00       	call   80285e <sys_get_share_info>
  8025a0:	83 c4 10             	add    $0x10,%esp
  8025a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8025a6:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8025aa:	75 07                	jne    8025b3 <sget+0x38>
  8025ac:	b8 00 00 00 00       	mov    $0x0,%eax
  8025b1:	eb 6b                	jmp    80261e <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8025b3:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8025ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025bd:	89 c2                	mov    %eax,%edx
  8025bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c2:	01 d0                	add    %edx,%eax
  8025c4:	48                   	dec    %eax
  8025c5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8025d0:	f7 75 f0             	divl   -0x10(%ebp)
  8025d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d6:	29 d0                	sub    %edx,%eax
  8025d8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025de:	83 ec 0c             	sub    $0xc,%esp
  8025e1:	50                   	push   %eax
  8025e2:	e8 8a fa ff ff       	call   802071 <malloc>
  8025e7:	83 c4 10             	add    $0x10,%esp
  8025ea:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8025ed:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025f1:	75 07                	jne    8025fa <sget+0x7f>
  8025f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8025f8:	eb 24                	jmp    80261e <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8025fa:	83 ec 08             	sub    $0x8,%esp
  8025fd:	ff 75 e8             	pushl  -0x18(%ebp)
  802600:	ff 75 f4             	pushl  -0xc(%ebp)
  802603:	e8 74 02 00 00       	call   80287c <sys_get_shared_object>
  802608:	83 c4 10             	add    $0x10,%esp
  80260b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80260e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802612:	75 05                	jne    802619 <sget+0x9e>
  802614:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802617:	eb 05                	jmp    80261e <sget+0xa3>
	else return NULL;
  802619:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80261e:	c9                   	leave  
  80261f:	c3                   	ret    

00802620 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802620:	55                   	push   %ebp
  802621:	89 e5                	mov    %esp,%ebp
  802623:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802626:	83 ec 04             	sub    $0x4,%esp
  802629:	68 bc 42 80 00       	push   $0x8042bc
  80262e:	68 0f 01 00 00       	push   $0x10f
  802633:	68 e0 42 80 00       	push   $0x8042e0
  802638:	e8 7c 10 00 00       	call   8036b9 <_panic>

0080263d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80263d:	55                   	push   %ebp
  80263e:	89 e5                	mov    %esp,%ebp
  802640:	57                   	push   %edi
  802641:	56                   	push   %esi
  802642:	53                   	push   %ebx
  802643:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802646:	8b 45 08             	mov    0x8(%ebp),%eax
  802649:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80264f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802652:	8b 7d 18             	mov    0x18(%ebp),%edi
  802655:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802658:	cd 30                	int    $0x30
  80265a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80265d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802660:	83 c4 10             	add    $0x10,%esp
  802663:	5b                   	pop    %ebx
  802664:	5e                   	pop    %esi
  802665:	5f                   	pop    %edi
  802666:	5d                   	pop    %ebp
  802667:	c3                   	ret    

00802668 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802668:	55                   	push   %ebp
  802669:	89 e5                	mov    %esp,%ebp
  80266b:	83 ec 04             	sub    $0x4,%esp
  80266e:	8b 45 10             	mov    0x10(%ebp),%eax
  802671:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802674:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802677:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80267b:	8b 45 08             	mov    0x8(%ebp),%eax
  80267e:	6a 00                	push   $0x0
  802680:	51                   	push   %ecx
  802681:	52                   	push   %edx
  802682:	ff 75 0c             	pushl  0xc(%ebp)
  802685:	50                   	push   %eax
  802686:	6a 00                	push   $0x0
  802688:	e8 b0 ff ff ff       	call   80263d <syscall>
  80268d:	83 c4 18             	add    $0x18,%esp
}
  802690:	90                   	nop
  802691:	c9                   	leave  
  802692:	c3                   	ret    

00802693 <sys_cgetc>:

int
sys_cgetc(void)
{
  802693:	55                   	push   %ebp
  802694:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	6a 00                	push   $0x0
  8026a0:	6a 02                	push   $0x2
  8026a2:	e8 96 ff ff ff       	call   80263d <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <sys_lock_cons>:

void sys_lock_cons(void)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 03                	push   $0x3
  8026bb:	e8 7d ff ff ff       	call   80263d <syscall>
  8026c0:	83 c4 18             	add    $0x18,%esp
}
  8026c3:	90                   	nop
  8026c4:	c9                   	leave  
  8026c5:	c3                   	ret    

008026c6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026c6:	55                   	push   %ebp
  8026c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 04                	push   $0x4
  8026d5:	e8 63 ff ff ff       	call   80263d <syscall>
  8026da:	83 c4 18             	add    $0x18,%esp
}
  8026dd:	90                   	nop
  8026de:	c9                   	leave  
  8026df:	c3                   	ret    

008026e0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8026e0:	55                   	push   %ebp
  8026e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8026e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	52                   	push   %edx
  8026f0:	50                   	push   %eax
  8026f1:	6a 08                	push   $0x8
  8026f3:	e8 45 ff ff ff       	call   80263d <syscall>
  8026f8:	83 c4 18             	add    $0x18,%esp
}
  8026fb:	c9                   	leave  
  8026fc:	c3                   	ret    

008026fd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026fd:	55                   	push   %ebp
  8026fe:	89 e5                	mov    %esp,%ebp
  802700:	56                   	push   %esi
  802701:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802702:	8b 75 18             	mov    0x18(%ebp),%esi
  802705:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802708:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80270b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270e:	8b 45 08             	mov    0x8(%ebp),%eax
  802711:	56                   	push   %esi
  802712:	53                   	push   %ebx
  802713:	51                   	push   %ecx
  802714:	52                   	push   %edx
  802715:	50                   	push   %eax
  802716:	6a 09                	push   $0x9
  802718:	e8 20 ff ff ff       	call   80263d <syscall>
  80271d:	83 c4 18             	add    $0x18,%esp
}
  802720:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802723:	5b                   	pop    %ebx
  802724:	5e                   	pop    %esi
  802725:	5d                   	pop    %ebp
  802726:	c3                   	ret    

00802727 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802727:	55                   	push   %ebp
  802728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	ff 75 08             	pushl  0x8(%ebp)
  802735:	6a 0a                	push   $0xa
  802737:	e8 01 ff ff ff       	call   80263d <syscall>
  80273c:	83 c4 18             	add    $0x18,%esp
}
  80273f:	c9                   	leave  
  802740:	c3                   	ret    

00802741 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802741:	55                   	push   %ebp
  802742:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	ff 75 0c             	pushl  0xc(%ebp)
  80274d:	ff 75 08             	pushl  0x8(%ebp)
  802750:	6a 0b                	push   $0xb
  802752:	e8 e6 fe ff ff       	call   80263d <syscall>
  802757:	83 c4 18             	add    $0x18,%esp
}
  80275a:	c9                   	leave  
  80275b:	c3                   	ret    

0080275c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80275c:	55                   	push   %ebp
  80275d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 0c                	push   $0xc
  80276b:	e8 cd fe ff ff       	call   80263d <syscall>
  802770:	83 c4 18             	add    $0x18,%esp
}
  802773:	c9                   	leave  
  802774:	c3                   	ret    

00802775 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802775:	55                   	push   %ebp
  802776:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 00                	push   $0x0
  802782:	6a 0d                	push   $0xd
  802784:	e8 b4 fe ff ff       	call   80263d <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
}
  80278c:	c9                   	leave  
  80278d:	c3                   	ret    

0080278e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80278e:	55                   	push   %ebp
  80278f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 0e                	push   $0xe
  80279d:	e8 9b fe ff ff       	call   80263d <syscall>
  8027a2:	83 c4 18             	add    $0x18,%esp
}
  8027a5:	c9                   	leave  
  8027a6:	c3                   	ret    

008027a7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8027a7:	55                   	push   %ebp
  8027a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 0f                	push   $0xf
  8027b6:	e8 82 fe ff ff       	call   80263d <syscall>
  8027bb:	83 c4 18             	add    $0x18,%esp
}
  8027be:	c9                   	leave  
  8027bf:	c3                   	ret    

008027c0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027c0:	55                   	push   %ebp
  8027c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027c3:	6a 00                	push   $0x0
  8027c5:	6a 00                	push   $0x0
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	ff 75 08             	pushl  0x8(%ebp)
  8027ce:	6a 10                	push   $0x10
  8027d0:	e8 68 fe ff ff       	call   80263d <syscall>
  8027d5:	83 c4 18             	add    $0x18,%esp
}
  8027d8:	c9                   	leave  
  8027d9:	c3                   	ret    

008027da <sys_scarce_memory>:

void sys_scarce_memory()
{
  8027da:	55                   	push   %ebp
  8027db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 11                	push   $0x11
  8027e9:	e8 4f fe ff ff       	call   80263d <syscall>
  8027ee:	83 c4 18             	add    $0x18,%esp
}
  8027f1:	90                   	nop
  8027f2:	c9                   	leave  
  8027f3:	c3                   	ret    

008027f4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8027f4:	55                   	push   %ebp
  8027f5:	89 e5                	mov    %esp,%ebp
  8027f7:	83 ec 04             	sub    $0x4,%esp
  8027fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802800:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802804:	6a 00                	push   $0x0
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	50                   	push   %eax
  80280d:	6a 01                	push   $0x1
  80280f:	e8 29 fe ff ff       	call   80263d <syscall>
  802814:	83 c4 18             	add    $0x18,%esp
}
  802817:	90                   	nop
  802818:	c9                   	leave  
  802819:	c3                   	ret    

0080281a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80281a:	55                   	push   %ebp
  80281b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 00                	push   $0x0
  802827:	6a 14                	push   $0x14
  802829:	e8 0f fe ff ff       	call   80263d <syscall>
  80282e:	83 c4 18             	add    $0x18,%esp
}
  802831:	90                   	nop
  802832:	c9                   	leave  
  802833:	c3                   	ret    

00802834 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802834:	55                   	push   %ebp
  802835:	89 e5                	mov    %esp,%ebp
  802837:	83 ec 04             	sub    $0x4,%esp
  80283a:	8b 45 10             	mov    0x10(%ebp),%eax
  80283d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802840:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802843:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802847:	8b 45 08             	mov    0x8(%ebp),%eax
  80284a:	6a 00                	push   $0x0
  80284c:	51                   	push   %ecx
  80284d:	52                   	push   %edx
  80284e:	ff 75 0c             	pushl  0xc(%ebp)
  802851:	50                   	push   %eax
  802852:	6a 15                	push   $0x15
  802854:	e8 e4 fd ff ff       	call   80263d <syscall>
  802859:	83 c4 18             	add    $0x18,%esp
}
  80285c:	c9                   	leave  
  80285d:	c3                   	ret    

0080285e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80285e:	55                   	push   %ebp
  80285f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802861:	8b 55 10             	mov    0x10(%ebp),%edx
  802864:	8b 45 0c             	mov    0xc(%ebp),%eax
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	52                   	push   %edx
  80286c:	50                   	push   %eax
  80286d:	ff 75 08             	pushl  0x8(%ebp)
  802870:	6a 16                	push   $0x16
  802872:	e8 c6 fd ff ff       	call   80263d <syscall>
  802877:	83 c4 18             	add    $0x18,%esp
}
  80287a:	c9                   	leave  
  80287b:	c3                   	ret    

0080287c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80287c:	55                   	push   %ebp
  80287d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80287f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802882:	8b 45 08             	mov    0x8(%ebp),%eax
  802885:	6a 00                	push   $0x0
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	52                   	push   %edx
  80288c:	50                   	push   %eax
  80288d:	6a 17                	push   $0x17
  80288f:	e8 a9 fd ff ff       	call   80263d <syscall>
  802894:	83 c4 18             	add    $0x18,%esp
}
  802897:	c9                   	leave  
  802898:	c3                   	ret    

00802899 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80289c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80289f:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a2:	6a 00                	push   $0x0
  8028a4:	6a 00                	push   $0x0
  8028a6:	6a 00                	push   $0x0
  8028a8:	52                   	push   %edx
  8028a9:	50                   	push   %eax
  8028aa:	6a 18                	push   $0x18
  8028ac:	e8 8c fd ff ff       	call   80263d <syscall>
  8028b1:	83 c4 18             	add    $0x18,%esp
}
  8028b4:	c9                   	leave  
  8028b5:	c3                   	ret    

008028b6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8028b6:	55                   	push   %ebp
  8028b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8028b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bc:	6a 00                	push   $0x0
  8028be:	ff 75 14             	pushl  0x14(%ebp)
  8028c1:	ff 75 10             	pushl  0x10(%ebp)
  8028c4:	ff 75 0c             	pushl  0xc(%ebp)
  8028c7:	50                   	push   %eax
  8028c8:	6a 19                	push   $0x19
  8028ca:	e8 6e fd ff ff       	call   80263d <syscall>
  8028cf:	83 c4 18             	add    $0x18,%esp
}
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028da:	6a 00                	push   $0x0
  8028dc:	6a 00                	push   $0x0
  8028de:	6a 00                	push   $0x0
  8028e0:	6a 00                	push   $0x0
  8028e2:	50                   	push   %eax
  8028e3:	6a 1a                	push   $0x1a
  8028e5:	e8 53 fd ff ff       	call   80263d <syscall>
  8028ea:	83 c4 18             	add    $0x18,%esp
}
  8028ed:	90                   	nop
  8028ee:	c9                   	leave  
  8028ef:	c3                   	ret    

008028f0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028f0:	55                   	push   %ebp
  8028f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 00                	push   $0x0
  8028fe:	50                   	push   %eax
  8028ff:	6a 1b                	push   $0x1b
  802901:	e8 37 fd ff ff       	call   80263d <syscall>
  802906:	83 c4 18             	add    $0x18,%esp
}
  802909:	c9                   	leave  
  80290a:	c3                   	ret    

0080290b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 00                	push   $0x0
  802918:	6a 05                	push   $0x5
  80291a:	e8 1e fd ff ff       	call   80263d <syscall>
  80291f:	83 c4 18             	add    $0x18,%esp
}
  802922:	c9                   	leave  
  802923:	c3                   	ret    

00802924 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802924:	55                   	push   %ebp
  802925:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	6a 00                	push   $0x0
  802931:	6a 06                	push   $0x6
  802933:	e8 05 fd ff ff       	call   80263d <syscall>
  802938:	83 c4 18             	add    $0x18,%esp
}
  80293b:	c9                   	leave  
  80293c:	c3                   	ret    

0080293d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80293d:	55                   	push   %ebp
  80293e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802940:	6a 00                	push   $0x0
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 07                	push   $0x7
  80294c:	e8 ec fc ff ff       	call   80263d <syscall>
  802951:	83 c4 18             	add    $0x18,%esp
}
  802954:	c9                   	leave  
  802955:	c3                   	ret    

00802956 <sys_exit_env>:


void sys_exit_env(void)
{
  802956:	55                   	push   %ebp
  802957:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802959:	6a 00                	push   $0x0
  80295b:	6a 00                	push   $0x0
  80295d:	6a 00                	push   $0x0
  80295f:	6a 00                	push   $0x0
  802961:	6a 00                	push   $0x0
  802963:	6a 1c                	push   $0x1c
  802965:	e8 d3 fc ff ff       	call   80263d <syscall>
  80296a:	83 c4 18             	add    $0x18,%esp
}
  80296d:	90                   	nop
  80296e:	c9                   	leave  
  80296f:	c3                   	ret    

00802970 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802970:	55                   	push   %ebp
  802971:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802973:	6a 00                	push   $0x0
  802975:	6a 00                	push   $0x0
  802977:	ff 75 10             	pushl  0x10(%ebp)
  80297a:	ff 75 0c             	pushl  0xc(%ebp)
  80297d:	ff 75 08             	pushl  0x8(%ebp)
  802980:	6a 13                	push   $0x13
  802982:	e8 b6 fc ff ff       	call   80263d <syscall>
  802987:	83 c4 18             	add    $0x18,%esp
	return ;
  80298a:	90                   	nop
}
  80298b:	c9                   	leave  
  80298c:	c3                   	ret    

0080298d <sys_rcr2>:
uint32 sys_rcr2()
{
  80298d:	55                   	push   %ebp
  80298e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802990:	6a 00                	push   $0x0
  802992:	6a 00                	push   $0x0
  802994:	6a 00                	push   $0x0
  802996:	6a 00                	push   $0x0
  802998:	6a 00                	push   $0x0
  80299a:	6a 1e                	push   $0x1e
  80299c:	e8 9c fc ff ff       	call   80263d <syscall>
  8029a1:	83 c4 18             	add    $0x18,%esp
}
  8029a4:	c9                   	leave  
  8029a5:	c3                   	ret    

008029a6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8029a6:	55                   	push   %ebp
  8029a7:	89 e5                	mov    %esp,%ebp
  8029a9:	83 ec 04             	sub    $0x4,%esp
  8029ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8029af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8029b2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8029b6:	6a 00                	push   $0x0
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 00                	push   $0x0
  8029bc:	6a 00                	push   $0x0
  8029be:	50                   	push   %eax
  8029bf:	6a 1f                	push   $0x1f
  8029c1:	e8 77 fc ff ff       	call   80263d <syscall>
  8029c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c9:	90                   	nop
}
  8029ca:	c9                   	leave  
  8029cb:	c3                   	ret    

008029cc <rsttst>:
void rsttst()
{
  8029cc:	55                   	push   %ebp
  8029cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8029cf:	6a 00                	push   $0x0
  8029d1:	6a 00                	push   $0x0
  8029d3:	6a 00                	push   $0x0
  8029d5:	6a 00                	push   $0x0
  8029d7:	6a 00                	push   $0x0
  8029d9:	6a 21                	push   $0x21
  8029db:	e8 5d fc ff ff       	call   80263d <syscall>
  8029e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8029e3:	90                   	nop
}
  8029e4:	c9                   	leave  
  8029e5:	c3                   	ret    

008029e6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8029e6:	55                   	push   %ebp
  8029e7:	89 e5                	mov    %esp,%ebp
  8029e9:	83 ec 04             	sub    $0x4,%esp
  8029ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8029ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029f2:	8b 55 18             	mov    0x18(%ebp),%edx
  8029f5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029f9:	52                   	push   %edx
  8029fa:	50                   	push   %eax
  8029fb:	ff 75 10             	pushl  0x10(%ebp)
  8029fe:	ff 75 0c             	pushl  0xc(%ebp)
  802a01:	ff 75 08             	pushl  0x8(%ebp)
  802a04:	6a 20                	push   $0x20
  802a06:	e8 32 fc ff ff       	call   80263d <syscall>
  802a0b:	83 c4 18             	add    $0x18,%esp
	return ;
  802a0e:	90                   	nop
}
  802a0f:	c9                   	leave  
  802a10:	c3                   	ret    

00802a11 <chktst>:
void chktst(uint32 n)
{
  802a11:	55                   	push   %ebp
  802a12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802a14:	6a 00                	push   $0x0
  802a16:	6a 00                	push   $0x0
  802a18:	6a 00                	push   $0x0
  802a1a:	6a 00                	push   $0x0
  802a1c:	ff 75 08             	pushl  0x8(%ebp)
  802a1f:	6a 22                	push   $0x22
  802a21:	e8 17 fc ff ff       	call   80263d <syscall>
  802a26:	83 c4 18             	add    $0x18,%esp
	return ;
  802a29:	90                   	nop
}
  802a2a:	c9                   	leave  
  802a2b:	c3                   	ret    

00802a2c <inctst>:

void inctst()
{
  802a2c:	55                   	push   %ebp
  802a2d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a2f:	6a 00                	push   $0x0
  802a31:	6a 00                	push   $0x0
  802a33:	6a 00                	push   $0x0
  802a35:	6a 00                	push   $0x0
  802a37:	6a 00                	push   $0x0
  802a39:	6a 23                	push   $0x23
  802a3b:	e8 fd fb ff ff       	call   80263d <syscall>
  802a40:	83 c4 18             	add    $0x18,%esp
	return ;
  802a43:	90                   	nop
}
  802a44:	c9                   	leave  
  802a45:	c3                   	ret    

00802a46 <gettst>:
uint32 gettst()
{
  802a46:	55                   	push   %ebp
  802a47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a49:	6a 00                	push   $0x0
  802a4b:	6a 00                	push   $0x0
  802a4d:	6a 00                	push   $0x0
  802a4f:	6a 00                	push   $0x0
  802a51:	6a 00                	push   $0x0
  802a53:	6a 24                	push   $0x24
  802a55:	e8 e3 fb ff ff       	call   80263d <syscall>
  802a5a:	83 c4 18             	add    $0x18,%esp
}
  802a5d:	c9                   	leave  
  802a5e:	c3                   	ret    

00802a5f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a5f:	55                   	push   %ebp
  802a60:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a62:	6a 00                	push   $0x0
  802a64:	6a 00                	push   $0x0
  802a66:	6a 00                	push   $0x0
  802a68:	6a 00                	push   $0x0
  802a6a:	6a 00                	push   $0x0
  802a6c:	6a 25                	push   $0x25
  802a6e:	e8 ca fb ff ff       	call   80263d <syscall>
  802a73:	83 c4 18             	add    $0x18,%esp
  802a76:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802a7b:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802a80:	c9                   	leave  
  802a81:	c3                   	ret    

00802a82 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a82:	55                   	push   %ebp
  802a83:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a85:	8b 45 08             	mov    0x8(%ebp),%eax
  802a88:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a8d:	6a 00                	push   $0x0
  802a8f:	6a 00                	push   $0x0
  802a91:	6a 00                	push   $0x0
  802a93:	6a 00                	push   $0x0
  802a95:	ff 75 08             	pushl  0x8(%ebp)
  802a98:	6a 26                	push   $0x26
  802a9a:	e8 9e fb ff ff       	call   80263d <syscall>
  802a9f:	83 c4 18             	add    $0x18,%esp
	return ;
  802aa2:	90                   	nop
}
  802aa3:	c9                   	leave  
  802aa4:	c3                   	ret    

00802aa5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802aa5:	55                   	push   %ebp
  802aa6:	89 e5                	mov    %esp,%ebp
  802aa8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802aa9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802aac:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802aaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab5:	6a 00                	push   $0x0
  802ab7:	53                   	push   %ebx
  802ab8:	51                   	push   %ecx
  802ab9:	52                   	push   %edx
  802aba:	50                   	push   %eax
  802abb:	6a 27                	push   $0x27
  802abd:	e8 7b fb ff ff       	call   80263d <syscall>
  802ac2:	83 c4 18             	add    $0x18,%esp
}
  802ac5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802ac8:	c9                   	leave  
  802ac9:	c3                   	ret    

00802aca <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802aca:	55                   	push   %ebp
  802acb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802acd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad3:	6a 00                	push   $0x0
  802ad5:	6a 00                	push   $0x0
  802ad7:	6a 00                	push   $0x0
  802ad9:	52                   	push   %edx
  802ada:	50                   	push   %eax
  802adb:	6a 28                	push   $0x28
  802add:	e8 5b fb ff ff       	call   80263d <syscall>
  802ae2:	83 c4 18             	add    $0x18,%esp
}
  802ae5:	c9                   	leave  
  802ae6:	c3                   	ret    

00802ae7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802ae7:	55                   	push   %ebp
  802ae8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802aea:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802aed:	8b 55 0c             	mov    0xc(%ebp),%edx
  802af0:	8b 45 08             	mov    0x8(%ebp),%eax
  802af3:	6a 00                	push   $0x0
  802af5:	51                   	push   %ecx
  802af6:	ff 75 10             	pushl  0x10(%ebp)
  802af9:	52                   	push   %edx
  802afa:	50                   	push   %eax
  802afb:	6a 29                	push   $0x29
  802afd:	e8 3b fb ff ff       	call   80263d <syscall>
  802b02:	83 c4 18             	add    $0x18,%esp
}
  802b05:	c9                   	leave  
  802b06:	c3                   	ret    

00802b07 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802b07:	55                   	push   %ebp
  802b08:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802b0a:	6a 00                	push   $0x0
  802b0c:	6a 00                	push   $0x0
  802b0e:	ff 75 10             	pushl  0x10(%ebp)
  802b11:	ff 75 0c             	pushl  0xc(%ebp)
  802b14:	ff 75 08             	pushl  0x8(%ebp)
  802b17:	6a 12                	push   $0x12
  802b19:	e8 1f fb ff ff       	call   80263d <syscall>
  802b1e:	83 c4 18             	add    $0x18,%esp
	return ;
  802b21:	90                   	nop
}
  802b22:	c9                   	leave  
  802b23:	c3                   	ret    

00802b24 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b24:	55                   	push   %ebp
  802b25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b27:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 00                	push   $0x0
  802b31:	6a 00                	push   $0x0
  802b33:	52                   	push   %edx
  802b34:	50                   	push   %eax
  802b35:	6a 2a                	push   $0x2a
  802b37:	e8 01 fb ff ff       	call   80263d <syscall>
  802b3c:	83 c4 18             	add    $0x18,%esp
	return;
  802b3f:	90                   	nop
}
  802b40:	c9                   	leave  
  802b41:	c3                   	ret    

00802b42 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b42:	55                   	push   %ebp
  802b43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b45:	6a 00                	push   $0x0
  802b47:	6a 00                	push   $0x0
  802b49:	6a 00                	push   $0x0
  802b4b:	6a 00                	push   $0x0
  802b4d:	6a 00                	push   $0x0
  802b4f:	6a 2b                	push   $0x2b
  802b51:	e8 e7 fa ff ff       	call   80263d <syscall>
  802b56:	83 c4 18             	add    $0x18,%esp
}
  802b59:	c9                   	leave  
  802b5a:	c3                   	ret    

00802b5b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b5b:	55                   	push   %ebp
  802b5c:	89 e5                	mov    %esp,%ebp
  802b5e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b61:	83 ec 04             	sub    $0x4,%esp
  802b64:	68 ec 42 80 00       	push   $0x8042ec
  802b69:	68 0a 01 00 00       	push   $0x10a
  802b6e:	68 fc 42 80 00       	push   $0x8042fc
  802b73:	e8 41 0b 00 00       	call   8036b9 <_panic>

00802b78 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b78:	55                   	push   %ebp
  802b79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b7b:	6a 00                	push   $0x0
  802b7d:	6a 00                	push   $0x0
  802b7f:	6a 00                	push   $0x0
  802b81:	ff 75 0c             	pushl  0xc(%ebp)
  802b84:	ff 75 08             	pushl  0x8(%ebp)
  802b87:	6a 33                	push   $0x33
  802b89:	e8 af fa ff ff       	call   80263d <syscall>
  802b8e:	83 c4 18             	add    $0x18,%esp
	return;
  802b91:	90                   	nop
}
  802b92:	c9                   	leave  
  802b93:	c3                   	ret    

00802b94 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b94:	55                   	push   %ebp
  802b95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b97:	6a 00                	push   $0x0
  802b99:	6a 00                	push   $0x0
  802b9b:	6a 00                	push   $0x0
  802b9d:	ff 75 0c             	pushl  0xc(%ebp)
  802ba0:	ff 75 08             	pushl  0x8(%ebp)
  802ba3:	6a 34                	push   $0x34
  802ba5:	e8 93 fa ff ff       	call   80263d <syscall>
  802baa:	83 c4 18             	add    $0x18,%esp
	return ;
  802bad:	90                   	nop
}
  802bae:	c9                   	leave  
  802baf:	c3                   	ret    

00802bb0 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802bb0:	55                   	push   %ebp
  802bb1:	89 e5                	mov    %esp,%ebp
  802bb3:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bb6:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802bbd:	eb 36                	jmp    802bf5 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802bbf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bc2:	c1 e0 04             	shl    $0x4,%eax
  802bc5:	05 60 50 80 00       	add    $0x805060,%eax
  802bca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bd3:	c1 e0 04             	shl    $0x4,%eax
  802bd6:	05 64 50 80 00       	add    $0x805064,%eax
  802bdb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802be1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802be4:	c1 e0 04             	shl    $0x4,%eax
  802be7:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bf2:	ff 45 fc             	incl   -0x4(%ebp)
  802bf5:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802bf9:	7e c4                	jle    802bbf <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802bfb:	90                   	nop
  802bfc:	c9                   	leave  
  802bfd:	c3                   	ret    

00802bfe <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802bfe:	55                   	push   %ebp
  802bff:	89 e5                	mov    %esp,%ebp
  802c01:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c04:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802c0b:	eb 24                	jmp    802c31 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802c0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c10:	c1 e0 04             	shl    $0x4,%eax
  802c13:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c18:	8b 00                	mov    (%eax),%eax
  802c1a:	83 ec 04             	sub    $0x4,%esp
  802c1d:	50                   	push   %eax
  802c1e:	ff 75 f4             	pushl  -0xc(%ebp)
  802c21:	68 0c 43 80 00       	push   $0x80430c
  802c26:	e8 4c e1 ff ff       	call   800d77 <cprintf>
  802c2b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c2e:	ff 45 f4             	incl   -0xc(%ebp)
  802c31:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c35:	7e d6                	jle    802c0d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c37:	90                   	nop
  802c38:	c9                   	leave  
  802c39:	c3                   	ret    

00802c3a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802c3a:	55                   	push   %ebp
  802c3b:	89 e5                	mov    %esp,%ebp
  802c3d:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c40:	8b 45 08             	mov    0x8(%ebp),%eax
  802c43:	83 e8 0a             	sub    $0xa,%eax
  802c46:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c4f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c52:	8a 00                	mov    (%eax),%al
  802c54:	0f b6 c0             	movzbl %al,%eax
  802c57:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5d:	ba 01 00 00 00       	mov    $0x1,%edx
  802c62:	88 c1                	mov    %al,%cl
  802c64:	d3 e2                	shl    %cl,%edx
  802c66:	89 d0                	mov    %edx,%eax

}
  802c68:	c9                   	leave  
  802c69:	c3                   	ret    

00802c6a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c6a:	55                   	push   %ebp
  802c6b:	89 e5                	mov    %esp,%ebp
  802c6d:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c70:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c74:	75 0a                	jne    802c80 <alloc_block+0x16>
  802c76:	b8 00 00 00 00       	mov    $0x0,%eax
  802c7b:	e9 9e 04 00 00       	jmp    80311e <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c80:	8b 45 08             	mov    0x8(%ebp),%eax
  802c83:	83 c0 0a             	add    $0xa,%eax
  802c86:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c89:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c90:	eb 1e                	jmp    802cb0 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c95:	ba 01 00 00 00       	mov    $0x1,%edx
  802c9a:	88 c1                	mov    %al,%cl
  802c9c:	d3 e2                	shl    %cl,%edx
  802c9e:	89 d0                	mov    %edx,%eax
  802ca0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802ca3:	72 08                	jb     802cad <alloc_block+0x43>
			level=i;
  802ca5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ca8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802cab:	eb 09                	jmp    802cb6 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802cad:	ff 45 f0             	incl   -0x10(%ebp)
  802cb0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802cb4:	7e dc                	jle    802c92 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802cb6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802cbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802cc3:	eb 23                	jmp    802ce8 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802cc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc8:	c1 e0 04             	shl    $0x4,%eax
  802ccb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cd0:	8b 00                	mov    (%eax),%eax
  802cd2:	85 c0                	test   %eax,%eax
  802cd4:	74 0f                	je     802ce5 <alloc_block+0x7b>
			found = 1;
  802cd6:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802cdd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ce0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802ce3:	eb 09                	jmp    802cee <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ce5:	ff 45 e4             	incl   -0x1c(%ebp)
  802ce8:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802cec:	7e d7                	jle    802cc5 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802cee:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802cf2:	0f 85 4e 03 00 00    	jne    803046 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802cf8:	e8 f7 f2 ff ff       	call   801ff4 <create_buddy_space>
  802cfd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802d00:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802d04:	75 0a                	jne    802d10 <alloc_block+0xa6>
  802d06:	b8 00 00 00 00       	mov    $0x0,%eax
  802d0b:	e9 0e 04 00 00       	jmp    80311e <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802d10:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d13:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802d16:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d19:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d1c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d1f:	05 00 08 00 00       	add    $0x800,%eax
  802d24:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d27:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d2a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d30:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d37:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802d3a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d3d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d41:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d44:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d47:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d4b:	75 14                	jne    802d61 <alloc_block+0xf7>
  802d4d:	83 ec 04             	sub    $0x4,%esp
  802d50:	68 1c 43 80 00       	push   $0x80431c
  802d55:	6a 5a                	push   $0x5a
  802d57:	68 3f 43 80 00       	push   $0x80433f
  802d5c:	e8 58 09 00 00       	call   8036b9 <_panic>
  802d61:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802d67:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d6a:	89 50 02             	mov    %edx,0x2(%eax)
  802d6d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d70:	8b 40 02             	mov    0x2(%eax),%eax
  802d73:	85 c0                	test   %eax,%eax
  802d75:	74 0d                	je     802d84 <alloc_block+0x11a>
  802d77:	a1 10 51 80 00       	mov    0x805110,%eax
  802d7c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d7f:	89 50 06             	mov    %edx,0x6(%eax)
  802d82:	eb 08                	jmp    802d8c <alloc_block+0x122>
  802d84:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d87:	a3 14 51 80 00       	mov    %eax,0x805114
  802d8c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d8f:	a3 10 51 80 00       	mov    %eax,0x805110
  802d94:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d97:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d9e:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802da3:	40                   	inc    %eax
  802da4:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802da9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802dad:	75 14                	jne    802dc3 <alloc_block+0x159>
  802daf:	83 ec 04             	sub    $0x4,%esp
  802db2:	68 1c 43 80 00       	push   $0x80431c
  802db7:	6a 5b                	push   $0x5b
  802db9:	68 3f 43 80 00       	push   $0x80433f
  802dbe:	e8 f6 08 00 00       	call   8036b9 <_panic>
  802dc3:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802dc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dcc:	89 50 02             	mov    %edx,0x2(%eax)
  802dcf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd2:	8b 40 02             	mov    0x2(%eax),%eax
  802dd5:	85 c0                	test   %eax,%eax
  802dd7:	74 0d                	je     802de6 <alloc_block+0x17c>
  802dd9:	a1 10 51 80 00       	mov    0x805110,%eax
  802dde:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802de1:	89 50 06             	mov    %edx,0x6(%eax)
  802de4:	eb 08                	jmp    802dee <alloc_block+0x184>
  802de6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802de9:	a3 14 51 80 00       	mov    %eax,0x805114
  802dee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802df1:	a3 10 51 80 00       	mov    %eax,0x805110
  802df6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802df9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e00:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e05:	40                   	inc    %eax
  802e06:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802e0b:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802e12:	e9 2f 02 00 00       	jmp    803046 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802e17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1a:	c1 e0 04             	shl    $0x4,%eax
  802e1d:	05 60 50 80 00       	add    $0x805060,%eax
  802e22:	8b 00                	mov    (%eax),%eax
  802e24:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e27:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e2b:	75 14                	jne    802e41 <alloc_block+0x1d7>
  802e2d:	83 ec 04             	sub    $0x4,%esp
  802e30:	68 57 43 80 00       	push   $0x804357
  802e35:	6a 62                	push   $0x62
  802e37:	68 3f 43 80 00       	push   $0x80433f
  802e3c:	e8 78 08 00 00       	call   8036b9 <_panic>
  802e41:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e44:	8b 40 02             	mov    0x2(%eax),%eax
  802e47:	85 c0                	test   %eax,%eax
  802e49:	74 11                	je     802e5c <alloc_block+0x1f2>
  802e4b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e4e:	8b 40 02             	mov    0x2(%eax),%eax
  802e51:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e54:	8b 52 06             	mov    0x6(%edx),%edx
  802e57:	89 50 06             	mov    %edx,0x6(%eax)
  802e5a:	eb 14                	jmp    802e70 <alloc_block+0x206>
  802e5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e5f:	8b 40 06             	mov    0x6(%eax),%eax
  802e62:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e65:	c1 e2 04             	shl    $0x4,%edx
  802e68:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e6e:	89 02                	mov    %eax,(%edx)
  802e70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e73:	8b 40 06             	mov    0x6(%eax),%eax
  802e76:	85 c0                	test   %eax,%eax
  802e78:	74 11                	je     802e8b <alloc_block+0x221>
  802e7a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e7d:	8b 40 06             	mov    0x6(%eax),%eax
  802e80:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e83:	8b 52 02             	mov    0x2(%edx),%edx
  802e86:	89 50 02             	mov    %edx,0x2(%eax)
  802e89:	eb 14                	jmp    802e9f <alloc_block+0x235>
  802e8b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e8e:	8b 40 02             	mov    0x2(%eax),%eax
  802e91:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e94:	c1 e2 04             	shl    $0x4,%edx
  802e97:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e9d:	89 02                	mov    %eax,(%edx)
  802e9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ea9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eac:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb6:	c1 e0 04             	shl    $0x4,%eax
  802eb9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ebe:	8b 00                	mov    (%eax),%eax
  802ec0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ec3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ec6:	c1 e0 04             	shl    $0x4,%eax
  802ec9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ece:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ed0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed3:	48                   	dec    %eax
  802ed4:	ba 01 00 00 00       	mov    $0x1,%edx
  802ed9:	88 c1                	mov    %al,%cl
  802edb:	d3 e2                	shl    %cl,%edx
  802edd:	89 d0                	mov    %edx,%eax
  802edf:	89 c2                	mov    %eax,%edx
  802ee1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee4:	31 d0                	xor    %edx,%eax
  802ee6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ee9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eec:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802eef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ef5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ef8:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802efa:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802efd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802f01:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f04:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802f08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f0b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f0e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f11:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802f13:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802f17:	75 14                	jne    802f2d <alloc_block+0x2c3>
  802f19:	83 ec 04             	sub    $0x4,%esp
  802f1c:	68 1c 43 80 00       	push   $0x80431c
  802f21:	6a 69                	push   $0x69
  802f23:	68 3f 43 80 00       	push   $0x80433f
  802f28:	e8 8c 07 00 00       	call   8036b9 <_panic>
  802f2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f30:	48                   	dec    %eax
  802f31:	c1 e0 04             	shl    $0x4,%eax
  802f34:	05 60 50 80 00       	add    $0x805060,%eax
  802f39:	8b 10                	mov    (%eax),%edx
  802f3b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f3e:	89 50 02             	mov    %edx,0x2(%eax)
  802f41:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f44:	8b 40 02             	mov    0x2(%eax),%eax
  802f47:	85 c0                	test   %eax,%eax
  802f49:	74 16                	je     802f61 <alloc_block+0x2f7>
  802f4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f4e:	48                   	dec    %eax
  802f4f:	c1 e0 04             	shl    $0x4,%eax
  802f52:	05 60 50 80 00       	add    $0x805060,%eax
  802f57:	8b 00                	mov    (%eax),%eax
  802f59:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802f5c:	89 50 06             	mov    %edx,0x6(%eax)
  802f5f:	eb 12                	jmp    802f73 <alloc_block+0x309>
  802f61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f64:	48                   	dec    %eax
  802f65:	c1 e0 04             	shl    $0x4,%eax
  802f68:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802f6e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f71:	89 02                	mov    %eax,(%edx)
  802f73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f76:	48                   	dec    %eax
  802f77:	c1 e0 04             	shl    $0x4,%eax
  802f7a:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802f80:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f83:	89 02                	mov    %eax,(%edx)
  802f85:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f88:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f92:	48                   	dec    %eax
  802f93:	89 c2                	mov    %eax,%edx
  802f95:	c1 e2 04             	shl    $0x4,%edx
  802f98:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f9e:	8b 12                	mov    (%edx),%edx
  802fa0:	42                   	inc    %edx
  802fa1:	c1 e0 04             	shl    $0x4,%eax
  802fa4:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fa9:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802fab:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802faf:	75 14                	jne    802fc5 <alloc_block+0x35b>
  802fb1:	83 ec 04             	sub    $0x4,%esp
  802fb4:	68 1c 43 80 00       	push   $0x80431c
  802fb9:	6a 6a                	push   $0x6a
  802fbb:	68 3f 43 80 00       	push   $0x80433f
  802fc0:	e8 f4 06 00 00       	call   8036b9 <_panic>
  802fc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc8:	48                   	dec    %eax
  802fc9:	c1 e0 04             	shl    $0x4,%eax
  802fcc:	05 60 50 80 00       	add    $0x805060,%eax
  802fd1:	8b 10                	mov    (%eax),%edx
  802fd3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fd6:	89 50 02             	mov    %edx,0x2(%eax)
  802fd9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fdc:	8b 40 02             	mov    0x2(%eax),%eax
  802fdf:	85 c0                	test   %eax,%eax
  802fe1:	74 16                	je     802ff9 <alloc_block+0x38f>
  802fe3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe6:	48                   	dec    %eax
  802fe7:	c1 e0 04             	shl    $0x4,%eax
  802fea:	05 60 50 80 00       	add    $0x805060,%eax
  802fef:	8b 00                	mov    (%eax),%eax
  802ff1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ff4:	89 50 06             	mov    %edx,0x6(%eax)
  802ff7:	eb 12                	jmp    80300b <alloc_block+0x3a1>
  802ff9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ffc:	48                   	dec    %eax
  802ffd:	c1 e0 04             	shl    $0x4,%eax
  803000:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803006:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803009:	89 02                	mov    %eax,(%edx)
  80300b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80300e:	48                   	dec    %eax
  80300f:	c1 e0 04             	shl    $0x4,%eax
  803012:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803018:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80301b:	89 02                	mov    %eax,(%edx)
  80301d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803020:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803027:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80302a:	48                   	dec    %eax
  80302b:	89 c2                	mov    %eax,%edx
  80302d:	c1 e2 04             	shl    $0x4,%edx
  803030:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803036:	8b 12                	mov    (%edx),%edx
  803038:	42                   	inc    %edx
  803039:	c1 e0 04             	shl    $0x4,%eax
  80303c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803041:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803043:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803046:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803049:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80304c:	0f 87 c5 fd ff ff    	ja     802e17 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803055:	c1 e0 04             	shl    $0x4,%eax
  803058:	05 60 50 80 00       	add    $0x805060,%eax
  80305d:	8b 00                	mov    (%eax),%eax
  80305f:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803062:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803066:	75 14                	jne    80307c <alloc_block+0x412>
  803068:	83 ec 04             	sub    $0x4,%esp
  80306b:	68 57 43 80 00       	push   $0x804357
  803070:	6a 6e                	push   $0x6e
  803072:	68 3f 43 80 00       	push   $0x80433f
  803077:	e8 3d 06 00 00       	call   8036b9 <_panic>
  80307c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80307f:	8b 40 02             	mov    0x2(%eax),%eax
  803082:	85 c0                	test   %eax,%eax
  803084:	74 11                	je     803097 <alloc_block+0x42d>
  803086:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803089:	8b 40 02             	mov    0x2(%eax),%eax
  80308c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80308f:	8b 52 06             	mov    0x6(%edx),%edx
  803092:	89 50 06             	mov    %edx,0x6(%eax)
  803095:	eb 14                	jmp    8030ab <alloc_block+0x441>
  803097:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80309a:	8b 40 06             	mov    0x6(%eax),%eax
  80309d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030a0:	c1 e2 04             	shl    $0x4,%edx
  8030a3:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8030a9:	89 02                	mov    %eax,(%edx)
  8030ab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030ae:	8b 40 06             	mov    0x6(%eax),%eax
  8030b1:	85 c0                	test   %eax,%eax
  8030b3:	74 11                	je     8030c6 <alloc_block+0x45c>
  8030b5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030b8:	8b 40 06             	mov    0x6(%eax),%eax
  8030bb:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030be:	8b 52 02             	mov    0x2(%edx),%edx
  8030c1:	89 50 02             	mov    %edx,0x2(%eax)
  8030c4:	eb 14                	jmp    8030da <alloc_block+0x470>
  8030c6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030c9:	8b 40 02             	mov    0x2(%eax),%eax
  8030cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030cf:	c1 e2 04             	shl    $0x4,%edx
  8030d2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8030d8:	89 02                	mov    %eax,(%edx)
  8030da:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030dd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030e7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f1:	c1 e0 04             	shl    $0x4,%eax
  8030f4:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030f9:	8b 00                	mov    (%eax),%eax
  8030fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803101:	c1 e0 04             	shl    $0x4,%eax
  803104:	05 6c 50 80 00       	add    $0x80506c,%eax
  803109:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80310b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80310e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803112:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803115:	83 c0 0a             	add    $0xa,%eax
  803118:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80311b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80311e:	c9                   	leave  
  80311f:	c3                   	ret    

00803120 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803120:	55                   	push   %ebp
  803121:	89 e5                	mov    %esp,%ebp
  803123:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803126:	8b 45 08             	mov    0x8(%ebp),%eax
  803129:	83 e8 0a             	sub    $0xa,%eax
  80312c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80312f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803132:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803135:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803138:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80313c:	e9 1a 01 00 00       	jmp    80325b <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803141:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803144:	83 c0 0a             	add    $0xa,%eax
  803147:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80314a:	ff 75 ec             	pushl  -0x14(%ebp)
  80314d:	e8 e8 fa ff ff       	call   802c3a <get_block_size>
  803152:	83 c4 04             	add    $0x4,%esp
  803155:	33 45 f4             	xor    -0xc(%ebp),%eax
  803158:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80315b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80315e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803161:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803164:	8a 40 01             	mov    0x1(%eax),%al
  803167:	3c 01                	cmp    $0x1,%al
  803169:	0f 85 f9 00 00 00    	jne    803268 <free_block+0x148>
  80316f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803172:	8a 10                	mov    (%eax),%dl
  803174:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803177:	8a 00                	mov    (%eax),%al
  803179:	38 c2                	cmp    %al,%dl
  80317b:	0f 85 e7 00 00 00    	jne    803268 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803181:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803184:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803187:	73 06                	jae    80318f <free_block+0x6f>
  803189:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80318c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80318f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803193:	75 17                	jne    8031ac <free_block+0x8c>
  803195:	83 ec 04             	sub    $0x4,%esp
  803198:	68 57 43 80 00       	push   $0x804357
  80319d:	68 83 00 00 00       	push   $0x83
  8031a2:	68 3f 43 80 00       	push   $0x80433f
  8031a7:	e8 0d 05 00 00       	call   8036b9 <_panic>
  8031ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031af:	8b 40 02             	mov    0x2(%eax),%eax
  8031b2:	85 c0                	test   %eax,%eax
  8031b4:	74 11                	je     8031c7 <free_block+0xa7>
  8031b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b9:	8b 40 02             	mov    0x2(%eax),%eax
  8031bc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031bf:	8b 52 06             	mov    0x6(%edx),%edx
  8031c2:	89 50 06             	mov    %edx,0x6(%eax)
  8031c5:	eb 19                	jmp    8031e0 <free_block+0xc0>
  8031c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ca:	8a 00                	mov    (%eax),%al
  8031cc:	0f b6 d0             	movzbl %al,%edx
  8031cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031d2:	8b 40 06             	mov    0x6(%eax),%eax
  8031d5:	c1 e2 04             	shl    $0x4,%edx
  8031d8:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8031de:	89 02                	mov    %eax,(%edx)
  8031e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031e3:	8b 40 06             	mov    0x6(%eax),%eax
  8031e6:	85 c0                	test   %eax,%eax
  8031e8:	74 11                	je     8031fb <free_block+0xdb>
  8031ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ed:	8b 40 06             	mov    0x6(%eax),%eax
  8031f0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031f3:	8b 52 02             	mov    0x2(%edx),%edx
  8031f6:	89 50 02             	mov    %edx,0x2(%eax)
  8031f9:	eb 19                	jmp    803214 <free_block+0xf4>
  8031fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031fe:	8a 00                	mov    (%eax),%al
  803200:	0f b6 d0             	movzbl %al,%edx
  803203:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803206:	8b 40 02             	mov    0x2(%eax),%eax
  803209:	c1 e2 04             	shl    $0x4,%edx
  80320c:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803212:	89 02                	mov    %eax,(%edx)
  803214:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803217:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80321e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803221:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803228:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80322b:	8a 00                	mov    (%eax),%al
  80322d:	0f b6 c0             	movzbl %al,%eax
  803230:	89 c2                	mov    %eax,%edx
  803232:	c1 e2 04             	shl    $0x4,%edx
  803235:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80323b:	8b 12                	mov    (%edx),%edx
  80323d:	4a                   	dec    %edx
  80323e:	c1 e0 04             	shl    $0x4,%eax
  803241:	05 6c 50 80 00       	add    $0x80506c,%eax
  803246:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803248:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80324b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80324e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803251:	8a 00                	mov    (%eax),%al
  803253:	8d 50 01             	lea    0x1(%eax),%edx
  803256:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803259:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80325b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80325e:	8a 00                	mov    (%eax),%al
  803260:	3c 0b                	cmp    $0xb,%al
  803262:	0f 86 d9 fe ff ff    	jbe    803141 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803268:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80326b:	8a 00                	mov    (%eax),%al
  80326d:	3c 0b                	cmp    $0xb,%al
  80326f:	76 1c                	jbe    80328d <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803271:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803274:	83 c0 0a             	add    $0xa,%eax
  803277:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80327a:	83 ec 0c             	sub    $0xc,%esp
  80327d:	ff 75 e0             	pushl  -0x20(%ebp)
  803280:	e8 b9 ed ff ff       	call   80203e <delete_buddy_space>
  803285:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803288:	e9 af 00 00 00       	jmp    80333c <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80328d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803291:	75 17                	jne    8032aa <free_block+0x18a>
  803293:	83 ec 04             	sub    $0x4,%esp
  803296:	68 1c 43 80 00       	push   $0x80431c
  80329b:	68 8d 00 00 00       	push   $0x8d
  8032a0:	68 3f 43 80 00       	push   $0x80433f
  8032a5:	e8 0f 04 00 00       	call   8036b9 <_panic>
  8032aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ad:	8a 00                	mov    (%eax),%al
  8032af:	0f b6 c0             	movzbl %al,%eax
  8032b2:	c1 e0 04             	shl    $0x4,%eax
  8032b5:	05 60 50 80 00       	add    $0x805060,%eax
  8032ba:	8b 10                	mov    (%eax),%edx
  8032bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032bf:	89 50 02             	mov    %edx,0x2(%eax)
  8032c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032c5:	8b 40 02             	mov    0x2(%eax),%eax
  8032c8:	85 c0                	test   %eax,%eax
  8032ca:	74 1a                	je     8032e6 <free_block+0x1c6>
  8032cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032cf:	8a 00                	mov    (%eax),%al
  8032d1:	0f b6 c0             	movzbl %al,%eax
  8032d4:	c1 e0 04             	shl    $0x4,%eax
  8032d7:	05 60 50 80 00       	add    $0x805060,%eax
  8032dc:	8b 00                	mov    (%eax),%eax
  8032de:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032e1:	89 50 06             	mov    %edx,0x6(%eax)
  8032e4:	eb 16                	jmp    8032fc <free_block+0x1dc>
  8032e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e9:	8a 00                	mov    (%eax),%al
  8032eb:	0f b6 c0             	movzbl %al,%eax
  8032ee:	c1 e0 04             	shl    $0x4,%eax
  8032f1:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8032f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032fa:	89 02                	mov    %eax,(%edx)
  8032fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ff:	8a 00                	mov    (%eax),%al
  803301:	0f b6 c0             	movzbl %al,%eax
  803304:	c1 e0 04             	shl    $0x4,%eax
  803307:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80330d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803310:	89 02                	mov    %eax,(%edx)
  803312:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803315:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80331c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80331f:	8a 00                	mov    (%eax),%al
  803321:	0f b6 c0             	movzbl %al,%eax
  803324:	89 c2                	mov    %eax,%edx
  803326:	c1 e2 04             	shl    $0x4,%edx
  803329:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80332f:	8b 12                	mov    (%edx),%edx
  803331:	42                   	inc    %edx
  803332:	c1 e0 04             	shl    $0x4,%eax
  803335:	05 6c 50 80 00       	add    $0x80506c,%eax
  80333a:	89 10                	mov    %edx,(%eax)
}
  80333c:	90                   	nop
  80333d:	c9                   	leave  
  80333e:	c3                   	ret    

0080333f <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80333f:	55                   	push   %ebp
  803340:	89 e5                	mov    %esp,%ebp
  803342:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  803345:	8b 45 08             	mov    0x8(%ebp),%eax
  803348:	83 e8 0a             	sub    $0xa,%eax
  80334b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80334e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803351:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803354:	8b 45 0c             	mov    0xc(%ebp),%eax
  803357:	83 c0 0a             	add    $0xa,%eax
  80335a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80335d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803364:	eb 1e                	jmp    803384 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  803366:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803369:	ba 01 00 00 00       	mov    $0x1,%edx
  80336e:	88 c1                	mov    %al,%cl
  803370:	d3 e2                	shl    %cl,%edx
  803372:	89 d0                	mov    %edx,%eax
  803374:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803377:	72 08                	jb     803381 <realloc_block+0x42>
			needed_level=i;
  803379:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80337c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80337f:	eb 09                	jmp    80338a <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803381:	ff 45 f0             	incl   -0x10(%ebp)
  803384:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803388:	7e dc                	jle    803366 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  80338a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80338d:	8a 00                	mov    (%eax),%al
  80338f:	0f b6 c0             	movzbl %al,%eax
  803392:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803395:	0f 8c 0b 01 00 00    	jl     8034a6 <realloc_block+0x167>
		while(cur->level>needed_level){
  80339b:	e9 ed 00 00 00       	jmp    80348d <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  8033a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033a3:	8a 00                	mov    (%eax),%al
  8033a5:	0f b6 c0             	movzbl %al,%eax
  8033a8:	48                   	dec    %eax
  8033a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8033ae:	88 c1                	mov    %al,%cl
  8033b0:	d3 e2                	shl    %cl,%edx
  8033b2:	89 d0                	mov    %edx,%eax
  8033b4:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8033b7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8033ba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8033c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033c3:	8a 00                	mov    (%eax),%al
  8033c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8033c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033cb:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8033cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d0:	8a 10                	mov    (%eax),%dl
  8033d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033d5:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8033d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033da:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8033de:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8033e2:	75 17                	jne    8033fb <realloc_block+0xbc>
  8033e4:	83 ec 04             	sub    $0x4,%esp
  8033e7:	68 1c 43 80 00       	push   $0x80431c
  8033ec:	68 ae 00 00 00       	push   $0xae
  8033f1:	68 3f 43 80 00       	push   $0x80433f
  8033f6:	e8 be 02 00 00       	call   8036b9 <_panic>
  8033fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033fe:	8a 00                	mov    (%eax),%al
  803400:	0f b6 c0             	movzbl %al,%eax
  803403:	c1 e0 04             	shl    $0x4,%eax
  803406:	05 60 50 80 00       	add    $0x805060,%eax
  80340b:	8b 10                	mov    (%eax),%edx
  80340d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803410:	89 50 02             	mov    %edx,0x2(%eax)
  803413:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803416:	8b 40 02             	mov    0x2(%eax),%eax
  803419:	85 c0                	test   %eax,%eax
  80341b:	74 1a                	je     803437 <realloc_block+0xf8>
  80341d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803420:	8a 00                	mov    (%eax),%al
  803422:	0f b6 c0             	movzbl %al,%eax
  803425:	c1 e0 04             	shl    $0x4,%eax
  803428:	05 60 50 80 00       	add    $0x805060,%eax
  80342d:	8b 00                	mov    (%eax),%eax
  80342f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803432:	89 50 06             	mov    %edx,0x6(%eax)
  803435:	eb 16                	jmp    80344d <realloc_block+0x10e>
  803437:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80343a:	8a 00                	mov    (%eax),%al
  80343c:	0f b6 c0             	movzbl %al,%eax
  80343f:	c1 e0 04             	shl    $0x4,%eax
  803442:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803448:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80344b:	89 02                	mov    %eax,(%edx)
  80344d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803450:	8a 00                	mov    (%eax),%al
  803452:	0f b6 c0             	movzbl %al,%eax
  803455:	c1 e0 04             	shl    $0x4,%eax
  803458:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80345e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803461:	89 02                	mov    %eax,(%edx)
  803463:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803466:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80346d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803470:	8a 00                	mov    (%eax),%al
  803472:	0f b6 c0             	movzbl %al,%eax
  803475:	89 c2                	mov    %eax,%edx
  803477:	c1 e2 04             	shl    $0x4,%edx
  80347a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803480:	8b 12                	mov    (%edx),%edx
  803482:	42                   	inc    %edx
  803483:	c1 e0 04             	shl    $0x4,%eax
  803486:	05 6c 50 80 00       	add    $0x80506c,%eax
  80348b:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80348d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803490:	8a 00                	mov    (%eax),%al
  803492:	0f b6 c0             	movzbl %al,%eax
  803495:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803498:	0f 8f 02 ff ff ff    	jg     8033a0 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80349e:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a1:	e9 11 02 00 00       	jmp    8036b7 <realloc_block+0x378>
	}
	uint32 check_address=address;
  8034a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034a9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8034ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034af:	8a 00                	mov    (%eax),%al
  8034b1:	0f b6 c0             	movzbl %al,%eax
  8034b4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8034b7:	eb 42                	jmp    8034fb <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8034b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034bc:	ba 01 00 00 00       	mov    $0x1,%edx
  8034c1:	88 c1                	mov    %al,%cl
  8034c3:	d3 e2                	shl    %cl,%edx
  8034c5:	89 d0                	mov    %edx,%eax
  8034c7:	33 45 ec             	xor    -0x14(%ebp),%eax
  8034ca:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8034cd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034d0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8034d3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034d6:	8a 40 01             	mov    0x1(%eax),%al
  8034d9:	3c 01                	cmp    $0x1,%al
  8034db:	75 26                	jne    803503 <realloc_block+0x1c4>
  8034dd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034e0:	8a 00                	mov    (%eax),%al
  8034e2:	0f b6 c0             	movzbl %al,%eax
  8034e5:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8034e8:	75 19                	jne    803503 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8034ea:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034ed:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034f0:	73 06                	jae    8034f8 <realloc_block+0x1b9>
  8034f2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034f5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8034f8:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8034fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034fe:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803501:	7c b6                	jl     8034b9 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803503:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803506:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803509:	0f 85 56 01 00 00    	jne    803665 <realloc_block+0x326>
		check_address=address;
  80350f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803512:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803515:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803518:	8a 00                	mov    (%eax),%al
  80351a:	0f b6 c0             	movzbl %al,%eax
  80351d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803520:	e9 e4 00 00 00       	jmp    803609 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803525:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803528:	ba 01 00 00 00       	mov    $0x1,%edx
  80352d:	88 c1                	mov    %al,%cl
  80352f:	d3 e2                	shl    %cl,%edx
  803531:	89 d0                	mov    %edx,%eax
  803533:	33 45 ec             	xor    -0x14(%ebp),%eax
  803536:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803539:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80353c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80353f:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803543:	75 17                	jne    80355c <realloc_block+0x21d>
  803545:	83 ec 04             	sub    $0x4,%esp
  803548:	68 57 43 80 00       	push   $0x804357
  80354d:	68 c4 00 00 00       	push   $0xc4
  803552:	68 3f 43 80 00       	push   $0x80433f
  803557:	e8 5d 01 00 00       	call   8036b9 <_panic>
  80355c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80355f:	8b 40 02             	mov    0x2(%eax),%eax
  803562:	85 c0                	test   %eax,%eax
  803564:	74 11                	je     803577 <realloc_block+0x238>
  803566:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803569:	8b 40 02             	mov    0x2(%eax),%eax
  80356c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80356f:	8b 52 06             	mov    0x6(%edx),%edx
  803572:	89 50 06             	mov    %edx,0x6(%eax)
  803575:	eb 19                	jmp    803590 <realloc_block+0x251>
  803577:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80357a:	8a 00                	mov    (%eax),%al
  80357c:	0f b6 d0             	movzbl %al,%edx
  80357f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803582:	8b 40 06             	mov    0x6(%eax),%eax
  803585:	c1 e2 04             	shl    $0x4,%edx
  803588:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80358e:	89 02                	mov    %eax,(%edx)
  803590:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803593:	8b 40 06             	mov    0x6(%eax),%eax
  803596:	85 c0                	test   %eax,%eax
  803598:	74 11                	je     8035ab <realloc_block+0x26c>
  80359a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80359d:	8b 40 06             	mov    0x6(%eax),%eax
  8035a0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8035a3:	8b 52 02             	mov    0x2(%edx),%edx
  8035a6:	89 50 02             	mov    %edx,0x2(%eax)
  8035a9:	eb 19                	jmp    8035c4 <realloc_block+0x285>
  8035ab:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035ae:	8a 00                	mov    (%eax),%al
  8035b0:	0f b6 d0             	movzbl %al,%edx
  8035b3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035b6:	8b 40 02             	mov    0x2(%eax),%eax
  8035b9:	c1 e2 04             	shl    $0x4,%edx
  8035bc:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8035c2:	89 02                	mov    %eax,(%edx)
  8035c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035c7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8035ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035d1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035d8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8035db:	8a 00                	mov    (%eax),%al
  8035dd:	0f b6 c0             	movzbl %al,%eax
  8035e0:	89 c2                	mov    %eax,%edx
  8035e2:	c1 e2 04             	shl    $0x4,%edx
  8035e5:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8035eb:	8b 12                	mov    (%edx),%edx
  8035ed:	4a                   	dec    %edx
  8035ee:	c1 e0 04             	shl    $0x4,%eax
  8035f1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8035f6:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8035f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8035fb:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8035fe:	73 06                	jae    803606 <realloc_block+0x2c7>
  803600:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803603:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803606:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803609:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80360c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80360f:	0f 8c 10 ff ff ff    	jl     803525 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803615:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803618:	83 c0 0a             	add    $0xa,%eax
  80361b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80361e:	8b 45 08             	mov    0x8(%ebp),%eax
  803621:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803624:	74 23                	je     803649 <realloc_block+0x30a>
  803626:	83 ec 0c             	sub    $0xc,%esp
  803629:	ff 75 08             	pushl  0x8(%ebp)
  80362c:	e8 09 f6 ff ff       	call   802c3a <get_block_size>
  803631:	83 c4 10             	add    $0x10,%esp
  803634:	83 e8 0a             	sub    $0xa,%eax
  803637:	83 ec 04             	sub    $0x4,%esp
  80363a:	50                   	push   %eax
  80363b:	ff 75 08             	pushl  0x8(%ebp)
  80363e:	ff 75 c0             	pushl  -0x40(%ebp)
  803641:	e8 1b e3 ff ff       	call   801961 <memmove>
  803646:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803649:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80364c:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80364f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803652:	88 c2                	mov    %al,%dl
  803654:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803657:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803659:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80365c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803660:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803663:	eb 52                	jmp    8036b7 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  803665:	83 ec 0c             	sub    $0xc,%esp
  803668:	ff 75 0c             	pushl  0xc(%ebp)
  80366b:	e8 fa f5 ff ff       	call   802c6a <alloc_block>
  803670:	83 c4 10             	add    $0x10,%esp
  803673:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803676:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80367a:	74 36                	je     8036b2 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80367c:	83 ec 0c             	sub    $0xc,%esp
  80367f:	ff 75 08             	pushl  0x8(%ebp)
  803682:	e8 b3 f5 ff ff       	call   802c3a <get_block_size>
  803687:	83 c4 10             	add    $0x10,%esp
  80368a:	83 e8 0a             	sub    $0xa,%eax
  80368d:	83 ec 04             	sub    $0x4,%esp
  803690:	50                   	push   %eax
  803691:	ff 75 08             	pushl  0x8(%ebp)
  803694:	ff 75 b8             	pushl  -0x48(%ebp)
  803697:	e8 4d e2 ff ff       	call   8018e9 <memcpy>
  80369c:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80369f:	83 ec 0c             	sub    $0xc,%esp
  8036a2:	ff 75 08             	pushl  0x8(%ebp)
  8036a5:	e8 76 fa ff ff       	call   803120 <free_block>
  8036aa:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8036ad:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8036b0:	eb 05                	jmp    8036b7 <realloc_block+0x378>
	}
	return NULL;
  8036b2:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8036b7:	c9                   	leave  
  8036b8:	c3                   	ret    

008036b9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8036b9:	55                   	push   %ebp
  8036ba:	89 e5                	mov    %esp,%ebp
  8036bc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8036bf:	8d 45 10             	lea    0x10(%ebp),%eax
  8036c2:	83 c0 04             	add    $0x4,%eax
  8036c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8036c8:	a1 b4 51 a0 00       	mov    0xa051b4,%eax
  8036cd:	85 c0                	test   %eax,%eax
  8036cf:	74 16                	je     8036e7 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8036d1:	a1 b4 51 a0 00       	mov    0xa051b4,%eax
  8036d6:	83 ec 08             	sub    $0x8,%esp
  8036d9:	50                   	push   %eax
  8036da:	68 78 43 80 00       	push   $0x804378
  8036df:	e8 93 d6 ff ff       	call   800d77 <cprintf>
  8036e4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8036e7:	a1 04 50 80 00       	mov    0x805004,%eax
  8036ec:	83 ec 0c             	sub    $0xc,%esp
  8036ef:	ff 75 0c             	pushl  0xc(%ebp)
  8036f2:	ff 75 08             	pushl  0x8(%ebp)
  8036f5:	50                   	push   %eax
  8036f6:	68 80 43 80 00       	push   $0x804380
  8036fb:	6a 74                	push   $0x74
  8036fd:	e8 a2 d6 ff ff       	call   800da4 <cprintf_colored>
  803702:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803705:	8b 45 10             	mov    0x10(%ebp),%eax
  803708:	83 ec 08             	sub    $0x8,%esp
  80370b:	ff 75 f4             	pushl  -0xc(%ebp)
  80370e:	50                   	push   %eax
  80370f:	e8 f4 d5 ff ff       	call   800d08 <vcprintf>
  803714:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803717:	83 ec 08             	sub    $0x8,%esp
  80371a:	6a 00                	push   $0x0
  80371c:	68 a8 43 80 00       	push   $0x8043a8
  803721:	e8 e2 d5 ff ff       	call   800d08 <vcprintf>
  803726:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803729:	e8 5b d5 ff ff       	call   800c89 <exit>

	// should not return here
	while (1) ;
  80372e:	eb fe                	jmp    80372e <_panic+0x75>

00803730 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803730:	55                   	push   %ebp
  803731:	89 e5                	mov    %esp,%ebp
  803733:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803736:	a1 20 50 80 00       	mov    0x805020,%eax
  80373b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803741:	8b 45 0c             	mov    0xc(%ebp),%eax
  803744:	39 c2                	cmp    %eax,%edx
  803746:	74 14                	je     80375c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803748:	83 ec 04             	sub    $0x4,%esp
  80374b:	68 ac 43 80 00       	push   $0x8043ac
  803750:	6a 26                	push   $0x26
  803752:	68 f8 43 80 00       	push   $0x8043f8
  803757:	e8 5d ff ff ff       	call   8036b9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80375c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803763:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80376a:	e9 c5 00 00 00       	jmp    803834 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80376f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803772:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803779:	8b 45 08             	mov    0x8(%ebp),%eax
  80377c:	01 d0                	add    %edx,%eax
  80377e:	8b 00                	mov    (%eax),%eax
  803780:	85 c0                	test   %eax,%eax
  803782:	75 08                	jne    80378c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803784:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803787:	e9 a5 00 00 00       	jmp    803831 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80378c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803793:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80379a:	eb 69                	jmp    803805 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80379c:	a1 20 50 80 00       	mov    0x805020,%eax
  8037a1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8037a7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8037aa:	89 d0                	mov    %edx,%eax
  8037ac:	01 c0                	add    %eax,%eax
  8037ae:	01 d0                	add    %edx,%eax
  8037b0:	c1 e0 03             	shl    $0x3,%eax
  8037b3:	01 c8                	add    %ecx,%eax
  8037b5:	8a 40 04             	mov    0x4(%eax),%al
  8037b8:	84 c0                	test   %al,%al
  8037ba:	75 46                	jne    803802 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8037bc:	a1 20 50 80 00       	mov    0x805020,%eax
  8037c1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8037c7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8037ca:	89 d0                	mov    %edx,%eax
  8037cc:	01 c0                	add    %eax,%eax
  8037ce:	01 d0                	add    %edx,%eax
  8037d0:	c1 e0 03             	shl    $0x3,%eax
  8037d3:	01 c8                	add    %ecx,%eax
  8037d5:	8b 00                	mov    (%eax),%eax
  8037d7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8037da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8037dd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8037e2:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8037e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037e7:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8037ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8037f1:	01 c8                	add    %ecx,%eax
  8037f3:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8037f5:	39 c2                	cmp    %eax,%edx
  8037f7:	75 09                	jne    803802 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8037f9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803800:	eb 15                	jmp    803817 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803802:	ff 45 e8             	incl   -0x18(%ebp)
  803805:	a1 20 50 80 00       	mov    0x805020,%eax
  80380a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803810:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803813:	39 c2                	cmp    %eax,%edx
  803815:	77 85                	ja     80379c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803817:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80381b:	75 14                	jne    803831 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80381d:	83 ec 04             	sub    $0x4,%esp
  803820:	68 04 44 80 00       	push   $0x804404
  803825:	6a 3a                	push   $0x3a
  803827:	68 f8 43 80 00       	push   $0x8043f8
  80382c:	e8 88 fe ff ff       	call   8036b9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803831:	ff 45 f0             	incl   -0x10(%ebp)
  803834:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803837:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80383a:	0f 8c 2f ff ff ff    	jl     80376f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803840:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803847:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80384e:	eb 26                	jmp    803876 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803850:	a1 20 50 80 00       	mov    0x805020,%eax
  803855:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80385b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80385e:	89 d0                	mov    %edx,%eax
  803860:	01 c0                	add    %eax,%eax
  803862:	01 d0                	add    %edx,%eax
  803864:	c1 e0 03             	shl    $0x3,%eax
  803867:	01 c8                	add    %ecx,%eax
  803869:	8a 40 04             	mov    0x4(%eax),%al
  80386c:	3c 01                	cmp    $0x1,%al
  80386e:	75 03                	jne    803873 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803870:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803873:	ff 45 e0             	incl   -0x20(%ebp)
  803876:	a1 20 50 80 00       	mov    0x805020,%eax
  80387b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803881:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803884:	39 c2                	cmp    %eax,%edx
  803886:	77 c8                	ja     803850 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803888:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80388b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80388e:	74 14                	je     8038a4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803890:	83 ec 04             	sub    $0x4,%esp
  803893:	68 58 44 80 00       	push   $0x804458
  803898:	6a 44                	push   $0x44
  80389a:	68 f8 43 80 00       	push   $0x8043f8
  80389f:	e8 15 fe ff ff       	call   8036b9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8038a4:	90                   	nop
  8038a5:	c9                   	leave  
  8038a6:	c3                   	ret    
  8038a7:	90                   	nop

008038a8 <__udivdi3>:
  8038a8:	55                   	push   %ebp
  8038a9:	57                   	push   %edi
  8038aa:	56                   	push   %esi
  8038ab:	53                   	push   %ebx
  8038ac:	83 ec 1c             	sub    $0x1c,%esp
  8038af:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8038b3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8038b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038bb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8038bf:	89 ca                	mov    %ecx,%edx
  8038c1:	89 f8                	mov    %edi,%eax
  8038c3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8038c7:	85 f6                	test   %esi,%esi
  8038c9:	75 2d                	jne    8038f8 <__udivdi3+0x50>
  8038cb:	39 cf                	cmp    %ecx,%edi
  8038cd:	77 65                	ja     803934 <__udivdi3+0x8c>
  8038cf:	89 fd                	mov    %edi,%ebp
  8038d1:	85 ff                	test   %edi,%edi
  8038d3:	75 0b                	jne    8038e0 <__udivdi3+0x38>
  8038d5:	b8 01 00 00 00       	mov    $0x1,%eax
  8038da:	31 d2                	xor    %edx,%edx
  8038dc:	f7 f7                	div    %edi
  8038de:	89 c5                	mov    %eax,%ebp
  8038e0:	31 d2                	xor    %edx,%edx
  8038e2:	89 c8                	mov    %ecx,%eax
  8038e4:	f7 f5                	div    %ebp
  8038e6:	89 c1                	mov    %eax,%ecx
  8038e8:	89 d8                	mov    %ebx,%eax
  8038ea:	f7 f5                	div    %ebp
  8038ec:	89 cf                	mov    %ecx,%edi
  8038ee:	89 fa                	mov    %edi,%edx
  8038f0:	83 c4 1c             	add    $0x1c,%esp
  8038f3:	5b                   	pop    %ebx
  8038f4:	5e                   	pop    %esi
  8038f5:	5f                   	pop    %edi
  8038f6:	5d                   	pop    %ebp
  8038f7:	c3                   	ret    
  8038f8:	39 ce                	cmp    %ecx,%esi
  8038fa:	77 28                	ja     803924 <__udivdi3+0x7c>
  8038fc:	0f bd fe             	bsr    %esi,%edi
  8038ff:	83 f7 1f             	xor    $0x1f,%edi
  803902:	75 40                	jne    803944 <__udivdi3+0x9c>
  803904:	39 ce                	cmp    %ecx,%esi
  803906:	72 0a                	jb     803912 <__udivdi3+0x6a>
  803908:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80390c:	0f 87 9e 00 00 00    	ja     8039b0 <__udivdi3+0x108>
  803912:	b8 01 00 00 00       	mov    $0x1,%eax
  803917:	89 fa                	mov    %edi,%edx
  803919:	83 c4 1c             	add    $0x1c,%esp
  80391c:	5b                   	pop    %ebx
  80391d:	5e                   	pop    %esi
  80391e:	5f                   	pop    %edi
  80391f:	5d                   	pop    %ebp
  803920:	c3                   	ret    
  803921:	8d 76 00             	lea    0x0(%esi),%esi
  803924:	31 ff                	xor    %edi,%edi
  803926:	31 c0                	xor    %eax,%eax
  803928:	89 fa                	mov    %edi,%edx
  80392a:	83 c4 1c             	add    $0x1c,%esp
  80392d:	5b                   	pop    %ebx
  80392e:	5e                   	pop    %esi
  80392f:	5f                   	pop    %edi
  803930:	5d                   	pop    %ebp
  803931:	c3                   	ret    
  803932:	66 90                	xchg   %ax,%ax
  803934:	89 d8                	mov    %ebx,%eax
  803936:	f7 f7                	div    %edi
  803938:	31 ff                	xor    %edi,%edi
  80393a:	89 fa                	mov    %edi,%edx
  80393c:	83 c4 1c             	add    $0x1c,%esp
  80393f:	5b                   	pop    %ebx
  803940:	5e                   	pop    %esi
  803941:	5f                   	pop    %edi
  803942:	5d                   	pop    %ebp
  803943:	c3                   	ret    
  803944:	bd 20 00 00 00       	mov    $0x20,%ebp
  803949:	89 eb                	mov    %ebp,%ebx
  80394b:	29 fb                	sub    %edi,%ebx
  80394d:	89 f9                	mov    %edi,%ecx
  80394f:	d3 e6                	shl    %cl,%esi
  803951:	89 c5                	mov    %eax,%ebp
  803953:	88 d9                	mov    %bl,%cl
  803955:	d3 ed                	shr    %cl,%ebp
  803957:	89 e9                	mov    %ebp,%ecx
  803959:	09 f1                	or     %esi,%ecx
  80395b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80395f:	89 f9                	mov    %edi,%ecx
  803961:	d3 e0                	shl    %cl,%eax
  803963:	89 c5                	mov    %eax,%ebp
  803965:	89 d6                	mov    %edx,%esi
  803967:	88 d9                	mov    %bl,%cl
  803969:	d3 ee                	shr    %cl,%esi
  80396b:	89 f9                	mov    %edi,%ecx
  80396d:	d3 e2                	shl    %cl,%edx
  80396f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803973:	88 d9                	mov    %bl,%cl
  803975:	d3 e8                	shr    %cl,%eax
  803977:	09 c2                	or     %eax,%edx
  803979:	89 d0                	mov    %edx,%eax
  80397b:	89 f2                	mov    %esi,%edx
  80397d:	f7 74 24 0c          	divl   0xc(%esp)
  803981:	89 d6                	mov    %edx,%esi
  803983:	89 c3                	mov    %eax,%ebx
  803985:	f7 e5                	mul    %ebp
  803987:	39 d6                	cmp    %edx,%esi
  803989:	72 19                	jb     8039a4 <__udivdi3+0xfc>
  80398b:	74 0b                	je     803998 <__udivdi3+0xf0>
  80398d:	89 d8                	mov    %ebx,%eax
  80398f:	31 ff                	xor    %edi,%edi
  803991:	e9 58 ff ff ff       	jmp    8038ee <__udivdi3+0x46>
  803996:	66 90                	xchg   %ax,%ax
  803998:	8b 54 24 08          	mov    0x8(%esp),%edx
  80399c:	89 f9                	mov    %edi,%ecx
  80399e:	d3 e2                	shl    %cl,%edx
  8039a0:	39 c2                	cmp    %eax,%edx
  8039a2:	73 e9                	jae    80398d <__udivdi3+0xe5>
  8039a4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8039a7:	31 ff                	xor    %edi,%edi
  8039a9:	e9 40 ff ff ff       	jmp    8038ee <__udivdi3+0x46>
  8039ae:	66 90                	xchg   %ax,%ax
  8039b0:	31 c0                	xor    %eax,%eax
  8039b2:	e9 37 ff ff ff       	jmp    8038ee <__udivdi3+0x46>
  8039b7:	90                   	nop

008039b8 <__umoddi3>:
  8039b8:	55                   	push   %ebp
  8039b9:	57                   	push   %edi
  8039ba:	56                   	push   %esi
  8039bb:	53                   	push   %ebx
  8039bc:	83 ec 1c             	sub    $0x1c,%esp
  8039bf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8039c3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8039c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8039cb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8039cf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8039d3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8039d7:	89 f3                	mov    %esi,%ebx
  8039d9:	89 fa                	mov    %edi,%edx
  8039db:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039df:	89 34 24             	mov    %esi,(%esp)
  8039e2:	85 c0                	test   %eax,%eax
  8039e4:	75 1a                	jne    803a00 <__umoddi3+0x48>
  8039e6:	39 f7                	cmp    %esi,%edi
  8039e8:	0f 86 a2 00 00 00    	jbe    803a90 <__umoddi3+0xd8>
  8039ee:	89 c8                	mov    %ecx,%eax
  8039f0:	89 f2                	mov    %esi,%edx
  8039f2:	f7 f7                	div    %edi
  8039f4:	89 d0                	mov    %edx,%eax
  8039f6:	31 d2                	xor    %edx,%edx
  8039f8:	83 c4 1c             	add    $0x1c,%esp
  8039fb:	5b                   	pop    %ebx
  8039fc:	5e                   	pop    %esi
  8039fd:	5f                   	pop    %edi
  8039fe:	5d                   	pop    %ebp
  8039ff:	c3                   	ret    
  803a00:	39 f0                	cmp    %esi,%eax
  803a02:	0f 87 ac 00 00 00    	ja     803ab4 <__umoddi3+0xfc>
  803a08:	0f bd e8             	bsr    %eax,%ebp
  803a0b:	83 f5 1f             	xor    $0x1f,%ebp
  803a0e:	0f 84 ac 00 00 00    	je     803ac0 <__umoddi3+0x108>
  803a14:	bf 20 00 00 00       	mov    $0x20,%edi
  803a19:	29 ef                	sub    %ebp,%edi
  803a1b:	89 fe                	mov    %edi,%esi
  803a1d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803a21:	89 e9                	mov    %ebp,%ecx
  803a23:	d3 e0                	shl    %cl,%eax
  803a25:	89 d7                	mov    %edx,%edi
  803a27:	89 f1                	mov    %esi,%ecx
  803a29:	d3 ef                	shr    %cl,%edi
  803a2b:	09 c7                	or     %eax,%edi
  803a2d:	89 e9                	mov    %ebp,%ecx
  803a2f:	d3 e2                	shl    %cl,%edx
  803a31:	89 14 24             	mov    %edx,(%esp)
  803a34:	89 d8                	mov    %ebx,%eax
  803a36:	d3 e0                	shl    %cl,%eax
  803a38:	89 c2                	mov    %eax,%edx
  803a3a:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a3e:	d3 e0                	shl    %cl,%eax
  803a40:	89 44 24 04          	mov    %eax,0x4(%esp)
  803a44:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a48:	89 f1                	mov    %esi,%ecx
  803a4a:	d3 e8                	shr    %cl,%eax
  803a4c:	09 d0                	or     %edx,%eax
  803a4e:	d3 eb                	shr    %cl,%ebx
  803a50:	89 da                	mov    %ebx,%edx
  803a52:	f7 f7                	div    %edi
  803a54:	89 d3                	mov    %edx,%ebx
  803a56:	f7 24 24             	mull   (%esp)
  803a59:	89 c6                	mov    %eax,%esi
  803a5b:	89 d1                	mov    %edx,%ecx
  803a5d:	39 d3                	cmp    %edx,%ebx
  803a5f:	0f 82 87 00 00 00    	jb     803aec <__umoddi3+0x134>
  803a65:	0f 84 91 00 00 00    	je     803afc <__umoddi3+0x144>
  803a6b:	8b 54 24 04          	mov    0x4(%esp),%edx
  803a6f:	29 f2                	sub    %esi,%edx
  803a71:	19 cb                	sbb    %ecx,%ebx
  803a73:	89 d8                	mov    %ebx,%eax
  803a75:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803a79:	d3 e0                	shl    %cl,%eax
  803a7b:	89 e9                	mov    %ebp,%ecx
  803a7d:	d3 ea                	shr    %cl,%edx
  803a7f:	09 d0                	or     %edx,%eax
  803a81:	89 e9                	mov    %ebp,%ecx
  803a83:	d3 eb                	shr    %cl,%ebx
  803a85:	89 da                	mov    %ebx,%edx
  803a87:	83 c4 1c             	add    $0x1c,%esp
  803a8a:	5b                   	pop    %ebx
  803a8b:	5e                   	pop    %esi
  803a8c:	5f                   	pop    %edi
  803a8d:	5d                   	pop    %ebp
  803a8e:	c3                   	ret    
  803a8f:	90                   	nop
  803a90:	89 fd                	mov    %edi,%ebp
  803a92:	85 ff                	test   %edi,%edi
  803a94:	75 0b                	jne    803aa1 <__umoddi3+0xe9>
  803a96:	b8 01 00 00 00       	mov    $0x1,%eax
  803a9b:	31 d2                	xor    %edx,%edx
  803a9d:	f7 f7                	div    %edi
  803a9f:	89 c5                	mov    %eax,%ebp
  803aa1:	89 f0                	mov    %esi,%eax
  803aa3:	31 d2                	xor    %edx,%edx
  803aa5:	f7 f5                	div    %ebp
  803aa7:	89 c8                	mov    %ecx,%eax
  803aa9:	f7 f5                	div    %ebp
  803aab:	89 d0                	mov    %edx,%eax
  803aad:	e9 44 ff ff ff       	jmp    8039f6 <__umoddi3+0x3e>
  803ab2:	66 90                	xchg   %ax,%ax
  803ab4:	89 c8                	mov    %ecx,%eax
  803ab6:	89 f2                	mov    %esi,%edx
  803ab8:	83 c4 1c             	add    $0x1c,%esp
  803abb:	5b                   	pop    %ebx
  803abc:	5e                   	pop    %esi
  803abd:	5f                   	pop    %edi
  803abe:	5d                   	pop    %ebp
  803abf:	c3                   	ret    
  803ac0:	3b 04 24             	cmp    (%esp),%eax
  803ac3:	72 06                	jb     803acb <__umoddi3+0x113>
  803ac5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803ac9:	77 0f                	ja     803ada <__umoddi3+0x122>
  803acb:	89 f2                	mov    %esi,%edx
  803acd:	29 f9                	sub    %edi,%ecx
  803acf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803ad3:	89 14 24             	mov    %edx,(%esp)
  803ad6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803ada:	8b 44 24 04          	mov    0x4(%esp),%eax
  803ade:	8b 14 24             	mov    (%esp),%edx
  803ae1:	83 c4 1c             	add    $0x1c,%esp
  803ae4:	5b                   	pop    %ebx
  803ae5:	5e                   	pop    %esi
  803ae6:	5f                   	pop    %edi
  803ae7:	5d                   	pop    %ebp
  803ae8:	c3                   	ret    
  803ae9:	8d 76 00             	lea    0x0(%esi),%esi
  803aec:	2b 04 24             	sub    (%esp),%eax
  803aef:	19 fa                	sbb    %edi,%edx
  803af1:	89 d1                	mov    %edx,%ecx
  803af3:	89 c6                	mov    %eax,%esi
  803af5:	e9 71 ff ff ff       	jmp    803a6b <__umoddi3+0xb3>
  803afa:	66 90                	xchg   %ax,%ax
  803afc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803b00:	72 ea                	jb     803aec <__umoddi3+0x134>
  803b02:	89 d9                	mov    %ebx,%ecx
  803b04:	e9 62 ff ff ff       	jmp    803a6b <__umoddi3+0xb3>
