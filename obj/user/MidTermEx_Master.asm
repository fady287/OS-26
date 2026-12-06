
obj/user/MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 de 02 00 00       	call   800314 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// Scenario that tests the usage of shared variables
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 38             	sub    $0x38,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	6a 01                	push   $0x1
  800043:	6a 04                	push   $0x4
  800045:	68 80 33 80 00       	push   $0x803380
  80004a:	e8 78 1b 00 00       	call   801bc7 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 3f 1d 00 00       	call   801da2 <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 84 33 80 00       	push   $0x803384
  80006b:	e8 01 06 00 00       	call   800671 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 c1 33 80 00       	push   $0x8033c1
  80007b:	e8 f1 05 00 00       	call   800671 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 cf 33 80 00       	push   $0x8033cf
  80008b:	e8 e1 05 00 00       	call   800671 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 e0 33 80 00       	push   $0x8033e0
  80009b:	e8 d1 05 00 00       	call   800671 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 ef 33 80 00       	push   $0x8033ef
  8000ab:	e8 c1 05 00 00       	call   800671 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp
		select = getchar() ;
  8000b3:	e8 39 02 00 00       	call   8002f1 <getchar>
  8000b8:	88 45 f3             	mov    %al,-0xd(%ebp)
		cputchar(select);
  8000bb:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  8000bf:	83 ec 0c             	sub    $0xc,%esp
  8000c2:	50                   	push   %eax
  8000c3:	e8 0a 02 00 00       	call   8002d2 <cputchar>
  8000c8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	6a 0a                	push   $0xa
  8000d0:	e8 fd 01 00 00       	call   8002d2 <cputchar>
  8000d5:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  8000d8:	e8 df 1c 00 00       	call   801dbc <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 09 34 80 00       	push   $0x803409
  8000e9:	e8 d9 1a 00 00       	call   801bc7 <smalloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	*protType = 0 ;
  8000f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == '1') 		*protType = 1 ;
  8000fd:	80 7d f3 31          	cmpb   $0x31,-0xd(%ebp)
  800101:	75 0b                	jne    80010e <_main+0xd6>
  800103:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800106:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80010c:	eb 0f                	jmp    80011d <_main+0xe5>
	else if (select == '2') *protType = 2 ;
  80010e:	80 7d f3 32          	cmpb   $0x32,-0xd(%ebp)
  800112:	75 09                	jne    80011d <_main+0xe5>
  800114:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800117:	c7 00 02 00 00 00    	movl   $0x2,(%eax)

	struct semaphore T, finished, finishedCountMutex;
	struct uspinlock *sT, *sfinishedCountMutex;
	int *numOfFinished ;
	if (*protType == 1)
  80011d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800120:	8b 00                	mov    (%eax),%eax
  800122:	83 f8 01             	cmp    $0x1,%eax
  800125:	75 44                	jne    80016b <_main+0x133>
	{
		T = create_semaphore("T", 0);
  800127:	8d 45 d4             	lea    -0x2c(%ebp),%eax
  80012a:	83 ec 04             	sub    $0x4,%esp
  80012d:	6a 00                	push   $0x0
  80012f:	68 12 34 80 00       	push   $0x803412
  800134:	50                   	push   %eax
  800135:	e8 c3 2c 00 00       	call   802dfd <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 14 34 80 00       	push   $0x803414
  80014a:	50                   	push   %eax
  80014b:	e8 ad 2c 00 00       	call   802dfd <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 1d 34 80 00       	push   $0x80341d
  800160:	50                   	push   %eax
  800161:	e8 97 2c 00 00       	call   802dfd <create_semaphore>
  800166:	83 c4 0c             	add    $0xc,%esp
  800169:	eb 62                	jmp    8001cd <_main+0x195>
	}
	else if (*protType == 2)
  80016b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80016e:	8b 00                	mov    (%eax),%eax
  800170:	83 f8 02             	cmp    $0x2,%eax
  800173:	75 58                	jne    8001cd <_main+0x195>
	{
		sT = smalloc("T", sizeof(struct uspinlock), 1);
  800175:	83 ec 04             	sub    $0x4,%esp
  800178:	6a 01                	push   $0x1
  80017a:	6a 44                	push   $0x44
  80017c:	68 12 34 80 00       	push   $0x803412
  800181:	e8 41 1a 00 00       	call   801bc7 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 12 34 80 00       	push   $0x803412
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 d2 2c 00 00       	call   802e70 <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 1d 34 80 00       	push   $0x80341d
  8001ad:	e8 15 1a 00 00       	call   801bc7 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 1d 34 80 00       	push   $0x80341d
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 a6 2c 00 00       	call   802e70 <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 30 34 80 00       	push   $0x803430
  8001d9:	e8 e9 19 00 00       	call   801bc7 <smalloc>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	*numOfFinished = 0 ;
  8001e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8001ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f2:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8001f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001fd:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800203:	a1 20 40 80 00       	mov    0x804020,%eax
  800208:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80020e:	51                   	push   %ecx
  80020f:	52                   	push   %edx
  800210:	50                   	push   %eax
  800211:	68 3e 34 80 00       	push   $0x80343e
  800216:	e8 91 1d 00 00       	call   801fac <sys_create_env>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800221:	a1 20 40 80 00       	mov    0x804020,%eax
  800226:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  80022c:	a1 20 40 80 00       	mov    0x804020,%eax
  800231:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800237:	a1 20 40 80 00       	mov    0x804020,%eax
  80023c:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800242:	51                   	push   %ecx
  800243:	52                   	push   %edx
  800244:	50                   	push   %eax
  800245:	68 48 34 80 00       	push   $0x803448
  80024a:	e8 5d 1d 00 00       	call   801fac <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 6a 1d 00 00       	call   801fca <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 5c 1d 00 00       	call   801fca <sys_run_env>
  80026e:	83 c4 10             	add    $0x10,%esp

	/*[5] WAIT TILL FINISHING BOTH PROCESSES*/
	if (*protType == 1)
  800271:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800274:	8b 00                	mov    (%eax),%eax
  800276:	83 f8 01             	cmp    $0x1,%eax
  800279:	75 1c                	jne    800297 <_main+0x25f>
	{
		wait_semaphore(finished);
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	ff 75 d0             	pushl  -0x30(%ebp)
  800281:	e8 ab 2b 00 00       	call   802e31 <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 9d 2b 00 00       	call   802e31 <wait_semaphore>
  800294:	83 c4 10             	add    $0x10,%esp
	}
	if (*protType == 2)
  800297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	83 f8 02             	cmp    $0x2,%eax
  80029f:	75 0d                	jne    8002ae <_main+0x276>
	{
		while (*numOfFinished != 2) ;
  8002a1:	90                   	nop
  8002a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002a5:	8b 00                	mov    (%eax),%eax
  8002a7:	83 f8 02             	cmp    $0x2,%eax
  8002aa:	75 f6                	jne    8002a2 <_main+0x26a>
  8002ac:	eb 0b                	jmp    8002b9 <_main+0x281>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8002ae:	90                   	nop
  8002af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002b2:	8b 00                	mov    (%eax),%eax
  8002b4:	83 f8 02             	cmp    $0x2,%eax
  8002b7:	75 f6                	jne    8002af <_main+0x277>
	}

	/*[6] PRINT X*/
	atomic_cprintf("%~Final value of X = %d\n", *X);
  8002b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002bc:	8b 00                	mov    (%eax),%eax
  8002be:	83 ec 08             	sub    $0x8,%esp
  8002c1:	50                   	push   %eax
  8002c2:	68 52 34 80 00       	push   $0x803452
  8002c7:	e8 17 04 00 00       	call   8006e3 <atomic_cprintf>
  8002cc:	83 c4 10             	add    $0x10,%esp

	return;
  8002cf:	90                   	nop
}
  8002d0:	c9                   	leave  
  8002d1:	c3                   	ret    

008002d2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8002d2:	55                   	push   %ebp
  8002d3:	89 e5                	mov    %esp,%ebp
  8002d5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8002d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002db:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8002de:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002e2:	83 ec 0c             	sub    $0xc,%esp
  8002e5:	50                   	push   %eax
  8002e6:	e8 ff 1b 00 00       	call   801eea <sys_cputc>
  8002eb:	83 c4 10             	add    $0x10,%esp
}
  8002ee:	90                   	nop
  8002ef:	c9                   	leave  
  8002f0:	c3                   	ret    

008002f1 <getchar>:


int
getchar(void)
{
  8002f1:	55                   	push   %ebp
  8002f2:	89 e5                	mov    %esp,%ebp
  8002f4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8002f7:	e8 8d 1a 00 00       	call   801d89 <sys_cgetc>
  8002fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800303:	74 f2                	je     8002f7 <getchar+0x6>
	return c;
  800305:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800308:	c9                   	leave  
  800309:	c3                   	ret    

0080030a <iscons>:

int iscons(int fdnum)
{
  80030a:	55                   	push   %ebp
  80030b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80030d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800312:	5d                   	pop    %ebp
  800313:	c3                   	ret    

00800314 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800314:	55                   	push   %ebp
  800315:	89 e5                	mov    %esp,%ebp
  800317:	57                   	push   %edi
  800318:	56                   	push   %esi
  800319:	53                   	push   %ebx
  80031a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800320:	e8 f5 1c 00 00       	call   80201a <sys_getenvindex>
  800325:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800328:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80032b:	89 d0                	mov    %edx,%eax
  80032d:	c1 e0 03             	shl    $0x3,%eax
  800330:	01 d0                	add    %edx,%eax
  800332:	c1 e0 07             	shl    $0x7,%eax
  800335:	01 d0                	add    %edx,%eax
  800337:	c1 e0 02             	shl    $0x2,%eax
  80033a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80033f:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800344:	a1 20 40 80 00       	mov    0x804020,%eax
  800349:	8a 40 18             	mov    0x18(%eax),%al
  80034c:	84 c0                	test   %al,%al
  80034e:	74 0d                	je     80035d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800350:	a1 20 40 80 00       	mov    0x804020,%eax
  800355:	83 c0 18             	add    $0x18,%eax
  800358:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80035d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800361:	7e 0a                	jle    80036d <libmain+0x59>
		binaryname = argv[0];
  800363:	8b 45 0c             	mov    0xc(%ebp),%eax
  800366:	8b 00                	mov    (%eax),%eax
  800368:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80036d:	83 ec 08             	sub    $0x8,%esp
  800370:	ff 75 0c             	pushl  0xc(%ebp)
  800373:	ff 75 08             	pushl  0x8(%ebp)
  800376:	e8 bd fc ff ff       	call   800038 <_main>
  80037b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80037e:	a1 00 40 80 00       	mov    0x804000,%eax
  800383:	85 c0                	test   %eax,%eax
  800385:	0f 84 d4 01 00 00    	je     80055f <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80038b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800391:	bb e7 35 80 00       	mov    $0x8035e7,%ebx
  800396:	ba 0e 00 00 00       	mov    $0xe,%edx
  80039b:	89 c7                	mov    %eax,%edi
  80039d:	89 de                	mov    %ebx,%esi
  80039f:	89 d1                	mov    %edx,%ecx
  8003a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8003a9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8003ae:	b0 00                	mov    $0x0,%al
  8003b0:	89 d7                	mov    %edx,%edi
  8003b2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8003b4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8003bb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003c8:	50                   	push   %eax
  8003c9:	e8 4c 1e 00 00       	call   80221a <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 cc 19 00 00       	call   801da2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 84 34 80 00       	push   $0x803484
  8003de:	e8 8e 02 00 00       	call   800671 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 46 1e 00 00       	call   802238 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb 4b 36 80 00       	mov    $0x80364b,%ebx
  800400:	ba 11 00 00 00       	mov    $0x11,%edx
  800405:	89 c7                	mov    %eax,%edi
  800407:	89 de                	mov    %ebx,%esi
  800409:	89 d1                	mov    %edx,%ecx
  80040b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80040d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800410:	b9 53 00 00 00       	mov    $0x53,%ecx
  800415:	b0 00                	mov    $0x0,%al
  800417:	89 d7                	mov    %edx,%edi
  800419:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80041b:	83 ec 08             	sub    $0x8,%esp
  80041e:	ff 75 dc             	pushl  -0x24(%ebp)
  800421:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800427:	50                   	push   %eax
  800428:	e8 ed 1d 00 00       	call   80221a <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 ac 34 80 00       	push   $0x8034ac
  80043b:	e8 31 02 00 00       	call   800671 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	eb 59                	jmp    80049e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800450:	a1 20 40 80 00       	mov    0x804020,%eax
  800455:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	52                   	push   %edx
  80045f:	50                   	push   %eax
  800460:	68 d0 34 80 00       	push   $0x8034d0
  800465:	e8 07 02 00 00       	call   800671 <cprintf>
  80046a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046d:	a1 20 40 80 00       	mov    0x804020,%eax
  800472:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800478:	a1 20 40 80 00       	mov    0x804020,%eax
  80047d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800483:	a1 20 40 80 00       	mov    0x804020,%eax
  800488:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80048e:	51                   	push   %ecx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	68 fc 34 80 00       	push   $0x8034fc
  800496:	e8 d6 01 00 00       	call   800671 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 59 35 80 00       	push   $0x803559
  8004b2:	e8 ba 01 00 00       	call   800671 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 72 35 80 00       	push   $0x803572
  8004c2:	e8 aa 01 00 00       	call   800671 <cprintf>
  8004c7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004d1:	eb 29                	jmp    8004fc <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004db:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004e1:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8004e5:	83 ec 04             	sub    $0x4,%esp
  8004e8:	50                   	push   %eax
  8004e9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004ec:	68 8e 35 80 00       	push   $0x80358e
  8004f1:	e8 7b 01 00 00       	call   800671 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f9:	ff 45 e4             	incl   -0x1c(%ebp)
  8004fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800500:	7e d1                	jle    8004d3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800502:	83 ec 0c             	sub    $0xc,%esp
  800505:	68 9d 35 80 00       	push   $0x80359d
  80050a:	e8 62 01 00 00       	call   800671 <cprintf>
  80050f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800512:	a1 20 40 80 00       	mov    0x804020,%eax
  800517:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80051d:	83 ec 08             	sub    $0x8,%esp
  800520:	50                   	push   %eax
  800521:	68 a4 35 80 00       	push   $0x8035a4
  800526:	e8 46 01 00 00       	call   800671 <cprintf>
  80052b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052e:	a1 20 40 80 00       	mov    0x804020,%eax
  800533:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800539:	83 ec 08             	sub    $0x8,%esp
  80053c:	50                   	push   %eax
  80053d:	68 c4 35 80 00       	push   $0x8035c4
  800542:	e8 2a 01 00 00       	call   800671 <cprintf>
  800547:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	68 84 34 80 00       	push   $0x803484
  800552:	e8 1a 01 00 00       	call   800671 <cprintf>
  800557:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80055a:	e8 5d 18 00 00       	call   801dbc <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80055f:	e8 1f 00 00 00       	call   800583 <exit>
}
  800564:	90                   	nop
  800565:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800568:	5b                   	pop    %ebx
  800569:	5e                   	pop    %esi
  80056a:	5f                   	pop    %edi
  80056b:	5d                   	pop    %ebp
  80056c:	c3                   	ret    

0080056d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80056d:	55                   	push   %ebp
  80056e:	89 e5                	mov    %esp,%ebp
  800570:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800573:	83 ec 0c             	sub    $0xc,%esp
  800576:	6a 00                	push   $0x0
  800578:	e8 69 1a 00 00       	call   801fe6 <sys_destroy_env>
  80057d:	83 c4 10             	add    $0x10,%esp
}
  800580:	90                   	nop
  800581:	c9                   	leave  
  800582:	c3                   	ret    

00800583 <exit>:

void
exit(void)
{
  800583:	55                   	push   %ebp
  800584:	89 e5                	mov    %esp,%ebp
  800586:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800589:	e8 be 1a 00 00       	call   80204c <sys_exit_env>
}
  80058e:	90                   	nop
  80058f:	c9                   	leave  
  800590:	c3                   	ret    

00800591 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800591:	55                   	push   %ebp
  800592:	89 e5                	mov    %esp,%ebp
  800594:	53                   	push   %ebx
  800595:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800598:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059b:	8b 00                	mov    (%eax),%eax
  80059d:	8d 48 01             	lea    0x1(%eax),%ecx
  8005a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a3:	89 0a                	mov    %ecx,(%edx)
  8005a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8005a8:	88 d1                	mov    %dl,%cl
  8005aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ad:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005bb:	75 30                	jne    8005ed <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005bd:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005c3:	a0 40 40 80 00       	mov    0x804040,%al
  8005c8:	0f b6 c0             	movzbl %al,%eax
  8005cb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005ce:	8b 09                	mov    (%ecx),%ecx
  8005d0:	89 cb                	mov    %ecx,%ebx
  8005d2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d5:	83 c1 08             	add    $0x8,%ecx
  8005d8:	52                   	push   %edx
  8005d9:	50                   	push   %eax
  8005da:	53                   	push   %ebx
  8005db:	51                   	push   %ecx
  8005dc:	e8 7d 17 00 00       	call   801d5e <sys_cputs>
  8005e1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f0:	8b 40 04             	mov    0x4(%eax),%eax
  8005f3:	8d 50 01             	lea    0x1(%eax),%edx
  8005f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f9:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005fc:	90                   	nop
  8005fd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800600:	c9                   	leave  
  800601:	c3                   	ret    

00800602 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800602:	55                   	push   %ebp
  800603:	89 e5                	mov    %esp,%ebp
  800605:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80060b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800612:	00 00 00 
	b.cnt = 0;
  800615:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80061c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80061f:	ff 75 0c             	pushl  0xc(%ebp)
  800622:	ff 75 08             	pushl  0x8(%ebp)
  800625:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80062b:	50                   	push   %eax
  80062c:	68 91 05 80 00       	push   $0x800591
  800631:	e8 5a 02 00 00       	call   800890 <vprintfmt>
  800636:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800639:	8b 15 28 41 80 00    	mov    0x804128,%edx
  80063f:	a0 40 40 80 00       	mov    0x804040,%al
  800644:	0f b6 c0             	movzbl %al,%eax
  800647:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80064d:	52                   	push   %edx
  80064e:	50                   	push   %eax
  80064f:	51                   	push   %ecx
  800650:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800656:	83 c0 08             	add    $0x8,%eax
  800659:	50                   	push   %eax
  80065a:	e8 ff 16 00 00       	call   801d5e <sys_cputs>
  80065f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800662:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800669:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80066f:	c9                   	leave  
  800670:	c3                   	ret    

00800671 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800671:	55                   	push   %ebp
  800672:	89 e5                	mov    %esp,%ebp
  800674:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800677:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80067e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800681:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800684:	8b 45 08             	mov    0x8(%ebp),%eax
  800687:	83 ec 08             	sub    $0x8,%esp
  80068a:	ff 75 f4             	pushl  -0xc(%ebp)
  80068d:	50                   	push   %eax
  80068e:	e8 6f ff ff ff       	call   800602 <vcprintf>
  800693:	83 c4 10             	add    $0x10,%esp
  800696:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800699:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069c:	c9                   	leave  
  80069d:	c3                   	ret    

0080069e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80069e:	55                   	push   %ebp
  80069f:	89 e5                	mov    %esp,%ebp
  8006a1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a4:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ae:	c1 e0 08             	shl    $0x8,%eax
  8006b1:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  8006b6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b9:	83 c0 04             	add    $0x4,%eax
  8006bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c2:	83 ec 08             	sub    $0x8,%esp
  8006c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c8:	50                   	push   %eax
  8006c9:	e8 34 ff ff ff       	call   800602 <vcprintf>
  8006ce:	83 c4 10             	add    $0x10,%esp
  8006d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006d4:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  8006db:	07 00 00 

	return cnt;
  8006de:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e1:	c9                   	leave  
  8006e2:	c3                   	ret    

008006e3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006e3:	55                   	push   %ebp
  8006e4:	89 e5                	mov    %esp,%ebp
  8006e6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006e9:	e8 b4 16 00 00       	call   801da2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006ee:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f7:	83 ec 08             	sub    $0x8,%esp
  8006fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8006fd:	50                   	push   %eax
  8006fe:	e8 ff fe ff ff       	call   800602 <vcprintf>
  800703:	83 c4 10             	add    $0x10,%esp
  800706:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800709:	e8 ae 16 00 00       	call   801dbc <sys_unlock_cons>
	return cnt;
  80070e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800711:	c9                   	leave  
  800712:	c3                   	ret    

00800713 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800713:	55                   	push   %ebp
  800714:	89 e5                	mov    %esp,%ebp
  800716:	53                   	push   %ebx
  800717:	83 ec 14             	sub    $0x14,%esp
  80071a:	8b 45 10             	mov    0x10(%ebp),%eax
  80071d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800720:	8b 45 14             	mov    0x14(%ebp),%eax
  800723:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800726:	8b 45 18             	mov    0x18(%ebp),%eax
  800729:	ba 00 00 00 00       	mov    $0x0,%edx
  80072e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800731:	77 55                	ja     800788 <printnum+0x75>
  800733:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800736:	72 05                	jb     80073d <printnum+0x2a>
  800738:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80073b:	77 4b                	ja     800788 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80073d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800740:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800743:	8b 45 18             	mov    0x18(%ebp),%eax
  800746:	ba 00 00 00 00       	mov    $0x0,%edx
  80074b:	52                   	push   %edx
  80074c:	50                   	push   %eax
  80074d:	ff 75 f4             	pushl  -0xc(%ebp)
  800750:	ff 75 f0             	pushl  -0x10(%ebp)
  800753:	e8 c4 29 00 00       	call   80311c <__udivdi3>
  800758:	83 c4 10             	add    $0x10,%esp
  80075b:	83 ec 04             	sub    $0x4,%esp
  80075e:	ff 75 20             	pushl  0x20(%ebp)
  800761:	53                   	push   %ebx
  800762:	ff 75 18             	pushl  0x18(%ebp)
  800765:	52                   	push   %edx
  800766:	50                   	push   %eax
  800767:	ff 75 0c             	pushl  0xc(%ebp)
  80076a:	ff 75 08             	pushl  0x8(%ebp)
  80076d:	e8 a1 ff ff ff       	call   800713 <printnum>
  800772:	83 c4 20             	add    $0x20,%esp
  800775:	eb 1a                	jmp    800791 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800777:	83 ec 08             	sub    $0x8,%esp
  80077a:	ff 75 0c             	pushl  0xc(%ebp)
  80077d:	ff 75 20             	pushl  0x20(%ebp)
  800780:	8b 45 08             	mov    0x8(%ebp),%eax
  800783:	ff d0                	call   *%eax
  800785:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800788:	ff 4d 1c             	decl   0x1c(%ebp)
  80078b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80078f:	7f e6                	jg     800777 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800791:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800794:	bb 00 00 00 00       	mov    $0x0,%ebx
  800799:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80079c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80079f:	53                   	push   %ebx
  8007a0:	51                   	push   %ecx
  8007a1:	52                   	push   %edx
  8007a2:	50                   	push   %eax
  8007a3:	e8 84 2a 00 00       	call   80322c <__umoddi3>
  8007a8:	83 c4 10             	add    $0x10,%esp
  8007ab:	05 d4 38 80 00       	add    $0x8038d4,%eax
  8007b0:	8a 00                	mov    (%eax),%al
  8007b2:	0f be c0             	movsbl %al,%eax
  8007b5:	83 ec 08             	sub    $0x8,%esp
  8007b8:	ff 75 0c             	pushl  0xc(%ebp)
  8007bb:	50                   	push   %eax
  8007bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bf:	ff d0                	call   *%eax
  8007c1:	83 c4 10             	add    $0x10,%esp
}
  8007c4:	90                   	nop
  8007c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007c8:	c9                   	leave  
  8007c9:	c3                   	ret    

008007ca <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007ca:	55                   	push   %ebp
  8007cb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007cd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007d1:	7e 1c                	jle    8007ef <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	8d 50 08             	lea    0x8(%eax),%edx
  8007db:	8b 45 08             	mov    0x8(%ebp),%eax
  8007de:	89 10                	mov    %edx,(%eax)
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	8b 00                	mov    (%eax),%eax
  8007e5:	83 e8 08             	sub    $0x8,%eax
  8007e8:	8b 50 04             	mov    0x4(%eax),%edx
  8007eb:	8b 00                	mov    (%eax),%eax
  8007ed:	eb 40                	jmp    80082f <getuint+0x65>
	else if (lflag)
  8007ef:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f3:	74 1e                	je     800813 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f8:	8b 00                	mov    (%eax),%eax
  8007fa:	8d 50 04             	lea    0x4(%eax),%edx
  8007fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800800:	89 10                	mov    %edx,(%eax)
  800802:	8b 45 08             	mov    0x8(%ebp),%eax
  800805:	8b 00                	mov    (%eax),%eax
  800807:	83 e8 04             	sub    $0x4,%eax
  80080a:	8b 00                	mov    (%eax),%eax
  80080c:	ba 00 00 00 00       	mov    $0x0,%edx
  800811:	eb 1c                	jmp    80082f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800813:	8b 45 08             	mov    0x8(%ebp),%eax
  800816:	8b 00                	mov    (%eax),%eax
  800818:	8d 50 04             	lea    0x4(%eax),%edx
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	89 10                	mov    %edx,(%eax)
  800820:	8b 45 08             	mov    0x8(%ebp),%eax
  800823:	8b 00                	mov    (%eax),%eax
  800825:	83 e8 04             	sub    $0x4,%eax
  800828:	8b 00                	mov    (%eax),%eax
  80082a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80082f:	5d                   	pop    %ebp
  800830:	c3                   	ret    

00800831 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800831:	55                   	push   %ebp
  800832:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800834:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800838:	7e 1c                	jle    800856 <getint+0x25>
		return va_arg(*ap, long long);
  80083a:	8b 45 08             	mov    0x8(%ebp),%eax
  80083d:	8b 00                	mov    (%eax),%eax
  80083f:	8d 50 08             	lea    0x8(%eax),%edx
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	89 10                	mov    %edx,(%eax)
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	8b 00                	mov    (%eax),%eax
  80084c:	83 e8 08             	sub    $0x8,%eax
  80084f:	8b 50 04             	mov    0x4(%eax),%edx
  800852:	8b 00                	mov    (%eax),%eax
  800854:	eb 38                	jmp    80088e <getint+0x5d>
	else if (lflag)
  800856:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80085a:	74 1a                	je     800876 <getint+0x45>
		return va_arg(*ap, long);
  80085c:	8b 45 08             	mov    0x8(%ebp),%eax
  80085f:	8b 00                	mov    (%eax),%eax
  800861:	8d 50 04             	lea    0x4(%eax),%edx
  800864:	8b 45 08             	mov    0x8(%ebp),%eax
  800867:	89 10                	mov    %edx,(%eax)
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	8b 00                	mov    (%eax),%eax
  80086e:	83 e8 04             	sub    $0x4,%eax
  800871:	8b 00                	mov    (%eax),%eax
  800873:	99                   	cltd   
  800874:	eb 18                	jmp    80088e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800876:	8b 45 08             	mov    0x8(%ebp),%eax
  800879:	8b 00                	mov    (%eax),%eax
  80087b:	8d 50 04             	lea    0x4(%eax),%edx
  80087e:	8b 45 08             	mov    0x8(%ebp),%eax
  800881:	89 10                	mov    %edx,(%eax)
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	8b 00                	mov    (%eax),%eax
  800888:	83 e8 04             	sub    $0x4,%eax
  80088b:	8b 00                	mov    (%eax),%eax
  80088d:	99                   	cltd   
}
  80088e:	5d                   	pop    %ebp
  80088f:	c3                   	ret    

00800890 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800890:	55                   	push   %ebp
  800891:	89 e5                	mov    %esp,%ebp
  800893:	56                   	push   %esi
  800894:	53                   	push   %ebx
  800895:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800898:	eb 17                	jmp    8008b1 <vprintfmt+0x21>
			if (ch == '\0')
  80089a:	85 db                	test   %ebx,%ebx
  80089c:	0f 84 c1 03 00 00    	je     800c63 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008a2:	83 ec 08             	sub    $0x8,%esp
  8008a5:	ff 75 0c             	pushl  0xc(%ebp)
  8008a8:	53                   	push   %ebx
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	ff d0                	call   *%eax
  8008ae:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b4:	8d 50 01             	lea    0x1(%eax),%edx
  8008b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ba:	8a 00                	mov    (%eax),%al
  8008bc:	0f b6 d8             	movzbl %al,%ebx
  8008bf:	83 fb 25             	cmp    $0x25,%ebx
  8008c2:	75 d6                	jne    80089a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008c4:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008c8:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008cf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008d6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008dd:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e7:	8d 50 01             	lea    0x1(%eax),%edx
  8008ea:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ed:	8a 00                	mov    (%eax),%al
  8008ef:	0f b6 d8             	movzbl %al,%ebx
  8008f2:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008f5:	83 f8 5b             	cmp    $0x5b,%eax
  8008f8:	0f 87 3d 03 00 00    	ja     800c3b <vprintfmt+0x3ab>
  8008fe:	8b 04 85 f8 38 80 00 	mov    0x8038f8(,%eax,4),%eax
  800905:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800907:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80090b:	eb d7                	jmp    8008e4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80090d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800911:	eb d1                	jmp    8008e4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800913:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80091a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80091d:	89 d0                	mov    %edx,%eax
  80091f:	c1 e0 02             	shl    $0x2,%eax
  800922:	01 d0                	add    %edx,%eax
  800924:	01 c0                	add    %eax,%eax
  800926:	01 d8                	add    %ebx,%eax
  800928:	83 e8 30             	sub    $0x30,%eax
  80092b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80092e:	8b 45 10             	mov    0x10(%ebp),%eax
  800931:	8a 00                	mov    (%eax),%al
  800933:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800936:	83 fb 2f             	cmp    $0x2f,%ebx
  800939:	7e 3e                	jle    800979 <vprintfmt+0xe9>
  80093b:	83 fb 39             	cmp    $0x39,%ebx
  80093e:	7f 39                	jg     800979 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800940:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800943:	eb d5                	jmp    80091a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800945:	8b 45 14             	mov    0x14(%ebp),%eax
  800948:	83 c0 04             	add    $0x4,%eax
  80094b:	89 45 14             	mov    %eax,0x14(%ebp)
  80094e:	8b 45 14             	mov    0x14(%ebp),%eax
  800951:	83 e8 04             	sub    $0x4,%eax
  800954:	8b 00                	mov    (%eax),%eax
  800956:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800959:	eb 1f                	jmp    80097a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80095b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095f:	79 83                	jns    8008e4 <vprintfmt+0x54>
				width = 0;
  800961:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800968:	e9 77 ff ff ff       	jmp    8008e4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80096d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800974:	e9 6b ff ff ff       	jmp    8008e4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800979:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80097a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097e:	0f 89 60 ff ff ff    	jns    8008e4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800984:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800987:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80098a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800991:	e9 4e ff ff ff       	jmp    8008e4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800996:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800999:	e9 46 ff ff ff       	jmp    8008e4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80099e:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a1:	83 c0 04             	add    $0x4,%eax
  8009a4:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009aa:	83 e8 04             	sub    $0x4,%eax
  8009ad:	8b 00                	mov    (%eax),%eax
  8009af:	83 ec 08             	sub    $0x8,%esp
  8009b2:	ff 75 0c             	pushl  0xc(%ebp)
  8009b5:	50                   	push   %eax
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	ff d0                	call   *%eax
  8009bb:	83 c4 10             	add    $0x10,%esp
			break;
  8009be:	e9 9b 02 00 00       	jmp    800c5e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c6:	83 c0 04             	add    $0x4,%eax
  8009c9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cf:	83 e8 04             	sub    $0x4,%eax
  8009d2:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009d4:	85 db                	test   %ebx,%ebx
  8009d6:	79 02                	jns    8009da <vprintfmt+0x14a>
				err = -err;
  8009d8:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009da:	83 fb 64             	cmp    $0x64,%ebx
  8009dd:	7f 0b                	jg     8009ea <vprintfmt+0x15a>
  8009df:	8b 34 9d 40 37 80 00 	mov    0x803740(,%ebx,4),%esi
  8009e6:	85 f6                	test   %esi,%esi
  8009e8:	75 19                	jne    800a03 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009ea:	53                   	push   %ebx
  8009eb:	68 e5 38 80 00       	push   $0x8038e5
  8009f0:	ff 75 0c             	pushl  0xc(%ebp)
  8009f3:	ff 75 08             	pushl  0x8(%ebp)
  8009f6:	e8 70 02 00 00       	call   800c6b <printfmt>
  8009fb:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009fe:	e9 5b 02 00 00       	jmp    800c5e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a03:	56                   	push   %esi
  800a04:	68 ee 38 80 00       	push   $0x8038ee
  800a09:	ff 75 0c             	pushl  0xc(%ebp)
  800a0c:	ff 75 08             	pushl  0x8(%ebp)
  800a0f:	e8 57 02 00 00       	call   800c6b <printfmt>
  800a14:	83 c4 10             	add    $0x10,%esp
			break;
  800a17:	e9 42 02 00 00       	jmp    800c5e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a1c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1f:	83 c0 04             	add    $0x4,%eax
  800a22:	89 45 14             	mov    %eax,0x14(%ebp)
  800a25:	8b 45 14             	mov    0x14(%ebp),%eax
  800a28:	83 e8 04             	sub    $0x4,%eax
  800a2b:	8b 30                	mov    (%eax),%esi
  800a2d:	85 f6                	test   %esi,%esi
  800a2f:	75 05                	jne    800a36 <vprintfmt+0x1a6>
				p = "(null)";
  800a31:	be f1 38 80 00       	mov    $0x8038f1,%esi
			if (width > 0 && padc != '-')
  800a36:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a3a:	7e 6d                	jle    800aa9 <vprintfmt+0x219>
  800a3c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a40:	74 67                	je     800aa9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a42:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a45:	83 ec 08             	sub    $0x8,%esp
  800a48:	50                   	push   %eax
  800a49:	56                   	push   %esi
  800a4a:	e8 1e 03 00 00       	call   800d6d <strnlen>
  800a4f:	83 c4 10             	add    $0x10,%esp
  800a52:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a55:	eb 16                	jmp    800a6d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a57:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a5b:	83 ec 08             	sub    $0x8,%esp
  800a5e:	ff 75 0c             	pushl  0xc(%ebp)
  800a61:	50                   	push   %eax
  800a62:	8b 45 08             	mov    0x8(%ebp),%eax
  800a65:	ff d0                	call   *%eax
  800a67:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a6d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a71:	7f e4                	jg     800a57 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a73:	eb 34                	jmp    800aa9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a75:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a79:	74 1c                	je     800a97 <vprintfmt+0x207>
  800a7b:	83 fb 1f             	cmp    $0x1f,%ebx
  800a7e:	7e 05                	jle    800a85 <vprintfmt+0x1f5>
  800a80:	83 fb 7e             	cmp    $0x7e,%ebx
  800a83:	7e 12                	jle    800a97 <vprintfmt+0x207>
					putch('?', putdat);
  800a85:	83 ec 08             	sub    $0x8,%esp
  800a88:	ff 75 0c             	pushl  0xc(%ebp)
  800a8b:	6a 3f                	push   $0x3f
  800a8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a90:	ff d0                	call   *%eax
  800a92:	83 c4 10             	add    $0x10,%esp
  800a95:	eb 0f                	jmp    800aa6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a97:	83 ec 08             	sub    $0x8,%esp
  800a9a:	ff 75 0c             	pushl  0xc(%ebp)
  800a9d:	53                   	push   %ebx
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	ff d0                	call   *%eax
  800aa3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa6:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa9:	89 f0                	mov    %esi,%eax
  800aab:	8d 70 01             	lea    0x1(%eax),%esi
  800aae:	8a 00                	mov    (%eax),%al
  800ab0:	0f be d8             	movsbl %al,%ebx
  800ab3:	85 db                	test   %ebx,%ebx
  800ab5:	74 24                	je     800adb <vprintfmt+0x24b>
  800ab7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800abb:	78 b8                	js     800a75 <vprintfmt+0x1e5>
  800abd:	ff 4d e0             	decl   -0x20(%ebp)
  800ac0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac4:	79 af                	jns    800a75 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac6:	eb 13                	jmp    800adb <vprintfmt+0x24b>
				putch(' ', putdat);
  800ac8:	83 ec 08             	sub    $0x8,%esp
  800acb:	ff 75 0c             	pushl  0xc(%ebp)
  800ace:	6a 20                	push   $0x20
  800ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad3:	ff d0                	call   *%eax
  800ad5:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad8:	ff 4d e4             	decl   -0x1c(%ebp)
  800adb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800adf:	7f e7                	jg     800ac8 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ae1:	e9 78 01 00 00       	jmp    800c5e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ae6:	83 ec 08             	sub    $0x8,%esp
  800ae9:	ff 75 e8             	pushl  -0x18(%ebp)
  800aec:	8d 45 14             	lea    0x14(%ebp),%eax
  800aef:	50                   	push   %eax
  800af0:	e8 3c fd ff ff       	call   800831 <getint>
  800af5:	83 c4 10             	add    $0x10,%esp
  800af8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800afb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800afe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b01:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b04:	85 d2                	test   %edx,%edx
  800b06:	79 23                	jns    800b2b <vprintfmt+0x29b>
				putch('-', putdat);
  800b08:	83 ec 08             	sub    $0x8,%esp
  800b0b:	ff 75 0c             	pushl  0xc(%ebp)
  800b0e:	6a 2d                	push   $0x2d
  800b10:	8b 45 08             	mov    0x8(%ebp),%eax
  800b13:	ff d0                	call   *%eax
  800b15:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b1e:	f7 d8                	neg    %eax
  800b20:	83 d2 00             	adc    $0x0,%edx
  800b23:	f7 da                	neg    %edx
  800b25:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b28:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b2b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b32:	e9 bc 00 00 00       	jmp    800bf3 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b37:	83 ec 08             	sub    $0x8,%esp
  800b3a:	ff 75 e8             	pushl  -0x18(%ebp)
  800b3d:	8d 45 14             	lea    0x14(%ebp),%eax
  800b40:	50                   	push   %eax
  800b41:	e8 84 fc ff ff       	call   8007ca <getuint>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b4c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b4f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b56:	e9 98 00 00 00       	jmp    800bf3 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b5b:	83 ec 08             	sub    $0x8,%esp
  800b5e:	ff 75 0c             	pushl  0xc(%ebp)
  800b61:	6a 58                	push   $0x58
  800b63:	8b 45 08             	mov    0x8(%ebp),%eax
  800b66:	ff d0                	call   *%eax
  800b68:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 0c             	pushl  0xc(%ebp)
  800b71:	6a 58                	push   $0x58
  800b73:	8b 45 08             	mov    0x8(%ebp),%eax
  800b76:	ff d0                	call   *%eax
  800b78:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b7b:	83 ec 08             	sub    $0x8,%esp
  800b7e:	ff 75 0c             	pushl  0xc(%ebp)
  800b81:	6a 58                	push   $0x58
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	ff d0                	call   *%eax
  800b88:	83 c4 10             	add    $0x10,%esp
			break;
  800b8b:	e9 ce 00 00 00       	jmp    800c5e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b90:	83 ec 08             	sub    $0x8,%esp
  800b93:	ff 75 0c             	pushl  0xc(%ebp)
  800b96:	6a 30                	push   $0x30
  800b98:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9b:	ff d0                	call   *%eax
  800b9d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 0c             	pushl  0xc(%ebp)
  800ba6:	6a 78                	push   $0x78
  800ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bab:	ff d0                	call   *%eax
  800bad:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bb0:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb3:	83 c0 04             	add    $0x4,%eax
  800bb6:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbc:	83 e8 04             	sub    $0x4,%eax
  800bbf:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bc1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bcb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bd2:	eb 1f                	jmp    800bf3 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bd4:	83 ec 08             	sub    $0x8,%esp
  800bd7:	ff 75 e8             	pushl  -0x18(%ebp)
  800bda:	8d 45 14             	lea    0x14(%ebp),%eax
  800bdd:	50                   	push   %eax
  800bde:	e8 e7 fb ff ff       	call   8007ca <getuint>
  800be3:	83 c4 10             	add    $0x10,%esp
  800be6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bec:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bf3:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bfa:	83 ec 04             	sub    $0x4,%esp
  800bfd:	52                   	push   %edx
  800bfe:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c01:	50                   	push   %eax
  800c02:	ff 75 f4             	pushl  -0xc(%ebp)
  800c05:	ff 75 f0             	pushl  -0x10(%ebp)
  800c08:	ff 75 0c             	pushl  0xc(%ebp)
  800c0b:	ff 75 08             	pushl  0x8(%ebp)
  800c0e:	e8 00 fb ff ff       	call   800713 <printnum>
  800c13:	83 c4 20             	add    $0x20,%esp
			break;
  800c16:	eb 46                	jmp    800c5e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c18:	83 ec 08             	sub    $0x8,%esp
  800c1b:	ff 75 0c             	pushl  0xc(%ebp)
  800c1e:	53                   	push   %ebx
  800c1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c22:	ff d0                	call   *%eax
  800c24:	83 c4 10             	add    $0x10,%esp
			break;
  800c27:	eb 35                	jmp    800c5e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c29:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c30:	eb 2c                	jmp    800c5e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c32:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c39:	eb 23                	jmp    800c5e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c3b:	83 ec 08             	sub    $0x8,%esp
  800c3e:	ff 75 0c             	pushl  0xc(%ebp)
  800c41:	6a 25                	push   $0x25
  800c43:	8b 45 08             	mov    0x8(%ebp),%eax
  800c46:	ff d0                	call   *%eax
  800c48:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c4b:	ff 4d 10             	decl   0x10(%ebp)
  800c4e:	eb 03                	jmp    800c53 <vprintfmt+0x3c3>
  800c50:	ff 4d 10             	decl   0x10(%ebp)
  800c53:	8b 45 10             	mov    0x10(%ebp),%eax
  800c56:	48                   	dec    %eax
  800c57:	8a 00                	mov    (%eax),%al
  800c59:	3c 25                	cmp    $0x25,%al
  800c5b:	75 f3                	jne    800c50 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c5d:	90                   	nop
		}
	}
  800c5e:	e9 35 fc ff ff       	jmp    800898 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c63:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c64:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c67:	5b                   	pop    %ebx
  800c68:	5e                   	pop    %esi
  800c69:	5d                   	pop    %ebp
  800c6a:	c3                   	ret    

00800c6b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c6b:	55                   	push   %ebp
  800c6c:	89 e5                	mov    %esp,%ebp
  800c6e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c71:	8d 45 10             	lea    0x10(%ebp),%eax
  800c74:	83 c0 04             	add    $0x4,%eax
  800c77:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c7d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c80:	50                   	push   %eax
  800c81:	ff 75 0c             	pushl  0xc(%ebp)
  800c84:	ff 75 08             	pushl  0x8(%ebp)
  800c87:	e8 04 fc ff ff       	call   800890 <vprintfmt>
  800c8c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c8f:	90                   	nop
  800c90:	c9                   	leave  
  800c91:	c3                   	ret    

00800c92 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c92:	55                   	push   %ebp
  800c93:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c98:	8b 40 08             	mov    0x8(%eax),%eax
  800c9b:	8d 50 01             	lea    0x1(%eax),%edx
  800c9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca7:	8b 10                	mov    (%eax),%edx
  800ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cac:	8b 40 04             	mov    0x4(%eax),%eax
  800caf:	39 c2                	cmp    %eax,%edx
  800cb1:	73 12                	jae    800cc5 <sprintputch+0x33>
		*b->buf++ = ch;
  800cb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb6:	8b 00                	mov    (%eax),%eax
  800cb8:	8d 48 01             	lea    0x1(%eax),%ecx
  800cbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cbe:	89 0a                	mov    %ecx,(%edx)
  800cc0:	8b 55 08             	mov    0x8(%ebp),%edx
  800cc3:	88 10                	mov    %dl,(%eax)
}
  800cc5:	90                   	nop
  800cc6:	5d                   	pop    %ebp
  800cc7:	c3                   	ret    

00800cc8 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cc8:	55                   	push   %ebp
  800cc9:	89 e5                	mov    %esp,%ebp
  800ccb:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	01 d0                	add    %edx,%eax
  800cdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ce9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ced:	74 06                	je     800cf5 <vsnprintf+0x2d>
  800cef:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf3:	7f 07                	jg     800cfc <vsnprintf+0x34>
		return -E_INVAL;
  800cf5:	b8 03 00 00 00       	mov    $0x3,%eax
  800cfa:	eb 20                	jmp    800d1c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cfc:	ff 75 14             	pushl  0x14(%ebp)
  800cff:	ff 75 10             	pushl  0x10(%ebp)
  800d02:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d05:	50                   	push   %eax
  800d06:	68 92 0c 80 00       	push   $0x800c92
  800d0b:	e8 80 fb ff ff       	call   800890 <vprintfmt>
  800d10:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d16:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d19:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d1c:	c9                   	leave  
  800d1d:	c3                   	ret    

00800d1e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d1e:	55                   	push   %ebp
  800d1f:	89 e5                	mov    %esp,%ebp
  800d21:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d24:	8d 45 10             	lea    0x10(%ebp),%eax
  800d27:	83 c0 04             	add    $0x4,%eax
  800d2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d30:	ff 75 f4             	pushl  -0xc(%ebp)
  800d33:	50                   	push   %eax
  800d34:	ff 75 0c             	pushl  0xc(%ebp)
  800d37:	ff 75 08             	pushl  0x8(%ebp)
  800d3a:	e8 89 ff ff ff       	call   800cc8 <vsnprintf>
  800d3f:	83 c4 10             	add    $0x10,%esp
  800d42:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d45:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d48:	c9                   	leave  
  800d49:	c3                   	ret    

00800d4a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d4a:	55                   	push   %ebp
  800d4b:	89 e5                	mov    %esp,%ebp
  800d4d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d50:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d57:	eb 06                	jmp    800d5f <strlen+0x15>
		n++;
  800d59:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d5c:	ff 45 08             	incl   0x8(%ebp)
  800d5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d62:	8a 00                	mov    (%eax),%al
  800d64:	84 c0                	test   %al,%al
  800d66:	75 f1                	jne    800d59 <strlen+0xf>
		n++;
	return n;
  800d68:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d6b:	c9                   	leave  
  800d6c:	c3                   	ret    

00800d6d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d6d:	55                   	push   %ebp
  800d6e:	89 e5                	mov    %esp,%ebp
  800d70:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d73:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d7a:	eb 09                	jmp    800d85 <strnlen+0x18>
		n++;
  800d7c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d7f:	ff 45 08             	incl   0x8(%ebp)
  800d82:	ff 4d 0c             	decl   0xc(%ebp)
  800d85:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d89:	74 09                	je     800d94 <strnlen+0x27>
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8e:	8a 00                	mov    (%eax),%al
  800d90:	84 c0                	test   %al,%al
  800d92:	75 e8                	jne    800d7c <strnlen+0xf>
		n++;
	return n;
  800d94:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d97:	c9                   	leave  
  800d98:	c3                   	ret    

00800d99 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d99:	55                   	push   %ebp
  800d9a:	89 e5                	mov    %esp,%ebp
  800d9c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800da2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800da5:	90                   	nop
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
  800da9:	8d 50 01             	lea    0x1(%eax),%edx
  800dac:	89 55 08             	mov    %edx,0x8(%ebp)
  800daf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db8:	8a 12                	mov    (%edx),%dl
  800dba:	88 10                	mov    %dl,(%eax)
  800dbc:	8a 00                	mov    (%eax),%al
  800dbe:	84 c0                	test   %al,%al
  800dc0:	75 e4                	jne    800da6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dc2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc5:	c9                   	leave  
  800dc6:	c3                   	ret    

00800dc7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dc7:	55                   	push   %ebp
  800dc8:	89 e5                	mov    %esp,%ebp
  800dca:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dd3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dda:	eb 1f                	jmp    800dfb <strncpy+0x34>
		*dst++ = *src;
  800ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddf:	8d 50 01             	lea    0x1(%eax),%edx
  800de2:	89 55 08             	mov    %edx,0x8(%ebp)
  800de5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de8:	8a 12                	mov    (%edx),%dl
  800dea:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800def:	8a 00                	mov    (%eax),%al
  800df1:	84 c0                	test   %al,%al
  800df3:	74 03                	je     800df8 <strncpy+0x31>
			src++;
  800df5:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800df8:	ff 45 fc             	incl   -0x4(%ebp)
  800dfb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfe:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e01:	72 d9                	jb     800ddc <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e03:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e06:	c9                   	leave  
  800e07:	c3                   	ret    

00800e08 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e08:	55                   	push   %ebp
  800e09:	89 e5                	mov    %esp,%ebp
  800e0b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e11:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e14:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e18:	74 30                	je     800e4a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e1a:	eb 16                	jmp    800e32 <strlcpy+0x2a>
			*dst++ = *src++;
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1f:	8d 50 01             	lea    0x1(%eax),%edx
  800e22:	89 55 08             	mov    %edx,0x8(%ebp)
  800e25:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e28:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e2e:	8a 12                	mov    (%edx),%dl
  800e30:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e32:	ff 4d 10             	decl   0x10(%ebp)
  800e35:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e39:	74 09                	je     800e44 <strlcpy+0x3c>
  800e3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3e:	8a 00                	mov    (%eax),%al
  800e40:	84 c0                	test   %al,%al
  800e42:	75 d8                	jne    800e1c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e50:	29 c2                	sub    %eax,%edx
  800e52:	89 d0                	mov    %edx,%eax
}
  800e54:	c9                   	leave  
  800e55:	c3                   	ret    

00800e56 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e56:	55                   	push   %ebp
  800e57:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e59:	eb 06                	jmp    800e61 <strcmp+0xb>
		p++, q++;
  800e5b:	ff 45 08             	incl   0x8(%ebp)
  800e5e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	84 c0                	test   %al,%al
  800e68:	74 0e                	je     800e78 <strcmp+0x22>
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	8a 10                	mov    (%eax),%dl
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	38 c2                	cmp    %al,%dl
  800e76:	74 e3                	je     800e5b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	0f b6 d0             	movzbl %al,%edx
  800e80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	0f b6 c0             	movzbl %al,%eax
  800e88:	29 c2                	sub    %eax,%edx
  800e8a:	89 d0                	mov    %edx,%eax
}
  800e8c:	5d                   	pop    %ebp
  800e8d:	c3                   	ret    

00800e8e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e91:	eb 09                	jmp    800e9c <strncmp+0xe>
		n--, p++, q++;
  800e93:	ff 4d 10             	decl   0x10(%ebp)
  800e96:	ff 45 08             	incl   0x8(%ebp)
  800e99:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e9c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea0:	74 17                	je     800eb9 <strncmp+0x2b>
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8a 00                	mov    (%eax),%al
  800ea7:	84 c0                	test   %al,%al
  800ea9:	74 0e                	je     800eb9 <strncmp+0x2b>
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8a 10                	mov    (%eax),%dl
  800eb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb3:	8a 00                	mov    (%eax),%al
  800eb5:	38 c2                	cmp    %al,%dl
  800eb7:	74 da                	je     800e93 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eb9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebd:	75 07                	jne    800ec6 <strncmp+0x38>
		return 0;
  800ebf:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec4:	eb 14                	jmp    800eda <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8a 00                	mov    (%eax),%al
  800ecb:	0f b6 d0             	movzbl %al,%edx
  800ece:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	0f b6 c0             	movzbl %al,%eax
  800ed6:	29 c2                	sub    %eax,%edx
  800ed8:	89 d0                	mov    %edx,%eax
}
  800eda:	5d                   	pop    %ebp
  800edb:	c3                   	ret    

00800edc <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800edc:	55                   	push   %ebp
  800edd:	89 e5                	mov    %esp,%ebp
  800edf:	83 ec 04             	sub    $0x4,%esp
  800ee2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee8:	eb 12                	jmp    800efc <strchr+0x20>
		if (*s == c)
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef2:	75 05                	jne    800ef9 <strchr+0x1d>
			return (char *) s;
  800ef4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef7:	eb 11                	jmp    800f0a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ef9:	ff 45 08             	incl   0x8(%ebp)
  800efc:	8b 45 08             	mov    0x8(%ebp),%eax
  800eff:	8a 00                	mov    (%eax),%al
  800f01:	84 c0                	test   %al,%al
  800f03:	75 e5                	jne    800eea <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f05:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f0a:	c9                   	leave  
  800f0b:	c3                   	ret    

00800f0c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f0c:	55                   	push   %ebp
  800f0d:	89 e5                	mov    %esp,%ebp
  800f0f:	83 ec 04             	sub    $0x4,%esp
  800f12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f15:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f18:	eb 0d                	jmp    800f27 <strfind+0x1b>
		if (*s == c)
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f22:	74 0e                	je     800f32 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f24:	ff 45 08             	incl   0x8(%ebp)
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	84 c0                	test   %al,%al
  800f2e:	75 ea                	jne    800f1a <strfind+0xe>
  800f30:	eb 01                	jmp    800f33 <strfind+0x27>
		if (*s == c)
			break;
  800f32:	90                   	nop
	return (char *) s;
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f36:	c9                   	leave  
  800f37:	c3                   	ret    

00800f38 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f38:	55                   	push   %ebp
  800f39:	89 e5                	mov    %esp,%ebp
  800f3b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f44:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f48:	76 63                	jbe    800fad <memset+0x75>
		uint64 data_block = c;
  800f4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4d:	99                   	cltd   
  800f4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f51:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f5e:	c1 e0 08             	shl    $0x8,%eax
  800f61:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f64:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f71:	c1 e0 10             	shl    $0x10,%eax
  800f74:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f77:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f80:	89 c2                	mov    %eax,%edx
  800f82:	b8 00 00 00 00       	mov    $0x0,%eax
  800f87:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f8a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f8d:	eb 18                	jmp    800fa7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f8f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f92:	8d 41 08             	lea    0x8(%ecx),%eax
  800f95:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9e:	89 01                	mov    %eax,(%ecx)
  800fa0:	89 51 04             	mov    %edx,0x4(%ecx)
  800fa3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fa7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fab:	77 e2                	ja     800f8f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb1:	74 23                	je     800fd6 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb9:	eb 0e                	jmp    800fc9 <memset+0x91>
			*p8++ = (uint8)c;
  800fbb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbe:	8d 50 01             	lea    0x1(%eax),%edx
  800fc1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fc9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fcc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fcf:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd2:	85 c0                	test   %eax,%eax
  800fd4:	75 e5                	jne    800fbb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd9:	c9                   	leave  
  800fda:	c3                   	ret    

00800fdb <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fdb:	55                   	push   %ebp
  800fdc:	89 e5                	mov    %esp,%ebp
  800fde:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fe1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fed:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff1:	76 24                	jbe    801017 <memcpy+0x3c>
		while(n >= 8){
  800ff3:	eb 1c                	jmp    801011 <memcpy+0x36>
			*d64 = *s64;
  800ff5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff8:	8b 50 04             	mov    0x4(%eax),%edx
  800ffb:	8b 00                	mov    (%eax),%eax
  800ffd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801000:	89 01                	mov    %eax,(%ecx)
  801002:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801005:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801009:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80100d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801011:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801015:	77 de                	ja     800ff5 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 31                	je     80104e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801023:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801026:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801029:	eb 16                	jmp    801041 <memcpy+0x66>
			*d8++ = *s8++;
  80102b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80102e:	8d 50 01             	lea    0x1(%eax),%edx
  801031:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801034:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801037:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80103d:	8a 12                	mov    (%edx),%dl
  80103f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801041:	8b 45 10             	mov    0x10(%ebp),%eax
  801044:	8d 50 ff             	lea    -0x1(%eax),%edx
  801047:	89 55 10             	mov    %edx,0x10(%ebp)
  80104a:	85 c0                	test   %eax,%eax
  80104c:	75 dd                	jne    80102b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80104e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801051:	c9                   	leave  
  801052:	c3                   	ret    

00801053 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801053:	55                   	push   %ebp
  801054:	89 e5                	mov    %esp,%ebp
  801056:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801059:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
  801062:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801065:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801068:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80106b:	73 50                	jae    8010bd <memmove+0x6a>
  80106d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801070:	8b 45 10             	mov    0x10(%ebp),%eax
  801073:	01 d0                	add    %edx,%eax
  801075:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801078:	76 43                	jbe    8010bd <memmove+0x6a>
		s += n;
  80107a:	8b 45 10             	mov    0x10(%ebp),%eax
  80107d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801080:	8b 45 10             	mov    0x10(%ebp),%eax
  801083:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801086:	eb 10                	jmp    801098 <memmove+0x45>
			*--d = *--s;
  801088:	ff 4d f8             	decl   -0x8(%ebp)
  80108b:	ff 4d fc             	decl   -0x4(%ebp)
  80108e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801091:	8a 10                	mov    (%eax),%dl
  801093:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801096:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801098:	8b 45 10             	mov    0x10(%ebp),%eax
  80109b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80109e:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a1:	85 c0                	test   %eax,%eax
  8010a3:	75 e3                	jne    801088 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010a5:	eb 23                	jmp    8010ca <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010aa:	8d 50 01             	lea    0x1(%eax),%edx
  8010ad:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b9:	8a 12                	mov    (%edx),%dl
  8010bb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c6:	85 c0                	test   %eax,%eax
  8010c8:	75 dd                	jne    8010a7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cd:	c9                   	leave  
  8010ce:	c3                   	ret    

008010cf <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010cf:	55                   	push   %ebp
  8010d0:	89 e5                	mov    %esp,%ebp
  8010d2:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010de:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010e1:	eb 2a                	jmp    80110d <memcmp+0x3e>
		if (*s1 != *s2)
  8010e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e6:	8a 10                	mov    (%eax),%dl
  8010e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	38 c2                	cmp    %al,%dl
  8010ef:	74 16                	je     801107 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f4:	8a 00                	mov    (%eax),%al
  8010f6:	0f b6 d0             	movzbl %al,%edx
  8010f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	0f b6 c0             	movzbl %al,%eax
  801101:	29 c2                	sub    %eax,%edx
  801103:	89 d0                	mov    %edx,%eax
  801105:	eb 18                	jmp    80111f <memcmp+0x50>
		s1++, s2++;
  801107:	ff 45 fc             	incl   -0x4(%ebp)
  80110a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80110d:	8b 45 10             	mov    0x10(%ebp),%eax
  801110:	8d 50 ff             	lea    -0x1(%eax),%edx
  801113:	89 55 10             	mov    %edx,0x10(%ebp)
  801116:	85 c0                	test   %eax,%eax
  801118:	75 c9                	jne    8010e3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80111a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80111f:	c9                   	leave  
  801120:	c3                   	ret    

00801121 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801121:	55                   	push   %ebp
  801122:	89 e5                	mov    %esp,%ebp
  801124:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801127:	8b 55 08             	mov    0x8(%ebp),%edx
  80112a:	8b 45 10             	mov    0x10(%ebp),%eax
  80112d:	01 d0                	add    %edx,%eax
  80112f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801132:	eb 15                	jmp    801149 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	8a 00                	mov    (%eax),%al
  801139:	0f b6 d0             	movzbl %al,%edx
  80113c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113f:	0f b6 c0             	movzbl %al,%eax
  801142:	39 c2                	cmp    %eax,%edx
  801144:	74 0d                	je     801153 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801146:	ff 45 08             	incl   0x8(%ebp)
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80114f:	72 e3                	jb     801134 <memfind+0x13>
  801151:	eb 01                	jmp    801154 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801153:	90                   	nop
	return (void *) s;
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801157:	c9                   	leave  
  801158:	c3                   	ret    

00801159 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801159:	55                   	push   %ebp
  80115a:	89 e5                	mov    %esp,%ebp
  80115c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80115f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801166:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80116d:	eb 03                	jmp    801172 <strtol+0x19>
		s++;
  80116f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	3c 20                	cmp    $0x20,%al
  801179:	74 f4                	je     80116f <strtol+0x16>
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	3c 09                	cmp    $0x9,%al
  801182:	74 eb                	je     80116f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	3c 2b                	cmp    $0x2b,%al
  80118b:	75 05                	jne    801192 <strtol+0x39>
		s++;
  80118d:	ff 45 08             	incl   0x8(%ebp)
  801190:	eb 13                	jmp    8011a5 <strtol+0x4c>
	else if (*s == '-')
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	8a 00                	mov    (%eax),%al
  801197:	3c 2d                	cmp    $0x2d,%al
  801199:	75 0a                	jne    8011a5 <strtol+0x4c>
		s++, neg = 1;
  80119b:	ff 45 08             	incl   0x8(%ebp)
  80119e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011a5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a9:	74 06                	je     8011b1 <strtol+0x58>
  8011ab:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011af:	75 20                	jne    8011d1 <strtol+0x78>
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	3c 30                	cmp    $0x30,%al
  8011b8:	75 17                	jne    8011d1 <strtol+0x78>
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	40                   	inc    %eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	3c 78                	cmp    $0x78,%al
  8011c2:	75 0d                	jne    8011d1 <strtol+0x78>
		s += 2, base = 16;
  8011c4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011c8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011cf:	eb 28                	jmp    8011f9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d5:	75 15                	jne    8011ec <strtol+0x93>
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011da:	8a 00                	mov    (%eax),%al
  8011dc:	3c 30                	cmp    $0x30,%al
  8011de:	75 0c                	jne    8011ec <strtol+0x93>
		s++, base = 8;
  8011e0:	ff 45 08             	incl   0x8(%ebp)
  8011e3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011ea:	eb 0d                	jmp    8011f9 <strtol+0xa0>
	else if (base == 0)
  8011ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f0:	75 07                	jne    8011f9 <strtol+0xa0>
		base = 10;
  8011f2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	3c 2f                	cmp    $0x2f,%al
  801200:	7e 19                	jle    80121b <strtol+0xc2>
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	3c 39                	cmp    $0x39,%al
  801209:	7f 10                	jg     80121b <strtol+0xc2>
			dig = *s - '0';
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	8a 00                	mov    (%eax),%al
  801210:	0f be c0             	movsbl %al,%eax
  801213:	83 e8 30             	sub    $0x30,%eax
  801216:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801219:	eb 42                	jmp    80125d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 60                	cmp    $0x60,%al
  801222:	7e 19                	jle    80123d <strtol+0xe4>
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	3c 7a                	cmp    $0x7a,%al
  80122b:	7f 10                	jg     80123d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	0f be c0             	movsbl %al,%eax
  801235:	83 e8 57             	sub    $0x57,%eax
  801238:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80123b:	eb 20                	jmp    80125d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	3c 40                	cmp    $0x40,%al
  801244:	7e 39                	jle    80127f <strtol+0x126>
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	3c 5a                	cmp    $0x5a,%al
  80124d:	7f 30                	jg     80127f <strtol+0x126>
			dig = *s - 'A' + 10;
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	0f be c0             	movsbl %al,%eax
  801257:	83 e8 37             	sub    $0x37,%eax
  80125a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80125d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801260:	3b 45 10             	cmp    0x10(%ebp),%eax
  801263:	7d 19                	jge    80127e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801265:	ff 45 08             	incl   0x8(%ebp)
  801268:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80126f:	89 c2                	mov    %eax,%edx
  801271:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801274:	01 d0                	add    %edx,%eax
  801276:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801279:	e9 7b ff ff ff       	jmp    8011f9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80127e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80127f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801283:	74 08                	je     80128d <strtol+0x134>
		*endptr = (char *) s;
  801285:	8b 45 0c             	mov    0xc(%ebp),%eax
  801288:	8b 55 08             	mov    0x8(%ebp),%edx
  80128b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80128d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801291:	74 07                	je     80129a <strtol+0x141>
  801293:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801296:	f7 d8                	neg    %eax
  801298:	eb 03                	jmp    80129d <strtol+0x144>
  80129a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80129d:	c9                   	leave  
  80129e:	c3                   	ret    

0080129f <ltostr>:

void
ltostr(long value, char *str)
{
  80129f:	55                   	push   %ebp
  8012a0:	89 e5                	mov    %esp,%ebp
  8012a2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012ac:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012b7:	79 13                	jns    8012cc <ltostr+0x2d>
	{
		neg = 1;
  8012b9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012c6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012c9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cf:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012d4:	99                   	cltd   
  8012d5:	f7 f9                	idiv   %ecx
  8012d7:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012dd:	8d 50 01             	lea    0x1(%eax),%edx
  8012e0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012e3:	89 c2                	mov    %eax,%edx
  8012e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e8:	01 d0                	add    %edx,%eax
  8012ea:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012ed:	83 c2 30             	add    $0x30,%edx
  8012f0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012f2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012f5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012fa:	f7 e9                	imul   %ecx
  8012fc:	c1 fa 02             	sar    $0x2,%edx
  8012ff:	89 c8                	mov    %ecx,%eax
  801301:	c1 f8 1f             	sar    $0x1f,%eax
  801304:	29 c2                	sub    %eax,%edx
  801306:	89 d0                	mov    %edx,%eax
  801308:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80130b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80130f:	75 bb                	jne    8012cc <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801311:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801318:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131b:	48                   	dec    %eax
  80131c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80131f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801323:	74 3d                	je     801362 <ltostr+0xc3>
		start = 1 ;
  801325:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80132c:	eb 34                	jmp    801362 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80132e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	01 d0                	add    %edx,%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80133b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80133e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801341:	01 c2                	add    %eax,%edx
  801343:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801346:	8b 45 0c             	mov    0xc(%ebp),%eax
  801349:	01 c8                	add    %ecx,%eax
  80134b:	8a 00                	mov    (%eax),%al
  80134d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80134f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801352:	8b 45 0c             	mov    0xc(%ebp),%eax
  801355:	01 c2                	add    %eax,%edx
  801357:	8a 45 eb             	mov    -0x15(%ebp),%al
  80135a:	88 02                	mov    %al,(%edx)
		start++ ;
  80135c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80135f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801365:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801368:	7c c4                	jl     80132e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80136a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80136d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801370:	01 d0                	add    %edx,%eax
  801372:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801375:	90                   	nop
  801376:	c9                   	leave  
  801377:	c3                   	ret    

00801378 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801378:	55                   	push   %ebp
  801379:	89 e5                	mov    %esp,%ebp
  80137b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80137e:	ff 75 08             	pushl  0x8(%ebp)
  801381:	e8 c4 f9 ff ff       	call   800d4a <strlen>
  801386:	83 c4 04             	add    $0x4,%esp
  801389:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80138c:	ff 75 0c             	pushl  0xc(%ebp)
  80138f:	e8 b6 f9 ff ff       	call   800d4a <strlen>
  801394:	83 c4 04             	add    $0x4,%esp
  801397:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80139a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a8:	eb 17                	jmp    8013c1 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b0:	01 c2                	add    %eax,%edx
  8013b2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b8:	01 c8                	add    %ecx,%eax
  8013ba:	8a 00                	mov    (%eax),%al
  8013bc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013be:	ff 45 fc             	incl   -0x4(%ebp)
  8013c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013c7:	7c e1                	jl     8013aa <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013c9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013d7:	eb 1f                	jmp    8013f8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013dc:	8d 50 01             	lea    0x1(%eax),%edx
  8013df:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013e2:	89 c2                	mov    %eax,%edx
  8013e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e7:	01 c2                	add    %eax,%edx
  8013e9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ef:	01 c8                	add    %ecx,%eax
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013f5:	ff 45 f8             	incl   -0x8(%ebp)
  8013f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013fe:	7c d9                	jl     8013d9 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801400:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801403:	8b 45 10             	mov    0x10(%ebp),%eax
  801406:	01 d0                	add    %edx,%eax
  801408:	c6 00 00             	movb   $0x0,(%eax)
}
  80140b:	90                   	nop
  80140c:	c9                   	leave  
  80140d:	c3                   	ret    

0080140e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80140e:	55                   	push   %ebp
  80140f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801411:	8b 45 14             	mov    0x14(%ebp),%eax
  801414:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80141a:	8b 45 14             	mov    0x14(%ebp),%eax
  80141d:	8b 00                	mov    (%eax),%eax
  80141f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801426:	8b 45 10             	mov    0x10(%ebp),%eax
  801429:	01 d0                	add    %edx,%eax
  80142b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801431:	eb 0c                	jmp    80143f <strsplit+0x31>
			*string++ = 0;
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	8d 50 01             	lea    0x1(%eax),%edx
  801439:	89 55 08             	mov    %edx,0x8(%ebp)
  80143c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143f:	8b 45 08             	mov    0x8(%ebp),%eax
  801442:	8a 00                	mov    (%eax),%al
  801444:	84 c0                	test   %al,%al
  801446:	74 18                	je     801460 <strsplit+0x52>
  801448:	8b 45 08             	mov    0x8(%ebp),%eax
  80144b:	8a 00                	mov    (%eax),%al
  80144d:	0f be c0             	movsbl %al,%eax
  801450:	50                   	push   %eax
  801451:	ff 75 0c             	pushl  0xc(%ebp)
  801454:	e8 83 fa ff ff       	call   800edc <strchr>
  801459:	83 c4 08             	add    $0x8,%esp
  80145c:	85 c0                	test   %eax,%eax
  80145e:	75 d3                	jne    801433 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8a 00                	mov    (%eax),%al
  801465:	84 c0                	test   %al,%al
  801467:	74 5a                	je     8014c3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801469:	8b 45 14             	mov    0x14(%ebp),%eax
  80146c:	8b 00                	mov    (%eax),%eax
  80146e:	83 f8 0f             	cmp    $0xf,%eax
  801471:	75 07                	jne    80147a <strsplit+0x6c>
		{
			return 0;
  801473:	b8 00 00 00 00       	mov    $0x0,%eax
  801478:	eb 66                	jmp    8014e0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80147a:	8b 45 14             	mov    0x14(%ebp),%eax
  80147d:	8b 00                	mov    (%eax),%eax
  80147f:	8d 48 01             	lea    0x1(%eax),%ecx
  801482:	8b 55 14             	mov    0x14(%ebp),%edx
  801485:	89 0a                	mov    %ecx,(%edx)
  801487:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80148e:	8b 45 10             	mov    0x10(%ebp),%eax
  801491:	01 c2                	add    %eax,%edx
  801493:	8b 45 08             	mov    0x8(%ebp),%eax
  801496:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801498:	eb 03                	jmp    80149d <strsplit+0x8f>
			string++;
  80149a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	84 c0                	test   %al,%al
  8014a4:	74 8b                	je     801431 <strsplit+0x23>
  8014a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a9:	8a 00                	mov    (%eax),%al
  8014ab:	0f be c0             	movsbl %al,%eax
  8014ae:	50                   	push   %eax
  8014af:	ff 75 0c             	pushl  0xc(%ebp)
  8014b2:	e8 25 fa ff ff       	call   800edc <strchr>
  8014b7:	83 c4 08             	add    $0x8,%esp
  8014ba:	85 c0                	test   %eax,%eax
  8014bc:	74 dc                	je     80149a <strsplit+0x8c>
			string++;
	}
  8014be:	e9 6e ff ff ff       	jmp    801431 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014c3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c7:	8b 00                	mov    (%eax),%eax
  8014c9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d3:	01 d0                	add    %edx,%eax
  8014d5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014db:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014e0:	c9                   	leave  
  8014e1:	c3                   	ret    

008014e2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014e2:	55                   	push   %ebp
  8014e3:	89 e5                	mov    %esp,%ebp
  8014e5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f5:	eb 4a                	jmp    801541 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fd:	01 c2                	add    %eax,%edx
  8014ff:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801502:	8b 45 0c             	mov    0xc(%ebp),%eax
  801505:	01 c8                	add    %ecx,%eax
  801507:	8a 00                	mov    (%eax),%al
  801509:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80150b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801511:	01 d0                	add    %edx,%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	3c 40                	cmp    $0x40,%al
  801517:	7e 25                	jle    80153e <str2lower+0x5c>
  801519:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151f:	01 d0                	add    %edx,%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	3c 5a                	cmp    $0x5a,%al
  801525:	7f 17                	jg     80153e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801527:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	01 d0                	add    %edx,%eax
  80152f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801532:	8b 55 08             	mov    0x8(%ebp),%edx
  801535:	01 ca                	add    %ecx,%edx
  801537:	8a 12                	mov    (%edx),%dl
  801539:	83 c2 20             	add    $0x20,%edx
  80153c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80153e:	ff 45 fc             	incl   -0x4(%ebp)
  801541:	ff 75 0c             	pushl  0xc(%ebp)
  801544:	e8 01 f8 ff ff       	call   800d4a <strlen>
  801549:	83 c4 04             	add    $0x4,%esp
  80154c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80154f:	7f a6                	jg     8014f7 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801551:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801554:	c9                   	leave  
  801555:	c3                   	ret    

00801556 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801556:	55                   	push   %ebp
  801557:	89 e5                	mov    %esp,%ebp
  801559:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80155c:	a1 10 40 80 00       	mov    0x804010,%eax
  801561:	85 c0                	test   %eax,%eax
  801563:	74 2d                	je     801592 <uheap_init+0x3c>
	{
		buddy_init();
  801565:	e8 3c 0d 00 00       	call   8022a6 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80156a:	e8 e6 0b 00 00       	call   802155 <sys_get_uheap_strategy>
  80156f:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801574:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80157b:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80157e:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801585:	00 00 80 
		__firstTimeFlag = 0;
  801588:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80158f:	00 00 00 
	}
}
  801592:	90                   	nop
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
  801598:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80159b:	8b 45 08             	mov    0x8(%ebp),%eax
  80159e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a4:	05 00 00 00 80       	add    $0x80000000,%eax
  8015a9:	c1 e8 0c             	shr    $0xc,%eax
  8015ac:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015af:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015b2:	c9                   	leave  
  8015b3:	c3                   	ret    

008015b4 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8015b4:	55                   	push   %ebp
  8015b5:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8015b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ba:	05 00 00 08 00       	add    $0x80000,%eax
  8015bf:	c1 e0 0c             	shl    $0xc,%eax
}
  8015c2:	5d                   	pop    %ebp
  8015c3:	c3                   	ret    

008015c4 <uremgap>:

void uremgap(uint32 curgap)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8015d1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015d6:	74 1d                	je     8015f5 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8015e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8015e5:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8015ec:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8015f3:	eb 0f                	jmp    801604 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8015f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015ff:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80160e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801613:	74 1d                	je     801632 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80161f:	8b 55 08             	mov    0x8(%ebp),%edx
  801622:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801629:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801630:	eb 0f                	jmp    801641 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80163c:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801641:	8b 45 08             	mov    0x8(%ebp),%eax
  801644:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  80164b:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801659:	00 00 00 a0 
}
  80165d:	90                   	nop
  80165e:	5d                   	pop    %ebp
  80165f:	c3                   	ret    

00801660 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801660:	55                   	push   %ebp
  801661:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801663:	8b 45 0c             	mov    0xc(%ebp),%eax
  801666:	8b 55 08             	mov    0x8(%ebp),%edx
  801669:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801670:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801677:	75 1a                	jne    801693 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801679:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80167f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801682:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801689:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168c:	a3 08 40 80 00       	mov    %eax,0x804008
  801691:	eb 21                	jmp    8016b4 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
  801696:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80169d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8016a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ad:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b7:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016be:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016c3:	74 16                	je     8016db <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d2:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  8016d9:	eb 08                	jmp    8016e3 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8016db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016de:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8016e3:	90                   	nop
  8016e4:	5d                   	pop    %ebp
  8016e5:	c3                   	ret    

008016e6 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
  8016e9:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8016ec:	83 ec 0c             	sub    $0xc,%esp
  8016ef:	68 00 10 00 00       	push   $0x1000
  8016f4:	e8 6a 00 00 00       	call   801763 <malloc>
  8016f9:	83 c4 10             	add    $0x10,%esp
  8016fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8016ff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801703:	75 07                	jne    80170c <create_buddy_space+0x26>
  801705:	b8 00 00 00 00       	mov    $0x0,%eax
  80170a:	eb 22                	jmp    80172e <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80170c:	83 ec 0c             	sub    $0xc,%esp
  80170f:	ff 75 f4             	pushl  -0xc(%ebp)
  801712:	e8 7e fe ff ff       	call   801595 <ugetindex>
  801717:	83 c4 10             	add    $0x10,%esp
  80171a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80171d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801720:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801727:	01 00 00 00 
	return va;
  80172b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
  801733:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801736:	ff 75 08             	pushl  0x8(%ebp)
  801739:	e8 57 fe ff ff       	call   801595 <ugetindex>
  80173e:	83 c4 04             	add    $0x4,%esp
  801741:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801744:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801747:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  80174e:	00 00 00 00 
	free(va);
  801752:	83 ec 0c             	sub    $0xc,%esp
  801755:	ff 75 08             	pushl  0x8(%ebp)
  801758:	e8 50 02 00 00       	call   8019ad <free>
  80175d:	83 c4 10             	add    $0x10,%esp
}
  801760:	90                   	nop
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801769:	e8 e8 fd ff ff       	call   801556 <uheap_init>
	if (size == 0) return NULL ;
  80176e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801772:	75 0a                	jne    80177e <malloc+0x1b>
  801774:	b8 00 00 00 00       	mov    $0x0,%eax
  801779:	e9 2d 02 00 00       	jmp    8019ab <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	83 c0 0a             	add    $0xa,%eax
  801784:	3d 00 08 00 00       	cmp    $0x800,%eax
  801789:	77 13                	ja     80179e <malloc+0x3b>
  80178b:	83 ec 0c             	sub    $0xc,%esp
  80178e:	ff 75 08             	pushl  0x8(%ebp)
  801791:	e8 ca 0b 00 00       	call   802360 <alloc_block>
  801796:	83 c4 10             	add    $0x10,%esp
  801799:	e9 0d 02 00 00       	jmp    8019ab <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80179e:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8017a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017ab:	01 d0                	add    %edx,%eax
  8017ad:	48                   	dec    %eax
  8017ae:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017b4:	ba 00 00 00 00       	mov    $0x0,%edx
  8017b9:	f7 75 ec             	divl   -0x14(%ebp)
  8017bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017bf:	29 d0                	sub    %edx,%eax
  8017c1:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017c4:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017cb:	76 0a                	jbe    8017d7 <malloc+0x74>
  8017cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d2:	e9 d4 01 00 00       	jmp    8019ab <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8017d7:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017de:	a1 08 40 80 00       	mov    0x804008,%eax
  8017e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017e6:	eb 4b                	jmp    801833 <malloc+0xd0>
	{
		if(usz[cur] == size){
  8017e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017eb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017f2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017f5:	75 08                	jne    8017ff <malloc+0x9c>
			mx = cur;
  8017f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8017fd:	eb 3d                	jmp    80183c <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8017ff:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801806:	74 18                	je     801820 <malloc+0xbd>
  801808:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80180b:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801812:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801815:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80181c:	39 c2                	cmp    %eax,%edx
  80181e:	73 06                	jae    801826 <malloc+0xc3>
  801820:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801823:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801826:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801829:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801830:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801833:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80183a:	75 ac                	jne    8017e8 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80183c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801843:	0f 84 a3 00 00 00    	je     8018ec <malloc+0x189>
  801849:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801853:	3b 45 08             	cmp    0x8(%ebp),%eax
  801856:	0f 86 90 00 00 00    	jbe    8018ec <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  80185c:	83 ec 0c             	sub    $0xc,%esp
  80185f:	ff 75 f0             	pushl  -0x10(%ebp)
  801862:	e8 4d fd ff ff       	call   8015b4 <ugetaddr>
  801867:	83 c4 10             	add    $0x10,%esp
  80186a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80186d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801870:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801877:	2b 45 08             	sub    0x8(%ebp),%eax
  80187a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80187d:	8b 45 08             	mov    0x8(%ebp),%eax
  801880:	c1 e8 0c             	shr    $0xc,%eax
  801883:	89 c2                	mov    %eax,%edx
  801885:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801888:	01 d0                	add    %edx,%eax
  80188a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80188d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801890:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801897:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a0:	e8 1f fd ff ff       	call   8015c4 <uremgap>
  8018a5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ae:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8018b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018bb:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  8018c2:	83 ec 08             	sub    $0x8,%esp
  8018c5:	ff 75 dc             	pushl  -0x24(%ebp)
  8018c8:	ff 75 d8             	pushl  -0x28(%ebp)
  8018cb:	e8 90 fd ff ff       	call   801660 <uaddgap>
  8018d0:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8018d3:	83 ec 08             	sub    $0x8,%esp
  8018d6:	ff 75 08             	pushl  0x8(%ebp)
  8018d9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018dc:	e8 a9 09 00 00       	call   80228a <sys_allocate_user_mem>
  8018e1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018e7:	e9 bf 00 00 00       	jmp    8019ab <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8018ec:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018f3:	74 51                	je     801946 <malloc+0x1e3>
  8018f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018ff:	3b 45 08             	cmp    0x8(%ebp),%eax
  801902:	75 42                	jne    801946 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801904:	83 ec 0c             	sub    $0xc,%esp
  801907:	ff 75 f0             	pushl  -0x10(%ebp)
  80190a:	e8 a5 fc ff ff       	call   8015b4 <ugetaddr>
  80190f:	83 c4 10             	add    $0x10,%esp
  801912:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801915:	83 ec 0c             	sub    $0xc,%esp
  801918:	ff 75 f0             	pushl  -0x10(%ebp)
  80191b:	e8 a4 fc ff ff       	call   8015c4 <uremgap>
  801920:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801923:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801926:	8b 55 08             	mov    0x8(%ebp),%edx
  801929:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801930:	83 ec 08             	sub    $0x8,%esp
  801933:	ff 75 08             	pushl  0x8(%ebp)
  801936:	ff 75 d4             	pushl  -0x2c(%ebp)
  801939:	e8 4c 09 00 00       	call   80228a <sys_allocate_user_mem>
  80193e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801941:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801944:	eb 65                	jmp    8019ab <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801946:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80194b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801950:	29 c2                	sub    %eax,%edx
  801952:	89 d0                	mov    %edx,%eax
  801954:	3b 45 08             	cmp    0x8(%ebp),%eax
  801957:	73 07                	jae    801960 <malloc+0x1fd>
  801959:	b8 00 00 00 00       	mov    $0x0,%eax
  80195e:	eb 4b                	jmp    8019ab <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801960:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801965:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801968:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80196b:	83 ec 0c             	sub    $0xc,%esp
  80196e:	50                   	push   %eax
  80196f:	e8 21 fc ff ff       	call   801595 <ugetindex>
  801974:	83 c4 10             	add    $0x10,%esp
  801977:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80197a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80197d:	8b 55 08             	mov    0x8(%ebp),%edx
  801980:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801987:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80198d:	8b 45 08             	mov    0x8(%ebp),%eax
  801990:	01 d0                	add    %edx,%eax
  801992:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801997:	83 ec 08             	sub    $0x8,%esp
  80199a:	ff 75 08             	pushl  0x8(%ebp)
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	e8 e5 08 00 00       	call   80228a <sys_allocate_user_mem>
  8019a5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019ab:	c9                   	leave  
  8019ac:	c3                   	ret    

008019ad <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019ad:	55                   	push   %ebp
  8019ae:	89 e5                	mov    %esp,%ebp
  8019b0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019bc:	85 c0                	test   %eax,%eax
  8019be:	0f 89 fd 01 00 00    	jns    801bc1 <free+0x214>
  8019c4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019c9:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8019cc:	0f 83 ef 01 00 00    	jae    801bc1 <free+0x214>
  8019d2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019d6:	0f 84 e5 01 00 00    	je     801bc1 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8019dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019df:	50                   	push   %eax
  8019e0:	e8 b0 fb ff ff       	call   801595 <ugetindex>
  8019e5:	83 c4 04             	add    $0x4,%esp
  8019e8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8019eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ee:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8019f5:	85 c0                	test   %eax,%eax
  8019f7:	74 13                	je     801a0c <free+0x5f>
		free_block(virtual_address);
  8019f9:	83 ec 0c             	sub    $0xc,%esp
  8019fc:	ff 75 08             	pushl  0x8(%ebp)
  8019ff:	e8 12 0e 00 00       	call   802816 <free_block>
  801a04:	83 c4 10             	add    $0x10,%esp
		return;
  801a07:	e9 b9 01 00 00       	jmp    801bc5 <free+0x218>
	}
	uint32 size = usz[index];
  801a0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a0f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a16:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a19:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a1c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a1f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a26:	a1 08 40 80 00       	mov    0x804008,%eax
  801a2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a2e:	eb 1b                	jmp    801a4b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a33:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a36:	73 1e                	jae    801a56 <free+0xa9>
  801a38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a41:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a48:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a4b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a52:	75 dc                	jne    801a30 <free+0x83>
  801a54:	eb 01                	jmp    801a57 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a56:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a57:	83 ec 08             	sub    $0x8,%esp
  801a5a:	ff 75 e0             	pushl  -0x20(%ebp)
  801a5d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a60:	e8 fb fb ff ff       	call   801660 <uaddgap>
  801a65:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801a68:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a6b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a72:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a78:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a7f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a82:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a89:	74 55                	je     801ae0 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a8b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a8e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a95:	c1 e8 0c             	shr    $0xc,%eax
  801a98:	89 c2                	mov    %eax,%edx
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	01 d0                	add    %edx,%eax
  801a9f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aa2:	75 3c                	jne    801ae0 <free+0x133>
			usz[cur] += usz[nxt];
  801aa4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aa7:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801aae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ab1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ab8:	01 c2                	add    %eax,%edx
  801aba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801abd:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801ac4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ac7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ace:	00 00 00 00 
			uremgap(nxt);
  801ad2:	83 ec 0c             	sub    $0xc,%esp
  801ad5:	ff 75 dc             	pushl  -0x24(%ebp)
  801ad8:	e8 e7 fa ff ff       	call   8015c4 <uremgap>
  801add:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801ae0:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801ae7:	74 5b                	je     801b44 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801ae9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aec:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801af3:	c1 e8 0c             	shr    $0xc,%eax
  801af6:	89 c2                	mov    %eax,%edx
  801af8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801afb:	01 d0                	add    %edx,%eax
  801afd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b00:	75 42                	jne    801b44 <free+0x197>
			usz[prv] += usz[cur];
  801b02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b05:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b16:	01 c2                	add    %eax,%edx
  801b18:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b1b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b25:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b2c:	00 00 00 00 
			uremgap(cur);
  801b30:	83 ec 0c             	sub    $0xc,%esp
  801b33:	ff 75 e0             	pushl  -0x20(%ebp)
  801b36:	e8 89 fa ff ff       	call   8015c4 <uremgap>
  801b3b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b3e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b41:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b44:	83 ec 08             	sub    $0x8,%esp
  801b47:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b4a:	ff 75 ec             	pushl  -0x14(%ebp)
  801b4d:	e8 1c 07 00 00       	call   80226e <sys_free_user_mem>
  801b52:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b55:	eb 5c                	jmp    801bb3 <free+0x206>
		uint32 tmp = ULastGap;
  801b57:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b5c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b65:	e8 4a fa ff ff       	call   8015b4 <ugetaddr>
  801b6a:	83 c4 10             	add    $0x10,%esp
  801b6d:	89 c2                	mov    %eax,%edx
  801b6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b72:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b79:	01 c2                	add    %eax,%edx
  801b7b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b80:	39 c2                	cmp    %eax,%edx
  801b82:	75 40                	jne    801bc4 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b84:	83 ec 0c             	sub    $0xc,%esp
  801b87:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b8a:	e8 25 fa ff ff       	call   8015b4 <ugetaddr>
  801b8f:	83 c4 10             	add    $0x10,%esp
  801b92:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b97:	83 ec 0c             	sub    $0xc,%esp
  801b9a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b9d:	e8 22 fa ff ff       	call   8015c4 <uremgap>
  801ba2:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801ba5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ba8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801baf:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bb3:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bb8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bbd:	75 98                	jne    801b57 <free+0x1aa>
  801bbf:	eb 04                	jmp    801bc5 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801bc1:	90                   	nop
  801bc2:	eb 01                	jmp    801bc5 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bc4:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801bc5:	c9                   	leave  
  801bc6:	c3                   	ret    

00801bc7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801bc7:	55                   	push   %ebp
  801bc8:	89 e5                	mov    %esp,%ebp
  801bca:	83 ec 38             	sub    $0x38,%esp
  801bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  801bd0:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bd3:	e8 7e f9 ff ff       	call   801556 <uheap_init>
	if (size == 0) return NULL ;
  801bd8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bdc:	75 0a                	jne    801be8 <smalloc+0x21>
  801bde:	b8 00 00 00 00       	mov    $0x0,%eax
  801be3:	e9 87 00 00 00       	jmp    801c6f <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801be8:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801bef:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf5:	01 d0                	add    %edx,%eax
  801bf7:	48                   	dec    %eax
  801bf8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bfe:	ba 00 00 00 00       	mov    $0x0,%edx
  801c03:	f7 75 f4             	divl   -0xc(%ebp)
  801c06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c09:	29 d0                	sub    %edx,%eax
  801c0b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c0e:	83 ec 0c             	sub    $0xc,%esp
  801c11:	ff 75 ec             	pushl  -0x14(%ebp)
  801c14:	e8 4a fb ff ff       	call   801763 <malloc>
  801c19:	83 c4 10             	add    $0x10,%esp
  801c1c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c1f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c23:	75 07                	jne    801c2c <smalloc+0x65>
  801c25:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2a:	eb 43                	jmp    801c6f <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c2c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c30:	ff 75 e8             	pushl  -0x18(%ebp)
  801c33:	50                   	push   %eax
  801c34:	ff 75 0c             	pushl  0xc(%ebp)
  801c37:	ff 75 08             	pushl  0x8(%ebp)
  801c3a:	e8 eb 02 00 00       	call   801f2a <sys_create_shared_object>
  801c3f:	83 c4 10             	add    $0x10,%esp
  801c42:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c45:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c49:	74 0c                	je     801c57 <smalloc+0x90>
  801c4b:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c4f:	74 06                	je     801c57 <smalloc+0x90>
  801c51:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c55:	75 15                	jne    801c6c <smalloc+0xa5>
		free(va);
  801c57:	83 ec 0c             	sub    $0xc,%esp
  801c5a:	ff 75 e8             	pushl  -0x18(%ebp)
  801c5d:	e8 4b fd ff ff       	call   8019ad <free>
  801c62:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c65:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6a:	eb 03                	jmp    801c6f <smalloc+0xa8>
	}
	return va;
  801c6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c6f:	c9                   	leave  
  801c70:	c3                   	ret    

00801c71 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c71:	55                   	push   %ebp
  801c72:	89 e5                	mov    %esp,%ebp
  801c74:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c77:	e8 da f8 ff ff       	call   801556 <uheap_init>
	//==============================================================
	int size = 0;
  801c7c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c83:	8b 45 08             	mov    0x8(%ebp),%eax
  801c86:	83 ec 04             	sub    $0x4,%esp
  801c89:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c8c:	52                   	push   %edx
  801c8d:	ff 75 0c             	pushl  0xc(%ebp)
  801c90:	50                   	push   %eax
  801c91:	e8 be 02 00 00       	call   801f54 <sys_get_share_info>
  801c96:	83 c4 10             	add    $0x10,%esp
  801c99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c9c:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ca0:	75 07                	jne    801ca9 <sget+0x38>
  801ca2:	b8 00 00 00 00       	mov    $0x0,%eax
  801ca7:	eb 6b                	jmp    801d14 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801ca9:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cb0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb3:	89 c2                	mov    %eax,%edx
  801cb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cb8:	01 d0                	add    %edx,%eax
  801cba:	48                   	dec    %eax
  801cbb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801cbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cc1:	ba 00 00 00 00       	mov    $0x0,%edx
  801cc6:	f7 75 f0             	divl   -0x10(%ebp)
  801cc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ccc:	29 d0                	sub    %edx,%eax
  801cce:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801cd1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cd4:	83 ec 0c             	sub    $0xc,%esp
  801cd7:	50                   	push   %eax
  801cd8:	e8 86 fa ff ff       	call   801763 <malloc>
  801cdd:	83 c4 10             	add    $0x10,%esp
  801ce0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ce3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801ce7:	75 07                	jne    801cf0 <sget+0x7f>
  801ce9:	b8 00 00 00 00       	mov    $0x0,%eax
  801cee:	eb 24                	jmp    801d14 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801cf0:	83 ec 08             	sub    $0x8,%esp
  801cf3:	ff 75 e8             	pushl  -0x18(%ebp)
  801cf6:	ff 75 f4             	pushl  -0xc(%ebp)
  801cf9:	e8 74 02 00 00       	call   801f72 <sys_get_shared_object>
  801cfe:	83 c4 10             	add    $0x10,%esp
  801d01:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d04:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d08:	75 05                	jne    801d0f <sget+0x9e>
  801d0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0d:	eb 05                	jmp    801d14 <sget+0xa3>
	else return NULL;
  801d0f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d14:	c9                   	leave  
  801d15:	c3                   	ret    

00801d16 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d16:	55                   	push   %ebp
  801d17:	89 e5                	mov    %esp,%ebp
  801d19:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d1c:	83 ec 04             	sub    $0x4,%esp
  801d1f:	68 68 3a 80 00       	push   $0x803a68
  801d24:	68 0f 01 00 00       	push   $0x10f
  801d29:	68 8c 3a 80 00       	push   $0x803a8c
  801d2e:	e8 f9 11 00 00       	call   802f2c <_panic>

00801d33 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d33:	55                   	push   %ebp
  801d34:	89 e5                	mov    %esp,%ebp
  801d36:	57                   	push   %edi
  801d37:	56                   	push   %esi
  801d38:	53                   	push   %ebx
  801d39:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d42:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d45:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d48:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d4b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d4e:	cd 30                	int    $0x30
  801d50:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d53:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d56:	83 c4 10             	add    $0x10,%esp
  801d59:	5b                   	pop    %ebx
  801d5a:	5e                   	pop    %esi
  801d5b:	5f                   	pop    %edi
  801d5c:	5d                   	pop    %ebp
  801d5d:	c3                   	ret    

00801d5e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	83 ec 04             	sub    $0x4,%esp
  801d64:	8b 45 10             	mov    0x10(%ebp),%eax
  801d67:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d6a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d6d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d71:	8b 45 08             	mov    0x8(%ebp),%eax
  801d74:	6a 00                	push   $0x0
  801d76:	51                   	push   %ecx
  801d77:	52                   	push   %edx
  801d78:	ff 75 0c             	pushl  0xc(%ebp)
  801d7b:	50                   	push   %eax
  801d7c:	6a 00                	push   $0x0
  801d7e:	e8 b0 ff ff ff       	call   801d33 <syscall>
  801d83:	83 c4 18             	add    $0x18,%esp
}
  801d86:	90                   	nop
  801d87:	c9                   	leave  
  801d88:	c3                   	ret    

00801d89 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d89:	55                   	push   %ebp
  801d8a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d8c:	6a 00                	push   $0x0
  801d8e:	6a 00                	push   $0x0
  801d90:	6a 00                	push   $0x0
  801d92:	6a 00                	push   $0x0
  801d94:	6a 00                	push   $0x0
  801d96:	6a 02                	push   $0x2
  801d98:	e8 96 ff ff ff       	call   801d33 <syscall>
  801d9d:	83 c4 18             	add    $0x18,%esp
}
  801da0:	c9                   	leave  
  801da1:	c3                   	ret    

00801da2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801da2:	55                   	push   %ebp
  801da3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801da5:	6a 00                	push   $0x0
  801da7:	6a 00                	push   $0x0
  801da9:	6a 00                	push   $0x0
  801dab:	6a 00                	push   $0x0
  801dad:	6a 00                	push   $0x0
  801daf:	6a 03                	push   $0x3
  801db1:	e8 7d ff ff ff       	call   801d33 <syscall>
  801db6:	83 c4 18             	add    $0x18,%esp
}
  801db9:	90                   	nop
  801dba:	c9                   	leave  
  801dbb:	c3                   	ret    

00801dbc <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dbc:	55                   	push   %ebp
  801dbd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 04                	push   $0x4
  801dcb:	e8 63 ff ff ff       	call   801d33 <syscall>
  801dd0:	83 c4 18             	add    $0x18,%esp
}
  801dd3:	90                   	nop
  801dd4:	c9                   	leave  
  801dd5:	c3                   	ret    

00801dd6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dd6:	55                   	push   %ebp
  801dd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801dd9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	52                   	push   %edx
  801de6:	50                   	push   %eax
  801de7:	6a 08                	push   $0x8
  801de9:	e8 45 ff ff ff       	call   801d33 <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	c9                   	leave  
  801df2:	c3                   	ret    

00801df3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801df3:	55                   	push   %ebp
  801df4:	89 e5                	mov    %esp,%ebp
  801df6:	56                   	push   %esi
  801df7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801df8:	8b 75 18             	mov    0x18(%ebp),%esi
  801dfb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dfe:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e04:	8b 45 08             	mov    0x8(%ebp),%eax
  801e07:	56                   	push   %esi
  801e08:	53                   	push   %ebx
  801e09:	51                   	push   %ecx
  801e0a:	52                   	push   %edx
  801e0b:	50                   	push   %eax
  801e0c:	6a 09                	push   $0x9
  801e0e:	e8 20 ff ff ff       	call   801d33 <syscall>
  801e13:	83 c4 18             	add    $0x18,%esp
}
  801e16:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e19:	5b                   	pop    %ebx
  801e1a:	5e                   	pop    %esi
  801e1b:	5d                   	pop    %ebp
  801e1c:	c3                   	ret    

00801e1d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e1d:	55                   	push   %ebp
  801e1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 00                	push   $0x0
  801e26:	6a 00                	push   $0x0
  801e28:	ff 75 08             	pushl  0x8(%ebp)
  801e2b:	6a 0a                	push   $0xa
  801e2d:	e8 01 ff ff ff       	call   801d33 <syscall>
  801e32:	83 c4 18             	add    $0x18,%esp
}
  801e35:	c9                   	leave  
  801e36:	c3                   	ret    

00801e37 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e37:	55                   	push   %ebp
  801e38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 00                	push   $0x0
  801e3e:	6a 00                	push   $0x0
  801e40:	ff 75 0c             	pushl  0xc(%ebp)
  801e43:	ff 75 08             	pushl  0x8(%ebp)
  801e46:	6a 0b                	push   $0xb
  801e48:	e8 e6 fe ff ff       	call   801d33 <syscall>
  801e4d:	83 c4 18             	add    $0x18,%esp
}
  801e50:	c9                   	leave  
  801e51:	c3                   	ret    

00801e52 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e52:	55                   	push   %ebp
  801e53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 0c                	push   $0xc
  801e61:	e8 cd fe ff ff       	call   801d33 <syscall>
  801e66:	83 c4 18             	add    $0x18,%esp
}
  801e69:	c9                   	leave  
  801e6a:	c3                   	ret    

00801e6b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e6b:	55                   	push   %ebp
  801e6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	6a 00                	push   $0x0
  801e78:	6a 0d                	push   $0xd
  801e7a:	e8 b4 fe ff ff       	call   801d33 <syscall>
  801e7f:	83 c4 18             	add    $0x18,%esp
}
  801e82:	c9                   	leave  
  801e83:	c3                   	ret    

00801e84 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e84:	55                   	push   %ebp
  801e85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 0e                	push   $0xe
  801e93:	e8 9b fe ff ff       	call   801d33 <syscall>
  801e98:	83 c4 18             	add    $0x18,%esp
}
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 0f                	push   $0xf
  801eac:	e8 82 fe ff ff       	call   801d33 <syscall>
  801eb1:	83 c4 18             	add    $0x18,%esp
}
  801eb4:	c9                   	leave  
  801eb5:	c3                   	ret    

00801eb6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801eb6:	55                   	push   %ebp
  801eb7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	ff 75 08             	pushl  0x8(%ebp)
  801ec4:	6a 10                	push   $0x10
  801ec6:	e8 68 fe ff ff       	call   801d33 <syscall>
  801ecb:	83 c4 18             	add    $0x18,%esp
}
  801ece:	c9                   	leave  
  801ecf:	c3                   	ret    

00801ed0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ed0:	55                   	push   %ebp
  801ed1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 11                	push   $0x11
  801edf:	e8 4f fe ff ff       	call   801d33 <syscall>
  801ee4:	83 c4 18             	add    $0x18,%esp
}
  801ee7:	90                   	nop
  801ee8:	c9                   	leave  
  801ee9:	c3                   	ret    

00801eea <sys_cputc>:

void
sys_cputc(const char c)
{
  801eea:	55                   	push   %ebp
  801eeb:	89 e5                	mov    %esp,%ebp
  801eed:	83 ec 04             	sub    $0x4,%esp
  801ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ef6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	50                   	push   %eax
  801f03:	6a 01                	push   $0x1
  801f05:	e8 29 fe ff ff       	call   801d33 <syscall>
  801f0a:	83 c4 18             	add    $0x18,%esp
}
  801f0d:	90                   	nop
  801f0e:	c9                   	leave  
  801f0f:	c3                   	ret    

00801f10 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f10:	55                   	push   %ebp
  801f11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f13:	6a 00                	push   $0x0
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 14                	push   $0x14
  801f1f:	e8 0f fe ff ff       	call   801d33 <syscall>
  801f24:	83 c4 18             	add    $0x18,%esp
}
  801f27:	90                   	nop
  801f28:	c9                   	leave  
  801f29:	c3                   	ret    

00801f2a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f2a:	55                   	push   %ebp
  801f2b:	89 e5                	mov    %esp,%ebp
  801f2d:	83 ec 04             	sub    $0x4,%esp
  801f30:	8b 45 10             	mov    0x10(%ebp),%eax
  801f33:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f36:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f39:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f40:	6a 00                	push   $0x0
  801f42:	51                   	push   %ecx
  801f43:	52                   	push   %edx
  801f44:	ff 75 0c             	pushl  0xc(%ebp)
  801f47:	50                   	push   %eax
  801f48:	6a 15                	push   $0x15
  801f4a:	e8 e4 fd ff ff       	call   801d33 <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f57:	8b 55 10             	mov    0x10(%ebp),%edx
  801f5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	52                   	push   %edx
  801f62:	50                   	push   %eax
  801f63:	ff 75 08             	pushl  0x8(%ebp)
  801f66:	6a 16                	push   $0x16
  801f68:	e8 c6 fd ff ff       	call   801d33 <syscall>
  801f6d:	83 c4 18             	add    $0x18,%esp
}
  801f70:	c9                   	leave  
  801f71:	c3                   	ret    

00801f72 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f72:	55                   	push   %ebp
  801f73:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f78:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	52                   	push   %edx
  801f82:	50                   	push   %eax
  801f83:	6a 17                	push   $0x17
  801f85:	e8 a9 fd ff ff       	call   801d33 <syscall>
  801f8a:	83 c4 18             	add    $0x18,%esp
}
  801f8d:	c9                   	leave  
  801f8e:	c3                   	ret    

00801f8f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f8f:	55                   	push   %ebp
  801f90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f92:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f95:	8b 45 08             	mov    0x8(%ebp),%eax
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	52                   	push   %edx
  801f9f:	50                   	push   %eax
  801fa0:	6a 18                	push   $0x18
  801fa2:	e8 8c fd ff ff       	call   801d33 <syscall>
  801fa7:	83 c4 18             	add    $0x18,%esp
}
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801faf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb2:	6a 00                	push   $0x0
  801fb4:	ff 75 14             	pushl  0x14(%ebp)
  801fb7:	ff 75 10             	pushl  0x10(%ebp)
  801fba:	ff 75 0c             	pushl  0xc(%ebp)
  801fbd:	50                   	push   %eax
  801fbe:	6a 19                	push   $0x19
  801fc0:	e8 6e fd ff ff       	call   801d33 <syscall>
  801fc5:	83 c4 18             	add    $0x18,%esp
}
  801fc8:	c9                   	leave  
  801fc9:	c3                   	ret    

00801fca <sys_run_env>:

void sys_run_env(int32 envId)
{
  801fca:	55                   	push   %ebp
  801fcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	6a 00                	push   $0x0
  801fd6:	6a 00                	push   $0x0
  801fd8:	50                   	push   %eax
  801fd9:	6a 1a                	push   $0x1a
  801fdb:	e8 53 fd ff ff       	call   801d33 <syscall>
  801fe0:	83 c4 18             	add    $0x18,%esp
}
  801fe3:	90                   	nop
  801fe4:	c9                   	leave  
  801fe5:	c3                   	ret    

00801fe6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801fe6:	55                   	push   %ebp
  801fe7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fec:	6a 00                	push   $0x0
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	6a 00                	push   $0x0
  801ff4:	50                   	push   %eax
  801ff5:	6a 1b                	push   $0x1b
  801ff7:	e8 37 fd ff ff       	call   801d33 <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	c9                   	leave  
  802000:	c3                   	ret    

00802001 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802001:	55                   	push   %ebp
  802002:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	6a 05                	push   $0x5
  802010:	e8 1e fd ff ff       	call   801d33 <syscall>
  802015:	83 c4 18             	add    $0x18,%esp
}
  802018:	c9                   	leave  
  802019:	c3                   	ret    

0080201a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80201a:	55                   	push   %ebp
  80201b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 00                	push   $0x0
  802023:	6a 00                	push   $0x0
  802025:	6a 00                	push   $0x0
  802027:	6a 06                	push   $0x6
  802029:	e8 05 fd ff ff       	call   801d33 <syscall>
  80202e:	83 c4 18             	add    $0x18,%esp
}
  802031:	c9                   	leave  
  802032:	c3                   	ret    

00802033 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802033:	55                   	push   %ebp
  802034:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 00                	push   $0x0
  802040:	6a 07                	push   $0x7
  802042:	e8 ec fc ff ff       	call   801d33 <syscall>
  802047:	83 c4 18             	add    $0x18,%esp
}
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_exit_env>:


void sys_exit_env(void)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 00                	push   $0x0
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 1c                	push   $0x1c
  80205b:	e8 d3 fc ff ff       	call   801d33 <syscall>
  802060:	83 c4 18             	add    $0x18,%esp
}
  802063:	90                   	nop
  802064:	c9                   	leave  
  802065:	c3                   	ret    

00802066 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802066:	55                   	push   %ebp
  802067:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	ff 75 10             	pushl  0x10(%ebp)
  802070:	ff 75 0c             	pushl  0xc(%ebp)
  802073:	ff 75 08             	pushl  0x8(%ebp)
  802076:	6a 13                	push   $0x13
  802078:	e8 b6 fc ff ff       	call   801d33 <syscall>
  80207d:	83 c4 18             	add    $0x18,%esp
	return ;
  802080:	90                   	nop
}
  802081:	c9                   	leave  
  802082:	c3                   	ret    

00802083 <sys_rcr2>:
uint32 sys_rcr2()
{
  802083:	55                   	push   %ebp
  802084:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 1e                	push   $0x1e
  802092:	e8 9c fc ff ff       	call   801d33 <syscall>
  802097:	83 c4 18             	add    $0x18,%esp
}
  80209a:	c9                   	leave  
  80209b:	c3                   	ret    

0080209c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80209c:	55                   	push   %ebp
  80209d:	89 e5                	mov    %esp,%ebp
  80209f:	83 ec 04             	sub    $0x4,%esp
  8020a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020a8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020ac:	6a 00                	push   $0x0
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	50                   	push   %eax
  8020b5:	6a 1f                	push   $0x1f
  8020b7:	e8 77 fc ff ff       	call   801d33 <syscall>
  8020bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8020bf:	90                   	nop
}
  8020c0:	c9                   	leave  
  8020c1:	c3                   	ret    

008020c2 <rsttst>:
void rsttst()
{
  8020c2:	55                   	push   %ebp
  8020c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020c5:	6a 00                	push   $0x0
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 21                	push   $0x21
  8020d1:	e8 5d fc ff ff       	call   801d33 <syscall>
  8020d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d9:	90                   	nop
}
  8020da:	c9                   	leave  
  8020db:	c3                   	ret    

008020dc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8020dc:	55                   	push   %ebp
  8020dd:	89 e5                	mov    %esp,%ebp
  8020df:	83 ec 04             	sub    $0x4,%esp
  8020e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8020e8:	8b 55 18             	mov    0x18(%ebp),%edx
  8020eb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8020ef:	52                   	push   %edx
  8020f0:	50                   	push   %eax
  8020f1:	ff 75 10             	pushl  0x10(%ebp)
  8020f4:	ff 75 0c             	pushl  0xc(%ebp)
  8020f7:	ff 75 08             	pushl  0x8(%ebp)
  8020fa:	6a 20                	push   $0x20
  8020fc:	e8 32 fc ff ff       	call   801d33 <syscall>
  802101:	83 c4 18             	add    $0x18,%esp
	return ;
  802104:	90                   	nop
}
  802105:	c9                   	leave  
  802106:	c3                   	ret    

00802107 <chktst>:
void chktst(uint32 n)
{
  802107:	55                   	push   %ebp
  802108:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80210a:	6a 00                	push   $0x0
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	ff 75 08             	pushl  0x8(%ebp)
  802115:	6a 22                	push   $0x22
  802117:	e8 17 fc ff ff       	call   801d33 <syscall>
  80211c:	83 c4 18             	add    $0x18,%esp
	return ;
  80211f:	90                   	nop
}
  802120:	c9                   	leave  
  802121:	c3                   	ret    

00802122 <inctst>:

void inctst()
{
  802122:	55                   	push   %ebp
  802123:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802125:	6a 00                	push   $0x0
  802127:	6a 00                	push   $0x0
  802129:	6a 00                	push   $0x0
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 23                	push   $0x23
  802131:	e8 fd fb ff ff       	call   801d33 <syscall>
  802136:	83 c4 18             	add    $0x18,%esp
	return ;
  802139:	90                   	nop
}
  80213a:	c9                   	leave  
  80213b:	c3                   	ret    

0080213c <gettst>:
uint32 gettst()
{
  80213c:	55                   	push   %ebp
  80213d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80213f:	6a 00                	push   $0x0
  802141:	6a 00                	push   $0x0
  802143:	6a 00                	push   $0x0
  802145:	6a 00                	push   $0x0
  802147:	6a 00                	push   $0x0
  802149:	6a 24                	push   $0x24
  80214b:	e8 e3 fb ff ff       	call   801d33 <syscall>
  802150:	83 c4 18             	add    $0x18,%esp
}
  802153:	c9                   	leave  
  802154:	c3                   	ret    

00802155 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802155:	55                   	push   %ebp
  802156:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802158:	6a 00                	push   $0x0
  80215a:	6a 00                	push   $0x0
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 25                	push   $0x25
  802164:	e8 ca fb ff ff       	call   801d33 <syscall>
  802169:	83 c4 18             	add    $0x18,%esp
  80216c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802171:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802176:	c9                   	leave  
  802177:	c3                   	ret    

00802178 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802178:	55                   	push   %ebp
  802179:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80217b:	8b 45 08             	mov    0x8(%ebp),%eax
  80217e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802183:	6a 00                	push   $0x0
  802185:	6a 00                	push   $0x0
  802187:	6a 00                	push   $0x0
  802189:	6a 00                	push   $0x0
  80218b:	ff 75 08             	pushl  0x8(%ebp)
  80218e:	6a 26                	push   $0x26
  802190:	e8 9e fb ff ff       	call   801d33 <syscall>
  802195:	83 c4 18             	add    $0x18,%esp
	return ;
  802198:	90                   	nop
}
  802199:	c9                   	leave  
  80219a:	c3                   	ret    

0080219b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80219b:	55                   	push   %ebp
  80219c:	89 e5                	mov    %esp,%ebp
  80219e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80219f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021a2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ab:	6a 00                	push   $0x0
  8021ad:	53                   	push   %ebx
  8021ae:	51                   	push   %ecx
  8021af:	52                   	push   %edx
  8021b0:	50                   	push   %eax
  8021b1:	6a 27                	push   $0x27
  8021b3:	e8 7b fb ff ff       	call   801d33 <syscall>
  8021b8:	83 c4 18             	add    $0x18,%esp
}
  8021bb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	52                   	push   %edx
  8021d0:	50                   	push   %eax
  8021d1:	6a 28                	push   $0x28
  8021d3:	e8 5b fb ff ff       	call   801d33 <syscall>
  8021d8:	83 c4 18             	add    $0x18,%esp
}
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8021e0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e9:	6a 00                	push   $0x0
  8021eb:	51                   	push   %ecx
  8021ec:	ff 75 10             	pushl  0x10(%ebp)
  8021ef:	52                   	push   %edx
  8021f0:	50                   	push   %eax
  8021f1:	6a 29                	push   $0x29
  8021f3:	e8 3b fb ff ff       	call   801d33 <syscall>
  8021f8:	83 c4 18             	add    $0x18,%esp
}
  8021fb:	c9                   	leave  
  8021fc:	c3                   	ret    

008021fd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021fd:	55                   	push   %ebp
  8021fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802200:	6a 00                	push   $0x0
  802202:	6a 00                	push   $0x0
  802204:	ff 75 10             	pushl  0x10(%ebp)
  802207:	ff 75 0c             	pushl  0xc(%ebp)
  80220a:	ff 75 08             	pushl  0x8(%ebp)
  80220d:	6a 12                	push   $0x12
  80220f:	e8 1f fb ff ff       	call   801d33 <syscall>
  802214:	83 c4 18             	add    $0x18,%esp
	return ;
  802217:	90                   	nop
}
  802218:	c9                   	leave  
  802219:	c3                   	ret    

0080221a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80221a:	55                   	push   %ebp
  80221b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80221d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802220:	8b 45 08             	mov    0x8(%ebp),%eax
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	52                   	push   %edx
  80222a:	50                   	push   %eax
  80222b:	6a 2a                	push   $0x2a
  80222d:	e8 01 fb ff ff       	call   801d33 <syscall>
  802232:	83 c4 18             	add    $0x18,%esp
	return;
  802235:	90                   	nop
}
  802236:	c9                   	leave  
  802237:	c3                   	ret    

00802238 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802238:	55                   	push   %ebp
  802239:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 2b                	push   $0x2b
  802247:	e8 e7 fa ff ff       	call   801d33 <syscall>
  80224c:	83 c4 18             	add    $0x18,%esp
}
  80224f:	c9                   	leave  
  802250:	c3                   	ret    

00802251 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
  802254:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802257:	83 ec 04             	sub    $0x4,%esp
  80225a:	68 98 3a 80 00       	push   $0x803a98
  80225f:	68 0a 01 00 00       	push   $0x10a
  802264:	68 a8 3a 80 00       	push   $0x803aa8
  802269:	e8 be 0c 00 00       	call   802f2c <_panic>

0080226e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80226e:	55                   	push   %ebp
  80226f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802271:	6a 00                	push   $0x0
  802273:	6a 00                	push   $0x0
  802275:	6a 00                	push   $0x0
  802277:	ff 75 0c             	pushl  0xc(%ebp)
  80227a:	ff 75 08             	pushl  0x8(%ebp)
  80227d:	6a 33                	push   $0x33
  80227f:	e8 af fa ff ff       	call   801d33 <syscall>
  802284:	83 c4 18             	add    $0x18,%esp
	return;
  802287:	90                   	nop
}
  802288:	c9                   	leave  
  802289:	c3                   	ret    

0080228a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80228a:	55                   	push   %ebp
  80228b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80228d:	6a 00                	push   $0x0
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	ff 75 0c             	pushl  0xc(%ebp)
  802296:	ff 75 08             	pushl  0x8(%ebp)
  802299:	6a 34                	push   $0x34
  80229b:	e8 93 fa ff ff       	call   801d33 <syscall>
  8022a0:	83 c4 18             	add    $0x18,%esp
	return ;
  8022a3:	90                   	nop
}
  8022a4:	c9                   	leave  
  8022a5:	c3                   	ret    

008022a6 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022a6:	55                   	push   %ebp
  8022a7:	89 e5                	mov    %esp,%ebp
  8022a9:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022ac:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022b3:	eb 36                	jmp    8022eb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022b8:	c1 e0 04             	shl    $0x4,%eax
  8022bb:	05 60 40 80 00       	add    $0x804060,%eax
  8022c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022c9:	c1 e0 04             	shl    $0x4,%eax
  8022cc:	05 64 40 80 00       	add    $0x804064,%eax
  8022d1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022da:	c1 e0 04             	shl    $0x4,%eax
  8022dd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022e8:	ff 45 fc             	incl   -0x4(%ebp)
  8022eb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8022ef:	7e c4                	jle    8022b5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8022f1:	90                   	nop
  8022f2:	c9                   	leave  
  8022f3:	c3                   	ret    

008022f4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8022f4:	55                   	push   %ebp
  8022f5:	89 e5                	mov    %esp,%ebp
  8022f7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022fa:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802301:	eb 24                	jmp    802327 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802303:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802306:	c1 e0 04             	shl    $0x4,%eax
  802309:	05 6c 40 80 00       	add    $0x80406c,%eax
  80230e:	8b 00                	mov    (%eax),%eax
  802310:	83 ec 04             	sub    $0x4,%esp
  802313:	50                   	push   %eax
  802314:	ff 75 f4             	pushl  -0xc(%ebp)
  802317:	68 b8 3a 80 00       	push   $0x803ab8
  80231c:	e8 50 e3 ff ff       	call   800671 <cprintf>
  802321:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802324:	ff 45 f4             	incl   -0xc(%ebp)
  802327:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80232b:	7e d6                	jle    802303 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80232d:	90                   	nop
  80232e:	c9                   	leave  
  80232f:	c3                   	ret    

00802330 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802330:	55                   	push   %ebp
  802331:	89 e5                	mov    %esp,%ebp
  802333:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802336:	8b 45 08             	mov    0x8(%ebp),%eax
  802339:	83 e8 0a             	sub    $0xa,%eax
  80233c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80233f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802342:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802345:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802348:	8a 00                	mov    (%eax),%al
  80234a:	0f b6 c0             	movzbl %al,%eax
  80234d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802350:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802353:	ba 01 00 00 00       	mov    $0x1,%edx
  802358:	88 c1                	mov    %al,%cl
  80235a:	d3 e2                	shl    %cl,%edx
  80235c:	89 d0                	mov    %edx,%eax

}
  80235e:	c9                   	leave  
  80235f:	c3                   	ret    

00802360 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802360:	55                   	push   %ebp
  802361:	89 e5                	mov    %esp,%ebp
  802363:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802366:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80236a:	75 0a                	jne    802376 <alloc_block+0x16>
  80236c:	b8 00 00 00 00       	mov    $0x0,%eax
  802371:	e9 9e 04 00 00       	jmp    802814 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802376:	8b 45 08             	mov    0x8(%ebp),%eax
  802379:	83 c0 0a             	add    $0xa,%eax
  80237c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80237f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802386:	eb 1e                	jmp    8023a6 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802388:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80238b:	ba 01 00 00 00       	mov    $0x1,%edx
  802390:	88 c1                	mov    %al,%cl
  802392:	d3 e2                	shl    %cl,%edx
  802394:	89 d0                	mov    %edx,%eax
  802396:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802399:	72 08                	jb     8023a3 <alloc_block+0x43>
			level=i;
  80239b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80239e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023a1:	eb 09                	jmp    8023ac <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023a3:	ff 45 f0             	incl   -0x10(%ebp)
  8023a6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023aa:	7e dc                	jle    802388 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023ac:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023b9:	eb 23                	jmp    8023de <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023be:	c1 e0 04             	shl    $0x4,%eax
  8023c1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023c6:	8b 00                	mov    (%eax),%eax
  8023c8:	85 c0                	test   %eax,%eax
  8023ca:	74 0f                	je     8023db <alloc_block+0x7b>
			found = 1;
  8023cc:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8023d9:	eb 09                	jmp    8023e4 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023db:	ff 45 e4             	incl   -0x1c(%ebp)
  8023de:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8023e2:	7e d7                	jle    8023bb <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8023e4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023e8:	0f 85 4e 03 00 00    	jne    80273c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8023ee:	e8 f3 f2 ff ff       	call   8016e6 <create_buddy_space>
  8023f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8023f6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023fa:	75 0a                	jne    802406 <alloc_block+0xa6>
  8023fc:	b8 00 00 00 00       	mov    $0x0,%eax
  802401:	e9 0e 04 00 00       	jmp    802814 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802406:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802409:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80240c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80240f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802412:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802415:	05 00 08 00 00       	add    $0x800,%eax
  80241a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80241d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802420:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802423:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802426:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80242a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80242d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802430:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802433:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802437:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80243a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80243d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802441:	75 14                	jne    802457 <alloc_block+0xf7>
  802443:	83 ec 04             	sub    $0x4,%esp
  802446:	68 c8 3a 80 00       	push   $0x803ac8
  80244b:	6a 5a                	push   $0x5a
  80244d:	68 eb 3a 80 00       	push   $0x803aeb
  802452:	e8 d5 0a 00 00       	call   802f2c <_panic>
  802457:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80245d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802460:	89 50 02             	mov    %edx,0x2(%eax)
  802463:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802466:	8b 40 02             	mov    0x2(%eax),%eax
  802469:	85 c0                	test   %eax,%eax
  80246b:	74 0d                	je     80247a <alloc_block+0x11a>
  80246d:	a1 10 41 80 00       	mov    0x804110,%eax
  802472:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802475:	89 50 06             	mov    %edx,0x6(%eax)
  802478:	eb 08                	jmp    802482 <alloc_block+0x122>
  80247a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247d:	a3 14 41 80 00       	mov    %eax,0x804114
  802482:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802485:	a3 10 41 80 00       	mov    %eax,0x804110
  80248a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802494:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802499:	40                   	inc    %eax
  80249a:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80249f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024a3:	75 14                	jne    8024b9 <alloc_block+0x159>
  8024a5:	83 ec 04             	sub    $0x4,%esp
  8024a8:	68 c8 3a 80 00       	push   $0x803ac8
  8024ad:	6a 5b                	push   $0x5b
  8024af:	68 eb 3a 80 00       	push   $0x803aeb
  8024b4:	e8 73 0a 00 00       	call   802f2c <_panic>
  8024b9:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c2:	89 50 02             	mov    %edx,0x2(%eax)
  8024c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c8:	8b 40 02             	mov    0x2(%eax),%eax
  8024cb:	85 c0                	test   %eax,%eax
  8024cd:	74 0d                	je     8024dc <alloc_block+0x17c>
  8024cf:	a1 10 41 80 00       	mov    0x804110,%eax
  8024d4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024d7:	89 50 06             	mov    %edx,0x6(%eax)
  8024da:	eb 08                	jmp    8024e4 <alloc_block+0x184>
  8024dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024df:	a3 14 41 80 00       	mov    %eax,0x804114
  8024e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024e7:	a3 10 41 80 00       	mov    %eax,0x804110
  8024ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ef:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024f6:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024fb:	40                   	inc    %eax
  8024fc:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802501:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802508:	e9 2f 02 00 00       	jmp    80273c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80250d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802510:	c1 e0 04             	shl    $0x4,%eax
  802513:	05 60 40 80 00       	add    $0x804060,%eax
  802518:	8b 00                	mov    (%eax),%eax
  80251a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80251d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802521:	75 14                	jne    802537 <alloc_block+0x1d7>
  802523:	83 ec 04             	sub    $0x4,%esp
  802526:	68 03 3b 80 00       	push   $0x803b03
  80252b:	6a 62                	push   $0x62
  80252d:	68 eb 3a 80 00       	push   $0x803aeb
  802532:	e8 f5 09 00 00       	call   802f2c <_panic>
  802537:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80253a:	8b 40 02             	mov    0x2(%eax),%eax
  80253d:	85 c0                	test   %eax,%eax
  80253f:	74 11                	je     802552 <alloc_block+0x1f2>
  802541:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802544:	8b 40 02             	mov    0x2(%eax),%eax
  802547:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80254a:	8b 52 06             	mov    0x6(%edx),%edx
  80254d:	89 50 06             	mov    %edx,0x6(%eax)
  802550:	eb 14                	jmp    802566 <alloc_block+0x206>
  802552:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802555:	8b 40 06             	mov    0x6(%eax),%eax
  802558:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80255b:	c1 e2 04             	shl    $0x4,%edx
  80255e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802564:	89 02                	mov    %eax,(%edx)
  802566:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802569:	8b 40 06             	mov    0x6(%eax),%eax
  80256c:	85 c0                	test   %eax,%eax
  80256e:	74 11                	je     802581 <alloc_block+0x221>
  802570:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802573:	8b 40 06             	mov    0x6(%eax),%eax
  802576:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802579:	8b 52 02             	mov    0x2(%edx),%edx
  80257c:	89 50 02             	mov    %edx,0x2(%eax)
  80257f:	eb 14                	jmp    802595 <alloc_block+0x235>
  802581:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802584:	8b 40 02             	mov    0x2(%eax),%eax
  802587:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80258a:	c1 e2 04             	shl    $0x4,%edx
  80258d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802593:	89 02                	mov    %eax,(%edx)
  802595:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802598:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80259f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ac:	c1 e0 04             	shl    $0x4,%eax
  8025af:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025b4:	8b 00                	mov    (%eax),%eax
  8025b6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025bc:	c1 e0 04             	shl    $0x4,%eax
  8025bf:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025c4:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c9:	48                   	dec    %eax
  8025ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8025cf:	88 c1                	mov    %al,%cl
  8025d1:	d3 e2                	shl    %cl,%edx
  8025d3:	89 d0                	mov    %edx,%eax
  8025d5:	89 c2                	mov    %eax,%edx
  8025d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025da:	31 d0                	xor    %edx,%eax
  8025dc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8025df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025e2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8025e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025eb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025ee:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8025f0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025f3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8025f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8025fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802601:	8d 50 ff             	lea    -0x1(%eax),%edx
  802604:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802607:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802609:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80260d:	75 14                	jne    802623 <alloc_block+0x2c3>
  80260f:	83 ec 04             	sub    $0x4,%esp
  802612:	68 c8 3a 80 00       	push   $0x803ac8
  802617:	6a 69                	push   $0x69
  802619:	68 eb 3a 80 00       	push   $0x803aeb
  80261e:	e8 09 09 00 00       	call   802f2c <_panic>
  802623:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802626:	48                   	dec    %eax
  802627:	c1 e0 04             	shl    $0x4,%eax
  80262a:	05 60 40 80 00       	add    $0x804060,%eax
  80262f:	8b 10                	mov    (%eax),%edx
  802631:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802634:	89 50 02             	mov    %edx,0x2(%eax)
  802637:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80263a:	8b 40 02             	mov    0x2(%eax),%eax
  80263d:	85 c0                	test   %eax,%eax
  80263f:	74 16                	je     802657 <alloc_block+0x2f7>
  802641:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802644:	48                   	dec    %eax
  802645:	c1 e0 04             	shl    $0x4,%eax
  802648:	05 60 40 80 00       	add    $0x804060,%eax
  80264d:	8b 00                	mov    (%eax),%eax
  80264f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802652:	89 50 06             	mov    %edx,0x6(%eax)
  802655:	eb 12                	jmp    802669 <alloc_block+0x309>
  802657:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80265a:	48                   	dec    %eax
  80265b:	c1 e0 04             	shl    $0x4,%eax
  80265e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802664:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802667:	89 02                	mov    %eax,(%edx)
  802669:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266c:	48                   	dec    %eax
  80266d:	c1 e0 04             	shl    $0x4,%eax
  802670:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802676:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802679:	89 02                	mov    %eax,(%edx)
  80267b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802685:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802688:	48                   	dec    %eax
  802689:	89 c2                	mov    %eax,%edx
  80268b:	c1 e2 04             	shl    $0x4,%edx
  80268e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802694:	8b 12                	mov    (%edx),%edx
  802696:	42                   	inc    %edx
  802697:	c1 e0 04             	shl    $0x4,%eax
  80269a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80269f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026a1:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026a5:	75 14                	jne    8026bb <alloc_block+0x35b>
  8026a7:	83 ec 04             	sub    $0x4,%esp
  8026aa:	68 c8 3a 80 00       	push   $0x803ac8
  8026af:	6a 6a                	push   $0x6a
  8026b1:	68 eb 3a 80 00       	push   $0x803aeb
  8026b6:	e8 71 08 00 00       	call   802f2c <_panic>
  8026bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026be:	48                   	dec    %eax
  8026bf:	c1 e0 04             	shl    $0x4,%eax
  8026c2:	05 60 40 80 00       	add    $0x804060,%eax
  8026c7:	8b 10                	mov    (%eax),%edx
  8026c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cc:	89 50 02             	mov    %edx,0x2(%eax)
  8026cf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026d2:	8b 40 02             	mov    0x2(%eax),%eax
  8026d5:	85 c0                	test   %eax,%eax
  8026d7:	74 16                	je     8026ef <alloc_block+0x38f>
  8026d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026dc:	48                   	dec    %eax
  8026dd:	c1 e0 04             	shl    $0x4,%eax
  8026e0:	05 60 40 80 00       	add    $0x804060,%eax
  8026e5:	8b 00                	mov    (%eax),%eax
  8026e7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026ea:	89 50 06             	mov    %edx,0x6(%eax)
  8026ed:	eb 12                	jmp    802701 <alloc_block+0x3a1>
  8026ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f2:	48                   	dec    %eax
  8026f3:	c1 e0 04             	shl    $0x4,%eax
  8026f6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ff:	89 02                	mov    %eax,(%edx)
  802701:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802704:	48                   	dec    %eax
  802705:	c1 e0 04             	shl    $0x4,%eax
  802708:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80270e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802711:	89 02                	mov    %eax,(%edx)
  802713:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802716:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80271d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802720:	48                   	dec    %eax
  802721:	89 c2                	mov    %eax,%edx
  802723:	c1 e2 04             	shl    $0x4,%edx
  802726:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80272c:	8b 12                	mov    (%edx),%edx
  80272e:	42                   	inc    %edx
  80272f:	c1 e0 04             	shl    $0x4,%eax
  802732:	05 6c 40 80 00       	add    $0x80406c,%eax
  802737:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802739:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80273c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802742:	0f 87 c5 fd ff ff    	ja     80250d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802748:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80274b:	c1 e0 04             	shl    $0x4,%eax
  80274e:	05 60 40 80 00       	add    $0x804060,%eax
  802753:	8b 00                	mov    (%eax),%eax
  802755:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802758:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80275c:	75 14                	jne    802772 <alloc_block+0x412>
  80275e:	83 ec 04             	sub    $0x4,%esp
  802761:	68 03 3b 80 00       	push   $0x803b03
  802766:	6a 6e                	push   $0x6e
  802768:	68 eb 3a 80 00       	push   $0x803aeb
  80276d:	e8 ba 07 00 00       	call   802f2c <_panic>
  802772:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802775:	8b 40 02             	mov    0x2(%eax),%eax
  802778:	85 c0                	test   %eax,%eax
  80277a:	74 11                	je     80278d <alloc_block+0x42d>
  80277c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80277f:	8b 40 02             	mov    0x2(%eax),%eax
  802782:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802785:	8b 52 06             	mov    0x6(%edx),%edx
  802788:	89 50 06             	mov    %edx,0x6(%eax)
  80278b:	eb 14                	jmp    8027a1 <alloc_block+0x441>
  80278d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802790:	8b 40 06             	mov    0x6(%eax),%eax
  802793:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802796:	c1 e2 04             	shl    $0x4,%edx
  802799:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80279f:	89 02                	mov    %eax,(%edx)
  8027a1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027a4:	8b 40 06             	mov    0x6(%eax),%eax
  8027a7:	85 c0                	test   %eax,%eax
  8027a9:	74 11                	je     8027bc <alloc_block+0x45c>
  8027ab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ae:	8b 40 06             	mov    0x6(%eax),%eax
  8027b1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027b4:	8b 52 02             	mov    0x2(%edx),%edx
  8027b7:	89 50 02             	mov    %edx,0x2(%eax)
  8027ba:	eb 14                	jmp    8027d0 <alloc_block+0x470>
  8027bc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027bf:	8b 40 02             	mov    0x2(%eax),%eax
  8027c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027c5:	c1 e2 04             	shl    $0x4,%edx
  8027c8:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027ce:	89 02                	mov    %eax,(%edx)
  8027d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027da:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027dd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e7:	c1 e0 04             	shl    $0x4,%eax
  8027ea:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027ef:	8b 00                	mov    (%eax),%eax
  8027f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f7:	c1 e0 04             	shl    $0x4,%eax
  8027fa:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027ff:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802801:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802804:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802808:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80280b:	83 c0 0a             	add    $0xa,%eax
  80280e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802811:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802814:	c9                   	leave  
  802815:	c3                   	ret    

00802816 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802816:	55                   	push   %ebp
  802817:	89 e5                	mov    %esp,%ebp
  802819:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80281c:	8b 45 08             	mov    0x8(%ebp),%eax
  80281f:	83 e8 0a             	sub    $0xa,%eax
  802822:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802825:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802828:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80282b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802832:	e9 1a 01 00 00       	jmp    802951 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802837:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283a:	83 c0 0a             	add    $0xa,%eax
  80283d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802840:	ff 75 ec             	pushl  -0x14(%ebp)
  802843:	e8 e8 fa ff ff       	call   802330 <get_block_size>
  802848:	83 c4 04             	add    $0x4,%esp
  80284b:	33 45 f4             	xor    -0xc(%ebp),%eax
  80284e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802851:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802854:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802857:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80285a:	8a 40 01             	mov    0x1(%eax),%al
  80285d:	3c 01                	cmp    $0x1,%al
  80285f:	0f 85 f9 00 00 00    	jne    80295e <free_block+0x148>
  802865:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802868:	8a 10                	mov    (%eax),%dl
  80286a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286d:	8a 00                	mov    (%eax),%al
  80286f:	38 c2                	cmp    %al,%dl
  802871:	0f 85 e7 00 00 00    	jne    80295e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802877:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80287a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80287d:	73 06                	jae    802885 <free_block+0x6f>
  80287f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802882:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802885:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802889:	75 17                	jne    8028a2 <free_block+0x8c>
  80288b:	83 ec 04             	sub    $0x4,%esp
  80288e:	68 03 3b 80 00       	push   $0x803b03
  802893:	68 83 00 00 00       	push   $0x83
  802898:	68 eb 3a 80 00       	push   $0x803aeb
  80289d:	e8 8a 06 00 00       	call   802f2c <_panic>
  8028a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a5:	8b 40 02             	mov    0x2(%eax),%eax
  8028a8:	85 c0                	test   %eax,%eax
  8028aa:	74 11                	je     8028bd <free_block+0xa7>
  8028ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028af:	8b 40 02             	mov    0x2(%eax),%eax
  8028b2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028b5:	8b 52 06             	mov    0x6(%edx),%edx
  8028b8:	89 50 06             	mov    %edx,0x6(%eax)
  8028bb:	eb 19                	jmp    8028d6 <free_block+0xc0>
  8028bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c0:	8a 00                	mov    (%eax),%al
  8028c2:	0f b6 d0             	movzbl %al,%edx
  8028c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c8:	8b 40 06             	mov    0x6(%eax),%eax
  8028cb:	c1 e2 04             	shl    $0x4,%edx
  8028ce:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028d4:	89 02                	mov    %eax,(%edx)
  8028d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d9:	8b 40 06             	mov    0x6(%eax),%eax
  8028dc:	85 c0                	test   %eax,%eax
  8028de:	74 11                	je     8028f1 <free_block+0xdb>
  8028e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e3:	8b 40 06             	mov    0x6(%eax),%eax
  8028e6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028e9:	8b 52 02             	mov    0x2(%edx),%edx
  8028ec:	89 50 02             	mov    %edx,0x2(%eax)
  8028ef:	eb 19                	jmp    80290a <free_block+0xf4>
  8028f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f4:	8a 00                	mov    (%eax),%al
  8028f6:	0f b6 d0             	movzbl %al,%edx
  8028f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028fc:	8b 40 02             	mov    0x2(%eax),%eax
  8028ff:	c1 e2 04             	shl    $0x4,%edx
  802902:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802908:	89 02                	mov    %eax,(%edx)
  80290a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802914:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802917:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80291e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802921:	8a 00                	mov    (%eax),%al
  802923:	0f b6 c0             	movzbl %al,%eax
  802926:	89 c2                	mov    %eax,%edx
  802928:	c1 e2 04             	shl    $0x4,%edx
  80292b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802931:	8b 12                	mov    (%edx),%edx
  802933:	4a                   	dec    %edx
  802934:	c1 e0 04             	shl    $0x4,%eax
  802937:	05 6c 40 80 00       	add    $0x80406c,%eax
  80293c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80293e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802941:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802944:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802947:	8a 00                	mov    (%eax),%al
  802949:	8d 50 01             	lea    0x1(%eax),%edx
  80294c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802951:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802954:	8a 00                	mov    (%eax),%al
  802956:	3c 0b                	cmp    $0xb,%al
  802958:	0f 86 d9 fe ff ff    	jbe    802837 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80295e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802961:	8a 00                	mov    (%eax),%al
  802963:	3c 0b                	cmp    $0xb,%al
  802965:	76 1c                	jbe    802983 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802967:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296a:	83 c0 0a             	add    $0xa,%eax
  80296d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802970:	83 ec 0c             	sub    $0xc,%esp
  802973:	ff 75 e0             	pushl  -0x20(%ebp)
  802976:	e8 b5 ed ff ff       	call   801730 <delete_buddy_space>
  80297b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80297e:	e9 af 00 00 00       	jmp    802a32 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802983:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802987:	75 17                	jne    8029a0 <free_block+0x18a>
  802989:	83 ec 04             	sub    $0x4,%esp
  80298c:	68 c8 3a 80 00       	push   $0x803ac8
  802991:	68 8d 00 00 00       	push   $0x8d
  802996:	68 eb 3a 80 00       	push   $0x803aeb
  80299b:	e8 8c 05 00 00       	call   802f2c <_panic>
  8029a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a3:	8a 00                	mov    (%eax),%al
  8029a5:	0f b6 c0             	movzbl %al,%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	05 60 40 80 00       	add    $0x804060,%eax
  8029b0:	8b 10                	mov    (%eax),%edx
  8029b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b5:	89 50 02             	mov    %edx,0x2(%eax)
  8029b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029bb:	8b 40 02             	mov    0x2(%eax),%eax
  8029be:	85 c0                	test   %eax,%eax
  8029c0:	74 1a                	je     8029dc <free_block+0x1c6>
  8029c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c5:	8a 00                	mov    (%eax),%al
  8029c7:	0f b6 c0             	movzbl %al,%eax
  8029ca:	c1 e0 04             	shl    $0x4,%eax
  8029cd:	05 60 40 80 00       	add    $0x804060,%eax
  8029d2:	8b 00                	mov    (%eax),%eax
  8029d4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029d7:	89 50 06             	mov    %edx,0x6(%eax)
  8029da:	eb 16                	jmp    8029f2 <free_block+0x1dc>
  8029dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029df:	8a 00                	mov    (%eax),%al
  8029e1:	0f b6 c0             	movzbl %al,%eax
  8029e4:	c1 e0 04             	shl    $0x4,%eax
  8029e7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f0:	89 02                	mov    %eax,(%edx)
  8029f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f5:	8a 00                	mov    (%eax),%al
  8029f7:	0f b6 c0             	movzbl %al,%eax
  8029fa:	c1 e0 04             	shl    $0x4,%eax
  8029fd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a06:	89 02                	mov    %eax,(%edx)
  802a08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a15:	8a 00                	mov    (%eax),%al
  802a17:	0f b6 c0             	movzbl %al,%eax
  802a1a:	89 c2                	mov    %eax,%edx
  802a1c:	c1 e2 04             	shl    $0x4,%edx
  802a1f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a25:	8b 12                	mov    (%edx),%edx
  802a27:	42                   	inc    %edx
  802a28:	c1 e0 04             	shl    $0x4,%eax
  802a2b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a30:	89 10                	mov    %edx,(%eax)
}
  802a32:	90                   	nop
  802a33:	c9                   	leave  
  802a34:	c3                   	ret    

00802a35 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a35:	55                   	push   %ebp
  802a36:	89 e5                	mov    %esp,%ebp
  802a38:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802a3b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a3f:	75 13                	jne    802a54 <realloc_block+0x1f>
  802a41:	83 ec 0c             	sub    $0xc,%esp
  802a44:	ff 75 0c             	pushl  0xc(%ebp)
  802a47:	e8 14 f9 ff ff       	call   802360 <alloc_block>
  802a4c:	83 c4 10             	add    $0x10,%esp
  802a4f:	e9 a7 03 00 00       	jmp    802dfb <realloc_block+0x3c6>
	if(newSize==0){
  802a54:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a58:	75 18                	jne    802a72 <realloc_block+0x3d>
		free_block(va);
  802a5a:	83 ec 0c             	sub    $0xc,%esp
  802a5d:	ff 75 08             	pushl  0x8(%ebp)
  802a60:	e8 b1 fd ff ff       	call   802816 <free_block>
  802a65:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802a68:	b8 00 00 00 00       	mov    $0x0,%eax
  802a6d:	e9 89 03 00 00       	jmp    802dfb <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802a72:	8b 45 08             	mov    0x8(%ebp),%eax
  802a75:	83 e8 0a             	sub    $0xa,%eax
  802a78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802a7b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a7e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802a81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a84:	83 c0 0a             	add    $0xa,%eax
  802a87:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802a8a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802a91:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a98:	eb 1e                	jmp    802ab8 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802a9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9d:	ba 01 00 00 00       	mov    $0x1,%edx
  802aa2:	88 c1                	mov    %al,%cl
  802aa4:	d3 e2                	shl    %cl,%edx
  802aa6:	89 d0                	mov    %edx,%eax
  802aa8:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802aab:	72 08                	jb     802ab5 <realloc_block+0x80>
			needed_level=i;
  802aad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ab3:	eb 09                	jmp    802abe <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ab5:	ff 45 f0             	incl   -0x10(%ebp)
  802ab8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802abc:	7e dc                	jle    802a9a <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802abe:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802ac2:	75 0a                	jne    802ace <realloc_block+0x99>
  802ac4:	b8 00 00 00 00       	mov    $0x0,%eax
  802ac9:	e9 2d 03 00 00       	jmp    802dfb <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802ace:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ad1:	8a 00                	mov    (%eax),%al
  802ad3:	0f b6 c0             	movzbl %al,%eax
  802ad6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ad9:	0f 8c 0b 01 00 00    	jl     802bea <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802adf:	e9 ed 00 00 00       	jmp    802bd1 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802ae4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ae7:	8a 00                	mov    (%eax),%al
  802ae9:	0f b6 c0             	movzbl %al,%eax
  802aec:	48                   	dec    %eax
  802aed:	ba 01 00 00 00       	mov    $0x1,%edx
  802af2:	88 c1                	mov    %al,%cl
  802af4:	d3 e2                	shl    %cl,%edx
  802af6:	89 d0                	mov    %edx,%eax
  802af8:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802afb:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802afe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b01:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b07:	8a 00                	mov    (%eax),%al
  802b09:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b0f:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b14:	8a 10                	mov    (%eax),%dl
  802b16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b19:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b1b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b22:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b26:	75 17                	jne    802b3f <realloc_block+0x10a>
  802b28:	83 ec 04             	sub    $0x4,%esp
  802b2b:	68 c8 3a 80 00       	push   $0x803ac8
  802b30:	68 b4 00 00 00       	push   $0xb4
  802b35:	68 eb 3a 80 00       	push   $0x803aeb
  802b3a:	e8 ed 03 00 00       	call   802f2c <_panic>
  802b3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b42:	8a 00                	mov    (%eax),%al
  802b44:	0f b6 c0             	movzbl %al,%eax
  802b47:	c1 e0 04             	shl    $0x4,%eax
  802b4a:	05 60 40 80 00       	add    $0x804060,%eax
  802b4f:	8b 10                	mov    (%eax),%edx
  802b51:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b54:	89 50 02             	mov    %edx,0x2(%eax)
  802b57:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b5a:	8b 40 02             	mov    0x2(%eax),%eax
  802b5d:	85 c0                	test   %eax,%eax
  802b5f:	74 1a                	je     802b7b <realloc_block+0x146>
  802b61:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b64:	8a 00                	mov    (%eax),%al
  802b66:	0f b6 c0             	movzbl %al,%eax
  802b69:	c1 e0 04             	shl    $0x4,%eax
  802b6c:	05 60 40 80 00       	add    $0x804060,%eax
  802b71:	8b 00                	mov    (%eax),%eax
  802b73:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b76:	89 50 06             	mov    %edx,0x6(%eax)
  802b79:	eb 16                	jmp    802b91 <realloc_block+0x15c>
  802b7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7e:	8a 00                	mov    (%eax),%al
  802b80:	0f b6 c0             	movzbl %al,%eax
  802b83:	c1 e0 04             	shl    $0x4,%eax
  802b86:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b8c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8f:	89 02                	mov    %eax,(%edx)
  802b91:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b94:	8a 00                	mov    (%eax),%al
  802b96:	0f b6 c0             	movzbl %al,%eax
  802b99:	c1 e0 04             	shl    $0x4,%eax
  802b9c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ba2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba5:	89 02                	mov    %eax,(%edx)
  802ba7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802baa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb4:	8a 00                	mov    (%eax),%al
  802bb6:	0f b6 c0             	movzbl %al,%eax
  802bb9:	89 c2                	mov    %eax,%edx
  802bbb:	c1 e2 04             	shl    $0x4,%edx
  802bbe:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bc4:	8b 12                	mov    (%edx),%edx
  802bc6:	42                   	inc    %edx
  802bc7:	c1 e0 04             	shl    $0x4,%eax
  802bca:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bcf:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802bd1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bd4:	8a 00                	mov    (%eax),%al
  802bd6:	0f b6 c0             	movzbl %al,%eax
  802bd9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bdc:	0f 8f 02 ff ff ff    	jg     802ae4 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802be2:	8b 45 08             	mov    0x8(%ebp),%eax
  802be5:	e9 11 02 00 00       	jmp    802dfb <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802bea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bed:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802bf0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf3:	8a 00                	mov    (%eax),%al
  802bf5:	0f b6 c0             	movzbl %al,%eax
  802bf8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802bfb:	eb 42                	jmp    802c3f <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802bfd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c00:	ba 01 00 00 00       	mov    $0x1,%edx
  802c05:	88 c1                	mov    %al,%cl
  802c07:	d3 e2                	shl    %cl,%edx
  802c09:	89 d0                	mov    %edx,%eax
  802c0b:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c0e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c11:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c14:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c17:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c1a:	8a 40 01             	mov    0x1(%eax),%al
  802c1d:	3c 01                	cmp    $0x1,%al
  802c1f:	75 26                	jne    802c47 <realloc_block+0x212>
  802c21:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c24:	8a 00                	mov    (%eax),%al
  802c26:	0f b6 c0             	movzbl %al,%eax
  802c29:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c2c:	75 19                	jne    802c47 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c2e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c31:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c34:	73 06                	jae    802c3c <realloc_block+0x207>
  802c36:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c39:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c3c:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c42:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c45:	7c b6                	jl     802bfd <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c47:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c4a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c4d:	0f 85 56 01 00 00    	jne    802da9 <realloc_block+0x374>
		check_address=address;
  802c53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c56:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c5c:	8a 00                	mov    (%eax),%al
  802c5e:	0f b6 c0             	movzbl %al,%eax
  802c61:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c64:	e9 e4 00 00 00       	jmp    802d4d <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c6c:	ba 01 00 00 00       	mov    $0x1,%edx
  802c71:	88 c1                	mov    %al,%cl
  802c73:	d3 e2                	shl    %cl,%edx
  802c75:	89 d0                	mov    %edx,%eax
  802c77:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c7a:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c7d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c80:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802c83:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802c87:	75 17                	jne    802ca0 <realloc_block+0x26b>
  802c89:	83 ec 04             	sub    $0x4,%esp
  802c8c:	68 03 3b 80 00       	push   $0x803b03
  802c91:	68 ca 00 00 00       	push   $0xca
  802c96:	68 eb 3a 80 00       	push   $0x803aeb
  802c9b:	e8 8c 02 00 00       	call   802f2c <_panic>
  802ca0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca3:	8b 40 02             	mov    0x2(%eax),%eax
  802ca6:	85 c0                	test   %eax,%eax
  802ca8:	74 11                	je     802cbb <realloc_block+0x286>
  802caa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cad:	8b 40 02             	mov    0x2(%eax),%eax
  802cb0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cb3:	8b 52 06             	mov    0x6(%edx),%edx
  802cb6:	89 50 06             	mov    %edx,0x6(%eax)
  802cb9:	eb 19                	jmp    802cd4 <realloc_block+0x29f>
  802cbb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cbe:	8a 00                	mov    (%eax),%al
  802cc0:	0f b6 d0             	movzbl %al,%edx
  802cc3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc6:	8b 40 06             	mov    0x6(%eax),%eax
  802cc9:	c1 e2 04             	shl    $0x4,%edx
  802ccc:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802cd2:	89 02                	mov    %eax,(%edx)
  802cd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd7:	8b 40 06             	mov    0x6(%eax),%eax
  802cda:	85 c0                	test   %eax,%eax
  802cdc:	74 11                	je     802cef <realloc_block+0x2ba>
  802cde:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce1:	8b 40 06             	mov    0x6(%eax),%eax
  802ce4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ce7:	8b 52 02             	mov    0x2(%edx),%edx
  802cea:	89 50 02             	mov    %edx,0x2(%eax)
  802ced:	eb 19                	jmp    802d08 <realloc_block+0x2d3>
  802cef:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf2:	8a 00                	mov    (%eax),%al
  802cf4:	0f b6 d0             	movzbl %al,%edx
  802cf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cfa:	8b 40 02             	mov    0x2(%eax),%eax
  802cfd:	c1 e2 04             	shl    $0x4,%edx
  802d00:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d06:	89 02                	mov    %eax,(%edx)
  802d08:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d12:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d1c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1f:	8a 00                	mov    (%eax),%al
  802d21:	0f b6 c0             	movzbl %al,%eax
  802d24:	89 c2                	mov    %eax,%edx
  802d26:	c1 e2 04             	shl    $0x4,%edx
  802d29:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d2f:	8b 12                	mov    (%edx),%edx
  802d31:	4a                   	dec    %edx
  802d32:	c1 e0 04             	shl    $0x4,%eax
  802d35:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d3a:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d42:	73 06                	jae    802d4a <realloc_block+0x315>
  802d44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d47:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d4a:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d4d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d50:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d53:	0f 8c 10 ff ff ff    	jl     802c69 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5c:	83 c0 0a             	add    $0xa,%eax
  802d5f:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d62:	8b 45 08             	mov    0x8(%ebp),%eax
  802d65:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d68:	74 23                	je     802d8d <realloc_block+0x358>
  802d6a:	83 ec 0c             	sub    $0xc,%esp
  802d6d:	ff 75 08             	pushl  0x8(%ebp)
  802d70:	e8 bb f5 ff ff       	call   802330 <get_block_size>
  802d75:	83 c4 10             	add    $0x10,%esp
  802d78:	83 e8 0a             	sub    $0xa,%eax
  802d7b:	83 ec 04             	sub    $0x4,%esp
  802d7e:	50                   	push   %eax
  802d7f:	ff 75 08             	pushl  0x8(%ebp)
  802d82:	ff 75 c0             	pushl  -0x40(%ebp)
  802d85:	e8 c9 e2 ff ff       	call   801053 <memmove>
  802d8a:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d90:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802d93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d96:	88 c2                	mov    %al,%dl
  802d98:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d9b:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802d9d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802da4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802da7:	eb 52                	jmp    802dfb <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802da9:	83 ec 0c             	sub    $0xc,%esp
  802dac:	ff 75 0c             	pushl  0xc(%ebp)
  802daf:	e8 ac f5 ff ff       	call   802360 <alloc_block>
  802db4:	83 c4 10             	add    $0x10,%esp
  802db7:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802dba:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802dbe:	74 36                	je     802df6 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802dc0:	83 ec 0c             	sub    $0xc,%esp
  802dc3:	ff 75 08             	pushl  0x8(%ebp)
  802dc6:	e8 65 f5 ff ff       	call   802330 <get_block_size>
  802dcb:	83 c4 10             	add    $0x10,%esp
  802dce:	83 e8 0a             	sub    $0xa,%eax
  802dd1:	83 ec 04             	sub    $0x4,%esp
  802dd4:	50                   	push   %eax
  802dd5:	ff 75 08             	pushl  0x8(%ebp)
  802dd8:	ff 75 b8             	pushl  -0x48(%ebp)
  802ddb:	e8 fb e1 ff ff       	call   800fdb <memcpy>
  802de0:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802de3:	83 ec 0c             	sub    $0xc,%esp
  802de6:	ff 75 08             	pushl  0x8(%ebp)
  802de9:	e8 28 fa ff ff       	call   802816 <free_block>
  802dee:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802df1:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802df4:	eb 05                	jmp    802dfb <realloc_block+0x3c6>
	}
	return NULL;
  802df6:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802dfb:	c9                   	leave  
  802dfc:	c3                   	ret    

00802dfd <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802dfd:	55                   	push   %ebp
  802dfe:	89 e5                	mov    %esp,%ebp
  802e00:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802e03:	83 ec 04             	sub    $0x4,%esp
  802e06:	68 24 3b 80 00       	push   $0x803b24
  802e0b:	6a 07                	push   $0x7
  802e0d:	68 53 3b 80 00       	push   $0x803b53
  802e12:	e8 15 01 00 00       	call   802f2c <_panic>

00802e17 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802e17:	55                   	push   %ebp
  802e18:	89 e5                	mov    %esp,%ebp
  802e1a:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802e1d:	83 ec 04             	sub    $0x4,%esp
  802e20:	68 64 3b 80 00       	push   $0x803b64
  802e25:	6a 0b                	push   $0xb
  802e27:	68 53 3b 80 00       	push   $0x803b53
  802e2c:	e8 fb 00 00 00       	call   802f2c <_panic>

00802e31 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802e31:	55                   	push   %ebp
  802e32:	89 e5                	mov    %esp,%ebp
  802e34:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802e37:	83 ec 04             	sub    $0x4,%esp
  802e3a:	68 90 3b 80 00       	push   $0x803b90
  802e3f:	6a 10                	push   $0x10
  802e41:	68 53 3b 80 00       	push   $0x803b53
  802e46:	e8 e1 00 00 00       	call   802f2c <_panic>

00802e4b <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802e4b:	55                   	push   %ebp
  802e4c:	89 e5                	mov    %esp,%ebp
  802e4e:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802e51:	83 ec 04             	sub    $0x4,%esp
  802e54:	68 c0 3b 80 00       	push   $0x803bc0
  802e59:	6a 15                	push   $0x15
  802e5b:	68 53 3b 80 00       	push   $0x803b53
  802e60:	e8 c7 00 00 00       	call   802f2c <_panic>

00802e65 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802e65:	55                   	push   %ebp
  802e66:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802e68:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6b:	8b 40 10             	mov    0x10(%eax),%eax
}
  802e6e:	5d                   	pop    %ebp
  802e6f:	c3                   	ret    

00802e70 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802e70:	55                   	push   %ebp
  802e71:	89 e5                	mov    %esp,%ebp
  802e73:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802e76:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e7a:	74 1c                	je     802e98 <init_uspinlock+0x28>
  802e7c:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802e80:	74 16                	je     802e98 <init_uspinlock+0x28>
  802e82:	68 f0 3b 80 00       	push   $0x803bf0
  802e87:	68 0f 3c 80 00       	push   $0x803c0f
  802e8c:	6a 15                	push   $0x15
  802e8e:	68 24 3c 80 00       	push   $0x803c24
  802e93:	e8 94 00 00 00       	call   802f2c <_panic>
	strcpy(lk->name, name);
  802e98:	8b 45 08             	mov    0x8(%ebp),%eax
  802e9b:	83 c0 04             	add    $0x4,%eax
  802e9e:	83 ec 08             	sub    $0x8,%esp
  802ea1:	ff 75 0c             	pushl  0xc(%ebp)
  802ea4:	50                   	push   %eax
  802ea5:	e8 ef de ff ff       	call   800d99 <strcpy>
  802eaa:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802ead:	b8 01 00 00 00       	mov    $0x1,%eax
  802eb2:	2b 45 10             	sub    0x10(%ebp),%eax
  802eb5:	89 c2                	mov    %eax,%edx
  802eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  802eba:	89 10                	mov    %edx,(%eax)
}
  802ebc:	90                   	nop
  802ebd:	c9                   	leave  
  802ebe:	c3                   	ret    

00802ebf <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802ebf:	55                   	push   %ebp
  802ec0:	89 e5                	mov    %esp,%ebp
  802ec2:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802ec5:	90                   	nop
  802ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802ecc:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802ed3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ed6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ed9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802edc:	f0 87 02             	lock xchg %eax,(%edx)
  802edf:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802ee2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee5:	85 c0                	test   %eax,%eax
  802ee7:	75 dd                	jne    802ec6 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802ee9:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802eee:	90                   	nop
  802eef:	c9                   	leave  
  802ef0:	c3                   	ret    

00802ef1 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802ef1:	55                   	push   %ebp
  802ef2:	89 e5                	mov    %esp,%ebp
  802ef4:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  802efa:	8b 00                	mov    (%eax),%eax
  802efc:	85 c0                	test   %eax,%eax
  802efe:	75 18                	jne    802f18 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802f00:	8b 45 08             	mov    0x8(%ebp),%eax
  802f03:	83 c0 04             	add    $0x4,%eax
  802f06:	50                   	push   %eax
  802f07:	68 34 3c 80 00       	push   $0x803c34
  802f0c:	6a 30                	push   $0x30
  802f0e:	68 24 3c 80 00       	push   $0x803c24
  802f13:	e8 14 00 00 00       	call   802f2c <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802f18:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  802f20:	8b 55 08             	mov    0x8(%ebp),%edx
  802f23:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802f29:	90                   	nop
  802f2a:	c9                   	leave  
  802f2b:	c3                   	ret    

00802f2c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802f2c:	55                   	push   %ebp
  802f2d:	89 e5                	mov    %esp,%ebp
  802f2f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802f32:	8d 45 10             	lea    0x10(%ebp),%eax
  802f35:	83 c0 04             	add    $0x4,%eax
  802f38:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802f3b:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f40:	85 c0                	test   %eax,%eax
  802f42:	74 16                	je     802f5a <_panic+0x2e>
		cprintf("%s: ", argv0);
  802f44:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f49:	83 ec 08             	sub    $0x8,%esp
  802f4c:	50                   	push   %eax
  802f4d:	68 54 3c 80 00       	push   $0x803c54
  802f52:	e8 1a d7 ff ff       	call   800671 <cprintf>
  802f57:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802f5a:	a1 04 40 80 00       	mov    0x804004,%eax
  802f5f:	83 ec 0c             	sub    $0xc,%esp
  802f62:	ff 75 0c             	pushl  0xc(%ebp)
  802f65:	ff 75 08             	pushl  0x8(%ebp)
  802f68:	50                   	push   %eax
  802f69:	68 5c 3c 80 00       	push   $0x803c5c
  802f6e:	6a 74                	push   $0x74
  802f70:	e8 29 d7 ff ff       	call   80069e <cprintf_colored>
  802f75:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802f78:	8b 45 10             	mov    0x10(%ebp),%eax
  802f7b:	83 ec 08             	sub    $0x8,%esp
  802f7e:	ff 75 f4             	pushl  -0xc(%ebp)
  802f81:	50                   	push   %eax
  802f82:	e8 7b d6 ff ff       	call   800602 <vcprintf>
  802f87:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802f8a:	83 ec 08             	sub    $0x8,%esp
  802f8d:	6a 00                	push   $0x0
  802f8f:	68 84 3c 80 00       	push   $0x803c84
  802f94:	e8 69 d6 ff ff       	call   800602 <vcprintf>
  802f99:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f9c:	e8 e2 d5 ff ff       	call   800583 <exit>

	// should not return here
	while (1) ;
  802fa1:	eb fe                	jmp    802fa1 <_panic+0x75>

00802fa3 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802fa3:	55                   	push   %ebp
  802fa4:	89 e5                	mov    %esp,%ebp
  802fa6:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802fa9:	a1 20 40 80 00       	mov    0x804020,%eax
  802fae:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802fb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fb7:	39 c2                	cmp    %eax,%edx
  802fb9:	74 14                	je     802fcf <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802fbb:	83 ec 04             	sub    $0x4,%esp
  802fbe:	68 88 3c 80 00       	push   $0x803c88
  802fc3:	6a 26                	push   $0x26
  802fc5:	68 d4 3c 80 00       	push   $0x803cd4
  802fca:	e8 5d ff ff ff       	call   802f2c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802fcf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802fd6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802fdd:	e9 c5 00 00 00       	jmp    8030a7 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802fe2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fec:	8b 45 08             	mov    0x8(%ebp),%eax
  802fef:	01 d0                	add    %edx,%eax
  802ff1:	8b 00                	mov    (%eax),%eax
  802ff3:	85 c0                	test   %eax,%eax
  802ff5:	75 08                	jne    802fff <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802ff7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802ffa:	e9 a5 00 00 00       	jmp    8030a4 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802fff:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803006:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80300d:	eb 69                	jmp    803078 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80300f:	a1 20 40 80 00       	mov    0x804020,%eax
  803014:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80301a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80301d:	89 d0                	mov    %edx,%eax
  80301f:	01 c0                	add    %eax,%eax
  803021:	01 d0                	add    %edx,%eax
  803023:	c1 e0 03             	shl    $0x3,%eax
  803026:	01 c8                	add    %ecx,%eax
  803028:	8a 40 04             	mov    0x4(%eax),%al
  80302b:	84 c0                	test   %al,%al
  80302d:	75 46                	jne    803075 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80302f:	a1 20 40 80 00       	mov    0x804020,%eax
  803034:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80303a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80303d:	89 d0                	mov    %edx,%eax
  80303f:	01 c0                	add    %eax,%eax
  803041:	01 d0                	add    %edx,%eax
  803043:	c1 e0 03             	shl    $0x3,%eax
  803046:	01 c8                	add    %ecx,%eax
  803048:	8b 00                	mov    (%eax),%eax
  80304a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80304d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803050:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803055:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803057:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803061:	8b 45 08             	mov    0x8(%ebp),%eax
  803064:	01 c8                	add    %ecx,%eax
  803066:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803068:	39 c2                	cmp    %eax,%edx
  80306a:	75 09                	jne    803075 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80306c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803073:	eb 15                	jmp    80308a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803075:	ff 45 e8             	incl   -0x18(%ebp)
  803078:	a1 20 40 80 00       	mov    0x804020,%eax
  80307d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803083:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803086:	39 c2                	cmp    %eax,%edx
  803088:	77 85                	ja     80300f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80308a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80308e:	75 14                	jne    8030a4 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803090:	83 ec 04             	sub    $0x4,%esp
  803093:	68 e0 3c 80 00       	push   $0x803ce0
  803098:	6a 3a                	push   $0x3a
  80309a:	68 d4 3c 80 00       	push   $0x803cd4
  80309f:	e8 88 fe ff ff       	call   802f2c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8030a4:	ff 45 f0             	incl   -0x10(%ebp)
  8030a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030aa:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8030ad:	0f 8c 2f ff ff ff    	jl     802fe2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8030b3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030ba:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8030c1:	eb 26                	jmp    8030e9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8030c3:	a1 20 40 80 00       	mov    0x804020,%eax
  8030c8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030ce:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030d1:	89 d0                	mov    %edx,%eax
  8030d3:	01 c0                	add    %eax,%eax
  8030d5:	01 d0                	add    %edx,%eax
  8030d7:	c1 e0 03             	shl    $0x3,%eax
  8030da:	01 c8                	add    %ecx,%eax
  8030dc:	8a 40 04             	mov    0x4(%eax),%al
  8030df:	3c 01                	cmp    $0x1,%al
  8030e1:	75 03                	jne    8030e6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8030e3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030e6:	ff 45 e0             	incl   -0x20(%ebp)
  8030e9:	a1 20 40 80 00       	mov    0x804020,%eax
  8030ee:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030f7:	39 c2                	cmp    %eax,%edx
  8030f9:	77 c8                	ja     8030c3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8030fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030fe:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803101:	74 14                	je     803117 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803103:	83 ec 04             	sub    $0x4,%esp
  803106:	68 34 3d 80 00       	push   $0x803d34
  80310b:	6a 44                	push   $0x44
  80310d:	68 d4 3c 80 00       	push   $0x803cd4
  803112:	e8 15 fe ff ff       	call   802f2c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803117:	90                   	nop
  803118:	c9                   	leave  
  803119:	c3                   	ret    
  80311a:	66 90                	xchg   %ax,%ax

0080311c <__udivdi3>:
  80311c:	55                   	push   %ebp
  80311d:	57                   	push   %edi
  80311e:	56                   	push   %esi
  80311f:	53                   	push   %ebx
  803120:	83 ec 1c             	sub    $0x1c,%esp
  803123:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803127:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80312b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80312f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803133:	89 ca                	mov    %ecx,%edx
  803135:	89 f8                	mov    %edi,%eax
  803137:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80313b:	85 f6                	test   %esi,%esi
  80313d:	75 2d                	jne    80316c <__udivdi3+0x50>
  80313f:	39 cf                	cmp    %ecx,%edi
  803141:	77 65                	ja     8031a8 <__udivdi3+0x8c>
  803143:	89 fd                	mov    %edi,%ebp
  803145:	85 ff                	test   %edi,%edi
  803147:	75 0b                	jne    803154 <__udivdi3+0x38>
  803149:	b8 01 00 00 00       	mov    $0x1,%eax
  80314e:	31 d2                	xor    %edx,%edx
  803150:	f7 f7                	div    %edi
  803152:	89 c5                	mov    %eax,%ebp
  803154:	31 d2                	xor    %edx,%edx
  803156:	89 c8                	mov    %ecx,%eax
  803158:	f7 f5                	div    %ebp
  80315a:	89 c1                	mov    %eax,%ecx
  80315c:	89 d8                	mov    %ebx,%eax
  80315e:	f7 f5                	div    %ebp
  803160:	89 cf                	mov    %ecx,%edi
  803162:	89 fa                	mov    %edi,%edx
  803164:	83 c4 1c             	add    $0x1c,%esp
  803167:	5b                   	pop    %ebx
  803168:	5e                   	pop    %esi
  803169:	5f                   	pop    %edi
  80316a:	5d                   	pop    %ebp
  80316b:	c3                   	ret    
  80316c:	39 ce                	cmp    %ecx,%esi
  80316e:	77 28                	ja     803198 <__udivdi3+0x7c>
  803170:	0f bd fe             	bsr    %esi,%edi
  803173:	83 f7 1f             	xor    $0x1f,%edi
  803176:	75 40                	jne    8031b8 <__udivdi3+0x9c>
  803178:	39 ce                	cmp    %ecx,%esi
  80317a:	72 0a                	jb     803186 <__udivdi3+0x6a>
  80317c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803180:	0f 87 9e 00 00 00    	ja     803224 <__udivdi3+0x108>
  803186:	b8 01 00 00 00       	mov    $0x1,%eax
  80318b:	89 fa                	mov    %edi,%edx
  80318d:	83 c4 1c             	add    $0x1c,%esp
  803190:	5b                   	pop    %ebx
  803191:	5e                   	pop    %esi
  803192:	5f                   	pop    %edi
  803193:	5d                   	pop    %ebp
  803194:	c3                   	ret    
  803195:	8d 76 00             	lea    0x0(%esi),%esi
  803198:	31 ff                	xor    %edi,%edi
  80319a:	31 c0                	xor    %eax,%eax
  80319c:	89 fa                	mov    %edi,%edx
  80319e:	83 c4 1c             	add    $0x1c,%esp
  8031a1:	5b                   	pop    %ebx
  8031a2:	5e                   	pop    %esi
  8031a3:	5f                   	pop    %edi
  8031a4:	5d                   	pop    %ebp
  8031a5:	c3                   	ret    
  8031a6:	66 90                	xchg   %ax,%ax
  8031a8:	89 d8                	mov    %ebx,%eax
  8031aa:	f7 f7                	div    %edi
  8031ac:	31 ff                	xor    %edi,%edi
  8031ae:	89 fa                	mov    %edi,%edx
  8031b0:	83 c4 1c             	add    $0x1c,%esp
  8031b3:	5b                   	pop    %ebx
  8031b4:	5e                   	pop    %esi
  8031b5:	5f                   	pop    %edi
  8031b6:	5d                   	pop    %ebp
  8031b7:	c3                   	ret    
  8031b8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031bd:	89 eb                	mov    %ebp,%ebx
  8031bf:	29 fb                	sub    %edi,%ebx
  8031c1:	89 f9                	mov    %edi,%ecx
  8031c3:	d3 e6                	shl    %cl,%esi
  8031c5:	89 c5                	mov    %eax,%ebp
  8031c7:	88 d9                	mov    %bl,%cl
  8031c9:	d3 ed                	shr    %cl,%ebp
  8031cb:	89 e9                	mov    %ebp,%ecx
  8031cd:	09 f1                	or     %esi,%ecx
  8031cf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031d3:	89 f9                	mov    %edi,%ecx
  8031d5:	d3 e0                	shl    %cl,%eax
  8031d7:	89 c5                	mov    %eax,%ebp
  8031d9:	89 d6                	mov    %edx,%esi
  8031db:	88 d9                	mov    %bl,%cl
  8031dd:	d3 ee                	shr    %cl,%esi
  8031df:	89 f9                	mov    %edi,%ecx
  8031e1:	d3 e2                	shl    %cl,%edx
  8031e3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e7:	88 d9                	mov    %bl,%cl
  8031e9:	d3 e8                	shr    %cl,%eax
  8031eb:	09 c2                	or     %eax,%edx
  8031ed:	89 d0                	mov    %edx,%eax
  8031ef:	89 f2                	mov    %esi,%edx
  8031f1:	f7 74 24 0c          	divl   0xc(%esp)
  8031f5:	89 d6                	mov    %edx,%esi
  8031f7:	89 c3                	mov    %eax,%ebx
  8031f9:	f7 e5                	mul    %ebp
  8031fb:	39 d6                	cmp    %edx,%esi
  8031fd:	72 19                	jb     803218 <__udivdi3+0xfc>
  8031ff:	74 0b                	je     80320c <__udivdi3+0xf0>
  803201:	89 d8                	mov    %ebx,%eax
  803203:	31 ff                	xor    %edi,%edi
  803205:	e9 58 ff ff ff       	jmp    803162 <__udivdi3+0x46>
  80320a:	66 90                	xchg   %ax,%ax
  80320c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803210:	89 f9                	mov    %edi,%ecx
  803212:	d3 e2                	shl    %cl,%edx
  803214:	39 c2                	cmp    %eax,%edx
  803216:	73 e9                	jae    803201 <__udivdi3+0xe5>
  803218:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80321b:	31 ff                	xor    %edi,%edi
  80321d:	e9 40 ff ff ff       	jmp    803162 <__udivdi3+0x46>
  803222:	66 90                	xchg   %ax,%ax
  803224:	31 c0                	xor    %eax,%eax
  803226:	e9 37 ff ff ff       	jmp    803162 <__udivdi3+0x46>
  80322b:	90                   	nop

0080322c <__umoddi3>:
  80322c:	55                   	push   %ebp
  80322d:	57                   	push   %edi
  80322e:	56                   	push   %esi
  80322f:	53                   	push   %ebx
  803230:	83 ec 1c             	sub    $0x1c,%esp
  803233:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803237:	8b 74 24 34          	mov    0x34(%esp),%esi
  80323b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80323f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803243:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803247:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80324b:	89 f3                	mov    %esi,%ebx
  80324d:	89 fa                	mov    %edi,%edx
  80324f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803253:	89 34 24             	mov    %esi,(%esp)
  803256:	85 c0                	test   %eax,%eax
  803258:	75 1a                	jne    803274 <__umoddi3+0x48>
  80325a:	39 f7                	cmp    %esi,%edi
  80325c:	0f 86 a2 00 00 00    	jbe    803304 <__umoddi3+0xd8>
  803262:	89 c8                	mov    %ecx,%eax
  803264:	89 f2                	mov    %esi,%edx
  803266:	f7 f7                	div    %edi
  803268:	89 d0                	mov    %edx,%eax
  80326a:	31 d2                	xor    %edx,%edx
  80326c:	83 c4 1c             	add    $0x1c,%esp
  80326f:	5b                   	pop    %ebx
  803270:	5e                   	pop    %esi
  803271:	5f                   	pop    %edi
  803272:	5d                   	pop    %ebp
  803273:	c3                   	ret    
  803274:	39 f0                	cmp    %esi,%eax
  803276:	0f 87 ac 00 00 00    	ja     803328 <__umoddi3+0xfc>
  80327c:	0f bd e8             	bsr    %eax,%ebp
  80327f:	83 f5 1f             	xor    $0x1f,%ebp
  803282:	0f 84 ac 00 00 00    	je     803334 <__umoddi3+0x108>
  803288:	bf 20 00 00 00       	mov    $0x20,%edi
  80328d:	29 ef                	sub    %ebp,%edi
  80328f:	89 fe                	mov    %edi,%esi
  803291:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803295:	89 e9                	mov    %ebp,%ecx
  803297:	d3 e0                	shl    %cl,%eax
  803299:	89 d7                	mov    %edx,%edi
  80329b:	89 f1                	mov    %esi,%ecx
  80329d:	d3 ef                	shr    %cl,%edi
  80329f:	09 c7                	or     %eax,%edi
  8032a1:	89 e9                	mov    %ebp,%ecx
  8032a3:	d3 e2                	shl    %cl,%edx
  8032a5:	89 14 24             	mov    %edx,(%esp)
  8032a8:	89 d8                	mov    %ebx,%eax
  8032aa:	d3 e0                	shl    %cl,%eax
  8032ac:	89 c2                	mov    %eax,%edx
  8032ae:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032b2:	d3 e0                	shl    %cl,%eax
  8032b4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032b8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032bc:	89 f1                	mov    %esi,%ecx
  8032be:	d3 e8                	shr    %cl,%eax
  8032c0:	09 d0                	or     %edx,%eax
  8032c2:	d3 eb                	shr    %cl,%ebx
  8032c4:	89 da                	mov    %ebx,%edx
  8032c6:	f7 f7                	div    %edi
  8032c8:	89 d3                	mov    %edx,%ebx
  8032ca:	f7 24 24             	mull   (%esp)
  8032cd:	89 c6                	mov    %eax,%esi
  8032cf:	89 d1                	mov    %edx,%ecx
  8032d1:	39 d3                	cmp    %edx,%ebx
  8032d3:	0f 82 87 00 00 00    	jb     803360 <__umoddi3+0x134>
  8032d9:	0f 84 91 00 00 00    	je     803370 <__umoddi3+0x144>
  8032df:	8b 54 24 04          	mov    0x4(%esp),%edx
  8032e3:	29 f2                	sub    %esi,%edx
  8032e5:	19 cb                	sbb    %ecx,%ebx
  8032e7:	89 d8                	mov    %ebx,%eax
  8032e9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032ed:	d3 e0                	shl    %cl,%eax
  8032ef:	89 e9                	mov    %ebp,%ecx
  8032f1:	d3 ea                	shr    %cl,%edx
  8032f3:	09 d0                	or     %edx,%eax
  8032f5:	89 e9                	mov    %ebp,%ecx
  8032f7:	d3 eb                	shr    %cl,%ebx
  8032f9:	89 da                	mov    %ebx,%edx
  8032fb:	83 c4 1c             	add    $0x1c,%esp
  8032fe:	5b                   	pop    %ebx
  8032ff:	5e                   	pop    %esi
  803300:	5f                   	pop    %edi
  803301:	5d                   	pop    %ebp
  803302:	c3                   	ret    
  803303:	90                   	nop
  803304:	89 fd                	mov    %edi,%ebp
  803306:	85 ff                	test   %edi,%edi
  803308:	75 0b                	jne    803315 <__umoddi3+0xe9>
  80330a:	b8 01 00 00 00       	mov    $0x1,%eax
  80330f:	31 d2                	xor    %edx,%edx
  803311:	f7 f7                	div    %edi
  803313:	89 c5                	mov    %eax,%ebp
  803315:	89 f0                	mov    %esi,%eax
  803317:	31 d2                	xor    %edx,%edx
  803319:	f7 f5                	div    %ebp
  80331b:	89 c8                	mov    %ecx,%eax
  80331d:	f7 f5                	div    %ebp
  80331f:	89 d0                	mov    %edx,%eax
  803321:	e9 44 ff ff ff       	jmp    80326a <__umoddi3+0x3e>
  803326:	66 90                	xchg   %ax,%ax
  803328:	89 c8                	mov    %ecx,%eax
  80332a:	89 f2                	mov    %esi,%edx
  80332c:	83 c4 1c             	add    $0x1c,%esp
  80332f:	5b                   	pop    %ebx
  803330:	5e                   	pop    %esi
  803331:	5f                   	pop    %edi
  803332:	5d                   	pop    %ebp
  803333:	c3                   	ret    
  803334:	3b 04 24             	cmp    (%esp),%eax
  803337:	72 06                	jb     80333f <__umoddi3+0x113>
  803339:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80333d:	77 0f                	ja     80334e <__umoddi3+0x122>
  80333f:	89 f2                	mov    %esi,%edx
  803341:	29 f9                	sub    %edi,%ecx
  803343:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803347:	89 14 24             	mov    %edx,(%esp)
  80334a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80334e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803352:	8b 14 24             	mov    (%esp),%edx
  803355:	83 c4 1c             	add    $0x1c,%esp
  803358:	5b                   	pop    %ebx
  803359:	5e                   	pop    %esi
  80335a:	5f                   	pop    %edi
  80335b:	5d                   	pop    %ebp
  80335c:	c3                   	ret    
  80335d:	8d 76 00             	lea    0x0(%esi),%esi
  803360:	2b 04 24             	sub    (%esp),%eax
  803363:	19 fa                	sbb    %edi,%edx
  803365:	89 d1                	mov    %edx,%ecx
  803367:	89 c6                	mov    %eax,%esi
  803369:	e9 71 ff ff ff       	jmp    8032df <__umoddi3+0xb3>
  80336e:	66 90                	xchg   %ax,%ax
  803370:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803374:	72 ea                	jb     803360 <__umoddi3+0x134>
  803376:	89 d9                	mov    %ebx,%ecx
  803378:	e9 62 ff ff ff       	jmp    8032df <__umoddi3+0xb3>
