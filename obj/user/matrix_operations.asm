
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
  80005e:	e8 e9 26 00 00       	call   80274c <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 00 3c 80 00       	push   $0x803c00
  80006b:	e8 07 0d 00 00       	call   800d77 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 04 3c 80 00       	push   $0x803c04
  80007b:	e8 f7 0c 00 00       	call   800d77 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 28 3c 80 00       	push   $0x803c28
  80008b:	e8 e7 0c 00 00       	call   800d77 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 04 3c 80 00       	push   $0x803c04
  80009b:	e8 d7 0c 00 00       	call   800d77 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 00 3c 80 00       	push   $0x803c00
  8000ab:	e8 c7 0c 00 00       	call   800d77 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 4c 3c 80 00       	push   $0x803c4c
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
  8000e6:	68 6c 3c 80 00       	push   $0x803c6c
  8000eb:	e8 87 0c 00 00       	call   800d77 <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 8e 3c 80 00       	push   $0x803c8e
  8000fb:	e8 77 0c 00 00       	call   800d77 <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 9c 3c 80 00       	push   $0x803c9c
  80010b:	e8 67 0c 00 00       	call   800d77 <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 aa 3c 80 00       	push   $0x803caa
  80011b:	e8 57 0c 00 00       	call   800d77 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 ba 3c 80 00       	push   $0x803cba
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
  80017a:	68 c4 3c 80 00       	push   $0x803cc4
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
  8001a0:	e8 c1 25 00 00       	call   802766 <sys_unlock_cons>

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
  8002d2:	e8 75 24 00 00       	call   80274c <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 e8 3c 80 00       	push   $0x803ce8
  8002df:	e8 93 0a 00 00       	call   800d77 <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 06 3d 80 00       	push   $0x803d06
  8002ef:	e8 83 0a 00 00       	call   800d77 <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 1d 3d 80 00       	push   $0x803d1d
  8002ff:	e8 73 0a 00 00       	call   800d77 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 34 3d 80 00       	push   $0x803d34
  80030f:	e8 63 0a 00 00       	call   800d77 <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 ba 3c 80 00       	push   $0x803cba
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
  80035e:	e8 03 24 00 00       	call   802766 <sys_unlock_cons>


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
  8003df:	e8 68 23 00 00       	call   80274c <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 4b 3d 80 00       	push   $0x803d4b
  8003ec:	e8 86 09 00 00       	call   800d77 <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 6d 23 00 00       	call   802766 <sys_unlock_cons>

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
  800417:	e8 9f 1e 00 00       	call   8022bb <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 82 1e 00 00       	call   8022bb <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 65 1e 00 00       	call   8022bb <free>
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
  80046a:	e8 4c 1e 00 00       	call   8022bb <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 3e 1e 00 00       	call   8022bb <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 30 1e 00 00       	call   8022bb <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 b9 22 00 00       	call   80274c <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 64 3d 80 00       	push   $0x803d64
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
  8004c8:	e8 99 22 00 00       	call   802766 <sys_unlock_cons>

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
  800931:	68 82 3d 80 00       	push   $0x803d82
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
  80094c:	68 89 3d 80 00       	push   $0x803d89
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
  8009a2:	68 8d 3d 80 00       	push   $0x803d8d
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
  8009bd:	68 89 3d 80 00       	push   $0x803d89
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
  8009ec:	e8 a3 1e 00 00       	call   802894 <sys_cputc>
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
  8009fd:	e8 31 1d 00 00       	call   802733 <sys_cgetc>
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
  800a26:	e8 99 1f 00 00       	call   8029c4 <sys_getenvindex>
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
  800a97:	bb 13 3f 80 00       	mov    $0x803f13,%ebx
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
  800acf:	e8 f0 20 00 00       	call   802bc4 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 70 1c 00 00       	call   80274c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 b0 3d 80 00       	push   $0x803db0
  800ae4:	e8 8e 02 00 00       	call   800d77 <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 ea 20 00 00       	call   802be2 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb 77 3f 80 00       	mov    $0x803f77,%ebx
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
  800b2e:	e8 91 20 00 00       	call   802bc4 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 d8 3d 80 00       	push   $0x803dd8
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
  800b66:	68 fc 3d 80 00       	push   $0x803dfc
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
  800b97:	68 28 3e 80 00       	push   $0x803e28
  800b9c:	e8 d6 01 00 00       	call   800d77 <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 85 3e 80 00       	push   $0x803e85
  800bb8:	e8 ba 01 00 00       	call   800d77 <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 9e 3e 80 00       	push   $0x803e9e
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
  800bf2:	68 ba 3e 80 00       	push   $0x803eba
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
  800c0b:	68 c9 3e 80 00       	push   $0x803ec9
  800c10:	e8 62 01 00 00       	call   800d77 <cprintf>
  800c15:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c18:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c23:	83 ec 08             	sub    $0x8,%esp
  800c26:	50                   	push   %eax
  800c27:	68 d0 3e 80 00       	push   $0x803ed0
  800c2c:	e8 46 01 00 00       	call   800d77 <cprintf>
  800c31:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c34:	a1 20 50 80 00       	mov    0x805020,%eax
  800c39:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800c3f:	83 ec 08             	sub    $0x8,%esp
  800c42:	50                   	push   %eax
  800c43:	68 f0 3e 80 00       	push   $0x803ef0
  800c48:	e8 2a 01 00 00       	call   800d77 <cprintf>
  800c4d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c50:	83 ec 0c             	sub    $0xc,%esp
  800c53:	68 b0 3d 80 00       	push   $0x803db0
  800c58:	e8 1a 01 00 00       	call   800d77 <cprintf>
  800c5d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c60:	e8 01 1b 00 00       	call   802766 <sys_unlock_cons>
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
  800c7e:	e8 0d 1d 00 00       	call   802990 <sys_destroy_env>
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
  800c8f:	e8 62 1d 00 00       	call   8029f6 <sys_exit_env>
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
  800ce2:	e8 21 1a 00 00       	call   802708 <sys_cputs>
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
  800d60:	e8 a3 19 00 00       	call   802708 <sys_cputs>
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
  800def:	e8 58 19 00 00       	call   80274c <sys_lock_cons>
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
  800e0f:	e8 52 19 00 00       	call   802766 <sys_unlock_cons>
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
  800e59:	e8 3a 2b 00 00       	call   803998 <__udivdi3>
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
  800ea9:	e8 fa 2b 00 00       	call   803aa8 <__umoddi3>
  800eae:	83 c4 10             	add    $0x10,%esp
  800eb1:	05 f4 41 80 00       	add    $0x8041f4,%eax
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
  801004:	8b 04 85 18 42 80 00 	mov    0x804218(,%eax,4),%eax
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
  8010e5:	8b 34 9d 60 40 80 00 	mov    0x804060(,%ebx,4),%esi
  8010ec:	85 f6                	test   %esi,%esi
  8010ee:	75 19                	jne    801109 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f0:	53                   	push   %ebx
  8010f1:	68 05 42 80 00       	push   $0x804205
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
  80110a:	68 0e 42 80 00       	push   $0x80420e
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
  801137:	be 11 42 80 00       	mov    $0x804211,%esi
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
  801462:	68 88 43 80 00       	push   $0x804388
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
  8014a4:	68 8b 43 80 00       	push   $0x80438b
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
  801555:	e8 f2 11 00 00       	call   80274c <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80155a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155e:	74 13                	je     801573 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801560:	83 ec 08             	sub    $0x8,%esp
  801563:	ff 75 08             	pushl  0x8(%ebp)
  801566:	68 88 43 80 00       	push   $0x804388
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
  8015a8:	68 8b 43 80 00       	push   $0x80438b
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
  801650:	e8 11 11 00 00       	call   802766 <sys_unlock_cons>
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
  801e73:	e8 d8 0d 00 00       	call   802c50 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e78:	e8 82 0c 00 00       	call   802aff <sys_get_uheap_strategy>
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
  801ed8:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801edf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ee4:	74 1d                	je     801f03 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee9:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ef0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ef3:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801efa:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801f01:	eb 0f                	jmp    801f12 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801f03:	8b 45 08             	mov    0x8(%ebp),%eax
  801f06:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f0d:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801f12:	8b 45 08             	mov    0x8(%ebp),%eax
  801f15:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f1c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f21:	74 1d                	je     801f40 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f30:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801f37:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801f3e:	eb 0f                	jmp    801f4f <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f4a:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f52:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801f59:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f60:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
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
  801f77:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f7e:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f85:	75 1a                	jne    801fa1 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f87:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f90:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9a:	a3 08 50 80 00       	mov    %eax,0x805008
  801f9f:	eb 21                	jmp    801fc2 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa4:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801fab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fae:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fbb:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801fc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc5:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fcc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801fd1:	74 16                	je     801fe9 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe0:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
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
  80202e:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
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
  802055:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  80205c:	00 00 00 00 
	free(va);
  802060:	83 ec 0c             	sub    $0xc,%esp
  802063:	ff 75 08             	pushl  0x8(%ebp)
  802066:	e8 50 02 00 00       	call   8022bb <free>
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
  802087:	e9 2d 02 00 00       	jmp    8022b9 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80208c:	8b 45 08             	mov    0x8(%ebp),%eax
  80208f:	83 c0 0a             	add    $0xa,%eax
  802092:	3d 00 08 00 00       	cmp    $0x800,%eax
  802097:	77 13                	ja     8020ac <malloc+0x3b>
  802099:	83 ec 0c             	sub    $0xc,%esp
  80209c:	ff 75 08             	pushl  0x8(%ebp)
  80209f:	e8 66 0c 00 00       	call   802d0a <alloc_block>
  8020a4:	83 c4 10             	add    $0x10,%esp
  8020a7:	e9 0d 02 00 00       	jmp    8022b9 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8020ac:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8020b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8020b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b9:	01 d0                	add    %edx,%eax
  8020bb:	48                   	dec    %eax
  8020bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8020bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c2:	ba 00 00 00 00       	mov    $0x0,%edx
  8020c7:	f7 75 ec             	divl   -0x14(%ebp)
  8020ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020cd:	29 d0                	sub    %edx,%eax
  8020cf:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8020d2:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8020d9:	76 0a                	jbe    8020e5 <malloc+0x74>
  8020db:	b8 00 00 00 00       	mov    $0x0,%eax
  8020e0:	e9 d4 01 00 00       	jmp    8022b9 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8020e5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020ec:	a1 08 50 80 00       	mov    0x805008,%eax
  8020f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020f4:	eb 4b                	jmp    802141 <malloc+0xd0>
	{
		if(usz[cur] == size){
  8020f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802100:	3b 45 08             	cmp    0x8(%ebp),%eax
  802103:	75 08                	jne    80210d <malloc+0x9c>
			mx = cur;
  802105:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802108:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80210b:	eb 3d                	jmp    80214a <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80210d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802114:	74 18                	je     80212e <malloc+0xbd>
  802116:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802119:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80212a:	39 c2                	cmp    %eax,%edx
  80212c:	73 06                	jae    802134 <malloc+0xc3>
  80212e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802131:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802134:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802137:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80213e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802141:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802148:	75 ac                	jne    8020f6 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80214a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802151:	0f 84 a3 00 00 00    	je     8021fa <malloc+0x189>
  802157:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802161:	3b 45 08             	cmp    0x8(%ebp),%eax
  802164:	0f 86 90 00 00 00    	jbe    8021fa <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  80216a:	83 ec 0c             	sub    $0xc,%esp
  80216d:	ff 75 f0             	pushl  -0x10(%ebp)
  802170:	e8 4d fd ff ff       	call   801ec2 <ugetaddr>
  802175:	83 c4 10             	add    $0x10,%esp
  802178:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80217b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802185:	2b 45 08             	sub    0x8(%ebp),%eax
  802188:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80218b:	8b 45 08             	mov    0x8(%ebp),%eax
  80218e:	c1 e8 0c             	shr    $0xc,%eax
  802191:	89 c2                	mov    %eax,%edx
  802193:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802196:	01 d0                	add    %edx,%eax
  802198:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80219b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80219e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8021a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8021a8:	83 ec 0c             	sub    $0xc,%esp
  8021ab:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ae:	e8 1f fd ff ff       	call   801ed2 <uremgap>
  8021b3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8021bc:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  8021c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021c6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021c9:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  8021d0:	83 ec 08             	sub    $0x8,%esp
  8021d3:	ff 75 dc             	pushl  -0x24(%ebp)
  8021d6:	ff 75 d8             	pushl  -0x28(%ebp)
  8021d9:	e8 90 fd ff ff       	call   801f6e <uaddgap>
  8021de:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021e1:	83 ec 08             	sub    $0x8,%esp
  8021e4:	ff 75 08             	pushl  0x8(%ebp)
  8021e7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021ea:	e8 45 0a 00 00       	call   802c34 <sys_allocate_user_mem>
  8021ef:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021f5:	e9 bf 00 00 00       	jmp    8022b9 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021fa:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802201:	74 51                	je     802254 <malloc+0x1e3>
  802203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802206:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80220d:	3b 45 08             	cmp    0x8(%ebp),%eax
  802210:	75 42                	jne    802254 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  802212:	83 ec 0c             	sub    $0xc,%esp
  802215:	ff 75 f0             	pushl  -0x10(%ebp)
  802218:	e8 a5 fc ff ff       	call   801ec2 <ugetaddr>
  80221d:	83 c4 10             	add    $0x10,%esp
  802220:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802223:	83 ec 0c             	sub    $0xc,%esp
  802226:	ff 75 f0             	pushl  -0x10(%ebp)
  802229:	e8 a4 fc ff ff       	call   801ed2 <uremgap>
  80222e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802231:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802234:	8b 55 08             	mov    0x8(%ebp),%edx
  802237:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80223e:	83 ec 08             	sub    $0x8,%esp
  802241:	ff 75 08             	pushl  0x8(%ebp)
  802244:	ff 75 d4             	pushl  -0x2c(%ebp)
  802247:	e8 e8 09 00 00       	call   802c34 <sys_allocate_user_mem>
  80224c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80224f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802252:	eb 65                	jmp    8022b9 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802254:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802259:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80225e:	29 c2                	sub    %eax,%edx
  802260:	89 d0                	mov    %edx,%eax
  802262:	3b 45 08             	cmp    0x8(%ebp),%eax
  802265:	73 07                	jae    80226e <malloc+0x1fd>
  802267:	b8 00 00 00 00       	mov    $0x0,%eax
  80226c:	eb 4b                	jmp    8022b9 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  80226e:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802273:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802276:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802279:	83 ec 0c             	sub    $0xc,%esp
  80227c:	50                   	push   %eax
  80227d:	e8 21 fc ff ff       	call   801ea3 <ugetindex>
  802282:	83 c4 10             	add    $0x10,%esp
  802285:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802288:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80228b:	8b 55 08             	mov    0x8(%ebp),%edx
  80228e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  802295:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  80229b:	8b 45 08             	mov    0x8(%ebp),%eax
  80229e:	01 d0                	add    %edx,%eax
  8022a0:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8022a5:	83 ec 08             	sub    $0x8,%esp
  8022a8:	ff 75 08             	pushl  0x8(%ebp)
  8022ab:	ff 75 d0             	pushl  -0x30(%ebp)
  8022ae:	e8 81 09 00 00       	call   802c34 <sys_allocate_user_mem>
  8022b3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8022b6:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8022b9:	c9                   	leave  
  8022ba:	c3                   	ret    

008022bb <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8022bb:	55                   	push   %ebp
  8022bc:	89 e5                	mov    %esp,%ebp
  8022be:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8022c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ca:	85 c0                	test   %eax,%eax
  8022cc:	0f 89 fd 01 00 00    	jns    8024cf <free+0x214>
  8022d2:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022d7:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022da:	0f 83 ef 01 00 00    	jae    8024cf <free+0x214>
  8022e0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022e4:	0f 84 e5 01 00 00    	je     8024cf <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ed:	50                   	push   %eax
  8022ee:	e8 b0 fb ff ff       	call   801ea3 <ugetindex>
  8022f3:	83 c4 04             	add    $0x4,%esp
  8022f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022fc:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802303:	85 c0                	test   %eax,%eax
  802305:	74 13                	je     80231a <free+0x5f>
		free_block(virtual_address);
  802307:	83 ec 0c             	sub    $0xc,%esp
  80230a:	ff 75 08             	pushl  0x8(%ebp)
  80230d:	e8 ae 0e 00 00       	call   8031c0 <free_block>
  802312:	83 c4 10             	add    $0x10,%esp
		return;
  802315:	e9 b9 01 00 00       	jmp    8024d3 <free+0x218>
	}
	uint32 size = usz[index];
  80231a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80231d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802324:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802327:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80232a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80232d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802334:	a1 08 50 80 00       	mov    0x805008,%eax
  802339:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80233c:	eb 1b                	jmp    802359 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80233e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802341:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802344:	73 1e                	jae    802364 <free+0xa9>
  802346:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802349:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80234c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80234f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802356:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802359:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802360:	75 dc                	jne    80233e <free+0x83>
  802362:	eb 01                	jmp    802365 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802364:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802365:	83 ec 08             	sub    $0x8,%esp
  802368:	ff 75 e0             	pushl  -0x20(%ebp)
  80236b:	ff 75 f0             	pushl  -0x10(%ebp)
  80236e:	e8 fb fb ff ff       	call   801f6e <uaddgap>
  802373:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802376:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802379:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802380:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802383:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802386:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80238d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802390:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802397:	74 55                	je     8023ee <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802399:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023a3:	c1 e8 0c             	shr    $0xc,%eax
  8023a6:	89 c2                	mov    %eax,%edx
  8023a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ab:	01 d0                	add    %edx,%eax
  8023ad:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8023b0:	75 3c                	jne    8023ee <free+0x133>
			usz[cur] += usz[nxt];
  8023b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b5:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8023bc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023bf:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023c6:	01 c2                	add    %eax,%edx
  8023c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cb:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8023d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023d5:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8023dc:	00 00 00 00 
			uremgap(nxt);
  8023e0:	83 ec 0c             	sub    $0xc,%esp
  8023e3:	ff 75 dc             	pushl  -0x24(%ebp)
  8023e6:	e8 e7 fa ff ff       	call   801ed2 <uremgap>
  8023eb:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023ee:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023f5:	74 5b                	je     802452 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023fa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802401:	c1 e8 0c             	shr    $0xc,%eax
  802404:	89 c2                	mov    %eax,%edx
  802406:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802409:	01 d0                	add    %edx,%eax
  80240b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80240e:	75 42                	jne    802452 <free+0x197>
			usz[prv] += usz[cur];
  802410:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802413:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  80241a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80241d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802424:	01 c2                	add    %eax,%edx
  802426:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802429:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802430:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802433:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  80243a:	00 00 00 00 
			uremgap(cur);
  80243e:	83 ec 0c             	sub    $0xc,%esp
  802441:	ff 75 e0             	pushl  -0x20(%ebp)
  802444:	e8 89 fa ff ff       	call   801ed2 <uremgap>
  802449:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80244c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80244f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802452:	83 ec 08             	sub    $0x8,%esp
  802455:	ff 75 e4             	pushl  -0x1c(%ebp)
  802458:	ff 75 ec             	pushl  -0x14(%ebp)
  80245b:	e8 b8 07 00 00       	call   802c18 <sys_free_user_mem>
  802460:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802463:	eb 5c                	jmp    8024c1 <free+0x206>
		uint32 tmp = ULastGap;
  802465:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80246a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80246d:	83 ec 0c             	sub    $0xc,%esp
  802470:	ff 75 d4             	pushl  -0x2c(%ebp)
  802473:	e8 4a fa ff ff       	call   801ec2 <ugetaddr>
  802478:	83 c4 10             	add    $0x10,%esp
  80247b:	89 c2                	mov    %eax,%edx
  80247d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802480:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802487:	01 c2                	add    %eax,%edx
  802489:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80248e:	39 c2                	cmp    %eax,%edx
  802490:	75 40                	jne    8024d2 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802492:	83 ec 0c             	sub    $0xc,%esp
  802495:	ff 75 d4             	pushl  -0x2c(%ebp)
  802498:	e8 25 fa ff ff       	call   801ec2 <ugetaddr>
  80249d:	83 c4 10             	add    $0x10,%esp
  8024a0:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8024a5:	83 ec 0c             	sub    $0xc,%esp
  8024a8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024ab:	e8 22 fa ff ff       	call   801ed2 <uremgap>
  8024b0:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8024b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024b6:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8024bd:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8024c1:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024c6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8024cb:	75 98                	jne    802465 <free+0x1aa>
  8024cd:	eb 04                	jmp    8024d3 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8024cf:	90                   	nop
  8024d0:	eb 01                	jmp    8024d3 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024d2:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8024d3:	c9                   	leave  
  8024d4:	c3                   	ret    

008024d5 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8024d5:	55                   	push   %ebp
  8024d6:	89 e5                	mov    %esp,%ebp
  8024d8:	83 ec 38             	sub    $0x38,%esp
  8024db:	8b 45 10             	mov    0x10(%ebp),%eax
  8024de:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024e1:	e8 7e f9 ff ff       	call   801e64 <uheap_init>
	if (size == 0) return NULL ;
  8024e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024ea:	75 0a                	jne    8024f6 <smalloc+0x21>
  8024ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8024f1:	e9 93 00 00 00       	jmp    802589 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024f6:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802500:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802503:	01 d0                	add    %edx,%eax
  802505:	48                   	dec    %eax
  802506:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802509:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80250c:	ba 00 00 00 00       	mov    $0x0,%edx
  802511:	f7 75 f4             	divl   -0xc(%ebp)
  802514:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802517:	29 d0                	sub    %edx,%eax
  802519:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80251c:	83 ec 0c             	sub    $0xc,%esp
  80251f:	ff 75 ec             	pushl  -0x14(%ebp)
  802522:	e8 4a fb ff ff       	call   802071 <malloc>
  802527:	83 c4 10             	add    $0x10,%esp
  80252a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80252d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802531:	75 07                	jne    80253a <smalloc+0x65>
  802533:	b8 00 00 00 00       	mov    $0x0,%eax
  802538:	eb 4f                	jmp    802589 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80253a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80253e:	ff 75 e8             	pushl  -0x18(%ebp)
  802541:	50                   	push   %eax
  802542:	ff 75 0c             	pushl  0xc(%ebp)
  802545:	ff 75 08             	pushl  0x8(%ebp)
  802548:	e8 87 03 00 00       	call   8028d4 <sys_create_shared_object>
  80254d:	83 c4 10             	add    $0x10,%esp
  802550:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802553:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802557:	7f 15                	jg     80256e <smalloc+0x99>
		free(va);
  802559:	83 ec 0c             	sub    $0xc,%esp
  80255c:	ff 75 e8             	pushl  -0x18(%ebp)
  80255f:	e8 57 fd ff ff       	call   8022bb <free>
  802564:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802567:	b8 00 00 00 00       	mov    $0x0,%eax
  80256c:	eb 1b                	jmp    802589 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  80256e:	83 ec 0c             	sub    $0xc,%esp
  802571:	ff 75 e8             	pushl  -0x18(%ebp)
  802574:	e8 2a f9 ff ff       	call   801ea3 <ugetindex>
  802579:	83 c4 10             	add    $0x10,%esp
  80257c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80257f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802586:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802589:	c9                   	leave  
  80258a:	c3                   	ret    

0080258b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80258b:	55                   	push   %ebp
  80258c:	89 e5                	mov    %esp,%ebp
  80258e:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802591:	e8 ce f8 ff ff       	call   801e64 <uheap_init>
	//==============================================================
	int size = 0;
  802596:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80259d:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a0:	83 ec 04             	sub    $0x4,%esp
  8025a3:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8025a6:	52                   	push   %edx
  8025a7:	ff 75 0c             	pushl  0xc(%ebp)
  8025aa:	50                   	push   %eax
  8025ab:	e8 4e 03 00 00       	call   8028fe <sys_get_share_info>
  8025b0:	83 c4 10             	add    $0x10,%esp
  8025b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8025b6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8025ba:	7f 0a                	jg     8025c6 <sget+0x3b>
  8025bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8025c1:	e9 91 00 00 00       	jmp    802657 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8025c6:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8025cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d0:	89 c2                	mov    %eax,%edx
  8025d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025d5:	01 d0                	add    %edx,%eax
  8025d7:	48                   	dec    %eax
  8025d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025de:	ba 00 00 00 00       	mov    $0x0,%edx
  8025e3:	f7 75 f0             	divl   -0x10(%ebp)
  8025e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e9:	29 d0                	sub    %edx,%eax
  8025eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025f1:	83 ec 0c             	sub    $0xc,%esp
  8025f4:	50                   	push   %eax
  8025f5:	e8 77 fa ff ff       	call   802071 <malloc>
  8025fa:	83 c4 10             	add    $0x10,%esp
  8025fd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802600:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802604:	75 07                	jne    80260d <sget+0x82>
  802606:	b8 00 00 00 00       	mov    $0x0,%eax
  80260b:	eb 4a                	jmp    802657 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80260d:	83 ec 08             	sub    $0x8,%esp
  802610:	ff 75 e8             	pushl  -0x18(%ebp)
  802613:	ff 75 f4             	pushl  -0xc(%ebp)
  802616:	e8 01 03 00 00       	call   80291c <sys_get_shared_object>
  80261b:	83 c4 10             	add    $0x10,%esp
  80261e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802621:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802625:	74 15                	je     80263c <sget+0xb1>
		free(va);
  802627:	83 ec 0c             	sub    $0xc,%esp
  80262a:	ff 75 e8             	pushl  -0x18(%ebp)
  80262d:	e8 89 fc ff ff       	call   8022bb <free>
  802632:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802635:	b8 00 00 00 00       	mov    $0x0,%eax
  80263a:	eb 1b                	jmp    802657 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80263c:	83 ec 0c             	sub    $0xc,%esp
  80263f:	ff 75 e8             	pushl  -0x18(%ebp)
  802642:	e8 5c f8 ff ff       	call   801ea3 <ugetindex>
  802647:	83 c4 10             	add    $0x10,%esp
  80264a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80264d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802654:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802657:	c9                   	leave  
  802658:	c3                   	ret    

00802659 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802659:	55                   	push   %ebp
  80265a:	89 e5                	mov    %esp,%ebp
  80265c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  80265f:	8b 45 08             	mov    0x8(%ebp),%eax
  802662:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802665:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802668:	85 c0                	test   %eax,%eax
  80266a:	79 6b                	jns    8026d7 <sfree+0x7e>
  80266c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802671:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802674:	73 61                	jae    8026d7 <sfree+0x7e>
  802676:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802679:	25 ff 0f 00 00       	and    $0xfff,%eax
  80267e:	85 c0                	test   %eax,%eax
  802680:	75 55                	jne    8026d7 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802682:	ff 75 08             	pushl  0x8(%ebp)
  802685:	e8 19 f8 ff ff       	call   801ea3 <ugetindex>
  80268a:	83 c4 04             	add    $0x4,%esp
  80268d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802690:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802693:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80269a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  80269d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8026a1:	74 37                	je     8026da <sfree+0x81>
  8026a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a6:	83 ec 08             	sub    $0x8,%esp
  8026a9:	ff 75 08             	pushl  0x8(%ebp)
  8026ac:	50                   	push   %eax
  8026ad:	e8 87 02 00 00       	call   802939 <sys_delete_shared_object>
  8026b2:	83 c4 10             	add    $0x10,%esp
  8026b5:	85 c0                	test   %eax,%eax
  8026b7:	75 21                	jne    8026da <sfree+0x81>
	Shared_ID[i]=0;
  8026b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026bc:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8026c3:	00 00 00 00 
	free(virtual_address);
  8026c7:	83 ec 0c             	sub    $0xc,%esp
  8026ca:	ff 75 08             	pushl  0x8(%ebp)
  8026cd:	e8 e9 fb ff ff       	call   8022bb <free>
  8026d2:	83 c4 10             	add    $0x10,%esp
  8026d5:	eb 04                	jmp    8026db <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8026d7:	90                   	nop
  8026d8:	eb 01                	jmp    8026db <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026da:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8026db:	c9                   	leave  
  8026dc:	c3                   	ret    

008026dd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8026dd:	55                   	push   %ebp
  8026de:	89 e5                	mov    %esp,%ebp
  8026e0:	57                   	push   %edi
  8026e1:	56                   	push   %esi
  8026e2:	53                   	push   %ebx
  8026e3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8026e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026ef:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026f2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8026f5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8026f8:	cd 30                	int    $0x30
  8026fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8026fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802700:	83 c4 10             	add    $0x10,%esp
  802703:	5b                   	pop    %ebx
  802704:	5e                   	pop    %esi
  802705:	5f                   	pop    %edi
  802706:	5d                   	pop    %ebp
  802707:	c3                   	ret    

00802708 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802708:	55                   	push   %ebp
  802709:	89 e5                	mov    %esp,%ebp
  80270b:	83 ec 04             	sub    $0x4,%esp
  80270e:	8b 45 10             	mov    0x10(%ebp),%eax
  802711:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802714:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802717:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80271b:	8b 45 08             	mov    0x8(%ebp),%eax
  80271e:	6a 00                	push   $0x0
  802720:	51                   	push   %ecx
  802721:	52                   	push   %edx
  802722:	ff 75 0c             	pushl  0xc(%ebp)
  802725:	50                   	push   %eax
  802726:	6a 00                	push   $0x0
  802728:	e8 b0 ff ff ff       	call   8026dd <syscall>
  80272d:	83 c4 18             	add    $0x18,%esp
}
  802730:	90                   	nop
  802731:	c9                   	leave  
  802732:	c3                   	ret    

00802733 <sys_cgetc>:

int
sys_cgetc(void)
{
  802733:	55                   	push   %ebp
  802734:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 02                	push   $0x2
  802742:	e8 96 ff ff ff       	call   8026dd <syscall>
  802747:	83 c4 18             	add    $0x18,%esp
}
  80274a:	c9                   	leave  
  80274b:	c3                   	ret    

0080274c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80274c:	55                   	push   %ebp
  80274d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80274f:	6a 00                	push   $0x0
  802751:	6a 00                	push   $0x0
  802753:	6a 00                	push   $0x0
  802755:	6a 00                	push   $0x0
  802757:	6a 00                	push   $0x0
  802759:	6a 03                	push   $0x3
  80275b:	e8 7d ff ff ff       	call   8026dd <syscall>
  802760:	83 c4 18             	add    $0x18,%esp
}
  802763:	90                   	nop
  802764:	c9                   	leave  
  802765:	c3                   	ret    

00802766 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802766:	55                   	push   %ebp
  802767:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 04                	push   $0x4
  802775:	e8 63 ff ff ff       	call   8026dd <syscall>
  80277a:	83 c4 18             	add    $0x18,%esp
}
  80277d:	90                   	nop
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802783:	8b 55 0c             	mov    0xc(%ebp),%edx
  802786:	8b 45 08             	mov    0x8(%ebp),%eax
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	52                   	push   %edx
  802790:	50                   	push   %eax
  802791:	6a 08                	push   $0x8
  802793:	e8 45 ff ff ff       	call   8026dd <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
}
  80279b:	c9                   	leave  
  80279c:	c3                   	ret    

0080279d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80279d:	55                   	push   %ebp
  80279e:	89 e5                	mov    %esp,%ebp
  8027a0:	56                   	push   %esi
  8027a1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8027a2:	8b 75 18             	mov    0x18(%ebp),%esi
  8027a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b1:	56                   	push   %esi
  8027b2:	53                   	push   %ebx
  8027b3:	51                   	push   %ecx
  8027b4:	52                   	push   %edx
  8027b5:	50                   	push   %eax
  8027b6:	6a 09                	push   $0x9
  8027b8:	e8 20 ff ff ff       	call   8026dd <syscall>
  8027bd:	83 c4 18             	add    $0x18,%esp
}
  8027c0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027c3:	5b                   	pop    %ebx
  8027c4:	5e                   	pop    %esi
  8027c5:	5d                   	pop    %ebp
  8027c6:	c3                   	ret    

008027c7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8027ca:	6a 00                	push   $0x0
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	ff 75 08             	pushl  0x8(%ebp)
  8027d5:	6a 0a                	push   $0xa
  8027d7:	e8 01 ff ff ff       	call   8026dd <syscall>
  8027dc:	83 c4 18             	add    $0x18,%esp
}
  8027df:	c9                   	leave  
  8027e0:	c3                   	ret    

008027e1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8027e1:	55                   	push   %ebp
  8027e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	ff 75 0c             	pushl  0xc(%ebp)
  8027ed:	ff 75 08             	pushl  0x8(%ebp)
  8027f0:	6a 0b                	push   $0xb
  8027f2:	e8 e6 fe ff ff       	call   8026dd <syscall>
  8027f7:	83 c4 18             	add    $0x18,%esp
}
  8027fa:	c9                   	leave  
  8027fb:	c3                   	ret    

008027fc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8027fc:	55                   	push   %ebp
  8027fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 0c                	push   $0xc
  80280b:	e8 cd fe ff ff       	call   8026dd <syscall>
  802810:	83 c4 18             	add    $0x18,%esp
}
  802813:	c9                   	leave  
  802814:	c3                   	ret    

00802815 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802815:	55                   	push   %ebp
  802816:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	6a 00                	push   $0x0
  802820:	6a 00                	push   $0x0
  802822:	6a 0d                	push   $0xd
  802824:	e8 b4 fe ff ff       	call   8026dd <syscall>
  802829:	83 c4 18             	add    $0x18,%esp
}
  80282c:	c9                   	leave  
  80282d:	c3                   	ret    

0080282e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80282e:	55                   	push   %ebp
  80282f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	6a 00                	push   $0x0
  802839:	6a 00                	push   $0x0
  80283b:	6a 0e                	push   $0xe
  80283d:	e8 9b fe ff ff       	call   8026dd <syscall>
  802842:	83 c4 18             	add    $0x18,%esp
}
  802845:	c9                   	leave  
  802846:	c3                   	ret    

00802847 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802847:	55                   	push   %ebp
  802848:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 0f                	push   $0xf
  802856:	e8 82 fe ff ff       	call   8026dd <syscall>
  80285b:	83 c4 18             	add    $0x18,%esp
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	ff 75 08             	pushl  0x8(%ebp)
  80286e:	6a 10                	push   $0x10
  802870:	e8 68 fe ff ff       	call   8026dd <syscall>
  802875:	83 c4 18             	add    $0x18,%esp
}
  802878:	c9                   	leave  
  802879:	c3                   	ret    

0080287a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80287a:	55                   	push   %ebp
  80287b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	6a 11                	push   $0x11
  802889:	e8 4f fe ff ff       	call   8026dd <syscall>
  80288e:	83 c4 18             	add    $0x18,%esp
}
  802891:	90                   	nop
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <sys_cputc>:

void
sys_cputc(const char c)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
  802897:	83 ec 04             	sub    $0x4,%esp
  80289a:	8b 45 08             	mov    0x8(%ebp),%eax
  80289d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8028a0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028a4:	6a 00                	push   $0x0
  8028a6:	6a 00                	push   $0x0
  8028a8:	6a 00                	push   $0x0
  8028aa:	6a 00                	push   $0x0
  8028ac:	50                   	push   %eax
  8028ad:	6a 01                	push   $0x1
  8028af:	e8 29 fe ff ff       	call   8026dd <syscall>
  8028b4:	83 c4 18             	add    $0x18,%esp
}
  8028b7:	90                   	nop
  8028b8:	c9                   	leave  
  8028b9:	c3                   	ret    

008028ba <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8028ba:	55                   	push   %ebp
  8028bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8028bd:	6a 00                	push   $0x0
  8028bf:	6a 00                	push   $0x0
  8028c1:	6a 00                	push   $0x0
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 14                	push   $0x14
  8028c9:	e8 0f fe ff ff       	call   8026dd <syscall>
  8028ce:	83 c4 18             	add    $0x18,%esp
}
  8028d1:	90                   	nop
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
  8028d7:	83 ec 04             	sub    $0x4,%esp
  8028da:	8b 45 10             	mov    0x10(%ebp),%eax
  8028dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8028e0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028e3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ea:	6a 00                	push   $0x0
  8028ec:	51                   	push   %ecx
  8028ed:	52                   	push   %edx
  8028ee:	ff 75 0c             	pushl  0xc(%ebp)
  8028f1:	50                   	push   %eax
  8028f2:	6a 15                	push   $0x15
  8028f4:	e8 e4 fd ff ff       	call   8026dd <syscall>
  8028f9:	83 c4 18             	add    $0x18,%esp
}
  8028fc:	c9                   	leave  
  8028fd:	c3                   	ret    

008028fe <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8028fe:	55                   	push   %ebp
  8028ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802901:	8b 55 10             	mov    0x10(%ebp),%edx
  802904:	8b 45 0c             	mov    0xc(%ebp),%eax
  802907:	6a 00                	push   $0x0
  802909:	6a 00                	push   $0x0
  80290b:	52                   	push   %edx
  80290c:	50                   	push   %eax
  80290d:	ff 75 08             	pushl  0x8(%ebp)
  802910:	6a 16                	push   $0x16
  802912:	e8 c6 fd ff ff       	call   8026dd <syscall>
  802917:	83 c4 18             	add    $0x18,%esp
}
  80291a:	c9                   	leave  
  80291b:	c3                   	ret    

0080291c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80291c:	55                   	push   %ebp
  80291d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80291f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802922:	8b 45 08             	mov    0x8(%ebp),%eax
  802925:	6a 00                	push   $0x0
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	52                   	push   %edx
  80292c:	50                   	push   %eax
  80292d:	6a 17                	push   $0x17
  80292f:	e8 a9 fd ff ff       	call   8026dd <syscall>
  802934:	83 c4 18             	add    $0x18,%esp
}
  802937:	c9                   	leave  
  802938:	c3                   	ret    

00802939 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802939:	55                   	push   %ebp
  80293a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80293c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80293f:	8b 45 08             	mov    0x8(%ebp),%eax
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	52                   	push   %edx
  802949:	50                   	push   %eax
  80294a:	6a 18                	push   $0x18
  80294c:	e8 8c fd ff ff       	call   8026dd <syscall>
  802951:	83 c4 18             	add    $0x18,%esp
}
  802954:	c9                   	leave  
  802955:	c3                   	ret    

00802956 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802956:	55                   	push   %ebp
  802957:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802959:	8b 45 08             	mov    0x8(%ebp),%eax
  80295c:	6a 00                	push   $0x0
  80295e:	ff 75 14             	pushl  0x14(%ebp)
  802961:	ff 75 10             	pushl  0x10(%ebp)
  802964:	ff 75 0c             	pushl  0xc(%ebp)
  802967:	50                   	push   %eax
  802968:	6a 19                	push   $0x19
  80296a:	e8 6e fd ff ff       	call   8026dd <syscall>
  80296f:	83 c4 18             	add    $0x18,%esp
}
  802972:	c9                   	leave  
  802973:	c3                   	ret    

00802974 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802974:	55                   	push   %ebp
  802975:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	6a 00                	push   $0x0
  802982:	50                   	push   %eax
  802983:	6a 1a                	push   $0x1a
  802985:	e8 53 fd ff ff       	call   8026dd <syscall>
  80298a:	83 c4 18             	add    $0x18,%esp
}
  80298d:	90                   	nop
  80298e:	c9                   	leave  
  80298f:	c3                   	ret    

00802990 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802990:	55                   	push   %ebp
  802991:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802993:	8b 45 08             	mov    0x8(%ebp),%eax
  802996:	6a 00                	push   $0x0
  802998:	6a 00                	push   $0x0
  80299a:	6a 00                	push   $0x0
  80299c:	6a 00                	push   $0x0
  80299e:	50                   	push   %eax
  80299f:	6a 1b                	push   $0x1b
  8029a1:	e8 37 fd ff ff       	call   8026dd <syscall>
  8029a6:	83 c4 18             	add    $0x18,%esp
}
  8029a9:	c9                   	leave  
  8029aa:	c3                   	ret    

008029ab <sys_getenvid>:

int32 sys_getenvid(void)
{
  8029ab:	55                   	push   %ebp
  8029ac:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	6a 00                	push   $0x0
  8029b4:	6a 00                	push   $0x0
  8029b6:	6a 00                	push   $0x0
  8029b8:	6a 05                	push   $0x5
  8029ba:	e8 1e fd ff ff       	call   8026dd <syscall>
  8029bf:	83 c4 18             	add    $0x18,%esp
}
  8029c2:	c9                   	leave  
  8029c3:	c3                   	ret    

008029c4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8029c4:	55                   	push   %ebp
  8029c5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	6a 00                	push   $0x0
  8029cd:	6a 00                	push   $0x0
  8029cf:	6a 00                	push   $0x0
  8029d1:	6a 06                	push   $0x6
  8029d3:	e8 05 fd ff ff       	call   8026dd <syscall>
  8029d8:	83 c4 18             	add    $0x18,%esp
}
  8029db:	c9                   	leave  
  8029dc:	c3                   	ret    

008029dd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8029dd:	55                   	push   %ebp
  8029de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8029e0:	6a 00                	push   $0x0
  8029e2:	6a 00                	push   $0x0
  8029e4:	6a 00                	push   $0x0
  8029e6:	6a 00                	push   $0x0
  8029e8:	6a 00                	push   $0x0
  8029ea:	6a 07                	push   $0x7
  8029ec:	e8 ec fc ff ff       	call   8026dd <syscall>
  8029f1:	83 c4 18             	add    $0x18,%esp
}
  8029f4:	c9                   	leave  
  8029f5:	c3                   	ret    

008029f6 <sys_exit_env>:


void sys_exit_env(void)
{
  8029f6:	55                   	push   %ebp
  8029f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8029f9:	6a 00                	push   $0x0
  8029fb:	6a 00                	push   $0x0
  8029fd:	6a 00                	push   $0x0
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	6a 1c                	push   $0x1c
  802a05:	e8 d3 fc ff ff       	call   8026dd <syscall>
  802a0a:	83 c4 18             	add    $0x18,%esp
}
  802a0d:	90                   	nop
  802a0e:	c9                   	leave  
  802a0f:	c3                   	ret    

00802a10 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802a10:	55                   	push   %ebp
  802a11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	ff 75 10             	pushl  0x10(%ebp)
  802a1a:	ff 75 0c             	pushl  0xc(%ebp)
  802a1d:	ff 75 08             	pushl  0x8(%ebp)
  802a20:	6a 13                	push   $0x13
  802a22:	e8 b6 fc ff ff       	call   8026dd <syscall>
  802a27:	83 c4 18             	add    $0x18,%esp
	return ;
  802a2a:	90                   	nop
}
  802a2b:	c9                   	leave  
  802a2c:	c3                   	ret    

00802a2d <sys_rcr2>:
uint32 sys_rcr2()
{
  802a2d:	55                   	push   %ebp
  802a2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802a30:	6a 00                	push   $0x0
  802a32:	6a 00                	push   $0x0
  802a34:	6a 00                	push   $0x0
  802a36:	6a 00                	push   $0x0
  802a38:	6a 00                	push   $0x0
  802a3a:	6a 1e                	push   $0x1e
  802a3c:	e8 9c fc ff ff       	call   8026dd <syscall>
  802a41:	83 c4 18             	add    $0x18,%esp
}
  802a44:	c9                   	leave  
  802a45:	c3                   	ret    

00802a46 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802a46:	55                   	push   %ebp
  802a47:	89 e5                	mov    %esp,%ebp
  802a49:	83 ec 04             	sub    $0x4,%esp
  802a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802a52:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802a56:	6a 00                	push   $0x0
  802a58:	6a 00                	push   $0x0
  802a5a:	6a 00                	push   $0x0
  802a5c:	6a 00                	push   $0x0
  802a5e:	50                   	push   %eax
  802a5f:	6a 1f                	push   $0x1f
  802a61:	e8 77 fc ff ff       	call   8026dd <syscall>
  802a66:	83 c4 18             	add    $0x18,%esp
	return ;
  802a69:	90                   	nop
}
  802a6a:	c9                   	leave  
  802a6b:	c3                   	ret    

00802a6c <rsttst>:
void rsttst()
{
  802a6c:	55                   	push   %ebp
  802a6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802a6f:	6a 00                	push   $0x0
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	6a 00                	push   $0x0
  802a77:	6a 00                	push   $0x0
  802a79:	6a 21                	push   $0x21
  802a7b:	e8 5d fc ff ff       	call   8026dd <syscall>
  802a80:	83 c4 18             	add    $0x18,%esp
	return ;
  802a83:	90                   	nop
}
  802a84:	c9                   	leave  
  802a85:	c3                   	ret    

00802a86 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a86:	55                   	push   %ebp
  802a87:	89 e5                	mov    %esp,%ebp
  802a89:	83 ec 04             	sub    $0x4,%esp
  802a8c:	8b 45 14             	mov    0x14(%ebp),%eax
  802a8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802a92:	8b 55 18             	mov    0x18(%ebp),%edx
  802a95:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a99:	52                   	push   %edx
  802a9a:	50                   	push   %eax
  802a9b:	ff 75 10             	pushl  0x10(%ebp)
  802a9e:	ff 75 0c             	pushl  0xc(%ebp)
  802aa1:	ff 75 08             	pushl  0x8(%ebp)
  802aa4:	6a 20                	push   $0x20
  802aa6:	e8 32 fc ff ff       	call   8026dd <syscall>
  802aab:	83 c4 18             	add    $0x18,%esp
	return ;
  802aae:	90                   	nop
}
  802aaf:	c9                   	leave  
  802ab0:	c3                   	ret    

00802ab1 <chktst>:
void chktst(uint32 n)
{
  802ab1:	55                   	push   %ebp
  802ab2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802ab4:	6a 00                	push   $0x0
  802ab6:	6a 00                	push   $0x0
  802ab8:	6a 00                	push   $0x0
  802aba:	6a 00                	push   $0x0
  802abc:	ff 75 08             	pushl  0x8(%ebp)
  802abf:	6a 22                	push   $0x22
  802ac1:	e8 17 fc ff ff       	call   8026dd <syscall>
  802ac6:	83 c4 18             	add    $0x18,%esp
	return ;
  802ac9:	90                   	nop
}
  802aca:	c9                   	leave  
  802acb:	c3                   	ret    

00802acc <inctst>:

void inctst()
{
  802acc:	55                   	push   %ebp
  802acd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802acf:	6a 00                	push   $0x0
  802ad1:	6a 00                	push   $0x0
  802ad3:	6a 00                	push   $0x0
  802ad5:	6a 00                	push   $0x0
  802ad7:	6a 00                	push   $0x0
  802ad9:	6a 23                	push   $0x23
  802adb:	e8 fd fb ff ff       	call   8026dd <syscall>
  802ae0:	83 c4 18             	add    $0x18,%esp
	return ;
  802ae3:	90                   	nop
}
  802ae4:	c9                   	leave  
  802ae5:	c3                   	ret    

00802ae6 <gettst>:
uint32 gettst()
{
  802ae6:	55                   	push   %ebp
  802ae7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 00                	push   $0x0
  802aed:	6a 00                	push   $0x0
  802aef:	6a 00                	push   $0x0
  802af1:	6a 00                	push   $0x0
  802af3:	6a 24                	push   $0x24
  802af5:	e8 e3 fb ff ff       	call   8026dd <syscall>
  802afa:	83 c4 18             	add    $0x18,%esp
}
  802afd:	c9                   	leave  
  802afe:	c3                   	ret    

00802aff <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802aff:	55                   	push   %ebp
  802b00:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802b02:	6a 00                	push   $0x0
  802b04:	6a 00                	push   $0x0
  802b06:	6a 00                	push   $0x0
  802b08:	6a 00                	push   $0x0
  802b0a:	6a 00                	push   $0x0
  802b0c:	6a 25                	push   $0x25
  802b0e:	e8 ca fb ff ff       	call   8026dd <syscall>
  802b13:	83 c4 18             	add    $0x18,%esp
  802b16:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802b1b:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802b20:	c9                   	leave  
  802b21:	c3                   	ret    

00802b22 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802b22:	55                   	push   %ebp
  802b23:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802b25:	8b 45 08             	mov    0x8(%ebp),%eax
  802b28:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 00                	push   $0x0
  802b31:	6a 00                	push   $0x0
  802b33:	6a 00                	push   $0x0
  802b35:	ff 75 08             	pushl  0x8(%ebp)
  802b38:	6a 26                	push   $0x26
  802b3a:	e8 9e fb ff ff       	call   8026dd <syscall>
  802b3f:	83 c4 18             	add    $0x18,%esp
	return ;
  802b42:	90                   	nop
}
  802b43:	c9                   	leave  
  802b44:	c3                   	ret    

00802b45 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802b45:	55                   	push   %ebp
  802b46:	89 e5                	mov    %esp,%ebp
  802b48:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802b49:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b4c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b52:	8b 45 08             	mov    0x8(%ebp),%eax
  802b55:	6a 00                	push   $0x0
  802b57:	53                   	push   %ebx
  802b58:	51                   	push   %ecx
  802b59:	52                   	push   %edx
  802b5a:	50                   	push   %eax
  802b5b:	6a 27                	push   $0x27
  802b5d:	e8 7b fb ff ff       	call   8026dd <syscall>
  802b62:	83 c4 18             	add    $0x18,%esp
}
  802b65:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802b68:	c9                   	leave  
  802b69:	c3                   	ret    

00802b6a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802b6a:	55                   	push   %ebp
  802b6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802b6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b70:	8b 45 08             	mov    0x8(%ebp),%eax
  802b73:	6a 00                	push   $0x0
  802b75:	6a 00                	push   $0x0
  802b77:	6a 00                	push   $0x0
  802b79:	52                   	push   %edx
  802b7a:	50                   	push   %eax
  802b7b:	6a 28                	push   $0x28
  802b7d:	e8 5b fb ff ff       	call   8026dd <syscall>
  802b82:	83 c4 18             	add    $0x18,%esp
}
  802b85:	c9                   	leave  
  802b86:	c3                   	ret    

00802b87 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b87:	55                   	push   %ebp
  802b88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802b8a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802b8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b90:	8b 45 08             	mov    0x8(%ebp),%eax
  802b93:	6a 00                	push   $0x0
  802b95:	51                   	push   %ecx
  802b96:	ff 75 10             	pushl  0x10(%ebp)
  802b99:	52                   	push   %edx
  802b9a:	50                   	push   %eax
  802b9b:	6a 29                	push   $0x29
  802b9d:	e8 3b fb ff ff       	call   8026dd <syscall>
  802ba2:	83 c4 18             	add    $0x18,%esp
}
  802ba5:	c9                   	leave  
  802ba6:	c3                   	ret    

00802ba7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802ba7:	55                   	push   %ebp
  802ba8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802baa:	6a 00                	push   $0x0
  802bac:	6a 00                	push   $0x0
  802bae:	ff 75 10             	pushl  0x10(%ebp)
  802bb1:	ff 75 0c             	pushl  0xc(%ebp)
  802bb4:	ff 75 08             	pushl  0x8(%ebp)
  802bb7:	6a 12                	push   $0x12
  802bb9:	e8 1f fb ff ff       	call   8026dd <syscall>
  802bbe:	83 c4 18             	add    $0x18,%esp
	return ;
  802bc1:	90                   	nop
}
  802bc2:	c9                   	leave  
  802bc3:	c3                   	ret    

00802bc4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802bc4:	55                   	push   %ebp
  802bc5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802bc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bca:	8b 45 08             	mov    0x8(%ebp),%eax
  802bcd:	6a 00                	push   $0x0
  802bcf:	6a 00                	push   $0x0
  802bd1:	6a 00                	push   $0x0
  802bd3:	52                   	push   %edx
  802bd4:	50                   	push   %eax
  802bd5:	6a 2a                	push   $0x2a
  802bd7:	e8 01 fb ff ff       	call   8026dd <syscall>
  802bdc:	83 c4 18             	add    $0x18,%esp
	return;
  802bdf:	90                   	nop
}
  802be0:	c9                   	leave  
  802be1:	c3                   	ret    

00802be2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802be2:	55                   	push   %ebp
  802be3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802be5:	6a 00                	push   $0x0
  802be7:	6a 00                	push   $0x0
  802be9:	6a 00                	push   $0x0
  802beb:	6a 00                	push   $0x0
  802bed:	6a 00                	push   $0x0
  802bef:	6a 2b                	push   $0x2b
  802bf1:	e8 e7 fa ff ff       	call   8026dd <syscall>
  802bf6:	83 c4 18             	add    $0x18,%esp
}
  802bf9:	c9                   	leave  
  802bfa:	c3                   	ret    

00802bfb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802bfb:	55                   	push   %ebp
  802bfc:	89 e5                	mov    %esp,%ebp
  802bfe:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802c01:	83 ec 04             	sub    $0x4,%esp
  802c04:	68 9b 43 80 00       	push   $0x80439b
  802c09:	68 0a 01 00 00       	push   $0x10a
  802c0e:	68 ab 43 80 00       	push   $0x8043ab
  802c13:	e8 8f 0b 00 00       	call   8037a7 <_panic>

00802c18 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802c18:	55                   	push   %ebp
  802c19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802c1b:	6a 00                	push   $0x0
  802c1d:	6a 00                	push   $0x0
  802c1f:	6a 00                	push   $0x0
  802c21:	ff 75 0c             	pushl  0xc(%ebp)
  802c24:	ff 75 08             	pushl  0x8(%ebp)
  802c27:	6a 33                	push   $0x33
  802c29:	e8 af fa ff ff       	call   8026dd <syscall>
  802c2e:	83 c4 18             	add    $0x18,%esp
	return;
  802c31:	90                   	nop
}
  802c32:	c9                   	leave  
  802c33:	c3                   	ret    

00802c34 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802c34:	55                   	push   %ebp
  802c35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802c37:	6a 00                	push   $0x0
  802c39:	6a 00                	push   $0x0
  802c3b:	6a 00                	push   $0x0
  802c3d:	ff 75 0c             	pushl  0xc(%ebp)
  802c40:	ff 75 08             	pushl  0x8(%ebp)
  802c43:	6a 34                	push   $0x34
  802c45:	e8 93 fa ff ff       	call   8026dd <syscall>
  802c4a:	83 c4 18             	add    $0x18,%esp
	return ;
  802c4d:	90                   	nop
}
  802c4e:	c9                   	leave  
  802c4f:	c3                   	ret    

00802c50 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802c50:	55                   	push   %ebp
  802c51:	89 e5                	mov    %esp,%ebp
  802c53:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c56:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802c5d:	eb 36                	jmp    802c95 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802c5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c62:	c1 e0 04             	shl    $0x4,%eax
  802c65:	05 60 50 80 00       	add    $0x805060,%eax
  802c6a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c70:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c73:	c1 e0 04             	shl    $0x4,%eax
  802c76:	05 64 50 80 00       	add    $0x805064,%eax
  802c7b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c84:	c1 e0 04             	shl    $0x4,%eax
  802c87:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c8c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c92:	ff 45 fc             	incl   -0x4(%ebp)
  802c95:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802c99:	7e c4                	jle    802c5f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802c9b:	90                   	nop
  802c9c:	c9                   	leave  
  802c9d:	c3                   	ret    

00802c9e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802c9e:	55                   	push   %ebp
  802c9f:	89 e5                	mov    %esp,%ebp
  802ca1:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ca4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802cab:	eb 24                	jmp    802cd1 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802cad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb0:	c1 e0 04             	shl    $0x4,%eax
  802cb3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cb8:	8b 00                	mov    (%eax),%eax
  802cba:	83 ec 04             	sub    $0x4,%esp
  802cbd:	50                   	push   %eax
  802cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  802cc1:	68 bc 43 80 00       	push   $0x8043bc
  802cc6:	e8 ac e0 ff ff       	call   800d77 <cprintf>
  802ccb:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802cce:	ff 45 f4             	incl   -0xc(%ebp)
  802cd1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802cd5:	7e d6                	jle    802cad <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802cd7:	90                   	nop
  802cd8:	c9                   	leave  
  802cd9:	c3                   	ret    

00802cda <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802cda:	55                   	push   %ebp
  802cdb:	89 e5                	mov    %esp,%ebp
  802cdd:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce3:	83 e8 0a             	sub    $0xa,%eax
  802ce6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802ce9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cec:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802cef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cf2:	8a 00                	mov    (%eax),%al
  802cf4:	0f b6 c0             	movzbl %al,%eax
  802cf7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802cfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cfd:	ba 01 00 00 00       	mov    $0x1,%edx
  802d02:	88 c1                	mov    %al,%cl
  802d04:	d3 e2                	shl    %cl,%edx
  802d06:	89 d0                	mov    %edx,%eax

}
  802d08:	c9                   	leave  
  802d09:	c3                   	ret    

00802d0a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802d0a:	55                   	push   %ebp
  802d0b:	89 e5                	mov    %esp,%ebp
  802d0d:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802d10:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d14:	75 0a                	jne    802d20 <alloc_block+0x16>
  802d16:	b8 00 00 00 00       	mov    $0x0,%eax
  802d1b:	e9 9e 04 00 00       	jmp    8031be <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802d20:	8b 45 08             	mov    0x8(%ebp),%eax
  802d23:	83 c0 0a             	add    $0xa,%eax
  802d26:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d29:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802d30:	eb 1e                	jmp    802d50 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802d32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d35:	ba 01 00 00 00       	mov    $0x1,%edx
  802d3a:	88 c1                	mov    %al,%cl
  802d3c:	d3 e2                	shl    %cl,%edx
  802d3e:	89 d0                	mov    %edx,%eax
  802d40:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802d43:	72 08                	jb     802d4d <alloc_block+0x43>
			level=i;
  802d45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d48:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802d4b:	eb 09                	jmp    802d56 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d4d:	ff 45 f0             	incl   -0x10(%ebp)
  802d50:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802d54:	7e dc                	jle    802d32 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802d56:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d60:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802d63:	eb 23                	jmp    802d88 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802d65:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d68:	c1 e0 04             	shl    $0x4,%eax
  802d6b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d70:	8b 00                	mov    (%eax),%eax
  802d72:	85 c0                	test   %eax,%eax
  802d74:	74 0f                	je     802d85 <alloc_block+0x7b>
			found = 1;
  802d76:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802d7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d80:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802d83:	eb 09                	jmp    802d8e <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d85:	ff 45 e4             	incl   -0x1c(%ebp)
  802d88:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802d8c:	7e d7                	jle    802d65 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802d8e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802d92:	0f 85 4e 03 00 00    	jne    8030e6 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802d98:	e8 57 f2 ff ff       	call   801ff4 <create_buddy_space>
  802d9d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802da0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802da4:	75 0a                	jne    802db0 <alloc_block+0xa6>
  802da6:	b8 00 00 00 00       	mov    $0x0,%eax
  802dab:	e9 0e 04 00 00       	jmp    8031be <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802db0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802db3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802db6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802db9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802dbc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802dbf:	05 00 08 00 00       	add    $0x800,%eax
  802dc4:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802dc7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dca:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802dcd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802dd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd7:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802dda:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ddd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802de1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802de4:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802de7:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802deb:	75 14                	jne    802e01 <alloc_block+0xf7>
  802ded:	83 ec 04             	sub    $0x4,%esp
  802df0:	68 cc 43 80 00       	push   $0x8043cc
  802df5:	6a 5a                	push   $0x5a
  802df7:	68 ef 43 80 00       	push   $0x8043ef
  802dfc:	e8 a6 09 00 00       	call   8037a7 <_panic>
  802e01:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e07:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e0a:	89 50 02             	mov    %edx,0x2(%eax)
  802e0d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e10:	8b 40 02             	mov    0x2(%eax),%eax
  802e13:	85 c0                	test   %eax,%eax
  802e15:	74 0d                	je     802e24 <alloc_block+0x11a>
  802e17:	a1 10 51 80 00       	mov    0x805110,%eax
  802e1c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802e1f:	89 50 06             	mov    %edx,0x6(%eax)
  802e22:	eb 08                	jmp    802e2c <alloc_block+0x122>
  802e24:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e27:	a3 14 51 80 00       	mov    %eax,0x805114
  802e2c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e2f:	a3 10 51 80 00       	mov    %eax,0x805110
  802e34:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e37:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e3e:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e43:	40                   	inc    %eax
  802e44:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802e49:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e4d:	75 14                	jne    802e63 <alloc_block+0x159>
  802e4f:	83 ec 04             	sub    $0x4,%esp
  802e52:	68 cc 43 80 00       	push   $0x8043cc
  802e57:	6a 5b                	push   $0x5b
  802e59:	68 ef 43 80 00       	push   $0x8043ef
  802e5e:	e8 44 09 00 00       	call   8037a7 <_panic>
  802e63:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e69:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e6c:	89 50 02             	mov    %edx,0x2(%eax)
  802e6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e72:	8b 40 02             	mov    0x2(%eax),%eax
  802e75:	85 c0                	test   %eax,%eax
  802e77:	74 0d                	je     802e86 <alloc_block+0x17c>
  802e79:	a1 10 51 80 00       	mov    0x805110,%eax
  802e7e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e81:	89 50 06             	mov    %edx,0x6(%eax)
  802e84:	eb 08                	jmp    802e8e <alloc_block+0x184>
  802e86:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e89:	a3 14 51 80 00       	mov    %eax,0x805114
  802e8e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e91:	a3 10 51 80 00       	mov    %eax,0x805110
  802e96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e99:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea0:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ea5:	40                   	inc    %eax
  802ea6:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802eab:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802eb2:	e9 2f 02 00 00       	jmp    8030e6 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802eb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eba:	c1 e0 04             	shl    $0x4,%eax
  802ebd:	05 60 50 80 00       	add    $0x805060,%eax
  802ec2:	8b 00                	mov    (%eax),%eax
  802ec4:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802ec7:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ecb:	75 14                	jne    802ee1 <alloc_block+0x1d7>
  802ecd:	83 ec 04             	sub    $0x4,%esp
  802ed0:	68 07 44 80 00       	push   $0x804407
  802ed5:	6a 62                	push   $0x62
  802ed7:	68 ef 43 80 00       	push   $0x8043ef
  802edc:	e8 c6 08 00 00       	call   8037a7 <_panic>
  802ee1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee4:	8b 40 02             	mov    0x2(%eax),%eax
  802ee7:	85 c0                	test   %eax,%eax
  802ee9:	74 11                	je     802efc <alloc_block+0x1f2>
  802eeb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eee:	8b 40 02             	mov    0x2(%eax),%eax
  802ef1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ef4:	8b 52 06             	mov    0x6(%edx),%edx
  802ef7:	89 50 06             	mov    %edx,0x6(%eax)
  802efa:	eb 14                	jmp    802f10 <alloc_block+0x206>
  802efc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eff:	8b 40 06             	mov    0x6(%eax),%eax
  802f02:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f05:	c1 e2 04             	shl    $0x4,%edx
  802f08:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f0e:	89 02                	mov    %eax,(%edx)
  802f10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f13:	8b 40 06             	mov    0x6(%eax),%eax
  802f16:	85 c0                	test   %eax,%eax
  802f18:	74 11                	je     802f2b <alloc_block+0x221>
  802f1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f1d:	8b 40 06             	mov    0x6(%eax),%eax
  802f20:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f23:	8b 52 02             	mov    0x2(%edx),%edx
  802f26:	89 50 02             	mov    %edx,0x2(%eax)
  802f29:	eb 14                	jmp    802f3f <alloc_block+0x235>
  802f2b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f2e:	8b 40 02             	mov    0x2(%eax),%eax
  802f31:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f34:	c1 e2 04             	shl    $0x4,%edx
  802f37:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f3d:	89 02                	mov    %eax,(%edx)
  802f3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f42:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f4c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f56:	c1 e0 04             	shl    $0x4,%eax
  802f59:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f5e:	8b 00                	mov    (%eax),%eax
  802f60:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f66:	c1 e0 04             	shl    $0x4,%eax
  802f69:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f6e:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802f70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f73:	48                   	dec    %eax
  802f74:	ba 01 00 00 00       	mov    $0x1,%edx
  802f79:	88 c1                	mov    %al,%cl
  802f7b:	d3 e2                	shl    %cl,%edx
  802f7d:	89 d0                	mov    %edx,%eax
  802f7f:	89 c2                	mov    %eax,%edx
  802f81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f84:	31 d0                	xor    %edx,%eax
  802f86:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802f89:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f8c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802f8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f92:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f95:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f98:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802f9a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f9d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802fa1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fa4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802fa8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fab:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fb1:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802fb3:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802fb7:	75 14                	jne    802fcd <alloc_block+0x2c3>
  802fb9:	83 ec 04             	sub    $0x4,%esp
  802fbc:	68 cc 43 80 00       	push   $0x8043cc
  802fc1:	6a 69                	push   $0x69
  802fc3:	68 ef 43 80 00       	push   $0x8043ef
  802fc8:	e8 da 07 00 00       	call   8037a7 <_panic>
  802fcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fd0:	48                   	dec    %eax
  802fd1:	c1 e0 04             	shl    $0x4,%eax
  802fd4:	05 60 50 80 00       	add    $0x805060,%eax
  802fd9:	8b 10                	mov    (%eax),%edx
  802fdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fde:	89 50 02             	mov    %edx,0x2(%eax)
  802fe1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fe4:	8b 40 02             	mov    0x2(%eax),%eax
  802fe7:	85 c0                	test   %eax,%eax
  802fe9:	74 16                	je     803001 <alloc_block+0x2f7>
  802feb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fee:	48                   	dec    %eax
  802fef:	c1 e0 04             	shl    $0x4,%eax
  802ff2:	05 60 50 80 00       	add    $0x805060,%eax
  802ff7:	8b 00                	mov    (%eax),%eax
  802ff9:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802ffc:	89 50 06             	mov    %edx,0x6(%eax)
  802fff:	eb 12                	jmp    803013 <alloc_block+0x309>
  803001:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803004:	48                   	dec    %eax
  803005:	c1 e0 04             	shl    $0x4,%eax
  803008:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80300e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803011:	89 02                	mov    %eax,(%edx)
  803013:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803016:	48                   	dec    %eax
  803017:	c1 e0 04             	shl    $0x4,%eax
  80301a:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803020:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803023:	89 02                	mov    %eax,(%edx)
  803025:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803028:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80302f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803032:	48                   	dec    %eax
  803033:	89 c2                	mov    %eax,%edx
  803035:	c1 e2 04             	shl    $0x4,%edx
  803038:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80303e:	8b 12                	mov    (%edx),%edx
  803040:	42                   	inc    %edx
  803041:	c1 e0 04             	shl    $0x4,%eax
  803044:	05 6c 50 80 00       	add    $0x80506c,%eax
  803049:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80304b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80304f:	75 14                	jne    803065 <alloc_block+0x35b>
  803051:	83 ec 04             	sub    $0x4,%esp
  803054:	68 cc 43 80 00       	push   $0x8043cc
  803059:	6a 6a                	push   $0x6a
  80305b:	68 ef 43 80 00       	push   $0x8043ef
  803060:	e8 42 07 00 00       	call   8037a7 <_panic>
  803065:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803068:	48                   	dec    %eax
  803069:	c1 e0 04             	shl    $0x4,%eax
  80306c:	05 60 50 80 00       	add    $0x805060,%eax
  803071:	8b 10                	mov    (%eax),%edx
  803073:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803076:	89 50 02             	mov    %edx,0x2(%eax)
  803079:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80307c:	8b 40 02             	mov    0x2(%eax),%eax
  80307f:	85 c0                	test   %eax,%eax
  803081:	74 16                	je     803099 <alloc_block+0x38f>
  803083:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803086:	48                   	dec    %eax
  803087:	c1 e0 04             	shl    $0x4,%eax
  80308a:	05 60 50 80 00       	add    $0x805060,%eax
  80308f:	8b 00                	mov    (%eax),%eax
  803091:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803094:	89 50 06             	mov    %edx,0x6(%eax)
  803097:	eb 12                	jmp    8030ab <alloc_block+0x3a1>
  803099:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80309c:	48                   	dec    %eax
  80309d:	c1 e0 04             	shl    $0x4,%eax
  8030a0:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030a9:	89 02                	mov    %eax,(%edx)
  8030ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030ae:	48                   	dec    %eax
  8030af:	c1 e0 04             	shl    $0x4,%eax
  8030b2:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030bb:	89 02                	mov    %eax,(%edx)
  8030bd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030ca:	48                   	dec    %eax
  8030cb:	89 c2                	mov    %eax,%edx
  8030cd:	c1 e2 04             	shl    $0x4,%edx
  8030d0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030d6:	8b 12                	mov    (%edx),%edx
  8030d8:	42                   	inc    %edx
  8030d9:	c1 e0 04             	shl    $0x4,%eax
  8030dc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030e1:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8030e3:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8030e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030e9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030ec:	0f 87 c5 fd ff ff    	ja     802eb7 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8030f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f5:	c1 e0 04             	shl    $0x4,%eax
  8030f8:	05 60 50 80 00       	add    $0x805060,%eax
  8030fd:	8b 00                	mov    (%eax),%eax
  8030ff:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803102:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803106:	75 14                	jne    80311c <alloc_block+0x412>
  803108:	83 ec 04             	sub    $0x4,%esp
  80310b:	68 07 44 80 00       	push   $0x804407
  803110:	6a 6e                	push   $0x6e
  803112:	68 ef 43 80 00       	push   $0x8043ef
  803117:	e8 8b 06 00 00       	call   8037a7 <_panic>
  80311c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80311f:	8b 40 02             	mov    0x2(%eax),%eax
  803122:	85 c0                	test   %eax,%eax
  803124:	74 11                	je     803137 <alloc_block+0x42d>
  803126:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803129:	8b 40 02             	mov    0x2(%eax),%eax
  80312c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80312f:	8b 52 06             	mov    0x6(%edx),%edx
  803132:	89 50 06             	mov    %edx,0x6(%eax)
  803135:	eb 14                	jmp    80314b <alloc_block+0x441>
  803137:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80313a:	8b 40 06             	mov    0x6(%eax),%eax
  80313d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803140:	c1 e2 04             	shl    $0x4,%edx
  803143:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803149:	89 02                	mov    %eax,(%edx)
  80314b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80314e:	8b 40 06             	mov    0x6(%eax),%eax
  803151:	85 c0                	test   %eax,%eax
  803153:	74 11                	je     803166 <alloc_block+0x45c>
  803155:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803158:	8b 40 06             	mov    0x6(%eax),%eax
  80315b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80315e:	8b 52 02             	mov    0x2(%edx),%edx
  803161:	89 50 02             	mov    %edx,0x2(%eax)
  803164:	eb 14                	jmp    80317a <alloc_block+0x470>
  803166:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803169:	8b 40 02             	mov    0x2(%eax),%eax
  80316c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80316f:	c1 e2 04             	shl    $0x4,%edx
  803172:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803178:	89 02                	mov    %eax,(%edx)
  80317a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80317d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803184:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803187:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80318e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803191:	c1 e0 04             	shl    $0x4,%eax
  803194:	05 6c 50 80 00       	add    $0x80506c,%eax
  803199:	8b 00                	mov    (%eax),%eax
  80319b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80319e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a1:	c1 e0 04             	shl    $0x4,%eax
  8031a4:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031a9:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8031ab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031ae:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8031b2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031b5:	83 c0 0a             	add    $0xa,%eax
  8031b8:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8031bb:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8031be:	c9                   	leave  
  8031bf:	c3                   	ret    

008031c0 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8031c0:	55                   	push   %ebp
  8031c1:	89 e5                	mov    %esp,%ebp
  8031c3:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8031c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c9:	83 e8 0a             	sub    $0xa,%eax
  8031cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8031cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8031d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d8:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8031dc:	e9 1a 01 00 00       	jmp    8032fb <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8031e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e4:	83 c0 0a             	add    $0xa,%eax
  8031e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8031ea:	ff 75 ec             	pushl  -0x14(%ebp)
  8031ed:	e8 e8 fa ff ff       	call   802cda <get_block_size>
  8031f2:	83 c4 04             	add    $0x4,%esp
  8031f5:	33 45 f4             	xor    -0xc(%ebp),%eax
  8031f8:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8031fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803201:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803204:	8a 40 01             	mov    0x1(%eax),%al
  803207:	3c 01                	cmp    $0x1,%al
  803209:	0f 85 f9 00 00 00    	jne    803308 <free_block+0x148>
  80320f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803212:	8a 10                	mov    (%eax),%dl
  803214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803217:	8a 00                	mov    (%eax),%al
  803219:	38 c2                	cmp    %al,%dl
  80321b:	0f 85 e7 00 00 00    	jne    803308 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803221:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803224:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803227:	73 06                	jae    80322f <free_block+0x6f>
  803229:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80322c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80322f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803233:	75 17                	jne    80324c <free_block+0x8c>
  803235:	83 ec 04             	sub    $0x4,%esp
  803238:	68 07 44 80 00       	push   $0x804407
  80323d:	68 83 00 00 00       	push   $0x83
  803242:	68 ef 43 80 00       	push   $0x8043ef
  803247:	e8 5b 05 00 00       	call   8037a7 <_panic>
  80324c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80324f:	8b 40 02             	mov    0x2(%eax),%eax
  803252:	85 c0                	test   %eax,%eax
  803254:	74 11                	je     803267 <free_block+0xa7>
  803256:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803259:	8b 40 02             	mov    0x2(%eax),%eax
  80325c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80325f:	8b 52 06             	mov    0x6(%edx),%edx
  803262:	89 50 06             	mov    %edx,0x6(%eax)
  803265:	eb 19                	jmp    803280 <free_block+0xc0>
  803267:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80326a:	8a 00                	mov    (%eax),%al
  80326c:	0f b6 d0             	movzbl %al,%edx
  80326f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803272:	8b 40 06             	mov    0x6(%eax),%eax
  803275:	c1 e2 04             	shl    $0x4,%edx
  803278:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80327e:	89 02                	mov    %eax,(%edx)
  803280:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803283:	8b 40 06             	mov    0x6(%eax),%eax
  803286:	85 c0                	test   %eax,%eax
  803288:	74 11                	je     80329b <free_block+0xdb>
  80328a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80328d:	8b 40 06             	mov    0x6(%eax),%eax
  803290:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803293:	8b 52 02             	mov    0x2(%edx),%edx
  803296:	89 50 02             	mov    %edx,0x2(%eax)
  803299:	eb 19                	jmp    8032b4 <free_block+0xf4>
  80329b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329e:	8a 00                	mov    (%eax),%al
  8032a0:	0f b6 d0             	movzbl %al,%edx
  8032a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032a6:	8b 40 02             	mov    0x2(%eax),%eax
  8032a9:	c1 e2 04             	shl    $0x4,%edx
  8032ac:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8032b2:	89 02                	mov    %eax,(%edx)
  8032b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8032be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032c1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032cb:	8a 00                	mov    (%eax),%al
  8032cd:	0f b6 c0             	movzbl %al,%eax
  8032d0:	89 c2                	mov    %eax,%edx
  8032d2:	c1 e2 04             	shl    $0x4,%edx
  8032d5:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032db:	8b 12                	mov    (%edx),%edx
  8032dd:	4a                   	dec    %edx
  8032de:	c1 e0 04             	shl    $0x4,%eax
  8032e1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032e6:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8032e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8032ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032f1:	8a 00                	mov    (%eax),%al
  8032f3:	8d 50 01             	lea    0x1(%eax),%edx
  8032f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f9:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8032fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032fe:	8a 00                	mov    (%eax),%al
  803300:	3c 0b                	cmp    $0xb,%al
  803302:	0f 86 d9 fe ff ff    	jbe    8031e1 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803308:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330b:	8a 00                	mov    (%eax),%al
  80330d:	3c 0b                	cmp    $0xb,%al
  80330f:	76 1c                	jbe    80332d <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803311:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803314:	83 c0 0a             	add    $0xa,%eax
  803317:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80331a:	83 ec 0c             	sub    $0xc,%esp
  80331d:	ff 75 e0             	pushl  -0x20(%ebp)
  803320:	e8 19 ed ff ff       	call   80203e <delete_buddy_space>
  803325:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803328:	e9 af 00 00 00       	jmp    8033dc <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80332d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803331:	75 17                	jne    80334a <free_block+0x18a>
  803333:	83 ec 04             	sub    $0x4,%esp
  803336:	68 cc 43 80 00       	push   $0x8043cc
  80333b:	68 8d 00 00 00       	push   $0x8d
  803340:	68 ef 43 80 00       	push   $0x8043ef
  803345:	e8 5d 04 00 00       	call   8037a7 <_panic>
  80334a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80334d:	8a 00                	mov    (%eax),%al
  80334f:	0f b6 c0             	movzbl %al,%eax
  803352:	c1 e0 04             	shl    $0x4,%eax
  803355:	05 60 50 80 00       	add    $0x805060,%eax
  80335a:	8b 10                	mov    (%eax),%edx
  80335c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80335f:	89 50 02             	mov    %edx,0x2(%eax)
  803362:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803365:	8b 40 02             	mov    0x2(%eax),%eax
  803368:	85 c0                	test   %eax,%eax
  80336a:	74 1a                	je     803386 <free_block+0x1c6>
  80336c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80336f:	8a 00                	mov    (%eax),%al
  803371:	0f b6 c0             	movzbl %al,%eax
  803374:	c1 e0 04             	shl    $0x4,%eax
  803377:	05 60 50 80 00       	add    $0x805060,%eax
  80337c:	8b 00                	mov    (%eax),%eax
  80337e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803381:	89 50 06             	mov    %edx,0x6(%eax)
  803384:	eb 16                	jmp    80339c <free_block+0x1dc>
  803386:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803389:	8a 00                	mov    (%eax),%al
  80338b:	0f b6 c0             	movzbl %al,%eax
  80338e:	c1 e0 04             	shl    $0x4,%eax
  803391:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803397:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80339a:	89 02                	mov    %eax,(%edx)
  80339c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80339f:	8a 00                	mov    (%eax),%al
  8033a1:	0f b6 c0             	movzbl %al,%eax
  8033a4:	c1 e0 04             	shl    $0x4,%eax
  8033a7:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8033ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b0:	89 02                	mov    %eax,(%edx)
  8033b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033bf:	8a 00                	mov    (%eax),%al
  8033c1:	0f b6 c0             	movzbl %al,%eax
  8033c4:	89 c2                	mov    %eax,%edx
  8033c6:	c1 e2 04             	shl    $0x4,%edx
  8033c9:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033cf:	8b 12                	mov    (%edx),%edx
  8033d1:	42                   	inc    %edx
  8033d2:	c1 e0 04             	shl    $0x4,%eax
  8033d5:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033da:	89 10                	mov    %edx,(%eax)
}
  8033dc:	90                   	nop
  8033dd:	c9                   	leave  
  8033de:	c3                   	ret    

008033df <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8033df:	55                   	push   %ebp
  8033e0:	89 e5                	mov    %esp,%ebp
  8033e2:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8033e5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033e9:	75 13                	jne    8033fe <realloc_block+0x1f>
  8033eb:	83 ec 0c             	sub    $0xc,%esp
  8033ee:	ff 75 0c             	pushl  0xc(%ebp)
  8033f1:	e8 14 f9 ff ff       	call   802d0a <alloc_block>
  8033f6:	83 c4 10             	add    $0x10,%esp
  8033f9:	e9 a7 03 00 00       	jmp    8037a5 <realloc_block+0x3c6>
	if(newSize==0){
  8033fe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803402:	75 18                	jne    80341c <realloc_block+0x3d>
		free_block(va);
  803404:	83 ec 0c             	sub    $0xc,%esp
  803407:	ff 75 08             	pushl  0x8(%ebp)
  80340a:	e8 b1 fd ff ff       	call   8031c0 <free_block>
  80340f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803412:	b8 00 00 00 00       	mov    $0x0,%eax
  803417:	e9 89 03 00 00       	jmp    8037a5 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80341c:	8b 45 08             	mov    0x8(%ebp),%eax
  80341f:	83 e8 0a             	sub    $0xa,%eax
  803422:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803425:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803428:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80342b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80342e:	83 c0 0a             	add    $0xa,%eax
  803431:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803434:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80343b:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803442:	eb 1e                	jmp    803462 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803444:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803447:	ba 01 00 00 00       	mov    $0x1,%edx
  80344c:	88 c1                	mov    %al,%cl
  80344e:	d3 e2                	shl    %cl,%edx
  803450:	89 d0                	mov    %edx,%eax
  803452:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803455:	72 08                	jb     80345f <realloc_block+0x80>
			needed_level=i;
  803457:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80345d:	eb 09                	jmp    803468 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80345f:	ff 45 f0             	incl   -0x10(%ebp)
  803462:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803466:	7e dc                	jle    803444 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803468:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80346c:	75 0a                	jne    803478 <realloc_block+0x99>
  80346e:	b8 00 00 00 00       	mov    $0x0,%eax
  803473:	e9 2d 03 00 00       	jmp    8037a5 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803478:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80347b:	8a 00                	mov    (%eax),%al
  80347d:	0f b6 c0             	movzbl %al,%eax
  803480:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803483:	0f 8c 0b 01 00 00    	jl     803594 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803489:	e9 ed 00 00 00       	jmp    80357b <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80348e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803491:	8a 00                	mov    (%eax),%al
  803493:	0f b6 c0             	movzbl %al,%eax
  803496:	48                   	dec    %eax
  803497:	ba 01 00 00 00       	mov    $0x1,%edx
  80349c:	88 c1                	mov    %al,%cl
  80349e:	d3 e2                	shl    %cl,%edx
  8034a0:	89 d0                	mov    %edx,%eax
  8034a2:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8034a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8034a8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034ab:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8034ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034b1:	8a 00                	mov    (%eax),%al
  8034b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8034b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034b9:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8034bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034be:	8a 10                	mov    (%eax),%dl
  8034c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034c3:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8034c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034c8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8034cc:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8034d0:	75 17                	jne    8034e9 <realloc_block+0x10a>
  8034d2:	83 ec 04             	sub    $0x4,%esp
  8034d5:	68 cc 43 80 00       	push   $0x8043cc
  8034da:	68 b4 00 00 00       	push   $0xb4
  8034df:	68 ef 43 80 00       	push   $0x8043ef
  8034e4:	e8 be 02 00 00       	call   8037a7 <_panic>
  8034e9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034ec:	8a 00                	mov    (%eax),%al
  8034ee:	0f b6 c0             	movzbl %al,%eax
  8034f1:	c1 e0 04             	shl    $0x4,%eax
  8034f4:	05 60 50 80 00       	add    $0x805060,%eax
  8034f9:	8b 10                	mov    (%eax),%edx
  8034fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034fe:	89 50 02             	mov    %edx,0x2(%eax)
  803501:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803504:	8b 40 02             	mov    0x2(%eax),%eax
  803507:	85 c0                	test   %eax,%eax
  803509:	74 1a                	je     803525 <realloc_block+0x146>
  80350b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80350e:	8a 00                	mov    (%eax),%al
  803510:	0f b6 c0             	movzbl %al,%eax
  803513:	c1 e0 04             	shl    $0x4,%eax
  803516:	05 60 50 80 00       	add    $0x805060,%eax
  80351b:	8b 00                	mov    (%eax),%eax
  80351d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803520:	89 50 06             	mov    %edx,0x6(%eax)
  803523:	eb 16                	jmp    80353b <realloc_block+0x15c>
  803525:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803528:	8a 00                	mov    (%eax),%al
  80352a:	0f b6 c0             	movzbl %al,%eax
  80352d:	c1 e0 04             	shl    $0x4,%eax
  803530:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803536:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803539:	89 02                	mov    %eax,(%edx)
  80353b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80353e:	8a 00                	mov    (%eax),%al
  803540:	0f b6 c0             	movzbl %al,%eax
  803543:	c1 e0 04             	shl    $0x4,%eax
  803546:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80354c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80354f:	89 02                	mov    %eax,(%edx)
  803551:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803554:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80355b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80355e:	8a 00                	mov    (%eax),%al
  803560:	0f b6 c0             	movzbl %al,%eax
  803563:	89 c2                	mov    %eax,%edx
  803565:	c1 e2 04             	shl    $0x4,%edx
  803568:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80356e:	8b 12                	mov    (%edx),%edx
  803570:	42                   	inc    %edx
  803571:	c1 e0 04             	shl    $0x4,%eax
  803574:	05 6c 50 80 00       	add    $0x80506c,%eax
  803579:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80357b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80357e:	8a 00                	mov    (%eax),%al
  803580:	0f b6 c0             	movzbl %al,%eax
  803583:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803586:	0f 8f 02 ff ff ff    	jg     80348e <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80358c:	8b 45 08             	mov    0x8(%ebp),%eax
  80358f:	e9 11 02 00 00       	jmp    8037a5 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  803594:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803597:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  80359a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80359d:	8a 00                	mov    (%eax),%al
  80359f:	0f b6 c0             	movzbl %al,%eax
  8035a2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8035a5:	eb 42                	jmp    8035e9 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8035a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035aa:	ba 01 00 00 00       	mov    $0x1,%edx
  8035af:	88 c1                	mov    %al,%cl
  8035b1:	d3 e2                	shl    %cl,%edx
  8035b3:	89 d0                	mov    %edx,%eax
  8035b5:	33 45 ec             	xor    -0x14(%ebp),%eax
  8035b8:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8035bb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035be:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8035c1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035c4:	8a 40 01             	mov    0x1(%eax),%al
  8035c7:	3c 01                	cmp    $0x1,%al
  8035c9:	75 26                	jne    8035f1 <realloc_block+0x212>
  8035cb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035ce:	8a 00                	mov    (%eax),%al
  8035d0:	0f b6 c0             	movzbl %al,%eax
  8035d3:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8035d6:	75 19                	jne    8035f1 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8035d8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035db:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8035de:	73 06                	jae    8035e6 <realloc_block+0x207>
  8035e0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035e3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8035e6:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8035e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035ec:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035ef:	7c b6                	jl     8035a7 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8035f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035f4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035f7:	0f 85 56 01 00 00    	jne    803753 <realloc_block+0x374>
		check_address=address;
  8035fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803600:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803603:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803606:	8a 00                	mov    (%eax),%al
  803608:	0f b6 c0             	movzbl %al,%eax
  80360b:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80360e:	e9 e4 00 00 00       	jmp    8036f7 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803613:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803616:	ba 01 00 00 00       	mov    $0x1,%edx
  80361b:	88 c1                	mov    %al,%cl
  80361d:	d3 e2                	shl    %cl,%edx
  80361f:	89 d0                	mov    %edx,%eax
  803621:	33 45 ec             	xor    -0x14(%ebp),%eax
  803624:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803627:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80362a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80362d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803631:	75 17                	jne    80364a <realloc_block+0x26b>
  803633:	83 ec 04             	sub    $0x4,%esp
  803636:	68 07 44 80 00       	push   $0x804407
  80363b:	68 ca 00 00 00       	push   $0xca
  803640:	68 ef 43 80 00       	push   $0x8043ef
  803645:	e8 5d 01 00 00       	call   8037a7 <_panic>
  80364a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80364d:	8b 40 02             	mov    0x2(%eax),%eax
  803650:	85 c0                	test   %eax,%eax
  803652:	74 11                	je     803665 <realloc_block+0x286>
  803654:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803657:	8b 40 02             	mov    0x2(%eax),%eax
  80365a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80365d:	8b 52 06             	mov    0x6(%edx),%edx
  803660:	89 50 06             	mov    %edx,0x6(%eax)
  803663:	eb 19                	jmp    80367e <realloc_block+0x29f>
  803665:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803668:	8a 00                	mov    (%eax),%al
  80366a:	0f b6 d0             	movzbl %al,%edx
  80366d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803670:	8b 40 06             	mov    0x6(%eax),%eax
  803673:	c1 e2 04             	shl    $0x4,%edx
  803676:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80367c:	89 02                	mov    %eax,(%edx)
  80367e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803681:	8b 40 06             	mov    0x6(%eax),%eax
  803684:	85 c0                	test   %eax,%eax
  803686:	74 11                	je     803699 <realloc_block+0x2ba>
  803688:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80368b:	8b 40 06             	mov    0x6(%eax),%eax
  80368e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803691:	8b 52 02             	mov    0x2(%edx),%edx
  803694:	89 50 02             	mov    %edx,0x2(%eax)
  803697:	eb 19                	jmp    8036b2 <realloc_block+0x2d3>
  803699:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80369c:	8a 00                	mov    (%eax),%al
  80369e:	0f b6 d0             	movzbl %al,%edx
  8036a1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036a4:	8b 40 02             	mov    0x2(%eax),%eax
  8036a7:	c1 e2 04             	shl    $0x4,%edx
  8036aa:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8036b0:	89 02                	mov    %eax,(%edx)
  8036b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036b5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8036bc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036bf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8036c6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036c9:	8a 00                	mov    (%eax),%al
  8036cb:	0f b6 c0             	movzbl %al,%eax
  8036ce:	89 c2                	mov    %eax,%edx
  8036d0:	c1 e2 04             	shl    $0x4,%edx
  8036d3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8036d9:	8b 12                	mov    (%edx),%edx
  8036db:	4a                   	dec    %edx
  8036dc:	c1 e0 04             	shl    $0x4,%eax
  8036df:	05 6c 50 80 00       	add    $0x80506c,%eax
  8036e4:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8036e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8036e9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8036ec:	73 06                	jae    8036f4 <realloc_block+0x315>
  8036ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8036f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8036f4:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8036f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8036fd:	0f 8c 10 ff ff ff    	jl     803613 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803703:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803706:	83 c0 0a             	add    $0xa,%eax
  803709:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80370c:	8b 45 08             	mov    0x8(%ebp),%eax
  80370f:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803712:	74 23                	je     803737 <realloc_block+0x358>
  803714:	83 ec 0c             	sub    $0xc,%esp
  803717:	ff 75 08             	pushl  0x8(%ebp)
  80371a:	e8 bb f5 ff ff       	call   802cda <get_block_size>
  80371f:	83 c4 10             	add    $0x10,%esp
  803722:	83 e8 0a             	sub    $0xa,%eax
  803725:	83 ec 04             	sub    $0x4,%esp
  803728:	50                   	push   %eax
  803729:	ff 75 08             	pushl  0x8(%ebp)
  80372c:	ff 75 c0             	pushl  -0x40(%ebp)
  80372f:	e8 2d e2 ff ff       	call   801961 <memmove>
  803734:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803737:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80373a:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80373d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803740:	88 c2                	mov    %al,%dl
  803742:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803745:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803747:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80374a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80374e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803751:	eb 52                	jmp    8037a5 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803753:	83 ec 0c             	sub    $0xc,%esp
  803756:	ff 75 0c             	pushl  0xc(%ebp)
  803759:	e8 ac f5 ff ff       	call   802d0a <alloc_block>
  80375e:	83 c4 10             	add    $0x10,%esp
  803761:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803764:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803768:	74 36                	je     8037a0 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80376a:	83 ec 0c             	sub    $0xc,%esp
  80376d:	ff 75 08             	pushl  0x8(%ebp)
  803770:	e8 65 f5 ff ff       	call   802cda <get_block_size>
  803775:	83 c4 10             	add    $0x10,%esp
  803778:	83 e8 0a             	sub    $0xa,%eax
  80377b:	83 ec 04             	sub    $0x4,%esp
  80377e:	50                   	push   %eax
  80377f:	ff 75 08             	pushl  0x8(%ebp)
  803782:	ff 75 b8             	pushl  -0x48(%ebp)
  803785:	e8 5f e1 ff ff       	call   8018e9 <memcpy>
  80378a:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80378d:	83 ec 0c             	sub    $0xc,%esp
  803790:	ff 75 08             	pushl  0x8(%ebp)
  803793:	e8 28 fa ff ff       	call   8031c0 <free_block>
  803798:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  80379b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80379e:	eb 05                	jmp    8037a5 <realloc_block+0x3c6>
	}
	return NULL;
  8037a0:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8037a5:	c9                   	leave  
  8037a6:	c3                   	ret    

008037a7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8037a7:	55                   	push   %ebp
  8037a8:	89 e5                	mov    %esp,%ebp
  8037aa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8037ad:	8d 45 10             	lea    0x10(%ebp),%eax
  8037b0:	83 c0 04             	add    $0x4,%eax
  8037b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8037b6:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8037bb:	85 c0                	test   %eax,%eax
  8037bd:	74 16                	je     8037d5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8037bf:	a1 d4 51 a8 00       	mov    0xa851d4,%eax
  8037c4:	83 ec 08             	sub    $0x8,%esp
  8037c7:	50                   	push   %eax
  8037c8:	68 28 44 80 00       	push   $0x804428
  8037cd:	e8 a5 d5 ff ff       	call   800d77 <cprintf>
  8037d2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8037d5:	a1 04 50 80 00       	mov    0x805004,%eax
  8037da:	83 ec 0c             	sub    $0xc,%esp
  8037dd:	ff 75 0c             	pushl  0xc(%ebp)
  8037e0:	ff 75 08             	pushl  0x8(%ebp)
  8037e3:	50                   	push   %eax
  8037e4:	68 30 44 80 00       	push   $0x804430
  8037e9:	6a 74                	push   $0x74
  8037eb:	e8 b4 d5 ff ff       	call   800da4 <cprintf_colored>
  8037f0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8037f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8037f6:	83 ec 08             	sub    $0x8,%esp
  8037f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8037fc:	50                   	push   %eax
  8037fd:	e8 06 d5 ff ff       	call   800d08 <vcprintf>
  803802:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803805:	83 ec 08             	sub    $0x8,%esp
  803808:	6a 00                	push   $0x0
  80380a:	68 58 44 80 00       	push   $0x804458
  80380f:	e8 f4 d4 ff ff       	call   800d08 <vcprintf>
  803814:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803817:	e8 6d d4 ff ff       	call   800c89 <exit>

	// should not return here
	while (1) ;
  80381c:	eb fe                	jmp    80381c <_panic+0x75>

0080381e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80381e:	55                   	push   %ebp
  80381f:	89 e5                	mov    %esp,%ebp
  803821:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803824:	a1 20 50 80 00       	mov    0x805020,%eax
  803829:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80382f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803832:	39 c2                	cmp    %eax,%edx
  803834:	74 14                	je     80384a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803836:	83 ec 04             	sub    $0x4,%esp
  803839:	68 5c 44 80 00       	push   $0x80445c
  80383e:	6a 26                	push   $0x26
  803840:	68 a8 44 80 00       	push   $0x8044a8
  803845:	e8 5d ff ff ff       	call   8037a7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80384a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803851:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803858:	e9 c5 00 00 00       	jmp    803922 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80385d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803860:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803867:	8b 45 08             	mov    0x8(%ebp),%eax
  80386a:	01 d0                	add    %edx,%eax
  80386c:	8b 00                	mov    (%eax),%eax
  80386e:	85 c0                	test   %eax,%eax
  803870:	75 08                	jne    80387a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803872:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803875:	e9 a5 00 00 00       	jmp    80391f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80387a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803881:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803888:	eb 69                	jmp    8038f3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80388a:	a1 20 50 80 00       	mov    0x805020,%eax
  80388f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803895:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803898:	89 d0                	mov    %edx,%eax
  80389a:	01 c0                	add    %eax,%eax
  80389c:	01 d0                	add    %edx,%eax
  80389e:	c1 e0 03             	shl    $0x3,%eax
  8038a1:	01 c8                	add    %ecx,%eax
  8038a3:	8a 40 04             	mov    0x4(%eax),%al
  8038a6:	84 c0                	test   %al,%al
  8038a8:	75 46                	jne    8038f0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8038aa:	a1 20 50 80 00       	mov    0x805020,%eax
  8038af:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8038b5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8038b8:	89 d0                	mov    %edx,%eax
  8038ba:	01 c0                	add    %eax,%eax
  8038bc:	01 d0                	add    %edx,%eax
  8038be:	c1 e0 03             	shl    $0x3,%eax
  8038c1:	01 c8                	add    %ecx,%eax
  8038c3:	8b 00                	mov    (%eax),%eax
  8038c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8038c8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038cb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8038d0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8038d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038d5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8038dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8038df:	01 c8                	add    %ecx,%eax
  8038e1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8038e3:	39 c2                	cmp    %eax,%edx
  8038e5:	75 09                	jne    8038f0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8038e7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8038ee:	eb 15                	jmp    803905 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8038f0:	ff 45 e8             	incl   -0x18(%ebp)
  8038f3:	a1 20 50 80 00       	mov    0x805020,%eax
  8038f8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8038fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803901:	39 c2                	cmp    %eax,%edx
  803903:	77 85                	ja     80388a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803905:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803909:	75 14                	jne    80391f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80390b:	83 ec 04             	sub    $0x4,%esp
  80390e:	68 b4 44 80 00       	push   $0x8044b4
  803913:	6a 3a                	push   $0x3a
  803915:	68 a8 44 80 00       	push   $0x8044a8
  80391a:	e8 88 fe ff ff       	call   8037a7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80391f:	ff 45 f0             	incl   -0x10(%ebp)
  803922:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803925:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803928:	0f 8c 2f ff ff ff    	jl     80385d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80392e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803935:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80393c:	eb 26                	jmp    803964 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80393e:	a1 20 50 80 00       	mov    0x805020,%eax
  803943:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803949:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80394c:	89 d0                	mov    %edx,%eax
  80394e:	01 c0                	add    %eax,%eax
  803950:	01 d0                	add    %edx,%eax
  803952:	c1 e0 03             	shl    $0x3,%eax
  803955:	01 c8                	add    %ecx,%eax
  803957:	8a 40 04             	mov    0x4(%eax),%al
  80395a:	3c 01                	cmp    $0x1,%al
  80395c:	75 03                	jne    803961 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80395e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803961:	ff 45 e0             	incl   -0x20(%ebp)
  803964:	a1 20 50 80 00       	mov    0x805020,%eax
  803969:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80396f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803972:	39 c2                	cmp    %eax,%edx
  803974:	77 c8                	ja     80393e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803976:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803979:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80397c:	74 14                	je     803992 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80397e:	83 ec 04             	sub    $0x4,%esp
  803981:	68 08 45 80 00       	push   $0x804508
  803986:	6a 44                	push   $0x44
  803988:	68 a8 44 80 00       	push   $0x8044a8
  80398d:	e8 15 fe ff ff       	call   8037a7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803992:	90                   	nop
  803993:	c9                   	leave  
  803994:	c3                   	ret    
  803995:	66 90                	xchg   %ax,%ax
  803997:	90                   	nop

00803998 <__udivdi3>:
  803998:	55                   	push   %ebp
  803999:	57                   	push   %edi
  80399a:	56                   	push   %esi
  80399b:	53                   	push   %ebx
  80399c:	83 ec 1c             	sub    $0x1c,%esp
  80399f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8039a3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8039a7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8039ab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8039af:	89 ca                	mov    %ecx,%edx
  8039b1:	89 f8                	mov    %edi,%eax
  8039b3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8039b7:	85 f6                	test   %esi,%esi
  8039b9:	75 2d                	jne    8039e8 <__udivdi3+0x50>
  8039bb:	39 cf                	cmp    %ecx,%edi
  8039bd:	77 65                	ja     803a24 <__udivdi3+0x8c>
  8039bf:	89 fd                	mov    %edi,%ebp
  8039c1:	85 ff                	test   %edi,%edi
  8039c3:	75 0b                	jne    8039d0 <__udivdi3+0x38>
  8039c5:	b8 01 00 00 00       	mov    $0x1,%eax
  8039ca:	31 d2                	xor    %edx,%edx
  8039cc:	f7 f7                	div    %edi
  8039ce:	89 c5                	mov    %eax,%ebp
  8039d0:	31 d2                	xor    %edx,%edx
  8039d2:	89 c8                	mov    %ecx,%eax
  8039d4:	f7 f5                	div    %ebp
  8039d6:	89 c1                	mov    %eax,%ecx
  8039d8:	89 d8                	mov    %ebx,%eax
  8039da:	f7 f5                	div    %ebp
  8039dc:	89 cf                	mov    %ecx,%edi
  8039de:	89 fa                	mov    %edi,%edx
  8039e0:	83 c4 1c             	add    $0x1c,%esp
  8039e3:	5b                   	pop    %ebx
  8039e4:	5e                   	pop    %esi
  8039e5:	5f                   	pop    %edi
  8039e6:	5d                   	pop    %ebp
  8039e7:	c3                   	ret    
  8039e8:	39 ce                	cmp    %ecx,%esi
  8039ea:	77 28                	ja     803a14 <__udivdi3+0x7c>
  8039ec:	0f bd fe             	bsr    %esi,%edi
  8039ef:	83 f7 1f             	xor    $0x1f,%edi
  8039f2:	75 40                	jne    803a34 <__udivdi3+0x9c>
  8039f4:	39 ce                	cmp    %ecx,%esi
  8039f6:	72 0a                	jb     803a02 <__udivdi3+0x6a>
  8039f8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8039fc:	0f 87 9e 00 00 00    	ja     803aa0 <__udivdi3+0x108>
  803a02:	b8 01 00 00 00       	mov    $0x1,%eax
  803a07:	89 fa                	mov    %edi,%edx
  803a09:	83 c4 1c             	add    $0x1c,%esp
  803a0c:	5b                   	pop    %ebx
  803a0d:	5e                   	pop    %esi
  803a0e:	5f                   	pop    %edi
  803a0f:	5d                   	pop    %ebp
  803a10:	c3                   	ret    
  803a11:	8d 76 00             	lea    0x0(%esi),%esi
  803a14:	31 ff                	xor    %edi,%edi
  803a16:	31 c0                	xor    %eax,%eax
  803a18:	89 fa                	mov    %edi,%edx
  803a1a:	83 c4 1c             	add    $0x1c,%esp
  803a1d:	5b                   	pop    %ebx
  803a1e:	5e                   	pop    %esi
  803a1f:	5f                   	pop    %edi
  803a20:	5d                   	pop    %ebp
  803a21:	c3                   	ret    
  803a22:	66 90                	xchg   %ax,%ax
  803a24:	89 d8                	mov    %ebx,%eax
  803a26:	f7 f7                	div    %edi
  803a28:	31 ff                	xor    %edi,%edi
  803a2a:	89 fa                	mov    %edi,%edx
  803a2c:	83 c4 1c             	add    $0x1c,%esp
  803a2f:	5b                   	pop    %ebx
  803a30:	5e                   	pop    %esi
  803a31:	5f                   	pop    %edi
  803a32:	5d                   	pop    %ebp
  803a33:	c3                   	ret    
  803a34:	bd 20 00 00 00       	mov    $0x20,%ebp
  803a39:	89 eb                	mov    %ebp,%ebx
  803a3b:	29 fb                	sub    %edi,%ebx
  803a3d:	89 f9                	mov    %edi,%ecx
  803a3f:	d3 e6                	shl    %cl,%esi
  803a41:	89 c5                	mov    %eax,%ebp
  803a43:	88 d9                	mov    %bl,%cl
  803a45:	d3 ed                	shr    %cl,%ebp
  803a47:	89 e9                	mov    %ebp,%ecx
  803a49:	09 f1                	or     %esi,%ecx
  803a4b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803a4f:	89 f9                	mov    %edi,%ecx
  803a51:	d3 e0                	shl    %cl,%eax
  803a53:	89 c5                	mov    %eax,%ebp
  803a55:	89 d6                	mov    %edx,%esi
  803a57:	88 d9                	mov    %bl,%cl
  803a59:	d3 ee                	shr    %cl,%esi
  803a5b:	89 f9                	mov    %edi,%ecx
  803a5d:	d3 e2                	shl    %cl,%edx
  803a5f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a63:	88 d9                	mov    %bl,%cl
  803a65:	d3 e8                	shr    %cl,%eax
  803a67:	09 c2                	or     %eax,%edx
  803a69:	89 d0                	mov    %edx,%eax
  803a6b:	89 f2                	mov    %esi,%edx
  803a6d:	f7 74 24 0c          	divl   0xc(%esp)
  803a71:	89 d6                	mov    %edx,%esi
  803a73:	89 c3                	mov    %eax,%ebx
  803a75:	f7 e5                	mul    %ebp
  803a77:	39 d6                	cmp    %edx,%esi
  803a79:	72 19                	jb     803a94 <__udivdi3+0xfc>
  803a7b:	74 0b                	je     803a88 <__udivdi3+0xf0>
  803a7d:	89 d8                	mov    %ebx,%eax
  803a7f:	31 ff                	xor    %edi,%edi
  803a81:	e9 58 ff ff ff       	jmp    8039de <__udivdi3+0x46>
  803a86:	66 90                	xchg   %ax,%ax
  803a88:	8b 54 24 08          	mov    0x8(%esp),%edx
  803a8c:	89 f9                	mov    %edi,%ecx
  803a8e:	d3 e2                	shl    %cl,%edx
  803a90:	39 c2                	cmp    %eax,%edx
  803a92:	73 e9                	jae    803a7d <__udivdi3+0xe5>
  803a94:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803a97:	31 ff                	xor    %edi,%edi
  803a99:	e9 40 ff ff ff       	jmp    8039de <__udivdi3+0x46>
  803a9e:	66 90                	xchg   %ax,%ax
  803aa0:	31 c0                	xor    %eax,%eax
  803aa2:	e9 37 ff ff ff       	jmp    8039de <__udivdi3+0x46>
  803aa7:	90                   	nop

00803aa8 <__umoddi3>:
  803aa8:	55                   	push   %ebp
  803aa9:	57                   	push   %edi
  803aaa:	56                   	push   %esi
  803aab:	53                   	push   %ebx
  803aac:	83 ec 1c             	sub    $0x1c,%esp
  803aaf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803ab3:	8b 74 24 34          	mov    0x34(%esp),%esi
  803ab7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803abb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803abf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803ac3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803ac7:	89 f3                	mov    %esi,%ebx
  803ac9:	89 fa                	mov    %edi,%edx
  803acb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803acf:	89 34 24             	mov    %esi,(%esp)
  803ad2:	85 c0                	test   %eax,%eax
  803ad4:	75 1a                	jne    803af0 <__umoddi3+0x48>
  803ad6:	39 f7                	cmp    %esi,%edi
  803ad8:	0f 86 a2 00 00 00    	jbe    803b80 <__umoddi3+0xd8>
  803ade:	89 c8                	mov    %ecx,%eax
  803ae0:	89 f2                	mov    %esi,%edx
  803ae2:	f7 f7                	div    %edi
  803ae4:	89 d0                	mov    %edx,%eax
  803ae6:	31 d2                	xor    %edx,%edx
  803ae8:	83 c4 1c             	add    $0x1c,%esp
  803aeb:	5b                   	pop    %ebx
  803aec:	5e                   	pop    %esi
  803aed:	5f                   	pop    %edi
  803aee:	5d                   	pop    %ebp
  803aef:	c3                   	ret    
  803af0:	39 f0                	cmp    %esi,%eax
  803af2:	0f 87 ac 00 00 00    	ja     803ba4 <__umoddi3+0xfc>
  803af8:	0f bd e8             	bsr    %eax,%ebp
  803afb:	83 f5 1f             	xor    $0x1f,%ebp
  803afe:	0f 84 ac 00 00 00    	je     803bb0 <__umoddi3+0x108>
  803b04:	bf 20 00 00 00       	mov    $0x20,%edi
  803b09:	29 ef                	sub    %ebp,%edi
  803b0b:	89 fe                	mov    %edi,%esi
  803b0d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803b11:	89 e9                	mov    %ebp,%ecx
  803b13:	d3 e0                	shl    %cl,%eax
  803b15:	89 d7                	mov    %edx,%edi
  803b17:	89 f1                	mov    %esi,%ecx
  803b19:	d3 ef                	shr    %cl,%edi
  803b1b:	09 c7                	or     %eax,%edi
  803b1d:	89 e9                	mov    %ebp,%ecx
  803b1f:	d3 e2                	shl    %cl,%edx
  803b21:	89 14 24             	mov    %edx,(%esp)
  803b24:	89 d8                	mov    %ebx,%eax
  803b26:	d3 e0                	shl    %cl,%eax
  803b28:	89 c2                	mov    %eax,%edx
  803b2a:	8b 44 24 08          	mov    0x8(%esp),%eax
  803b2e:	d3 e0                	shl    %cl,%eax
  803b30:	89 44 24 04          	mov    %eax,0x4(%esp)
  803b34:	8b 44 24 08          	mov    0x8(%esp),%eax
  803b38:	89 f1                	mov    %esi,%ecx
  803b3a:	d3 e8                	shr    %cl,%eax
  803b3c:	09 d0                	or     %edx,%eax
  803b3e:	d3 eb                	shr    %cl,%ebx
  803b40:	89 da                	mov    %ebx,%edx
  803b42:	f7 f7                	div    %edi
  803b44:	89 d3                	mov    %edx,%ebx
  803b46:	f7 24 24             	mull   (%esp)
  803b49:	89 c6                	mov    %eax,%esi
  803b4b:	89 d1                	mov    %edx,%ecx
  803b4d:	39 d3                	cmp    %edx,%ebx
  803b4f:	0f 82 87 00 00 00    	jb     803bdc <__umoddi3+0x134>
  803b55:	0f 84 91 00 00 00    	je     803bec <__umoddi3+0x144>
  803b5b:	8b 54 24 04          	mov    0x4(%esp),%edx
  803b5f:	29 f2                	sub    %esi,%edx
  803b61:	19 cb                	sbb    %ecx,%ebx
  803b63:	89 d8                	mov    %ebx,%eax
  803b65:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803b69:	d3 e0                	shl    %cl,%eax
  803b6b:	89 e9                	mov    %ebp,%ecx
  803b6d:	d3 ea                	shr    %cl,%edx
  803b6f:	09 d0                	or     %edx,%eax
  803b71:	89 e9                	mov    %ebp,%ecx
  803b73:	d3 eb                	shr    %cl,%ebx
  803b75:	89 da                	mov    %ebx,%edx
  803b77:	83 c4 1c             	add    $0x1c,%esp
  803b7a:	5b                   	pop    %ebx
  803b7b:	5e                   	pop    %esi
  803b7c:	5f                   	pop    %edi
  803b7d:	5d                   	pop    %ebp
  803b7e:	c3                   	ret    
  803b7f:	90                   	nop
  803b80:	89 fd                	mov    %edi,%ebp
  803b82:	85 ff                	test   %edi,%edi
  803b84:	75 0b                	jne    803b91 <__umoddi3+0xe9>
  803b86:	b8 01 00 00 00       	mov    $0x1,%eax
  803b8b:	31 d2                	xor    %edx,%edx
  803b8d:	f7 f7                	div    %edi
  803b8f:	89 c5                	mov    %eax,%ebp
  803b91:	89 f0                	mov    %esi,%eax
  803b93:	31 d2                	xor    %edx,%edx
  803b95:	f7 f5                	div    %ebp
  803b97:	89 c8                	mov    %ecx,%eax
  803b99:	f7 f5                	div    %ebp
  803b9b:	89 d0                	mov    %edx,%eax
  803b9d:	e9 44 ff ff ff       	jmp    803ae6 <__umoddi3+0x3e>
  803ba2:	66 90                	xchg   %ax,%ax
  803ba4:	89 c8                	mov    %ecx,%eax
  803ba6:	89 f2                	mov    %esi,%edx
  803ba8:	83 c4 1c             	add    $0x1c,%esp
  803bab:	5b                   	pop    %ebx
  803bac:	5e                   	pop    %esi
  803bad:	5f                   	pop    %edi
  803bae:	5d                   	pop    %ebp
  803baf:	c3                   	ret    
  803bb0:	3b 04 24             	cmp    (%esp),%eax
  803bb3:	72 06                	jb     803bbb <__umoddi3+0x113>
  803bb5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803bb9:	77 0f                	ja     803bca <__umoddi3+0x122>
  803bbb:	89 f2                	mov    %esi,%edx
  803bbd:	29 f9                	sub    %edi,%ecx
  803bbf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803bc3:	89 14 24             	mov    %edx,(%esp)
  803bc6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803bca:	8b 44 24 04          	mov    0x4(%esp),%eax
  803bce:	8b 14 24             	mov    (%esp),%edx
  803bd1:	83 c4 1c             	add    $0x1c,%esp
  803bd4:	5b                   	pop    %ebx
  803bd5:	5e                   	pop    %esi
  803bd6:	5f                   	pop    %edi
  803bd7:	5d                   	pop    %ebp
  803bd8:	c3                   	ret    
  803bd9:	8d 76 00             	lea    0x0(%esi),%esi
  803bdc:	2b 04 24             	sub    (%esp),%eax
  803bdf:	19 fa                	sbb    %edi,%edx
  803be1:	89 d1                	mov    %edx,%ecx
  803be3:	89 c6                	mov    %eax,%esi
  803be5:	e9 71 ff ff ff       	jmp    803b5b <__umoddi3+0xb3>
  803bea:	66 90                	xchg   %ax,%ax
  803bec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803bf0:	72 ea                	jb     803bdc <__umoddi3+0x134>
  803bf2:	89 d9                	mov    %ebx,%ecx
  803bf4:	e9 62 ff ff ff       	jmp    803b5b <__umoddi3+0xb3>
