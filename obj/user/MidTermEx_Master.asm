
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
  800045:	68 20 34 80 00       	push   $0x803420
  80004a:	e8 78 1b 00 00       	call   801bc7 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 db 1d 00 00       	call   801e3e <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 24 34 80 00       	push   $0x803424
  80006b:	e8 01 06 00 00       	call   800671 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 61 34 80 00       	push   $0x803461
  80007b:	e8 f1 05 00 00       	call   800671 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 6f 34 80 00       	push   $0x80346f
  80008b:	e8 e1 05 00 00       	call   800671 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 80 34 80 00       	push   $0x803480
  80009b:	e8 d1 05 00 00       	call   800671 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 8f 34 80 00       	push   $0x80348f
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
  8000d8:	e8 7b 1d 00 00       	call   801e58 <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 a9 34 80 00       	push   $0x8034a9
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
  80012f:	68 b2 34 80 00       	push   $0x8034b2
  800134:	50                   	push   %eax
  800135:	e8 5f 2d 00 00       	call   802e99 <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 b4 34 80 00       	push   $0x8034b4
  80014a:	50                   	push   %eax
  80014b:	e8 49 2d 00 00       	call   802e99 <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 bd 34 80 00       	push   $0x8034bd
  800160:	50                   	push   %eax
  800161:	e8 33 2d 00 00       	call   802e99 <create_semaphore>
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
  80017c:	68 b2 34 80 00       	push   $0x8034b2
  800181:	e8 41 1a 00 00       	call   801bc7 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 b2 34 80 00       	push   $0x8034b2
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 6e 2d 00 00       	call   802f0c <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 bd 34 80 00       	push   $0x8034bd
  8001ad:	e8 15 1a 00 00       	call   801bc7 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 bd 34 80 00       	push   $0x8034bd
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 42 2d 00 00       	call   802f0c <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 d0 34 80 00       	push   $0x8034d0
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
  800211:	68 de 34 80 00       	push   $0x8034de
  800216:	e8 2d 1e 00 00       	call   802048 <sys_create_env>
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
  800245:	68 e8 34 80 00       	push   $0x8034e8
  80024a:	e8 f9 1d 00 00       	call   802048 <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 06 1e 00 00       	call   802066 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 f8 1d 00 00       	call   802066 <sys_run_env>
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
  800281:	e8 47 2c 00 00       	call   802ecd <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 39 2c 00 00       	call   802ecd <wait_semaphore>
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
  8002c2:	68 f2 34 80 00       	push   $0x8034f2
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
  8002e6:	e8 9b 1c 00 00       	call   801f86 <sys_cputc>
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
  8002f7:	e8 29 1b 00 00       	call   801e25 <sys_cgetc>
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
  800320:	e8 91 1d 00 00       	call   8020b6 <sys_getenvindex>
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
  800391:	bb 87 36 80 00       	mov    $0x803687,%ebx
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
  8003c9:	e8 e8 1e 00 00       	call   8022b6 <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 68 1a 00 00       	call   801e3e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 24 35 80 00       	push   $0x803524
  8003de:	e8 8e 02 00 00       	call   800671 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 e2 1e 00 00       	call   8022d4 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb eb 36 80 00       	mov    $0x8036eb,%ebx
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
  800428:	e8 89 1e 00 00       	call   8022b6 <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 4c 35 80 00       	push   $0x80354c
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
  800460:	68 70 35 80 00       	push   $0x803570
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
  800491:	68 9c 35 80 00       	push   $0x80359c
  800496:	e8 d6 01 00 00       	call   800671 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 f9 35 80 00       	push   $0x8035f9
  8004b2:	e8 ba 01 00 00       	call   800671 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 12 36 80 00       	push   $0x803612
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
  8004ec:	68 2e 36 80 00       	push   $0x80362e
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
  800505:	68 3d 36 80 00       	push   $0x80363d
  80050a:	e8 62 01 00 00       	call   800671 <cprintf>
  80050f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800512:	a1 20 40 80 00       	mov    0x804020,%eax
  800517:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80051d:	83 ec 08             	sub    $0x8,%esp
  800520:	50                   	push   %eax
  800521:	68 44 36 80 00       	push   $0x803644
  800526:	e8 46 01 00 00       	call   800671 <cprintf>
  80052b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052e:	a1 20 40 80 00       	mov    0x804020,%eax
  800533:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800539:	83 ec 08             	sub    $0x8,%esp
  80053c:	50                   	push   %eax
  80053d:	68 64 36 80 00       	push   $0x803664
  800542:	e8 2a 01 00 00       	call   800671 <cprintf>
  800547:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	68 24 35 80 00       	push   $0x803524
  800552:	e8 1a 01 00 00       	call   800671 <cprintf>
  800557:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80055a:	e8 f9 18 00 00       	call   801e58 <sys_unlock_cons>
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
  800578:	e8 05 1b 00 00       	call   802082 <sys_destroy_env>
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
  800589:	e8 5a 1b 00 00       	call   8020e8 <sys_exit_env>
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
  8005dc:	e8 19 18 00 00       	call   801dfa <sys_cputs>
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
  80065a:	e8 9b 17 00 00       	call   801dfa <sys_cputs>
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
  8006e9:	e8 50 17 00 00       	call   801e3e <sys_lock_cons>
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
  800709:	e8 4a 17 00 00       	call   801e58 <sys_unlock_cons>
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
  800753:	e8 60 2a 00 00       	call   8031b8 <__udivdi3>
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
  8007a3:	e8 20 2b 00 00       	call   8032c8 <__umoddi3>
  8007a8:	83 c4 10             	add    $0x10,%esp
  8007ab:	05 74 39 80 00       	add    $0x803974,%eax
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
  8008fe:	8b 04 85 98 39 80 00 	mov    0x803998(,%eax,4),%eax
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
  8009df:	8b 34 9d e0 37 80 00 	mov    0x8037e0(,%ebx,4),%esi
  8009e6:	85 f6                	test   %esi,%esi
  8009e8:	75 19                	jne    800a03 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009ea:	53                   	push   %ebx
  8009eb:	68 85 39 80 00       	push   $0x803985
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
  800a04:	68 8e 39 80 00       	push   $0x80398e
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
  800a31:	be 91 39 80 00       	mov    $0x803991,%esi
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
  801565:	e8 d8 0d 00 00       	call   802342 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80156a:	e8 82 0c 00 00       	call   8021f1 <sys_get_uheap_strategy>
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
  8015ca:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015d1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015d6:	74 1d                	je     8015f5 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8015e5:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  8015ec:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  8015f3:	eb 0f                	jmp    801604 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8015f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f8:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8015ff:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80160e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801613:	74 1d                	je     801632 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80161f:	8b 55 08             	mov    0x8(%ebp),%edx
  801622:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801629:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801630:	eb 0f                	jmp    801641 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80163c:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801641:	8b 45 08             	mov    0x8(%ebp),%eax
  801644:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80164b:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  801669:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  801670:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801677:	75 1a                	jne    801693 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801679:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80167f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801682:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  801689:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168c:	a3 08 40 80 00       	mov    %eax,0x804008
  801691:	eb 21                	jmp    8016b4 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
  801696:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  80169d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a0:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  8016a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ad:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016be:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016c3:	74 16                	je     8016db <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d2:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  801720:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
  801747:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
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
  801791:	e8 66 0c 00 00       	call   8023fc <alloc_block>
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
  8017eb:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  80180b:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801812:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801815:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801829:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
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
  80184c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801870:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801890:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801897:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a0:	e8 1f fd ff ff       	call   8015c4 <uremgap>
  8018a5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ae:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  8018b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018bb:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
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
  8018dc:	e8 45 0a 00 00       	call   802326 <sys_allocate_user_mem>
  8018e1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018e7:	e9 bf 00 00 00       	jmp    8019ab <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8018ec:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018f3:	74 51                	je     801946 <malloc+0x1e3>
  8018f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801929:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801930:	83 ec 08             	sub    $0x8,%esp
  801933:	ff 75 08             	pushl  0x8(%ebp)
  801936:	ff 75 d4             	pushl  -0x2c(%ebp)
  801939:	e8 e8 09 00 00       	call   802326 <sys_allocate_user_mem>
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
  801980:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801987:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80198d:	8b 45 08             	mov    0x8(%ebp),%eax
  801990:	01 d0                	add    %edx,%eax
  801992:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801997:	83 ec 08             	sub    $0x8,%esp
  80199a:	ff 75 08             	pushl  0x8(%ebp)
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	e8 81 09 00 00       	call   802326 <sys_allocate_user_mem>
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
  8019ee:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  8019f5:	85 c0                	test   %eax,%eax
  8019f7:	74 13                	je     801a0c <free+0x5f>
		free_block(virtual_address);
  8019f9:	83 ec 0c             	sub    $0xc,%esp
  8019fc:	ff 75 08             	pushl  0x8(%ebp)
  8019ff:	e8 ae 0e 00 00       	call   8028b2 <free_block>
  801a04:	83 c4 10             	add    $0x10,%esp
		return;
  801a07:	e9 b9 01 00 00       	jmp    801bc5 <free+0x218>
	}
	uint32 size = usz[index];
  801a0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a0f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801a41:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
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
  801a6b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a72:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a78:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a7f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a82:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a89:	74 55                	je     801ae0 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a8b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a8e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a95:	c1 e8 0c             	shr    $0xc,%eax
  801a98:	89 c2                	mov    %eax,%edx
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	01 d0                	add    %edx,%eax
  801a9f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aa2:	75 3c                	jne    801ae0 <free+0x133>
			usz[cur] += usz[nxt];
  801aa4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aa7:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801aae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ab1:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ab8:	01 c2                	add    %eax,%edx
  801aba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801abd:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801ac4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ac7:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801aec:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801af3:	c1 e8 0c             	shr    $0xc,%eax
  801af6:	89 c2                	mov    %eax,%edx
  801af8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801afb:	01 d0                	add    %edx,%eax
  801afd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b00:	75 42                	jne    801b44 <free+0x197>
			usz[prv] += usz[cur];
  801b02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b05:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b16:	01 c2                	add    %eax,%edx
  801b18:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b1b:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801b22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b25:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801b4d:	e8 b8 07 00 00       	call   80230a <sys_free_user_mem>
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
  801b72:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801ba8:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801be3:	e9 93 00 00 00       	jmp    801c7b <smalloc+0xb4>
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
  801c2a:	eb 4f                	jmp    801c7b <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c2c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c30:	ff 75 e8             	pushl  -0x18(%ebp)
  801c33:	50                   	push   %eax
  801c34:	ff 75 0c             	pushl  0xc(%ebp)
  801c37:	ff 75 08             	pushl  0x8(%ebp)
  801c3a:	e8 87 03 00 00       	call   801fc6 <sys_create_shared_object>
  801c3f:	83 c4 10             	add    $0x10,%esp
  801c42:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801c45:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c49:	7f 15                	jg     801c60 <smalloc+0x99>
		free(va);
  801c4b:	83 ec 0c             	sub    $0xc,%esp
  801c4e:	ff 75 e8             	pushl  -0x18(%ebp)
  801c51:	e8 57 fd ff ff       	call   8019ad <free>
  801c56:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c59:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5e:	eb 1b                	jmp    801c7b <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801c60:	83 ec 0c             	sub    $0xc,%esp
  801c63:	ff 75 e8             	pushl  -0x18(%ebp)
  801c66:	e8 2a f9 ff ff       	call   801595 <ugetindex>
  801c6b:	83 c4 10             	add    $0x10,%esp
  801c6e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c71:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801c78:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c7b:	c9                   	leave  
  801c7c:	c3                   	ret    

00801c7d <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c7d:	55                   	push   %ebp
  801c7e:	89 e5                	mov    %esp,%ebp
  801c80:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c83:	e8 ce f8 ff ff       	call   801556 <uheap_init>
	//==============================================================
	int size = 0;
  801c88:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c92:	83 ec 04             	sub    $0x4,%esp
  801c95:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c98:	52                   	push   %edx
  801c99:	ff 75 0c             	pushl  0xc(%ebp)
  801c9c:	50                   	push   %eax
  801c9d:	e8 4e 03 00 00       	call   801ff0 <sys_get_share_info>
  801ca2:	83 c4 10             	add    $0x10,%esp
  801ca5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801ca8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cac:	7f 0a                	jg     801cb8 <sget+0x3b>
  801cae:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb3:	e9 91 00 00 00       	jmp    801d49 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801cb8:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc2:	89 c2                	mov    %eax,%edx
  801cc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc7:	01 d0                	add    %edx,%eax
  801cc9:	48                   	dec    %eax
  801cca:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ccd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cd0:	ba 00 00 00 00       	mov    $0x0,%edx
  801cd5:	f7 75 f0             	divl   -0x10(%ebp)
  801cd8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cdb:	29 d0                	sub    %edx,%eax
  801cdd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801ce0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce3:	83 ec 0c             	sub    $0xc,%esp
  801ce6:	50                   	push   %eax
  801ce7:	e8 77 fa ff ff       	call   801763 <malloc>
  801cec:	83 c4 10             	add    $0x10,%esp
  801cef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cf2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cf6:	75 07                	jne    801cff <sget+0x82>
  801cf8:	b8 00 00 00 00       	mov    $0x0,%eax
  801cfd:	eb 4a                	jmp    801d49 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801cff:	83 ec 08             	sub    $0x8,%esp
  801d02:	ff 75 e8             	pushl  -0x18(%ebp)
  801d05:	ff 75 f4             	pushl  -0xc(%ebp)
  801d08:	e8 01 03 00 00       	call   80200e <sys_get_shared_object>
  801d0d:	83 c4 10             	add    $0x10,%esp
  801d10:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d13:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d17:	74 15                	je     801d2e <sget+0xb1>
		free(va);
  801d19:	83 ec 0c             	sub    $0xc,%esp
  801d1c:	ff 75 e8             	pushl  -0x18(%ebp)
  801d1f:	e8 89 fc ff ff       	call   8019ad <free>
  801d24:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d27:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2c:	eb 1b                	jmp    801d49 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801d2e:	83 ec 0c             	sub    $0xc,%esp
  801d31:	ff 75 e8             	pushl  -0x18(%ebp)
  801d34:	e8 5c f8 ff ff       	call   801595 <ugetindex>
  801d39:	83 c4 10             	add    $0x10,%esp
  801d3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d3f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d46:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d49:	c9                   	leave  
  801d4a:	c3                   	ret    

00801d4b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d4b:	55                   	push   %ebp
  801d4c:	89 e5                	mov    %esp,%ebp
  801d4e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801d51:	8b 45 08             	mov    0x8(%ebp),%eax
  801d54:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801d57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5a:	85 c0                	test   %eax,%eax
  801d5c:	79 6b                	jns    801dc9 <sfree+0x7e>
  801d5e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801d63:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801d66:	73 61                	jae    801dc9 <sfree+0x7e>
  801d68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d6b:	25 ff 0f 00 00       	and    $0xfff,%eax
  801d70:	85 c0                	test   %eax,%eax
  801d72:	75 55                	jne    801dc9 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801d74:	ff 75 08             	pushl  0x8(%ebp)
  801d77:	e8 19 f8 ff ff       	call   801595 <ugetindex>
  801d7c:	83 c4 04             	add    $0x4,%esp
  801d7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801d82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d85:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d8c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801d8f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d93:	74 37                	je     801dcc <sfree+0x81>
  801d95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d98:	83 ec 08             	sub    $0x8,%esp
  801d9b:	ff 75 08             	pushl  0x8(%ebp)
  801d9e:	50                   	push   %eax
  801d9f:	e8 87 02 00 00       	call   80202b <sys_delete_shared_object>
  801da4:	83 c4 10             	add    $0x10,%esp
  801da7:	85 c0                	test   %eax,%eax
  801da9:	75 21                	jne    801dcc <sfree+0x81>
	Shared_ID[i]=0;
  801dab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dae:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801db5:	00 00 00 00 
	free(virtual_address);
  801db9:	83 ec 0c             	sub    $0xc,%esp
  801dbc:	ff 75 08             	pushl  0x8(%ebp)
  801dbf:	e8 e9 fb ff ff       	call   8019ad <free>
  801dc4:	83 c4 10             	add    $0x10,%esp
  801dc7:	eb 04                	jmp    801dcd <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801dc9:	90                   	nop
  801dca:	eb 01                	jmp    801dcd <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801dcc:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801dcd:	c9                   	leave  
  801dce:	c3                   	ret    

00801dcf <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801dcf:	55                   	push   %ebp
  801dd0:	89 e5                	mov    %esp,%ebp
  801dd2:	57                   	push   %edi
  801dd3:	56                   	push   %esi
  801dd4:	53                   	push   %ebx
  801dd5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dde:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801de1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801de4:	8b 7d 18             	mov    0x18(%ebp),%edi
  801de7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801dea:	cd 30                	int    $0x30
  801dec:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801def:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801df2:	83 c4 10             	add    $0x10,%esp
  801df5:	5b                   	pop    %ebx
  801df6:	5e                   	pop    %esi
  801df7:	5f                   	pop    %edi
  801df8:	5d                   	pop    %ebp
  801df9:	c3                   	ret    

00801dfa <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 04             	sub    $0x4,%esp
  801e00:	8b 45 10             	mov    0x10(%ebp),%eax
  801e03:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e06:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e09:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e10:	6a 00                	push   $0x0
  801e12:	51                   	push   %ecx
  801e13:	52                   	push   %edx
  801e14:	ff 75 0c             	pushl  0xc(%ebp)
  801e17:	50                   	push   %eax
  801e18:	6a 00                	push   $0x0
  801e1a:	e8 b0 ff ff ff       	call   801dcf <syscall>
  801e1f:	83 c4 18             	add    $0x18,%esp
}
  801e22:	90                   	nop
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 02                	push   $0x2
  801e34:	e8 96 ff ff ff       	call   801dcf <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 03                	push   $0x3
  801e4d:	e8 7d ff ff ff       	call   801dcf <syscall>
  801e52:	83 c4 18             	add    $0x18,%esp
}
  801e55:	90                   	nop
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 04                	push   $0x4
  801e67:	e8 63 ff ff ff       	call   801dcf <syscall>
  801e6c:	83 c4 18             	add    $0x18,%esp
}
  801e6f:	90                   	nop
  801e70:	c9                   	leave  
  801e71:	c3                   	ret    

00801e72 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e72:	55                   	push   %ebp
  801e73:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e78:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	52                   	push   %edx
  801e82:	50                   	push   %eax
  801e83:	6a 08                	push   $0x8
  801e85:	e8 45 ff ff ff       	call   801dcf <syscall>
  801e8a:	83 c4 18             	add    $0x18,%esp
}
  801e8d:	c9                   	leave  
  801e8e:	c3                   	ret    

00801e8f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e8f:	55                   	push   %ebp
  801e90:	89 e5                	mov    %esp,%ebp
  801e92:	56                   	push   %esi
  801e93:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e94:	8b 75 18             	mov    0x18(%ebp),%esi
  801e97:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e9a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea3:	56                   	push   %esi
  801ea4:	53                   	push   %ebx
  801ea5:	51                   	push   %ecx
  801ea6:	52                   	push   %edx
  801ea7:	50                   	push   %eax
  801ea8:	6a 09                	push   $0x9
  801eaa:	e8 20 ff ff ff       	call   801dcf <syscall>
  801eaf:	83 c4 18             	add    $0x18,%esp
}
  801eb2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801eb5:	5b                   	pop    %ebx
  801eb6:	5e                   	pop    %esi
  801eb7:	5d                   	pop    %ebp
  801eb8:	c3                   	ret    

00801eb9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801eb9:	55                   	push   %ebp
  801eba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	ff 75 08             	pushl  0x8(%ebp)
  801ec7:	6a 0a                	push   $0xa
  801ec9:	e8 01 ff ff ff       	call   801dcf <syscall>
  801ece:	83 c4 18             	add    $0x18,%esp
}
  801ed1:	c9                   	leave  
  801ed2:	c3                   	ret    

00801ed3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ed3:	55                   	push   %ebp
  801ed4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 00                	push   $0x0
  801edc:	ff 75 0c             	pushl  0xc(%ebp)
  801edf:	ff 75 08             	pushl  0x8(%ebp)
  801ee2:	6a 0b                	push   $0xb
  801ee4:	e8 e6 fe ff ff       	call   801dcf <syscall>
  801ee9:	83 c4 18             	add    $0x18,%esp
}
  801eec:	c9                   	leave  
  801eed:	c3                   	ret    

00801eee <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801eee:	55                   	push   %ebp
  801eef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 00                	push   $0x0
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 0c                	push   $0xc
  801efd:	e8 cd fe ff ff       	call   801dcf <syscall>
  801f02:	83 c4 18             	add    $0x18,%esp
}
  801f05:	c9                   	leave  
  801f06:	c3                   	ret    

00801f07 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f07:	55                   	push   %ebp
  801f08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 00                	push   $0x0
  801f12:	6a 00                	push   $0x0
  801f14:	6a 0d                	push   $0xd
  801f16:	e8 b4 fe ff ff       	call   801dcf <syscall>
  801f1b:	83 c4 18             	add    $0x18,%esp
}
  801f1e:	c9                   	leave  
  801f1f:	c3                   	ret    

00801f20 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f20:	55                   	push   %ebp
  801f21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 0e                	push   $0xe
  801f2f:	e8 9b fe ff ff       	call   801dcf <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 0f                	push   $0xf
  801f48:	e8 82 fe ff ff       	call   801dcf <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	ff 75 08             	pushl  0x8(%ebp)
  801f60:	6a 10                	push   $0x10
  801f62:	e8 68 fe ff ff       	call   801dcf <syscall>
  801f67:	83 c4 18             	add    $0x18,%esp
}
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 11                	push   $0x11
  801f7b:	e8 4f fe ff ff       	call   801dcf <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	90                   	nop
  801f84:	c9                   	leave  
  801f85:	c3                   	ret    

00801f86 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f86:	55                   	push   %ebp
  801f87:	89 e5                	mov    %esp,%ebp
  801f89:	83 ec 04             	sub    $0x4,%esp
  801f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f92:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	50                   	push   %eax
  801f9f:	6a 01                	push   $0x1
  801fa1:	e8 29 fe ff ff       	call   801dcf <syscall>
  801fa6:	83 c4 18             	add    $0x18,%esp
}
  801fa9:	90                   	nop
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 00                	push   $0x0
  801fb5:	6a 00                	push   $0x0
  801fb7:	6a 00                	push   $0x0
  801fb9:	6a 14                	push   $0x14
  801fbb:	e8 0f fe ff ff       	call   801dcf <syscall>
  801fc0:	83 c4 18             	add    $0x18,%esp
}
  801fc3:	90                   	nop
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
  801fc9:	83 ec 04             	sub    $0x4,%esp
  801fcc:	8b 45 10             	mov    0x10(%ebp),%eax
  801fcf:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fd2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fd5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdc:	6a 00                	push   $0x0
  801fde:	51                   	push   %ecx
  801fdf:	52                   	push   %edx
  801fe0:	ff 75 0c             	pushl  0xc(%ebp)
  801fe3:	50                   	push   %eax
  801fe4:	6a 15                	push   $0x15
  801fe6:	e8 e4 fd ff ff       	call   801dcf <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ff3:	8b 55 10             	mov    0x10(%ebp),%edx
  801ff6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	52                   	push   %edx
  801ffe:	50                   	push   %eax
  801fff:	ff 75 08             	pushl  0x8(%ebp)
  802002:	6a 16                	push   $0x16
  802004:	e8 c6 fd ff ff       	call   801dcf <syscall>
  802009:	83 c4 18             	add    $0x18,%esp
}
  80200c:	c9                   	leave  
  80200d:	c3                   	ret    

0080200e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80200e:	55                   	push   %ebp
  80200f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802011:	8b 55 0c             	mov    0xc(%ebp),%edx
  802014:	8b 45 08             	mov    0x8(%ebp),%eax
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	52                   	push   %edx
  80201e:	50                   	push   %eax
  80201f:	6a 17                	push   $0x17
  802021:	e8 a9 fd ff ff       	call   801dcf <syscall>
  802026:	83 c4 18             	add    $0x18,%esp
}
  802029:	c9                   	leave  
  80202a:	c3                   	ret    

0080202b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80202b:	55                   	push   %ebp
  80202c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80202e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802031:	8b 45 08             	mov    0x8(%ebp),%eax
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	52                   	push   %edx
  80203b:	50                   	push   %eax
  80203c:	6a 18                	push   $0x18
  80203e:	e8 8c fd ff ff       	call   801dcf <syscall>
  802043:	83 c4 18             	add    $0x18,%esp
}
  802046:	c9                   	leave  
  802047:	c3                   	ret    

00802048 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802048:	55                   	push   %ebp
  802049:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80204b:	8b 45 08             	mov    0x8(%ebp),%eax
  80204e:	6a 00                	push   $0x0
  802050:	ff 75 14             	pushl  0x14(%ebp)
  802053:	ff 75 10             	pushl  0x10(%ebp)
  802056:	ff 75 0c             	pushl  0xc(%ebp)
  802059:	50                   	push   %eax
  80205a:	6a 19                	push   $0x19
  80205c:	e8 6e fd ff ff       	call   801dcf <syscall>
  802061:	83 c4 18             	add    $0x18,%esp
}
  802064:	c9                   	leave  
  802065:	c3                   	ret    

00802066 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802066:	55                   	push   %ebp
  802067:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802069:	8b 45 08             	mov    0x8(%ebp),%eax
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	50                   	push   %eax
  802075:	6a 1a                	push   $0x1a
  802077:	e8 53 fd ff ff       	call   801dcf <syscall>
  80207c:	83 c4 18             	add    $0x18,%esp
}
  80207f:	90                   	nop
  802080:	c9                   	leave  
  802081:	c3                   	ret    

00802082 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802082:	55                   	push   %ebp
  802083:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802085:	8b 45 08             	mov    0x8(%ebp),%eax
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	50                   	push   %eax
  802091:	6a 1b                	push   $0x1b
  802093:	e8 37 fd ff ff       	call   801dcf <syscall>
  802098:	83 c4 18             	add    $0x18,%esp
}
  80209b:	c9                   	leave  
  80209c:	c3                   	ret    

0080209d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80209d:	55                   	push   %ebp
  80209e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 00                	push   $0x0
  8020a6:	6a 00                	push   $0x0
  8020a8:	6a 00                	push   $0x0
  8020aa:	6a 05                	push   $0x5
  8020ac:	e8 1e fd ff ff       	call   801dcf <syscall>
  8020b1:	83 c4 18             	add    $0x18,%esp
}
  8020b4:	c9                   	leave  
  8020b5:	c3                   	ret    

008020b6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020b6:	55                   	push   %ebp
  8020b7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 00                	push   $0x0
  8020c3:	6a 06                	push   $0x6
  8020c5:	e8 05 fd ff ff       	call   801dcf <syscall>
  8020ca:	83 c4 18             	add    $0x18,%esp
}
  8020cd:	c9                   	leave  
  8020ce:	c3                   	ret    

008020cf <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020cf:	55                   	push   %ebp
  8020d0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 07                	push   $0x7
  8020de:	e8 ec fc ff ff       	call   801dcf <syscall>
  8020e3:	83 c4 18             	add    $0x18,%esp
}
  8020e6:	c9                   	leave  
  8020e7:	c3                   	ret    

008020e8 <sys_exit_env>:


void sys_exit_env(void)
{
  8020e8:	55                   	push   %ebp
  8020e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 1c                	push   $0x1c
  8020f7:	e8 d3 fc ff ff       	call   801dcf <syscall>
  8020fc:	83 c4 18             	add    $0x18,%esp
}
  8020ff:	90                   	nop
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	ff 75 10             	pushl  0x10(%ebp)
  80210c:	ff 75 0c             	pushl  0xc(%ebp)
  80210f:	ff 75 08             	pushl  0x8(%ebp)
  802112:	6a 13                	push   $0x13
  802114:	e8 b6 fc ff ff       	call   801dcf <syscall>
  802119:	83 c4 18             	add    $0x18,%esp
	return ;
  80211c:	90                   	nop
}
  80211d:	c9                   	leave  
  80211e:	c3                   	ret    

0080211f <sys_rcr2>:
uint32 sys_rcr2()
{
  80211f:	55                   	push   %ebp
  802120:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 1e                	push   $0x1e
  80212e:	e8 9c fc ff ff       	call   801dcf <syscall>
  802133:	83 c4 18             	add    $0x18,%esp
}
  802136:	c9                   	leave  
  802137:	c3                   	ret    

00802138 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802138:	55                   	push   %ebp
  802139:	89 e5                	mov    %esp,%ebp
  80213b:	83 ec 04             	sub    $0x4,%esp
  80213e:	8b 45 08             	mov    0x8(%ebp),%eax
  802141:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802144:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	50                   	push   %eax
  802151:	6a 1f                	push   $0x1f
  802153:	e8 77 fc ff ff       	call   801dcf <syscall>
  802158:	83 c4 18             	add    $0x18,%esp
	return ;
  80215b:	90                   	nop
}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <rsttst>:
void rsttst()
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802161:	6a 00                	push   $0x0
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 21                	push   $0x21
  80216d:	e8 5d fc ff ff       	call   801dcf <syscall>
  802172:	83 c4 18             	add    $0x18,%esp
	return ;
  802175:	90                   	nop
}
  802176:	c9                   	leave  
  802177:	c3                   	ret    

00802178 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802178:	55                   	push   %ebp
  802179:	89 e5                	mov    %esp,%ebp
  80217b:	83 ec 04             	sub    $0x4,%esp
  80217e:	8b 45 14             	mov    0x14(%ebp),%eax
  802181:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802184:	8b 55 18             	mov    0x18(%ebp),%edx
  802187:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80218b:	52                   	push   %edx
  80218c:	50                   	push   %eax
  80218d:	ff 75 10             	pushl  0x10(%ebp)
  802190:	ff 75 0c             	pushl  0xc(%ebp)
  802193:	ff 75 08             	pushl  0x8(%ebp)
  802196:	6a 20                	push   $0x20
  802198:	e8 32 fc ff ff       	call   801dcf <syscall>
  80219d:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a0:	90                   	nop
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <chktst>:
void chktst(uint32 n)
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	ff 75 08             	pushl  0x8(%ebp)
  8021b1:	6a 22                	push   $0x22
  8021b3:	e8 17 fc ff ff       	call   801dcf <syscall>
  8021b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021bb:	90                   	nop
}
  8021bc:	c9                   	leave  
  8021bd:	c3                   	ret    

008021be <inctst>:

void inctst()
{
  8021be:	55                   	push   %ebp
  8021bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021c1:	6a 00                	push   $0x0
  8021c3:	6a 00                	push   $0x0
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 23                	push   $0x23
  8021cd:	e8 fd fb ff ff       	call   801dcf <syscall>
  8021d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d5:	90                   	nop
}
  8021d6:	c9                   	leave  
  8021d7:	c3                   	ret    

008021d8 <gettst>:
uint32 gettst()
{
  8021d8:	55                   	push   %ebp
  8021d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021db:	6a 00                	push   $0x0
  8021dd:	6a 00                	push   $0x0
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 24                	push   $0x24
  8021e7:	e8 e3 fb ff ff       	call   801dcf <syscall>
  8021ec:	83 c4 18             	add    $0x18,%esp
}
  8021ef:	c9                   	leave  
  8021f0:	c3                   	ret    

008021f1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021f1:	55                   	push   %ebp
  8021f2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021f4:	6a 00                	push   $0x0
  8021f6:	6a 00                	push   $0x0
  8021f8:	6a 00                	push   $0x0
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 25                	push   $0x25
  802200:	e8 ca fb ff ff       	call   801dcf <syscall>
  802205:	83 c4 18             	add    $0x18,%esp
  802208:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80220d:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802217:	8b 45 08             	mov    0x8(%ebp),%eax
  80221a:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	ff 75 08             	pushl  0x8(%ebp)
  80222a:	6a 26                	push   $0x26
  80222c:	e8 9e fb ff ff       	call   801dcf <syscall>
  802231:	83 c4 18             	add    $0x18,%esp
	return ;
  802234:	90                   	nop
}
  802235:	c9                   	leave  
  802236:	c3                   	ret    

00802237 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802237:	55                   	push   %ebp
  802238:	89 e5                	mov    %esp,%ebp
  80223a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80223b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80223e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802241:	8b 55 0c             	mov    0xc(%ebp),%edx
  802244:	8b 45 08             	mov    0x8(%ebp),%eax
  802247:	6a 00                	push   $0x0
  802249:	53                   	push   %ebx
  80224a:	51                   	push   %ecx
  80224b:	52                   	push   %edx
  80224c:	50                   	push   %eax
  80224d:	6a 27                	push   $0x27
  80224f:	e8 7b fb ff ff       	call   801dcf <syscall>
  802254:	83 c4 18             	add    $0x18,%esp
}
  802257:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80225a:	c9                   	leave  
  80225b:	c3                   	ret    

0080225c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80225c:	55                   	push   %ebp
  80225d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80225f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802262:	8b 45 08             	mov    0x8(%ebp),%eax
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	52                   	push   %edx
  80226c:	50                   	push   %eax
  80226d:	6a 28                	push   $0x28
  80226f:	e8 5b fb ff ff       	call   801dcf <syscall>
  802274:	83 c4 18             	add    $0x18,%esp
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80227c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80227f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802282:	8b 45 08             	mov    0x8(%ebp),%eax
  802285:	6a 00                	push   $0x0
  802287:	51                   	push   %ecx
  802288:	ff 75 10             	pushl  0x10(%ebp)
  80228b:	52                   	push   %edx
  80228c:	50                   	push   %eax
  80228d:	6a 29                	push   $0x29
  80228f:	e8 3b fb ff ff       	call   801dcf <syscall>
  802294:	83 c4 18             	add    $0x18,%esp
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80229c:	6a 00                	push   $0x0
  80229e:	6a 00                	push   $0x0
  8022a0:	ff 75 10             	pushl  0x10(%ebp)
  8022a3:	ff 75 0c             	pushl  0xc(%ebp)
  8022a6:	ff 75 08             	pushl  0x8(%ebp)
  8022a9:	6a 12                	push   $0x12
  8022ab:	e8 1f fb ff ff       	call   801dcf <syscall>
  8022b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8022b3:	90                   	nop
}
  8022b4:	c9                   	leave  
  8022b5:	c3                   	ret    

008022b6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022b6:	55                   	push   %ebp
  8022b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bf:	6a 00                	push   $0x0
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	52                   	push   %edx
  8022c6:	50                   	push   %eax
  8022c7:	6a 2a                	push   $0x2a
  8022c9:	e8 01 fb ff ff       	call   801dcf <syscall>
  8022ce:	83 c4 18             	add    $0x18,%esp
	return;
  8022d1:	90                   	nop
}
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	6a 2b                	push   $0x2b
  8022e3:	e8 e7 fa ff ff       	call   801dcf <syscall>
  8022e8:	83 c4 18             	add    $0x18,%esp
}
  8022eb:	c9                   	leave  
  8022ec:	c3                   	ret    

008022ed <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022ed:	55                   	push   %ebp
  8022ee:	89 e5                	mov    %esp,%ebp
  8022f0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022f3:	83 ec 04             	sub    $0x4,%esp
  8022f6:	68 08 3b 80 00       	push   $0x803b08
  8022fb:	68 0a 01 00 00       	push   $0x10a
  802300:	68 18 3b 80 00       	push   $0x803b18
  802305:	e8 be 0c 00 00       	call   802fc8 <_panic>

0080230a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80230a:	55                   	push   %ebp
  80230b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80230d:	6a 00                	push   $0x0
  80230f:	6a 00                	push   $0x0
  802311:	6a 00                	push   $0x0
  802313:	ff 75 0c             	pushl  0xc(%ebp)
  802316:	ff 75 08             	pushl  0x8(%ebp)
  802319:	6a 33                	push   $0x33
  80231b:	e8 af fa ff ff       	call   801dcf <syscall>
  802320:	83 c4 18             	add    $0x18,%esp
	return;
  802323:	90                   	nop
}
  802324:	c9                   	leave  
  802325:	c3                   	ret    

00802326 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802326:	55                   	push   %ebp
  802327:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	6a 00                	push   $0x0
  80232f:	ff 75 0c             	pushl  0xc(%ebp)
  802332:	ff 75 08             	pushl  0x8(%ebp)
  802335:	6a 34                	push   $0x34
  802337:	e8 93 fa ff ff       	call   801dcf <syscall>
  80233c:	83 c4 18             	add    $0x18,%esp
	return ;
  80233f:	90                   	nop
}
  802340:	c9                   	leave  
  802341:	c3                   	ret    

00802342 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802342:	55                   	push   %ebp
  802343:	89 e5                	mov    %esp,%ebp
  802345:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802348:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80234f:	eb 36                	jmp    802387 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802351:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802354:	c1 e0 04             	shl    $0x4,%eax
  802357:	05 60 40 80 00       	add    $0x804060,%eax
  80235c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802362:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802365:	c1 e0 04             	shl    $0x4,%eax
  802368:	05 64 40 80 00       	add    $0x804064,%eax
  80236d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802373:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802376:	c1 e0 04             	shl    $0x4,%eax
  802379:	05 6c 40 80 00       	add    $0x80406c,%eax
  80237e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802384:	ff 45 fc             	incl   -0x4(%ebp)
  802387:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80238b:	7e c4                	jle    802351 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80238d:	90                   	nop
  80238e:	c9                   	leave  
  80238f:	c3                   	ret    

00802390 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802390:	55                   	push   %ebp
  802391:	89 e5                	mov    %esp,%ebp
  802393:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802396:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80239d:	eb 24                	jmp    8023c3 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80239f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a2:	c1 e0 04             	shl    $0x4,%eax
  8023a5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023aa:	8b 00                	mov    (%eax),%eax
  8023ac:	83 ec 04             	sub    $0x4,%esp
  8023af:	50                   	push   %eax
  8023b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8023b3:	68 28 3b 80 00       	push   $0x803b28
  8023b8:	e8 b4 e2 ff ff       	call   800671 <cprintf>
  8023bd:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023c0:	ff 45 f4             	incl   -0xc(%ebp)
  8023c3:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023c7:	7e d6                	jle    80239f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023c9:	90                   	nop
  8023ca:	c9                   	leave  
  8023cb:	c3                   	ret    

008023cc <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023cc:	55                   	push   %ebp
  8023cd:	89 e5                	mov    %esp,%ebp
  8023cf:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d5:	83 e8 0a             	sub    $0xa,%eax
  8023d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023e4:	8a 00                	mov    (%eax),%al
  8023e6:	0f b6 c0             	movzbl %al,%eax
  8023e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ef:	ba 01 00 00 00       	mov    $0x1,%edx
  8023f4:	88 c1                	mov    %al,%cl
  8023f6:	d3 e2                	shl    %cl,%edx
  8023f8:	89 d0                	mov    %edx,%eax

}
  8023fa:	c9                   	leave  
  8023fb:	c3                   	ret    

008023fc <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023fc:	55                   	push   %ebp
  8023fd:	89 e5                	mov    %esp,%ebp
  8023ff:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802402:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802406:	75 0a                	jne    802412 <alloc_block+0x16>
  802408:	b8 00 00 00 00       	mov    $0x0,%eax
  80240d:	e9 9e 04 00 00       	jmp    8028b0 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802412:	8b 45 08             	mov    0x8(%ebp),%eax
  802415:	83 c0 0a             	add    $0xa,%eax
  802418:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80241b:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802422:	eb 1e                	jmp    802442 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802424:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802427:	ba 01 00 00 00       	mov    $0x1,%edx
  80242c:	88 c1                	mov    %al,%cl
  80242e:	d3 e2                	shl    %cl,%edx
  802430:	89 d0                	mov    %edx,%eax
  802432:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802435:	72 08                	jb     80243f <alloc_block+0x43>
			level=i;
  802437:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80243a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80243d:	eb 09                	jmp    802448 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80243f:	ff 45 f0             	incl   -0x10(%ebp)
  802442:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802446:	7e dc                	jle    802424 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802448:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80244f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802452:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802455:	eb 23                	jmp    80247a <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802457:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245a:	c1 e0 04             	shl    $0x4,%eax
  80245d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802462:	8b 00                	mov    (%eax),%eax
  802464:	85 c0                	test   %eax,%eax
  802466:	74 0f                	je     802477 <alloc_block+0x7b>
			found = 1;
  802468:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80246f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802472:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802475:	eb 09                	jmp    802480 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802477:	ff 45 e4             	incl   -0x1c(%ebp)
  80247a:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80247e:	7e d7                	jle    802457 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802480:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802484:	0f 85 4e 03 00 00    	jne    8027d8 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80248a:	e8 57 f2 ff ff       	call   8016e6 <create_buddy_space>
  80248f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802492:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802496:	75 0a                	jne    8024a2 <alloc_block+0xa6>
  802498:	b8 00 00 00 00       	mov    $0x0,%eax
  80249d:	e9 0e 04 00 00       	jmp    8028b0 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8024a8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024ab:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8024ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024b1:	05 00 08 00 00       	add    $0x800,%eax
  8024b6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024b9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c9:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024cc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024d3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d6:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024d9:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024dd:	75 14                	jne    8024f3 <alloc_block+0xf7>
  8024df:	83 ec 04             	sub    $0x4,%esp
  8024e2:	68 38 3b 80 00       	push   $0x803b38
  8024e7:	6a 5a                	push   $0x5a
  8024e9:	68 5b 3b 80 00       	push   $0x803b5b
  8024ee:	e8 d5 0a 00 00       	call   802fc8 <_panic>
  8024f3:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024f9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024fc:	89 50 02             	mov    %edx,0x2(%eax)
  8024ff:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802502:	8b 40 02             	mov    0x2(%eax),%eax
  802505:	85 c0                	test   %eax,%eax
  802507:	74 0d                	je     802516 <alloc_block+0x11a>
  802509:	a1 10 41 80 00       	mov    0x804110,%eax
  80250e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802511:	89 50 06             	mov    %edx,0x6(%eax)
  802514:	eb 08                	jmp    80251e <alloc_block+0x122>
  802516:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802519:	a3 14 41 80 00       	mov    %eax,0x804114
  80251e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802521:	a3 10 41 80 00       	mov    %eax,0x804110
  802526:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802529:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802530:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802535:	40                   	inc    %eax
  802536:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80253b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80253f:	75 14                	jne    802555 <alloc_block+0x159>
  802541:	83 ec 04             	sub    $0x4,%esp
  802544:	68 38 3b 80 00       	push   $0x803b38
  802549:	6a 5b                	push   $0x5b
  80254b:	68 5b 3b 80 00       	push   $0x803b5b
  802550:	e8 73 0a 00 00       	call   802fc8 <_panic>
  802555:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80255b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80255e:	89 50 02             	mov    %edx,0x2(%eax)
  802561:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802564:	8b 40 02             	mov    0x2(%eax),%eax
  802567:	85 c0                	test   %eax,%eax
  802569:	74 0d                	je     802578 <alloc_block+0x17c>
  80256b:	a1 10 41 80 00       	mov    0x804110,%eax
  802570:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802573:	89 50 06             	mov    %edx,0x6(%eax)
  802576:	eb 08                	jmp    802580 <alloc_block+0x184>
  802578:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80257b:	a3 14 41 80 00       	mov    %eax,0x804114
  802580:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802583:	a3 10 41 80 00       	mov    %eax,0x804110
  802588:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802592:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802597:	40                   	inc    %eax
  802598:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80259d:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025a4:	e9 2f 02 00 00       	jmp    8027d8 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8025a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ac:	c1 e0 04             	shl    $0x4,%eax
  8025af:	05 60 40 80 00       	add    $0x804060,%eax
  8025b4:	8b 00                	mov    (%eax),%eax
  8025b6:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025b9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025bd:	75 14                	jne    8025d3 <alloc_block+0x1d7>
  8025bf:	83 ec 04             	sub    $0x4,%esp
  8025c2:	68 73 3b 80 00       	push   $0x803b73
  8025c7:	6a 62                	push   $0x62
  8025c9:	68 5b 3b 80 00       	push   $0x803b5b
  8025ce:	e8 f5 09 00 00       	call   802fc8 <_panic>
  8025d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d6:	8b 40 02             	mov    0x2(%eax),%eax
  8025d9:	85 c0                	test   %eax,%eax
  8025db:	74 11                	je     8025ee <alloc_block+0x1f2>
  8025dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e0:	8b 40 02             	mov    0x2(%eax),%eax
  8025e3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025e6:	8b 52 06             	mov    0x6(%edx),%edx
  8025e9:	89 50 06             	mov    %edx,0x6(%eax)
  8025ec:	eb 14                	jmp    802602 <alloc_block+0x206>
  8025ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025f1:	8b 40 06             	mov    0x6(%eax),%eax
  8025f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025f7:	c1 e2 04             	shl    $0x4,%edx
  8025fa:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802600:	89 02                	mov    %eax,(%edx)
  802602:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802605:	8b 40 06             	mov    0x6(%eax),%eax
  802608:	85 c0                	test   %eax,%eax
  80260a:	74 11                	je     80261d <alloc_block+0x221>
  80260c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80260f:	8b 40 06             	mov    0x6(%eax),%eax
  802612:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802615:	8b 52 02             	mov    0x2(%edx),%edx
  802618:	89 50 02             	mov    %edx,0x2(%eax)
  80261b:	eb 14                	jmp    802631 <alloc_block+0x235>
  80261d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802620:	8b 40 02             	mov    0x2(%eax),%eax
  802623:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802626:	c1 e2 04             	shl    $0x4,%edx
  802629:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80262f:	89 02                	mov    %eax,(%edx)
  802631:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802634:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80263b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802645:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802648:	c1 e0 04             	shl    $0x4,%eax
  80264b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802650:	8b 00                	mov    (%eax),%eax
  802652:	8d 50 ff             	lea    -0x1(%eax),%edx
  802655:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802658:	c1 e0 04             	shl    $0x4,%eax
  80265b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802660:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802662:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802665:	48                   	dec    %eax
  802666:	ba 01 00 00 00       	mov    $0x1,%edx
  80266b:	88 c1                	mov    %al,%cl
  80266d:	d3 e2                	shl    %cl,%edx
  80266f:	89 d0                	mov    %edx,%eax
  802671:	89 c2                	mov    %eax,%edx
  802673:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802676:	31 d0                	xor    %edx,%eax
  802678:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80267b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80267e:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802681:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802684:	8d 50 ff             	lea    -0x1(%eax),%edx
  802687:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80268a:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80268c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80268f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802693:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802696:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80269a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a3:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026a5:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8026a9:	75 14                	jne    8026bf <alloc_block+0x2c3>
  8026ab:	83 ec 04             	sub    $0x4,%esp
  8026ae:	68 38 3b 80 00       	push   $0x803b38
  8026b3:	6a 69                	push   $0x69
  8026b5:	68 5b 3b 80 00       	push   $0x803b5b
  8026ba:	e8 09 09 00 00       	call   802fc8 <_panic>
  8026bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c2:	48                   	dec    %eax
  8026c3:	c1 e0 04             	shl    $0x4,%eax
  8026c6:	05 60 40 80 00       	add    $0x804060,%eax
  8026cb:	8b 10                	mov    (%eax),%edx
  8026cd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026d0:	89 50 02             	mov    %edx,0x2(%eax)
  8026d3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026d6:	8b 40 02             	mov    0x2(%eax),%eax
  8026d9:	85 c0                	test   %eax,%eax
  8026db:	74 16                	je     8026f3 <alloc_block+0x2f7>
  8026dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e0:	48                   	dec    %eax
  8026e1:	c1 e0 04             	shl    $0x4,%eax
  8026e4:	05 60 40 80 00       	add    $0x804060,%eax
  8026e9:	8b 00                	mov    (%eax),%eax
  8026eb:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026ee:	89 50 06             	mov    %edx,0x6(%eax)
  8026f1:	eb 12                	jmp    802705 <alloc_block+0x309>
  8026f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f6:	48                   	dec    %eax
  8026f7:	c1 e0 04             	shl    $0x4,%eax
  8026fa:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802700:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802703:	89 02                	mov    %eax,(%edx)
  802705:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802708:	48                   	dec    %eax
  802709:	c1 e0 04             	shl    $0x4,%eax
  80270c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802712:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802715:	89 02                	mov    %eax,(%edx)
  802717:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80271a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802721:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802724:	48                   	dec    %eax
  802725:	89 c2                	mov    %eax,%edx
  802727:	c1 e2 04             	shl    $0x4,%edx
  80272a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802730:	8b 12                	mov    (%edx),%edx
  802732:	42                   	inc    %edx
  802733:	c1 e0 04             	shl    $0x4,%eax
  802736:	05 6c 40 80 00       	add    $0x80406c,%eax
  80273b:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80273d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802741:	75 14                	jne    802757 <alloc_block+0x35b>
  802743:	83 ec 04             	sub    $0x4,%esp
  802746:	68 38 3b 80 00       	push   $0x803b38
  80274b:	6a 6a                	push   $0x6a
  80274d:	68 5b 3b 80 00       	push   $0x803b5b
  802752:	e8 71 08 00 00       	call   802fc8 <_panic>
  802757:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275a:	48                   	dec    %eax
  80275b:	c1 e0 04             	shl    $0x4,%eax
  80275e:	05 60 40 80 00       	add    $0x804060,%eax
  802763:	8b 10                	mov    (%eax),%edx
  802765:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802768:	89 50 02             	mov    %edx,0x2(%eax)
  80276b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80276e:	8b 40 02             	mov    0x2(%eax),%eax
  802771:	85 c0                	test   %eax,%eax
  802773:	74 16                	je     80278b <alloc_block+0x38f>
  802775:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802778:	48                   	dec    %eax
  802779:	c1 e0 04             	shl    $0x4,%eax
  80277c:	05 60 40 80 00       	add    $0x804060,%eax
  802781:	8b 00                	mov    (%eax),%eax
  802783:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802786:	89 50 06             	mov    %edx,0x6(%eax)
  802789:	eb 12                	jmp    80279d <alloc_block+0x3a1>
  80278b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278e:	48                   	dec    %eax
  80278f:	c1 e0 04             	shl    $0x4,%eax
  802792:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802798:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279b:	89 02                	mov    %eax,(%edx)
  80279d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a0:	48                   	dec    %eax
  8027a1:	c1 e0 04             	shl    $0x4,%eax
  8027a4:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027aa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ad:	89 02                	mov    %eax,(%edx)
  8027af:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bc:	48                   	dec    %eax
  8027bd:	89 c2                	mov    %eax,%edx
  8027bf:	c1 e2 04             	shl    $0x4,%edx
  8027c2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027c8:	8b 12                	mov    (%edx),%edx
  8027ca:	42                   	inc    %edx
  8027cb:	c1 e0 04             	shl    $0x4,%eax
  8027ce:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027d3:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027d5:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027db:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027de:	0f 87 c5 fd ff ff    	ja     8025a9 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e7:	c1 e0 04             	shl    $0x4,%eax
  8027ea:	05 60 40 80 00       	add    $0x804060,%eax
  8027ef:	8b 00                	mov    (%eax),%eax
  8027f1:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027f4:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027f8:	75 14                	jne    80280e <alloc_block+0x412>
  8027fa:	83 ec 04             	sub    $0x4,%esp
  8027fd:	68 73 3b 80 00       	push   $0x803b73
  802802:	6a 6e                	push   $0x6e
  802804:	68 5b 3b 80 00       	push   $0x803b5b
  802809:	e8 ba 07 00 00       	call   802fc8 <_panic>
  80280e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802811:	8b 40 02             	mov    0x2(%eax),%eax
  802814:	85 c0                	test   %eax,%eax
  802816:	74 11                	je     802829 <alloc_block+0x42d>
  802818:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281b:	8b 40 02             	mov    0x2(%eax),%eax
  80281e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802821:	8b 52 06             	mov    0x6(%edx),%edx
  802824:	89 50 06             	mov    %edx,0x6(%eax)
  802827:	eb 14                	jmp    80283d <alloc_block+0x441>
  802829:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282c:	8b 40 06             	mov    0x6(%eax),%eax
  80282f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802832:	c1 e2 04             	shl    $0x4,%edx
  802835:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80283b:	89 02                	mov    %eax,(%edx)
  80283d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802840:	8b 40 06             	mov    0x6(%eax),%eax
  802843:	85 c0                	test   %eax,%eax
  802845:	74 11                	je     802858 <alloc_block+0x45c>
  802847:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284a:	8b 40 06             	mov    0x6(%eax),%eax
  80284d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802850:	8b 52 02             	mov    0x2(%edx),%edx
  802853:	89 50 02             	mov    %edx,0x2(%eax)
  802856:	eb 14                	jmp    80286c <alloc_block+0x470>
  802858:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80285b:	8b 40 02             	mov    0x2(%eax),%eax
  80285e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802861:	c1 e2 04             	shl    $0x4,%edx
  802864:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80286a:	89 02                	mov    %eax,(%edx)
  80286c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80286f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802876:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802879:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802880:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802883:	c1 e0 04             	shl    $0x4,%eax
  802886:	05 6c 40 80 00       	add    $0x80406c,%eax
  80288b:	8b 00                	mov    (%eax),%eax
  80288d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802890:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802893:	c1 e0 04             	shl    $0x4,%eax
  802896:	05 6c 40 80 00       	add    $0x80406c,%eax
  80289b:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80289d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028a4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a7:	83 c0 0a             	add    $0xa,%eax
  8028aa:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8028ad:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8028b0:	c9                   	leave  
  8028b1:	c3                   	ret    

008028b2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8028b2:	55                   	push   %ebp
  8028b3:	89 e5                	mov    %esp,%ebp
  8028b5:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bb:	83 e8 0a             	sub    $0xa,%eax
  8028be:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ca:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028ce:	e9 1a 01 00 00       	jmp    8029ed <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d6:	83 c0 0a             	add    $0xa,%eax
  8028d9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028dc:	ff 75 ec             	pushl  -0x14(%ebp)
  8028df:	e8 e8 fa ff ff       	call   8023cc <get_block_size>
  8028e4:	83 c4 04             	add    $0x4,%esp
  8028e7:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028ea:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f6:	8a 40 01             	mov    0x1(%eax),%al
  8028f9:	3c 01                	cmp    $0x1,%al
  8028fb:	0f 85 f9 00 00 00    	jne    8029fa <free_block+0x148>
  802901:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802904:	8a 10                	mov    (%eax),%dl
  802906:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802909:	8a 00                	mov    (%eax),%al
  80290b:	38 c2                	cmp    %al,%dl
  80290d:	0f 85 e7 00 00 00    	jne    8029fa <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802913:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802916:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802919:	73 06                	jae    802921 <free_block+0x6f>
  80291b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80291e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802921:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802925:	75 17                	jne    80293e <free_block+0x8c>
  802927:	83 ec 04             	sub    $0x4,%esp
  80292a:	68 73 3b 80 00       	push   $0x803b73
  80292f:	68 83 00 00 00       	push   $0x83
  802934:	68 5b 3b 80 00       	push   $0x803b5b
  802939:	e8 8a 06 00 00       	call   802fc8 <_panic>
  80293e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802941:	8b 40 02             	mov    0x2(%eax),%eax
  802944:	85 c0                	test   %eax,%eax
  802946:	74 11                	je     802959 <free_block+0xa7>
  802948:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294b:	8b 40 02             	mov    0x2(%eax),%eax
  80294e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802951:	8b 52 06             	mov    0x6(%edx),%edx
  802954:	89 50 06             	mov    %edx,0x6(%eax)
  802957:	eb 19                	jmp    802972 <free_block+0xc0>
  802959:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295c:	8a 00                	mov    (%eax),%al
  80295e:	0f b6 d0             	movzbl %al,%edx
  802961:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802964:	8b 40 06             	mov    0x6(%eax),%eax
  802967:	c1 e2 04             	shl    $0x4,%edx
  80296a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802970:	89 02                	mov    %eax,(%edx)
  802972:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802975:	8b 40 06             	mov    0x6(%eax),%eax
  802978:	85 c0                	test   %eax,%eax
  80297a:	74 11                	je     80298d <free_block+0xdb>
  80297c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297f:	8b 40 06             	mov    0x6(%eax),%eax
  802982:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802985:	8b 52 02             	mov    0x2(%edx),%edx
  802988:	89 50 02             	mov    %edx,0x2(%eax)
  80298b:	eb 19                	jmp    8029a6 <free_block+0xf4>
  80298d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802990:	8a 00                	mov    (%eax),%al
  802992:	0f b6 d0             	movzbl %al,%edx
  802995:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802998:	8b 40 02             	mov    0x2(%eax),%eax
  80299b:	c1 e2 04             	shl    $0x4,%edx
  80299e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029a4:	89 02                	mov    %eax,(%edx)
  8029a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029bd:	8a 00                	mov    (%eax),%al
  8029bf:	0f b6 c0             	movzbl %al,%eax
  8029c2:	89 c2                	mov    %eax,%edx
  8029c4:	c1 e2 04             	shl    $0x4,%edx
  8029c7:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029cd:	8b 12                	mov    (%edx),%edx
  8029cf:	4a                   	dec    %edx
  8029d0:	c1 e0 04             	shl    $0x4,%eax
  8029d3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029d8:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e3:	8a 00                	mov    (%eax),%al
  8029e5:	8d 50 01             	lea    0x1(%eax),%edx
  8029e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029eb:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f0:	8a 00                	mov    (%eax),%al
  8029f2:	3c 0b                	cmp    $0xb,%al
  8029f4:	0f 86 d9 fe ff ff    	jbe    8028d3 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	8a 00                	mov    (%eax),%al
  8029ff:	3c 0b                	cmp    $0xb,%al
  802a01:	76 1c                	jbe    802a1f <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a06:	83 c0 0a             	add    $0xa,%eax
  802a09:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a0c:	83 ec 0c             	sub    $0xc,%esp
  802a0f:	ff 75 e0             	pushl  -0x20(%ebp)
  802a12:	e8 19 ed ff ff       	call   801730 <delete_buddy_space>
  802a17:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a1a:	e9 af 00 00 00       	jmp    802ace <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a1f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a23:	75 17                	jne    802a3c <free_block+0x18a>
  802a25:	83 ec 04             	sub    $0x4,%esp
  802a28:	68 38 3b 80 00       	push   $0x803b38
  802a2d:	68 8d 00 00 00       	push   $0x8d
  802a32:	68 5b 3b 80 00       	push   $0x803b5b
  802a37:	e8 8c 05 00 00       	call   802fc8 <_panic>
  802a3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3f:	8a 00                	mov    (%eax),%al
  802a41:	0f b6 c0             	movzbl %al,%eax
  802a44:	c1 e0 04             	shl    $0x4,%eax
  802a47:	05 60 40 80 00       	add    $0x804060,%eax
  802a4c:	8b 10                	mov    (%eax),%edx
  802a4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a51:	89 50 02             	mov    %edx,0x2(%eax)
  802a54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a57:	8b 40 02             	mov    0x2(%eax),%eax
  802a5a:	85 c0                	test   %eax,%eax
  802a5c:	74 1a                	je     802a78 <free_block+0x1c6>
  802a5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a61:	8a 00                	mov    (%eax),%al
  802a63:	0f b6 c0             	movzbl %al,%eax
  802a66:	c1 e0 04             	shl    $0x4,%eax
  802a69:	05 60 40 80 00       	add    $0x804060,%eax
  802a6e:	8b 00                	mov    (%eax),%eax
  802a70:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a73:	89 50 06             	mov    %edx,0x6(%eax)
  802a76:	eb 16                	jmp    802a8e <free_block+0x1dc>
  802a78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7b:	8a 00                	mov    (%eax),%al
  802a7d:	0f b6 c0             	movzbl %al,%eax
  802a80:	c1 e0 04             	shl    $0x4,%eax
  802a83:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8c:	89 02                	mov    %eax,(%edx)
  802a8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a91:	8a 00                	mov    (%eax),%al
  802a93:	0f b6 c0             	movzbl %al,%eax
  802a96:	c1 e0 04             	shl    $0x4,%eax
  802a99:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa2:	89 02                	mov    %eax,(%edx)
  802aa4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab1:	8a 00                	mov    (%eax),%al
  802ab3:	0f b6 c0             	movzbl %al,%eax
  802ab6:	89 c2                	mov    %eax,%edx
  802ab8:	c1 e2 04             	shl    $0x4,%edx
  802abb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ac1:	8b 12                	mov    (%edx),%edx
  802ac3:	42                   	inc    %edx
  802ac4:	c1 e0 04             	shl    $0x4,%eax
  802ac7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802acc:	89 10                	mov    %edx,(%eax)
}
  802ace:	90                   	nop
  802acf:	c9                   	leave  
  802ad0:	c3                   	ret    

00802ad1 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ad1:	55                   	push   %ebp
  802ad2:	89 e5                	mov    %esp,%ebp
  802ad4:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802ad7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802adb:	75 13                	jne    802af0 <realloc_block+0x1f>
  802add:	83 ec 0c             	sub    $0xc,%esp
  802ae0:	ff 75 0c             	pushl  0xc(%ebp)
  802ae3:	e8 14 f9 ff ff       	call   8023fc <alloc_block>
  802ae8:	83 c4 10             	add    $0x10,%esp
  802aeb:	e9 a7 03 00 00       	jmp    802e97 <realloc_block+0x3c6>
	if(newSize==0){
  802af0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802af4:	75 18                	jne    802b0e <realloc_block+0x3d>
		free_block(va);
  802af6:	83 ec 0c             	sub    $0xc,%esp
  802af9:	ff 75 08             	pushl  0x8(%ebp)
  802afc:	e8 b1 fd ff ff       	call   8028b2 <free_block>
  802b01:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b04:	b8 00 00 00 00       	mov    $0x0,%eax
  802b09:	e9 89 03 00 00       	jmp    802e97 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b11:	83 e8 0a             	sub    $0xa,%eax
  802b14:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b17:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b20:	83 c0 0a             	add    $0xa,%eax
  802b23:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802b26:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b2d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b34:	eb 1e                	jmp    802b54 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b39:	ba 01 00 00 00       	mov    $0x1,%edx
  802b3e:	88 c1                	mov    %al,%cl
  802b40:	d3 e2                	shl    %cl,%edx
  802b42:	89 d0                	mov    %edx,%eax
  802b44:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b47:	72 08                	jb     802b51 <realloc_block+0x80>
			needed_level=i;
  802b49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b4f:	eb 09                	jmp    802b5a <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b51:	ff 45 f0             	incl   -0x10(%ebp)
  802b54:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b58:	7e dc                	jle    802b36 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b5a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802b5e:	75 0a                	jne    802b6a <realloc_block+0x99>
  802b60:	b8 00 00 00 00       	mov    $0x0,%eax
  802b65:	e9 2d 03 00 00       	jmp    802e97 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802b6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b6d:	8a 00                	mov    (%eax),%al
  802b6f:	0f b6 c0             	movzbl %al,%eax
  802b72:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b75:	0f 8c 0b 01 00 00    	jl     802c86 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b7b:	e9 ed 00 00 00       	jmp    802c6d <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b80:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b83:	8a 00                	mov    (%eax),%al
  802b85:	0f b6 c0             	movzbl %al,%eax
  802b88:	48                   	dec    %eax
  802b89:	ba 01 00 00 00       	mov    $0x1,%edx
  802b8e:	88 c1                	mov    %al,%cl
  802b90:	d3 e2                	shl    %cl,%edx
  802b92:	89 d0                	mov    %edx,%eax
  802b94:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b97:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b9d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802ba0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ba3:	8a 00                	mov    (%eax),%al
  802ba5:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ba8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bab:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802bad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bb0:	8a 10                	mov    (%eax),%dl
  802bb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb5:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802bb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bba:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802bbe:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802bc2:	75 17                	jne    802bdb <realloc_block+0x10a>
  802bc4:	83 ec 04             	sub    $0x4,%esp
  802bc7:	68 38 3b 80 00       	push   $0x803b38
  802bcc:	68 b4 00 00 00       	push   $0xb4
  802bd1:	68 5b 3b 80 00       	push   $0x803b5b
  802bd6:	e8 ed 03 00 00       	call   802fc8 <_panic>
  802bdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bde:	8a 00                	mov    (%eax),%al
  802be0:	0f b6 c0             	movzbl %al,%eax
  802be3:	c1 e0 04             	shl    $0x4,%eax
  802be6:	05 60 40 80 00       	add    $0x804060,%eax
  802beb:	8b 10                	mov    (%eax),%edx
  802bed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf0:	89 50 02             	mov    %edx,0x2(%eax)
  802bf3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf6:	8b 40 02             	mov    0x2(%eax),%eax
  802bf9:	85 c0                	test   %eax,%eax
  802bfb:	74 1a                	je     802c17 <realloc_block+0x146>
  802bfd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c00:	8a 00                	mov    (%eax),%al
  802c02:	0f b6 c0             	movzbl %al,%eax
  802c05:	c1 e0 04             	shl    $0x4,%eax
  802c08:	05 60 40 80 00       	add    $0x804060,%eax
  802c0d:	8b 00                	mov    (%eax),%eax
  802c0f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c12:	89 50 06             	mov    %edx,0x6(%eax)
  802c15:	eb 16                	jmp    802c2d <realloc_block+0x15c>
  802c17:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c1a:	8a 00                	mov    (%eax),%al
  802c1c:	0f b6 c0             	movzbl %al,%eax
  802c1f:	c1 e0 04             	shl    $0x4,%eax
  802c22:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c2b:	89 02                	mov    %eax,(%edx)
  802c2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c30:	8a 00                	mov    (%eax),%al
  802c32:	0f b6 c0             	movzbl %al,%eax
  802c35:	c1 e0 04             	shl    $0x4,%eax
  802c38:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c41:	89 02                	mov    %eax,(%edx)
  802c43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c46:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c4d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c50:	8a 00                	mov    (%eax),%al
  802c52:	0f b6 c0             	movzbl %al,%eax
  802c55:	89 c2                	mov    %eax,%edx
  802c57:	c1 e2 04             	shl    $0x4,%edx
  802c5a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c60:	8b 12                	mov    (%edx),%edx
  802c62:	42                   	inc    %edx
  802c63:	c1 e0 04             	shl    $0x4,%eax
  802c66:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c6b:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c70:	8a 00                	mov    (%eax),%al
  802c72:	0f b6 c0             	movzbl %al,%eax
  802c75:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c78:	0f 8f 02 ff ff ff    	jg     802b80 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c81:	e9 11 02 00 00       	jmp    802e97 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c89:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	0f b6 c0             	movzbl %al,%eax
  802c94:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c97:	eb 42                	jmp    802cdb <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c9c:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca1:	88 c1                	mov    %al,%cl
  802ca3:	d3 e2                	shl    %cl,%edx
  802ca5:	89 d0                	mov    %edx,%eax
  802ca7:	33 45 ec             	xor    -0x14(%ebp),%eax
  802caa:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cb0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802cb3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cb6:	8a 40 01             	mov    0x1(%eax),%al
  802cb9:	3c 01                	cmp    $0x1,%al
  802cbb:	75 26                	jne    802ce3 <realloc_block+0x212>
  802cbd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cc0:	8a 00                	mov    (%eax),%al
  802cc2:	0f b6 c0             	movzbl %al,%eax
  802cc5:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802cc8:	75 19                	jne    802ce3 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802cca:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ccd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802cd0:	73 06                	jae    802cd8 <realloc_block+0x207>
  802cd2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cd5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802cd8:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802cdb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cde:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ce1:	7c b6                	jl     802c99 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802ce3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ce6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ce9:	0f 85 56 01 00 00    	jne    802e45 <realloc_block+0x374>
		check_address=address;
  802cef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cf2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802cf5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cf8:	8a 00                	mov    (%eax),%al
  802cfa:	0f b6 c0             	movzbl %al,%eax
  802cfd:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d00:	e9 e4 00 00 00       	jmp    802de9 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d08:	ba 01 00 00 00       	mov    $0x1,%edx
  802d0d:	88 c1                	mov    %al,%cl
  802d0f:	d3 e2                	shl    %cl,%edx
  802d11:	89 d0                	mov    %edx,%eax
  802d13:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d16:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d1c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d1f:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d23:	75 17                	jne    802d3c <realloc_block+0x26b>
  802d25:	83 ec 04             	sub    $0x4,%esp
  802d28:	68 73 3b 80 00       	push   $0x803b73
  802d2d:	68 ca 00 00 00       	push   $0xca
  802d32:	68 5b 3b 80 00       	push   $0x803b5b
  802d37:	e8 8c 02 00 00       	call   802fc8 <_panic>
  802d3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d3f:	8b 40 02             	mov    0x2(%eax),%eax
  802d42:	85 c0                	test   %eax,%eax
  802d44:	74 11                	je     802d57 <realloc_block+0x286>
  802d46:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d49:	8b 40 02             	mov    0x2(%eax),%eax
  802d4c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d4f:	8b 52 06             	mov    0x6(%edx),%edx
  802d52:	89 50 06             	mov    %edx,0x6(%eax)
  802d55:	eb 19                	jmp    802d70 <realloc_block+0x29f>
  802d57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d5a:	8a 00                	mov    (%eax),%al
  802d5c:	0f b6 d0             	movzbl %al,%edx
  802d5f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d62:	8b 40 06             	mov    0x6(%eax),%eax
  802d65:	c1 e2 04             	shl    $0x4,%edx
  802d68:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d6e:	89 02                	mov    %eax,(%edx)
  802d70:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d73:	8b 40 06             	mov    0x6(%eax),%eax
  802d76:	85 c0                	test   %eax,%eax
  802d78:	74 11                	je     802d8b <realloc_block+0x2ba>
  802d7a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d7d:	8b 40 06             	mov    0x6(%eax),%eax
  802d80:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d83:	8b 52 02             	mov    0x2(%edx),%edx
  802d86:	89 50 02             	mov    %edx,0x2(%eax)
  802d89:	eb 19                	jmp    802da4 <realloc_block+0x2d3>
  802d8b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d8e:	8a 00                	mov    (%eax),%al
  802d90:	0f b6 d0             	movzbl %al,%edx
  802d93:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d96:	8b 40 02             	mov    0x2(%eax),%eax
  802d99:	c1 e2 04             	shl    $0x4,%edx
  802d9c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802da2:	89 02                	mov    %eax,(%edx)
  802da4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802da7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802db8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	0f b6 c0             	movzbl %al,%eax
  802dc0:	89 c2                	mov    %eax,%edx
  802dc2:	c1 e2 04             	shl    $0x4,%edx
  802dc5:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802dcb:	8b 12                	mov    (%edx),%edx
  802dcd:	4a                   	dec    %edx
  802dce:	c1 e0 04             	shl    $0x4,%eax
  802dd1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802dd6:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802dd8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ddb:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802dde:	73 06                	jae    802de6 <realloc_block+0x315>
  802de0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802de6:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802de9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dec:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802def:	0f 8c 10 ff ff ff    	jl     802d05 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802df5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df8:	83 c0 0a             	add    $0xa,%eax
  802dfb:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  802e01:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e04:	74 23                	je     802e29 <realloc_block+0x358>
  802e06:	83 ec 0c             	sub    $0xc,%esp
  802e09:	ff 75 08             	pushl  0x8(%ebp)
  802e0c:	e8 bb f5 ff ff       	call   8023cc <get_block_size>
  802e11:	83 c4 10             	add    $0x10,%esp
  802e14:	83 e8 0a             	sub    $0xa,%eax
  802e17:	83 ec 04             	sub    $0x4,%esp
  802e1a:	50                   	push   %eax
  802e1b:	ff 75 08             	pushl  0x8(%ebp)
  802e1e:	ff 75 c0             	pushl  -0x40(%ebp)
  802e21:	e8 2d e2 ff ff       	call   801053 <memmove>
  802e26:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802e29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e2c:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802e2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e32:	88 c2                	mov    %al,%dl
  802e34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e37:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e39:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e3c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e40:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e43:	eb 52                	jmp    802e97 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e45:	83 ec 0c             	sub    $0xc,%esp
  802e48:	ff 75 0c             	pushl  0xc(%ebp)
  802e4b:	e8 ac f5 ff ff       	call   8023fc <alloc_block>
  802e50:	83 c4 10             	add    $0x10,%esp
  802e53:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e56:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e5a:	74 36                	je     802e92 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e5c:	83 ec 0c             	sub    $0xc,%esp
  802e5f:	ff 75 08             	pushl  0x8(%ebp)
  802e62:	e8 65 f5 ff ff       	call   8023cc <get_block_size>
  802e67:	83 c4 10             	add    $0x10,%esp
  802e6a:	83 e8 0a             	sub    $0xa,%eax
  802e6d:	83 ec 04             	sub    $0x4,%esp
  802e70:	50                   	push   %eax
  802e71:	ff 75 08             	pushl  0x8(%ebp)
  802e74:	ff 75 b8             	pushl  -0x48(%ebp)
  802e77:	e8 5f e1 ff ff       	call   800fdb <memcpy>
  802e7c:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e7f:	83 ec 0c             	sub    $0xc,%esp
  802e82:	ff 75 08             	pushl  0x8(%ebp)
  802e85:	e8 28 fa ff ff       	call   8028b2 <free_block>
  802e8a:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e8d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e90:	eb 05                	jmp    802e97 <realloc_block+0x3c6>
	}
	return NULL;
  802e92:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e97:	c9                   	leave  
  802e98:	c3                   	ret    

00802e99 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802e99:	55                   	push   %ebp
  802e9a:	89 e5                	mov    %esp,%ebp
  802e9c:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802e9f:	83 ec 04             	sub    $0x4,%esp
  802ea2:	68 94 3b 80 00       	push   $0x803b94
  802ea7:	6a 07                	push   $0x7
  802ea9:	68 c3 3b 80 00       	push   $0x803bc3
  802eae:	e8 15 01 00 00       	call   802fc8 <_panic>

00802eb3 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802eb3:	55                   	push   %ebp
  802eb4:	89 e5                	mov    %esp,%ebp
  802eb6:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802eb9:	83 ec 04             	sub    $0x4,%esp
  802ebc:	68 d4 3b 80 00       	push   $0x803bd4
  802ec1:	6a 0b                	push   $0xb
  802ec3:	68 c3 3b 80 00       	push   $0x803bc3
  802ec8:	e8 fb 00 00 00       	call   802fc8 <_panic>

00802ecd <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802ecd:	55                   	push   %ebp
  802ece:	89 e5                	mov    %esp,%ebp
  802ed0:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802ed3:	83 ec 04             	sub    $0x4,%esp
  802ed6:	68 00 3c 80 00       	push   $0x803c00
  802edb:	6a 10                	push   $0x10
  802edd:	68 c3 3b 80 00       	push   $0x803bc3
  802ee2:	e8 e1 00 00 00       	call   802fc8 <_panic>

00802ee7 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802ee7:	55                   	push   %ebp
  802ee8:	89 e5                	mov    %esp,%ebp
  802eea:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802eed:	83 ec 04             	sub    $0x4,%esp
  802ef0:	68 30 3c 80 00       	push   $0x803c30
  802ef5:	6a 15                	push   $0x15
  802ef7:	68 c3 3b 80 00       	push   $0x803bc3
  802efc:	e8 c7 00 00 00       	call   802fc8 <_panic>

00802f01 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802f01:	55                   	push   %ebp
  802f02:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802f04:	8b 45 08             	mov    0x8(%ebp),%eax
  802f07:	8b 40 10             	mov    0x10(%eax),%eax
}
  802f0a:	5d                   	pop    %ebp
  802f0b:	c3                   	ret    

00802f0c <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802f0c:	55                   	push   %ebp
  802f0d:	89 e5                	mov    %esp,%ebp
  802f0f:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802f12:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f16:	74 1c                	je     802f34 <init_uspinlock+0x28>
  802f18:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802f1c:	74 16                	je     802f34 <init_uspinlock+0x28>
  802f1e:	68 60 3c 80 00       	push   $0x803c60
  802f23:	68 7f 3c 80 00       	push   $0x803c7f
  802f28:	6a 15                	push   $0x15
  802f2a:	68 94 3c 80 00       	push   $0x803c94
  802f2f:	e8 94 00 00 00       	call   802fc8 <_panic>
	strcpy(lk->name, name);
  802f34:	8b 45 08             	mov    0x8(%ebp),%eax
  802f37:	83 c0 04             	add    $0x4,%eax
  802f3a:	83 ec 08             	sub    $0x8,%esp
  802f3d:	ff 75 0c             	pushl  0xc(%ebp)
  802f40:	50                   	push   %eax
  802f41:	e8 53 de ff ff       	call   800d99 <strcpy>
  802f46:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802f49:	b8 01 00 00 00       	mov    $0x1,%eax
  802f4e:	2b 45 10             	sub    0x10(%ebp),%eax
  802f51:	89 c2                	mov    %eax,%edx
  802f53:	8b 45 08             	mov    0x8(%ebp),%eax
  802f56:	89 10                	mov    %edx,(%eax)
}
  802f58:	90                   	nop
  802f59:	c9                   	leave  
  802f5a:	c3                   	ret    

00802f5b <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802f5b:	55                   	push   %ebp
  802f5c:	89 e5                	mov    %esp,%ebp
  802f5e:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802f61:	90                   	nop
  802f62:	8b 45 08             	mov    0x8(%ebp),%eax
  802f65:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802f68:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802f6f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f72:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f75:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f78:	f0 87 02             	lock xchg %eax,(%edx)
  802f7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802f7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f81:	85 c0                	test   %eax,%eax
  802f83:	75 dd                	jne    802f62 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802f85:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802f8a:	90                   	nop
  802f8b:	c9                   	leave  
  802f8c:	c3                   	ret    

00802f8d <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802f8d:	55                   	push   %ebp
  802f8e:	89 e5                	mov    %esp,%ebp
  802f90:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802f93:	8b 45 08             	mov    0x8(%ebp),%eax
  802f96:	8b 00                	mov    (%eax),%eax
  802f98:	85 c0                	test   %eax,%eax
  802f9a:	75 18                	jne    802fb4 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f9f:	83 c0 04             	add    $0x4,%eax
  802fa2:	50                   	push   %eax
  802fa3:	68 a4 3c 80 00       	push   $0x803ca4
  802fa8:	6a 30                	push   $0x30
  802faa:	68 94 3c 80 00       	push   $0x803c94
  802faf:	e8 14 00 00 00       	call   802fc8 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802fb4:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbc:	8b 55 08             	mov    0x8(%ebp),%edx
  802fbf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802fc5:	90                   	nop
  802fc6:	c9                   	leave  
  802fc7:	c3                   	ret    

00802fc8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802fc8:	55                   	push   %ebp
  802fc9:	89 e5                	mov    %esp,%ebp
  802fcb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802fce:	8d 45 10             	lea    0x10(%ebp),%eax
  802fd1:	83 c0 04             	add    $0x4,%eax
  802fd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802fd7:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802fdc:	85 c0                	test   %eax,%eax
  802fde:	74 16                	je     802ff6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802fe0:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802fe5:	83 ec 08             	sub    $0x8,%esp
  802fe8:	50                   	push   %eax
  802fe9:	68 c4 3c 80 00       	push   $0x803cc4
  802fee:	e8 7e d6 ff ff       	call   800671 <cprintf>
  802ff3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ff6:	a1 04 40 80 00       	mov    0x804004,%eax
  802ffb:	83 ec 0c             	sub    $0xc,%esp
  802ffe:	ff 75 0c             	pushl  0xc(%ebp)
  803001:	ff 75 08             	pushl  0x8(%ebp)
  803004:	50                   	push   %eax
  803005:	68 cc 3c 80 00       	push   $0x803ccc
  80300a:	6a 74                	push   $0x74
  80300c:	e8 8d d6 ff ff       	call   80069e <cprintf_colored>
  803011:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803014:	8b 45 10             	mov    0x10(%ebp),%eax
  803017:	83 ec 08             	sub    $0x8,%esp
  80301a:	ff 75 f4             	pushl  -0xc(%ebp)
  80301d:	50                   	push   %eax
  80301e:	e8 df d5 ff ff       	call   800602 <vcprintf>
  803023:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803026:	83 ec 08             	sub    $0x8,%esp
  803029:	6a 00                	push   $0x0
  80302b:	68 f4 3c 80 00       	push   $0x803cf4
  803030:	e8 cd d5 ff ff       	call   800602 <vcprintf>
  803035:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803038:	e8 46 d5 ff ff       	call   800583 <exit>

	// should not return here
	while (1) ;
  80303d:	eb fe                	jmp    80303d <_panic+0x75>

0080303f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80303f:	55                   	push   %ebp
  803040:	89 e5                	mov    %esp,%ebp
  803042:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803045:	a1 20 40 80 00       	mov    0x804020,%eax
  80304a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803050:	8b 45 0c             	mov    0xc(%ebp),%eax
  803053:	39 c2                	cmp    %eax,%edx
  803055:	74 14                	je     80306b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803057:	83 ec 04             	sub    $0x4,%esp
  80305a:	68 f8 3c 80 00       	push   $0x803cf8
  80305f:	6a 26                	push   $0x26
  803061:	68 44 3d 80 00       	push   $0x803d44
  803066:	e8 5d ff ff ff       	call   802fc8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80306b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803072:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803079:	e9 c5 00 00 00       	jmp    803143 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80307e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803081:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803088:	8b 45 08             	mov    0x8(%ebp),%eax
  80308b:	01 d0                	add    %edx,%eax
  80308d:	8b 00                	mov    (%eax),%eax
  80308f:	85 c0                	test   %eax,%eax
  803091:	75 08                	jne    80309b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803093:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803096:	e9 a5 00 00 00       	jmp    803140 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80309b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8030a9:	eb 69                	jmp    803114 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8030ab:	a1 20 40 80 00       	mov    0x804020,%eax
  8030b0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030b6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8030b9:	89 d0                	mov    %edx,%eax
  8030bb:	01 c0                	add    %eax,%eax
  8030bd:	01 d0                	add    %edx,%eax
  8030bf:	c1 e0 03             	shl    $0x3,%eax
  8030c2:	01 c8                	add    %ecx,%eax
  8030c4:	8a 40 04             	mov    0x4(%eax),%al
  8030c7:	84 c0                	test   %al,%al
  8030c9:	75 46                	jne    803111 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8030cb:	a1 20 40 80 00       	mov    0x804020,%eax
  8030d0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8030d9:	89 d0                	mov    %edx,%eax
  8030db:	01 c0                	add    %eax,%eax
  8030dd:	01 d0                	add    %edx,%eax
  8030df:	c1 e0 03             	shl    $0x3,%eax
  8030e2:	01 c8                	add    %ecx,%eax
  8030e4:	8b 00                	mov    (%eax),%eax
  8030e6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8030e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030ec:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8030f1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8030f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8030fd:	8b 45 08             	mov    0x8(%ebp),%eax
  803100:	01 c8                	add    %ecx,%eax
  803102:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803104:	39 c2                	cmp    %eax,%edx
  803106:	75 09                	jne    803111 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803108:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80310f:	eb 15                	jmp    803126 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803111:	ff 45 e8             	incl   -0x18(%ebp)
  803114:	a1 20 40 80 00       	mov    0x804020,%eax
  803119:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80311f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803122:	39 c2                	cmp    %eax,%edx
  803124:	77 85                	ja     8030ab <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803126:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80312a:	75 14                	jne    803140 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80312c:	83 ec 04             	sub    $0x4,%esp
  80312f:	68 50 3d 80 00       	push   $0x803d50
  803134:	6a 3a                	push   $0x3a
  803136:	68 44 3d 80 00       	push   $0x803d44
  80313b:	e8 88 fe ff ff       	call   802fc8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803140:	ff 45 f0             	incl   -0x10(%ebp)
  803143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803146:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803149:	0f 8c 2f ff ff ff    	jl     80307e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80314f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803156:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80315d:	eb 26                	jmp    803185 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80315f:	a1 20 40 80 00       	mov    0x804020,%eax
  803164:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80316a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80316d:	89 d0                	mov    %edx,%eax
  80316f:	01 c0                	add    %eax,%eax
  803171:	01 d0                	add    %edx,%eax
  803173:	c1 e0 03             	shl    $0x3,%eax
  803176:	01 c8                	add    %ecx,%eax
  803178:	8a 40 04             	mov    0x4(%eax),%al
  80317b:	3c 01                	cmp    $0x1,%al
  80317d:	75 03                	jne    803182 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80317f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803182:	ff 45 e0             	incl   -0x20(%ebp)
  803185:	a1 20 40 80 00       	mov    0x804020,%eax
  80318a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803190:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803193:	39 c2                	cmp    %eax,%edx
  803195:	77 c8                	ja     80315f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803197:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80319a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80319d:	74 14                	je     8031b3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80319f:	83 ec 04             	sub    $0x4,%esp
  8031a2:	68 a4 3d 80 00       	push   $0x803da4
  8031a7:	6a 44                	push   $0x44
  8031a9:	68 44 3d 80 00       	push   $0x803d44
  8031ae:	e8 15 fe ff ff       	call   802fc8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8031b3:	90                   	nop
  8031b4:	c9                   	leave  
  8031b5:	c3                   	ret    
  8031b6:	66 90                	xchg   %ax,%ax

008031b8 <__udivdi3>:
  8031b8:	55                   	push   %ebp
  8031b9:	57                   	push   %edi
  8031ba:	56                   	push   %esi
  8031bb:	53                   	push   %ebx
  8031bc:	83 ec 1c             	sub    $0x1c,%esp
  8031bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8031c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8031c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8031cf:	89 ca                	mov    %ecx,%edx
  8031d1:	89 f8                	mov    %edi,%eax
  8031d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8031d7:	85 f6                	test   %esi,%esi
  8031d9:	75 2d                	jne    803208 <__udivdi3+0x50>
  8031db:	39 cf                	cmp    %ecx,%edi
  8031dd:	77 65                	ja     803244 <__udivdi3+0x8c>
  8031df:	89 fd                	mov    %edi,%ebp
  8031e1:	85 ff                	test   %edi,%edi
  8031e3:	75 0b                	jne    8031f0 <__udivdi3+0x38>
  8031e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8031ea:	31 d2                	xor    %edx,%edx
  8031ec:	f7 f7                	div    %edi
  8031ee:	89 c5                	mov    %eax,%ebp
  8031f0:	31 d2                	xor    %edx,%edx
  8031f2:	89 c8                	mov    %ecx,%eax
  8031f4:	f7 f5                	div    %ebp
  8031f6:	89 c1                	mov    %eax,%ecx
  8031f8:	89 d8                	mov    %ebx,%eax
  8031fa:	f7 f5                	div    %ebp
  8031fc:	89 cf                	mov    %ecx,%edi
  8031fe:	89 fa                	mov    %edi,%edx
  803200:	83 c4 1c             	add    $0x1c,%esp
  803203:	5b                   	pop    %ebx
  803204:	5e                   	pop    %esi
  803205:	5f                   	pop    %edi
  803206:	5d                   	pop    %ebp
  803207:	c3                   	ret    
  803208:	39 ce                	cmp    %ecx,%esi
  80320a:	77 28                	ja     803234 <__udivdi3+0x7c>
  80320c:	0f bd fe             	bsr    %esi,%edi
  80320f:	83 f7 1f             	xor    $0x1f,%edi
  803212:	75 40                	jne    803254 <__udivdi3+0x9c>
  803214:	39 ce                	cmp    %ecx,%esi
  803216:	72 0a                	jb     803222 <__udivdi3+0x6a>
  803218:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80321c:	0f 87 9e 00 00 00    	ja     8032c0 <__udivdi3+0x108>
  803222:	b8 01 00 00 00       	mov    $0x1,%eax
  803227:	89 fa                	mov    %edi,%edx
  803229:	83 c4 1c             	add    $0x1c,%esp
  80322c:	5b                   	pop    %ebx
  80322d:	5e                   	pop    %esi
  80322e:	5f                   	pop    %edi
  80322f:	5d                   	pop    %ebp
  803230:	c3                   	ret    
  803231:	8d 76 00             	lea    0x0(%esi),%esi
  803234:	31 ff                	xor    %edi,%edi
  803236:	31 c0                	xor    %eax,%eax
  803238:	89 fa                	mov    %edi,%edx
  80323a:	83 c4 1c             	add    $0x1c,%esp
  80323d:	5b                   	pop    %ebx
  80323e:	5e                   	pop    %esi
  80323f:	5f                   	pop    %edi
  803240:	5d                   	pop    %ebp
  803241:	c3                   	ret    
  803242:	66 90                	xchg   %ax,%ax
  803244:	89 d8                	mov    %ebx,%eax
  803246:	f7 f7                	div    %edi
  803248:	31 ff                	xor    %edi,%edi
  80324a:	89 fa                	mov    %edi,%edx
  80324c:	83 c4 1c             	add    $0x1c,%esp
  80324f:	5b                   	pop    %ebx
  803250:	5e                   	pop    %esi
  803251:	5f                   	pop    %edi
  803252:	5d                   	pop    %ebp
  803253:	c3                   	ret    
  803254:	bd 20 00 00 00       	mov    $0x20,%ebp
  803259:	89 eb                	mov    %ebp,%ebx
  80325b:	29 fb                	sub    %edi,%ebx
  80325d:	89 f9                	mov    %edi,%ecx
  80325f:	d3 e6                	shl    %cl,%esi
  803261:	89 c5                	mov    %eax,%ebp
  803263:	88 d9                	mov    %bl,%cl
  803265:	d3 ed                	shr    %cl,%ebp
  803267:	89 e9                	mov    %ebp,%ecx
  803269:	09 f1                	or     %esi,%ecx
  80326b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80326f:	89 f9                	mov    %edi,%ecx
  803271:	d3 e0                	shl    %cl,%eax
  803273:	89 c5                	mov    %eax,%ebp
  803275:	89 d6                	mov    %edx,%esi
  803277:	88 d9                	mov    %bl,%cl
  803279:	d3 ee                	shr    %cl,%esi
  80327b:	89 f9                	mov    %edi,%ecx
  80327d:	d3 e2                	shl    %cl,%edx
  80327f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803283:	88 d9                	mov    %bl,%cl
  803285:	d3 e8                	shr    %cl,%eax
  803287:	09 c2                	or     %eax,%edx
  803289:	89 d0                	mov    %edx,%eax
  80328b:	89 f2                	mov    %esi,%edx
  80328d:	f7 74 24 0c          	divl   0xc(%esp)
  803291:	89 d6                	mov    %edx,%esi
  803293:	89 c3                	mov    %eax,%ebx
  803295:	f7 e5                	mul    %ebp
  803297:	39 d6                	cmp    %edx,%esi
  803299:	72 19                	jb     8032b4 <__udivdi3+0xfc>
  80329b:	74 0b                	je     8032a8 <__udivdi3+0xf0>
  80329d:	89 d8                	mov    %ebx,%eax
  80329f:	31 ff                	xor    %edi,%edi
  8032a1:	e9 58 ff ff ff       	jmp    8031fe <__udivdi3+0x46>
  8032a6:	66 90                	xchg   %ax,%ax
  8032a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8032ac:	89 f9                	mov    %edi,%ecx
  8032ae:	d3 e2                	shl    %cl,%edx
  8032b0:	39 c2                	cmp    %eax,%edx
  8032b2:	73 e9                	jae    80329d <__udivdi3+0xe5>
  8032b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8032b7:	31 ff                	xor    %edi,%edi
  8032b9:	e9 40 ff ff ff       	jmp    8031fe <__udivdi3+0x46>
  8032be:	66 90                	xchg   %ax,%ax
  8032c0:	31 c0                	xor    %eax,%eax
  8032c2:	e9 37 ff ff ff       	jmp    8031fe <__udivdi3+0x46>
  8032c7:	90                   	nop

008032c8 <__umoddi3>:
  8032c8:	55                   	push   %ebp
  8032c9:	57                   	push   %edi
  8032ca:	56                   	push   %esi
  8032cb:	53                   	push   %ebx
  8032cc:	83 ec 1c             	sub    $0x1c,%esp
  8032cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8032d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8032d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8032df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8032e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8032e7:	89 f3                	mov    %esi,%ebx
  8032e9:	89 fa                	mov    %edi,%edx
  8032eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032ef:	89 34 24             	mov    %esi,(%esp)
  8032f2:	85 c0                	test   %eax,%eax
  8032f4:	75 1a                	jne    803310 <__umoddi3+0x48>
  8032f6:	39 f7                	cmp    %esi,%edi
  8032f8:	0f 86 a2 00 00 00    	jbe    8033a0 <__umoddi3+0xd8>
  8032fe:	89 c8                	mov    %ecx,%eax
  803300:	89 f2                	mov    %esi,%edx
  803302:	f7 f7                	div    %edi
  803304:	89 d0                	mov    %edx,%eax
  803306:	31 d2                	xor    %edx,%edx
  803308:	83 c4 1c             	add    $0x1c,%esp
  80330b:	5b                   	pop    %ebx
  80330c:	5e                   	pop    %esi
  80330d:	5f                   	pop    %edi
  80330e:	5d                   	pop    %ebp
  80330f:	c3                   	ret    
  803310:	39 f0                	cmp    %esi,%eax
  803312:	0f 87 ac 00 00 00    	ja     8033c4 <__umoddi3+0xfc>
  803318:	0f bd e8             	bsr    %eax,%ebp
  80331b:	83 f5 1f             	xor    $0x1f,%ebp
  80331e:	0f 84 ac 00 00 00    	je     8033d0 <__umoddi3+0x108>
  803324:	bf 20 00 00 00       	mov    $0x20,%edi
  803329:	29 ef                	sub    %ebp,%edi
  80332b:	89 fe                	mov    %edi,%esi
  80332d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803331:	89 e9                	mov    %ebp,%ecx
  803333:	d3 e0                	shl    %cl,%eax
  803335:	89 d7                	mov    %edx,%edi
  803337:	89 f1                	mov    %esi,%ecx
  803339:	d3 ef                	shr    %cl,%edi
  80333b:	09 c7                	or     %eax,%edi
  80333d:	89 e9                	mov    %ebp,%ecx
  80333f:	d3 e2                	shl    %cl,%edx
  803341:	89 14 24             	mov    %edx,(%esp)
  803344:	89 d8                	mov    %ebx,%eax
  803346:	d3 e0                	shl    %cl,%eax
  803348:	89 c2                	mov    %eax,%edx
  80334a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80334e:	d3 e0                	shl    %cl,%eax
  803350:	89 44 24 04          	mov    %eax,0x4(%esp)
  803354:	8b 44 24 08          	mov    0x8(%esp),%eax
  803358:	89 f1                	mov    %esi,%ecx
  80335a:	d3 e8                	shr    %cl,%eax
  80335c:	09 d0                	or     %edx,%eax
  80335e:	d3 eb                	shr    %cl,%ebx
  803360:	89 da                	mov    %ebx,%edx
  803362:	f7 f7                	div    %edi
  803364:	89 d3                	mov    %edx,%ebx
  803366:	f7 24 24             	mull   (%esp)
  803369:	89 c6                	mov    %eax,%esi
  80336b:	89 d1                	mov    %edx,%ecx
  80336d:	39 d3                	cmp    %edx,%ebx
  80336f:	0f 82 87 00 00 00    	jb     8033fc <__umoddi3+0x134>
  803375:	0f 84 91 00 00 00    	je     80340c <__umoddi3+0x144>
  80337b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80337f:	29 f2                	sub    %esi,%edx
  803381:	19 cb                	sbb    %ecx,%ebx
  803383:	89 d8                	mov    %ebx,%eax
  803385:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803389:	d3 e0                	shl    %cl,%eax
  80338b:	89 e9                	mov    %ebp,%ecx
  80338d:	d3 ea                	shr    %cl,%edx
  80338f:	09 d0                	or     %edx,%eax
  803391:	89 e9                	mov    %ebp,%ecx
  803393:	d3 eb                	shr    %cl,%ebx
  803395:	89 da                	mov    %ebx,%edx
  803397:	83 c4 1c             	add    $0x1c,%esp
  80339a:	5b                   	pop    %ebx
  80339b:	5e                   	pop    %esi
  80339c:	5f                   	pop    %edi
  80339d:	5d                   	pop    %ebp
  80339e:	c3                   	ret    
  80339f:	90                   	nop
  8033a0:	89 fd                	mov    %edi,%ebp
  8033a2:	85 ff                	test   %edi,%edi
  8033a4:	75 0b                	jne    8033b1 <__umoddi3+0xe9>
  8033a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8033ab:	31 d2                	xor    %edx,%edx
  8033ad:	f7 f7                	div    %edi
  8033af:	89 c5                	mov    %eax,%ebp
  8033b1:	89 f0                	mov    %esi,%eax
  8033b3:	31 d2                	xor    %edx,%edx
  8033b5:	f7 f5                	div    %ebp
  8033b7:	89 c8                	mov    %ecx,%eax
  8033b9:	f7 f5                	div    %ebp
  8033bb:	89 d0                	mov    %edx,%eax
  8033bd:	e9 44 ff ff ff       	jmp    803306 <__umoddi3+0x3e>
  8033c2:	66 90                	xchg   %ax,%ax
  8033c4:	89 c8                	mov    %ecx,%eax
  8033c6:	89 f2                	mov    %esi,%edx
  8033c8:	83 c4 1c             	add    $0x1c,%esp
  8033cb:	5b                   	pop    %ebx
  8033cc:	5e                   	pop    %esi
  8033cd:	5f                   	pop    %edi
  8033ce:	5d                   	pop    %ebp
  8033cf:	c3                   	ret    
  8033d0:	3b 04 24             	cmp    (%esp),%eax
  8033d3:	72 06                	jb     8033db <__umoddi3+0x113>
  8033d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8033d9:	77 0f                	ja     8033ea <__umoddi3+0x122>
  8033db:	89 f2                	mov    %esi,%edx
  8033dd:	29 f9                	sub    %edi,%ecx
  8033df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8033e3:	89 14 24             	mov    %edx,(%esp)
  8033e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8033ee:	8b 14 24             	mov    (%esp),%edx
  8033f1:	83 c4 1c             	add    $0x1c,%esp
  8033f4:	5b                   	pop    %ebx
  8033f5:	5e                   	pop    %esi
  8033f6:	5f                   	pop    %edi
  8033f7:	5d                   	pop    %ebp
  8033f8:	c3                   	ret    
  8033f9:	8d 76 00             	lea    0x0(%esi),%esi
  8033fc:	2b 04 24             	sub    (%esp),%eax
  8033ff:	19 fa                	sbb    %edi,%edx
  803401:	89 d1                	mov    %edx,%ecx
  803403:	89 c6                	mov    %eax,%esi
  803405:	e9 71 ff ff ff       	jmp    80337b <__umoddi3+0xb3>
  80340a:	66 90                	xchg   %ax,%ax
  80340c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803410:	72 ea                	jb     8033fc <__umoddi3+0x134>
  803412:	89 d9                	mov    %ebx,%ecx
  803414:	e9 62 ff ff ff       	jmp    80337b <__umoddi3+0xb3>
