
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
  800045:	68 c0 2e 80 00       	push   $0x802ec0
  80004a:	e8 57 1b 00 00       	call   801ba6 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 28 1c 00 00       	call   801c8b <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 c4 2e 80 00       	push   $0x802ec4
  80006b:	e8 e4 05 00 00       	call   800654 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 01 2f 80 00       	push   $0x802f01
  80007b:	e8 d4 05 00 00       	call   800654 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 0f 2f 80 00       	push   $0x802f0f
  80008b:	e8 c4 05 00 00       	call   800654 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 20 2f 80 00       	push   $0x802f20
  80009b:	e8 b4 05 00 00       	call   800654 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 2f 2f 80 00       	push   $0x802f2f
  8000ab:	e8 a4 05 00 00       	call   800654 <cprintf>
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
  8000d8:	e8 c8 1b 00 00       	call   801ca5 <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 49 2f 80 00       	push   $0x802f49
  8000e9:	e8 b8 1a 00 00       	call   801ba6 <smalloc>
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
  80012f:	68 52 2f 80 00       	push   $0x802f52
  800134:	50                   	push   %eax
  800135:	e8 01 28 00 00       	call   80293b <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 54 2f 80 00       	push   $0x802f54
  80014a:	50                   	push   %eax
  80014b:	e8 eb 27 00 00       	call   80293b <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 5d 2f 80 00       	push   $0x802f5d
  800160:	50                   	push   %eax
  800161:	e8 d5 27 00 00       	call   80293b <create_semaphore>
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
  80017c:	68 52 2f 80 00       	push   $0x802f52
  800181:	e8 20 1a 00 00       	call   801ba6 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 52 2f 80 00       	push   $0x802f52
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 10 28 00 00       	call   8029ae <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 5d 2f 80 00       	push   $0x802f5d
  8001ad:	e8 f4 19 00 00       	call   801ba6 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 5d 2f 80 00       	push   $0x802f5d
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 e4 27 00 00       	call   8029ae <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 70 2f 80 00       	push   $0x802f70
  8001d9:	e8 c8 19 00 00       	call   801ba6 <smalloc>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	*numOfFinished = 0 ;
  8001e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8001ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f2:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8001f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001fd:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800203:	a1 20 40 80 00       	mov    0x804020,%eax
  800208:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80020e:	51                   	push   %ecx
  80020f:	52                   	push   %edx
  800210:	50                   	push   %eax
  800211:	68 7e 2f 80 00       	push   $0x802f7e
  800216:	e8 7a 1c 00 00       	call   801e95 <sys_create_env>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800221:	a1 20 40 80 00       	mov    0x804020,%eax
  800226:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80022c:	a1 20 40 80 00       	mov    0x804020,%eax
  800231:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800237:	a1 20 40 80 00       	mov    0x804020,%eax
  80023c:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800242:	51                   	push   %ecx
  800243:	52                   	push   %edx
  800244:	50                   	push   %eax
  800245:	68 88 2f 80 00       	push   $0x802f88
  80024a:	e8 46 1c 00 00       	call   801e95 <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 53 1c 00 00       	call   801eb3 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 45 1c 00 00       	call   801eb3 <sys_run_env>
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
  800281:	e8 e9 26 00 00       	call   80296f <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 db 26 00 00       	call   80296f <wait_semaphore>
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
  8002c2:	68 92 2f 80 00       	push   $0x802f92
  8002c7:	e8 fa 03 00 00       	call   8006c6 <atomic_cprintf>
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
  8002e6:	e8 e8 1a 00 00       	call   801dd3 <sys_cputc>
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
  8002f7:	e8 76 19 00 00       	call   801c72 <sys_cgetc>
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
  800320:	e8 de 1b 00 00       	call   801f03 <sys_getenvindex>
  800325:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800328:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80032b:	89 d0                	mov    %edx,%eax
  80032d:	c1 e0 03             	shl    $0x3,%eax
  800330:	01 d0                	add    %edx,%eax
  800332:	c1 e0 07             	shl    $0x7,%eax
  800335:	29 d0                	sub    %edx,%eax
  800337:	c1 e0 02             	shl    $0x2,%eax
  80033a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80033f:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800344:	a1 20 40 80 00       	mov    0x804020,%eax
  800349:	8a 40 10             	mov    0x10(%eax),%al
  80034c:	84 c0                	test   %al,%al
  80034e:	74 0d                	je     80035d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800350:	a1 20 40 80 00       	mov    0x804020,%eax
  800355:	83 c0 10             	add    $0x10,%eax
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
  800385:	0f 84 b7 01 00 00    	je     800542 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80038b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800391:	bb e8 30 80 00       	mov    $0x8030e8,%ebx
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
  8003c9:	e8 35 1d 00 00       	call   802103 <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 b5 18 00 00       	call   801c8b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 c4 2f 80 00       	push   $0x802fc4
  8003de:	e8 71 02 00 00       	call   800654 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 2f 1d 00 00       	call   802121 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb 4c 31 80 00       	mov    $0x80314c,%ebx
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
  800428:	e8 d6 1c 00 00       	call   802103 <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 ec 2f 80 00       	push   $0x802fec
  80043b:	e8 14 02 00 00       	call   800654 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	eb 59                	jmp    80049e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800450:	a1 20 40 80 00       	mov    0x804020,%eax
  800455:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	52                   	push   %edx
  80045f:	50                   	push   %eax
  800460:	68 10 30 80 00       	push   $0x803010
  800465:	e8 ea 01 00 00       	call   800654 <cprintf>
  80046a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046d:	a1 20 40 80 00       	mov    0x804020,%eax
  800472:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800478:	a1 20 40 80 00       	mov    0x804020,%eax
  80047d:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800483:	a1 20 40 80 00       	mov    0x804020,%eax
  800488:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80048e:	51                   	push   %ecx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	68 38 30 80 00       	push   $0x803038
  800496:	e8 b9 01 00 00       	call   800654 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 90 30 80 00       	push   $0x803090
  8004b2:	e8 9d 01 00 00       	call   800654 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 a4 30 80 00       	push   $0x8030a4
  8004c2:	e8 8d 01 00 00       	call   800654 <cprintf>
  8004c7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004d1:	eb 28                	jmp    8004fb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004db:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004e1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004e4:	83 ec 04             	sub    $0x4,%esp
  8004e7:	50                   	push   %eax
  8004e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004eb:	68 bb 30 80 00       	push   $0x8030bb
  8004f0:	e8 5f 01 00 00       	call   800654 <cprintf>
  8004f5:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f8:	ff 45 e4             	incl   -0x1c(%ebp)
  8004fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004ff:	7e d2                	jle    8004d3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	68 ca 30 80 00       	push   $0x8030ca
  800509:	e8 46 01 00 00       	call   800654 <cprintf>
  80050e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800511:	a1 20 40 80 00       	mov    0x804020,%eax
  800516:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 ce 30 80 00       	push   $0x8030ce
  800525:	e8 2a 01 00 00       	call   800654 <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80052d:	83 ec 0c             	sub    $0xc,%esp
  800530:	68 c4 2f 80 00       	push   $0x802fc4
  800535:	e8 1a 01 00 00       	call   800654 <cprintf>
  80053a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80053d:	e8 63 17 00 00       	call   801ca5 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800542:	e8 1f 00 00 00       	call   800566 <exit>
}
  800547:	90                   	nop
  800548:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80054b:	5b                   	pop    %ebx
  80054c:	5e                   	pop    %esi
  80054d:	5f                   	pop    %edi
  80054e:	5d                   	pop    %ebp
  80054f:	c3                   	ret    

00800550 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800550:	55                   	push   %ebp
  800551:	89 e5                	mov    %esp,%ebp
  800553:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800556:	83 ec 0c             	sub    $0xc,%esp
  800559:	6a 00                	push   $0x0
  80055b:	e8 6f 19 00 00       	call   801ecf <sys_destroy_env>
  800560:	83 c4 10             	add    $0x10,%esp
}
  800563:	90                   	nop
  800564:	c9                   	leave  
  800565:	c3                   	ret    

00800566 <exit>:

void
exit(void)
{
  800566:	55                   	push   %ebp
  800567:	89 e5                	mov    %esp,%ebp
  800569:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80056c:	e8 c4 19 00 00       	call   801f35 <sys_exit_env>
}
  800571:	90                   	nop
  800572:	c9                   	leave  
  800573:	c3                   	ret    

00800574 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800574:	55                   	push   %ebp
  800575:	89 e5                	mov    %esp,%ebp
  800577:	53                   	push   %ebx
  800578:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80057b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	8d 48 01             	lea    0x1(%eax),%ecx
  800583:	8b 55 0c             	mov    0xc(%ebp),%edx
  800586:	89 0a                	mov    %ecx,(%edx)
  800588:	8b 55 08             	mov    0x8(%ebp),%edx
  80058b:	88 d1                	mov    %dl,%cl
  80058d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800590:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800594:	8b 45 0c             	mov    0xc(%ebp),%eax
  800597:	8b 00                	mov    (%eax),%eax
  800599:	3d ff 00 00 00       	cmp    $0xff,%eax
  80059e:	75 30                	jne    8005d0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005a0:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8005a6:	a0 40 40 80 00       	mov    0x804040,%al
  8005ab:	0f b6 c0             	movzbl %al,%eax
  8005ae:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005b1:	8b 09                	mov    (%ecx),%ecx
  8005b3:	89 cb                	mov    %ecx,%ebx
  8005b5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005b8:	83 c1 08             	add    $0x8,%ecx
  8005bb:	52                   	push   %edx
  8005bc:	50                   	push   %eax
  8005bd:	53                   	push   %ebx
  8005be:	51                   	push   %ecx
  8005bf:	e8 83 16 00 00       	call   801c47 <sys_cputs>
  8005c4:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d3:	8b 40 04             	mov    0x4(%eax),%eax
  8005d6:	8d 50 01             	lea    0x1(%eax),%edx
  8005d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dc:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005df:	90                   	nop
  8005e0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005e3:	c9                   	leave  
  8005e4:	c3                   	ret    

008005e5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005e5:	55                   	push   %ebp
  8005e6:	89 e5                	mov    %esp,%ebp
  8005e8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005ee:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005f5:	00 00 00 
	b.cnt = 0;
  8005f8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005ff:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800602:	ff 75 0c             	pushl  0xc(%ebp)
  800605:	ff 75 08             	pushl  0x8(%ebp)
  800608:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80060e:	50                   	push   %eax
  80060f:	68 74 05 80 00       	push   $0x800574
  800614:	e8 5a 02 00 00       	call   800873 <vprintfmt>
  800619:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80061c:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800622:	a0 40 40 80 00       	mov    0x804040,%al
  800627:	0f b6 c0             	movzbl %al,%eax
  80062a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800630:	52                   	push   %edx
  800631:	50                   	push   %eax
  800632:	51                   	push   %ecx
  800633:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800639:	83 c0 08             	add    $0x8,%eax
  80063c:	50                   	push   %eax
  80063d:	e8 05 16 00 00       	call   801c47 <sys_cputs>
  800642:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800645:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80064c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800652:	c9                   	leave  
  800653:	c3                   	ret    

00800654 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800654:	55                   	push   %ebp
  800655:	89 e5                	mov    %esp,%ebp
  800657:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80065a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800661:	8d 45 0c             	lea    0xc(%ebp),%eax
  800664:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800667:	8b 45 08             	mov    0x8(%ebp),%eax
  80066a:	83 ec 08             	sub    $0x8,%esp
  80066d:	ff 75 f4             	pushl  -0xc(%ebp)
  800670:	50                   	push   %eax
  800671:	e8 6f ff ff ff       	call   8005e5 <vcprintf>
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80067c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80067f:	c9                   	leave  
  800680:	c3                   	ret    

00800681 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800681:	55                   	push   %ebp
  800682:	89 e5                	mov    %esp,%ebp
  800684:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800687:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80068e:	8b 45 08             	mov    0x8(%ebp),%eax
  800691:	c1 e0 08             	shl    $0x8,%eax
  800694:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  800699:	8d 45 0c             	lea    0xc(%ebp),%eax
  80069c:	83 c0 04             	add    $0x4,%eax
  80069f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a5:	83 ec 08             	sub    $0x8,%esp
  8006a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ab:	50                   	push   %eax
  8006ac:	e8 34 ff ff ff       	call   8005e5 <vcprintf>
  8006b1:	83 c4 10             	add    $0x10,%esp
  8006b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006b7:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  8006be:	07 00 00 

	return cnt;
  8006c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c4:	c9                   	leave  
  8006c5:	c3                   	ret    

008006c6 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006c6:	55                   	push   %ebp
  8006c7:	89 e5                	mov    %esp,%ebp
  8006c9:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006cc:	e8 ba 15 00 00       	call   801c8b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006d1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006da:	83 ec 08             	sub    $0x8,%esp
  8006dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e0:	50                   	push   %eax
  8006e1:	e8 ff fe ff ff       	call   8005e5 <vcprintf>
  8006e6:	83 c4 10             	add    $0x10,%esp
  8006e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006ec:	e8 b4 15 00 00       	call   801ca5 <sys_unlock_cons>
	return cnt;
  8006f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f4:	c9                   	leave  
  8006f5:	c3                   	ret    

008006f6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	53                   	push   %ebx
  8006fa:	83 ec 14             	sub    $0x14,%esp
  8006fd:	8b 45 10             	mov    0x10(%ebp),%eax
  800700:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800703:	8b 45 14             	mov    0x14(%ebp),%eax
  800706:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800709:	8b 45 18             	mov    0x18(%ebp),%eax
  80070c:	ba 00 00 00 00       	mov    $0x0,%edx
  800711:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800714:	77 55                	ja     80076b <printnum+0x75>
  800716:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800719:	72 05                	jb     800720 <printnum+0x2a>
  80071b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80071e:	77 4b                	ja     80076b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800720:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800723:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800726:	8b 45 18             	mov    0x18(%ebp),%eax
  800729:	ba 00 00 00 00       	mov    $0x0,%edx
  80072e:	52                   	push   %edx
  80072f:	50                   	push   %eax
  800730:	ff 75 f4             	pushl  -0xc(%ebp)
  800733:	ff 75 f0             	pushl  -0x10(%ebp)
  800736:	e8 1d 25 00 00       	call   802c58 <__udivdi3>
  80073b:	83 c4 10             	add    $0x10,%esp
  80073e:	83 ec 04             	sub    $0x4,%esp
  800741:	ff 75 20             	pushl  0x20(%ebp)
  800744:	53                   	push   %ebx
  800745:	ff 75 18             	pushl  0x18(%ebp)
  800748:	52                   	push   %edx
  800749:	50                   	push   %eax
  80074a:	ff 75 0c             	pushl  0xc(%ebp)
  80074d:	ff 75 08             	pushl  0x8(%ebp)
  800750:	e8 a1 ff ff ff       	call   8006f6 <printnum>
  800755:	83 c4 20             	add    $0x20,%esp
  800758:	eb 1a                	jmp    800774 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80075a:	83 ec 08             	sub    $0x8,%esp
  80075d:	ff 75 0c             	pushl  0xc(%ebp)
  800760:	ff 75 20             	pushl  0x20(%ebp)
  800763:	8b 45 08             	mov    0x8(%ebp),%eax
  800766:	ff d0                	call   *%eax
  800768:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80076b:	ff 4d 1c             	decl   0x1c(%ebp)
  80076e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800772:	7f e6                	jg     80075a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800774:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800777:	bb 00 00 00 00       	mov    $0x0,%ebx
  80077c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80077f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800782:	53                   	push   %ebx
  800783:	51                   	push   %ecx
  800784:	52                   	push   %edx
  800785:	50                   	push   %eax
  800786:	e8 dd 25 00 00       	call   802d68 <__umoddi3>
  80078b:	83 c4 10             	add    $0x10,%esp
  80078e:	05 d4 33 80 00       	add    $0x8033d4,%eax
  800793:	8a 00                	mov    (%eax),%al
  800795:	0f be c0             	movsbl %al,%eax
  800798:	83 ec 08             	sub    $0x8,%esp
  80079b:	ff 75 0c             	pushl  0xc(%ebp)
  80079e:	50                   	push   %eax
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	ff d0                	call   *%eax
  8007a4:	83 c4 10             	add    $0x10,%esp
}
  8007a7:	90                   	nop
  8007a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ab:	c9                   	leave  
  8007ac:	c3                   	ret    

008007ad <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007ad:	55                   	push   %ebp
  8007ae:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007b4:	7e 1c                	jle    8007d2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b9:	8b 00                	mov    (%eax),%eax
  8007bb:	8d 50 08             	lea    0x8(%eax),%edx
  8007be:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c1:	89 10                	mov    %edx,(%eax)
  8007c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c6:	8b 00                	mov    (%eax),%eax
  8007c8:	83 e8 08             	sub    $0x8,%eax
  8007cb:	8b 50 04             	mov    0x4(%eax),%edx
  8007ce:	8b 00                	mov    (%eax),%eax
  8007d0:	eb 40                	jmp    800812 <getuint+0x65>
	else if (lflag)
  8007d2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007d6:	74 1e                	je     8007f6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007db:	8b 00                	mov    (%eax),%eax
  8007dd:	8d 50 04             	lea    0x4(%eax),%edx
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	89 10                	mov    %edx,(%eax)
  8007e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e8:	8b 00                	mov    (%eax),%eax
  8007ea:	83 e8 04             	sub    $0x4,%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f4:	eb 1c                	jmp    800812 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	8b 00                	mov    (%eax),%eax
  8007fb:	8d 50 04             	lea    0x4(%eax),%edx
  8007fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800801:	89 10                	mov    %edx,(%eax)
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	8b 00                	mov    (%eax),%eax
  800808:	83 e8 04             	sub    $0x4,%eax
  80080b:	8b 00                	mov    (%eax),%eax
  80080d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800812:	5d                   	pop    %ebp
  800813:	c3                   	ret    

00800814 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800814:	55                   	push   %ebp
  800815:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800817:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80081b:	7e 1c                	jle    800839 <getint+0x25>
		return va_arg(*ap, long long);
  80081d:	8b 45 08             	mov    0x8(%ebp),%eax
  800820:	8b 00                	mov    (%eax),%eax
  800822:	8d 50 08             	lea    0x8(%eax),%edx
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	89 10                	mov    %edx,(%eax)
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	8b 00                	mov    (%eax),%eax
  80082f:	83 e8 08             	sub    $0x8,%eax
  800832:	8b 50 04             	mov    0x4(%eax),%edx
  800835:	8b 00                	mov    (%eax),%eax
  800837:	eb 38                	jmp    800871 <getint+0x5d>
	else if (lflag)
  800839:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80083d:	74 1a                	je     800859 <getint+0x45>
		return va_arg(*ap, long);
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	8b 00                	mov    (%eax),%eax
  800844:	8d 50 04             	lea    0x4(%eax),%edx
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	89 10                	mov    %edx,(%eax)
  80084c:	8b 45 08             	mov    0x8(%ebp),%eax
  80084f:	8b 00                	mov    (%eax),%eax
  800851:	83 e8 04             	sub    $0x4,%eax
  800854:	8b 00                	mov    (%eax),%eax
  800856:	99                   	cltd   
  800857:	eb 18                	jmp    800871 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800859:	8b 45 08             	mov    0x8(%ebp),%eax
  80085c:	8b 00                	mov    (%eax),%eax
  80085e:	8d 50 04             	lea    0x4(%eax),%edx
  800861:	8b 45 08             	mov    0x8(%ebp),%eax
  800864:	89 10                	mov    %edx,(%eax)
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	8b 00                	mov    (%eax),%eax
  80086b:	83 e8 04             	sub    $0x4,%eax
  80086e:	8b 00                	mov    (%eax),%eax
  800870:	99                   	cltd   
}
  800871:	5d                   	pop    %ebp
  800872:	c3                   	ret    

00800873 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800873:	55                   	push   %ebp
  800874:	89 e5                	mov    %esp,%ebp
  800876:	56                   	push   %esi
  800877:	53                   	push   %ebx
  800878:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80087b:	eb 17                	jmp    800894 <vprintfmt+0x21>
			if (ch == '\0')
  80087d:	85 db                	test   %ebx,%ebx
  80087f:	0f 84 c1 03 00 00    	je     800c46 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800885:	83 ec 08             	sub    $0x8,%esp
  800888:	ff 75 0c             	pushl  0xc(%ebp)
  80088b:	53                   	push   %ebx
  80088c:	8b 45 08             	mov    0x8(%ebp),%eax
  80088f:	ff d0                	call   *%eax
  800891:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800894:	8b 45 10             	mov    0x10(%ebp),%eax
  800897:	8d 50 01             	lea    0x1(%eax),%edx
  80089a:	89 55 10             	mov    %edx,0x10(%ebp)
  80089d:	8a 00                	mov    (%eax),%al
  80089f:	0f b6 d8             	movzbl %al,%ebx
  8008a2:	83 fb 25             	cmp    $0x25,%ebx
  8008a5:	75 d6                	jne    80087d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008a7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008ab:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008b2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008b9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008c0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ca:	8d 50 01             	lea    0x1(%eax),%edx
  8008cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8008d0:	8a 00                	mov    (%eax),%al
  8008d2:	0f b6 d8             	movzbl %al,%ebx
  8008d5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008d8:	83 f8 5b             	cmp    $0x5b,%eax
  8008db:	0f 87 3d 03 00 00    	ja     800c1e <vprintfmt+0x3ab>
  8008e1:	8b 04 85 f8 33 80 00 	mov    0x8033f8(,%eax,4),%eax
  8008e8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008ea:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008ee:	eb d7                	jmp    8008c7 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008f0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008f4:	eb d1                	jmp    8008c7 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008f6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008fd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800900:	89 d0                	mov    %edx,%eax
  800902:	c1 e0 02             	shl    $0x2,%eax
  800905:	01 d0                	add    %edx,%eax
  800907:	01 c0                	add    %eax,%eax
  800909:	01 d8                	add    %ebx,%eax
  80090b:	83 e8 30             	sub    $0x30,%eax
  80090e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800911:	8b 45 10             	mov    0x10(%ebp),%eax
  800914:	8a 00                	mov    (%eax),%al
  800916:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800919:	83 fb 2f             	cmp    $0x2f,%ebx
  80091c:	7e 3e                	jle    80095c <vprintfmt+0xe9>
  80091e:	83 fb 39             	cmp    $0x39,%ebx
  800921:	7f 39                	jg     80095c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800923:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800926:	eb d5                	jmp    8008fd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800928:	8b 45 14             	mov    0x14(%ebp),%eax
  80092b:	83 c0 04             	add    $0x4,%eax
  80092e:	89 45 14             	mov    %eax,0x14(%ebp)
  800931:	8b 45 14             	mov    0x14(%ebp),%eax
  800934:	83 e8 04             	sub    $0x4,%eax
  800937:	8b 00                	mov    (%eax),%eax
  800939:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80093c:	eb 1f                	jmp    80095d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80093e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800942:	79 83                	jns    8008c7 <vprintfmt+0x54>
				width = 0;
  800944:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80094b:	e9 77 ff ff ff       	jmp    8008c7 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800950:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800957:	e9 6b ff ff ff       	jmp    8008c7 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80095c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80095d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800961:	0f 89 60 ff ff ff    	jns    8008c7 <vprintfmt+0x54>
				width = precision, precision = -1;
  800967:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80096a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80096d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800974:	e9 4e ff ff ff       	jmp    8008c7 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800979:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80097c:	e9 46 ff ff ff       	jmp    8008c7 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800981:	8b 45 14             	mov    0x14(%ebp),%eax
  800984:	83 c0 04             	add    $0x4,%eax
  800987:	89 45 14             	mov    %eax,0x14(%ebp)
  80098a:	8b 45 14             	mov    0x14(%ebp),%eax
  80098d:	83 e8 04             	sub    $0x4,%eax
  800990:	8b 00                	mov    (%eax),%eax
  800992:	83 ec 08             	sub    $0x8,%esp
  800995:	ff 75 0c             	pushl  0xc(%ebp)
  800998:	50                   	push   %eax
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	ff d0                	call   *%eax
  80099e:	83 c4 10             	add    $0x10,%esp
			break;
  8009a1:	e9 9b 02 00 00       	jmp    800c41 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a9:	83 c0 04             	add    $0x4,%eax
  8009ac:	89 45 14             	mov    %eax,0x14(%ebp)
  8009af:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b2:	83 e8 04             	sub    $0x4,%eax
  8009b5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009b7:	85 db                	test   %ebx,%ebx
  8009b9:	79 02                	jns    8009bd <vprintfmt+0x14a>
				err = -err;
  8009bb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009bd:	83 fb 64             	cmp    $0x64,%ebx
  8009c0:	7f 0b                	jg     8009cd <vprintfmt+0x15a>
  8009c2:	8b 34 9d 40 32 80 00 	mov    0x803240(,%ebx,4),%esi
  8009c9:	85 f6                	test   %esi,%esi
  8009cb:	75 19                	jne    8009e6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009cd:	53                   	push   %ebx
  8009ce:	68 e5 33 80 00       	push   $0x8033e5
  8009d3:	ff 75 0c             	pushl  0xc(%ebp)
  8009d6:	ff 75 08             	pushl  0x8(%ebp)
  8009d9:	e8 70 02 00 00       	call   800c4e <printfmt>
  8009de:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009e1:	e9 5b 02 00 00       	jmp    800c41 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009e6:	56                   	push   %esi
  8009e7:	68 ee 33 80 00       	push   $0x8033ee
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	ff 75 08             	pushl  0x8(%ebp)
  8009f2:	e8 57 02 00 00       	call   800c4e <printfmt>
  8009f7:	83 c4 10             	add    $0x10,%esp
			break;
  8009fa:	e9 42 02 00 00       	jmp    800c41 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800a02:	83 c0 04             	add    $0x4,%eax
  800a05:	89 45 14             	mov    %eax,0x14(%ebp)
  800a08:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0b:	83 e8 04             	sub    $0x4,%eax
  800a0e:	8b 30                	mov    (%eax),%esi
  800a10:	85 f6                	test   %esi,%esi
  800a12:	75 05                	jne    800a19 <vprintfmt+0x1a6>
				p = "(null)";
  800a14:	be f1 33 80 00       	mov    $0x8033f1,%esi
			if (width > 0 && padc != '-')
  800a19:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a1d:	7e 6d                	jle    800a8c <vprintfmt+0x219>
  800a1f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a23:	74 67                	je     800a8c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a28:	83 ec 08             	sub    $0x8,%esp
  800a2b:	50                   	push   %eax
  800a2c:	56                   	push   %esi
  800a2d:	e8 1e 03 00 00       	call   800d50 <strnlen>
  800a32:	83 c4 10             	add    $0x10,%esp
  800a35:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a38:	eb 16                	jmp    800a50 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a3a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a3e:	83 ec 08             	sub    $0x8,%esp
  800a41:	ff 75 0c             	pushl  0xc(%ebp)
  800a44:	50                   	push   %eax
  800a45:	8b 45 08             	mov    0x8(%ebp),%eax
  800a48:	ff d0                	call   *%eax
  800a4a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a4d:	ff 4d e4             	decl   -0x1c(%ebp)
  800a50:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a54:	7f e4                	jg     800a3a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a56:	eb 34                	jmp    800a8c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a58:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a5c:	74 1c                	je     800a7a <vprintfmt+0x207>
  800a5e:	83 fb 1f             	cmp    $0x1f,%ebx
  800a61:	7e 05                	jle    800a68 <vprintfmt+0x1f5>
  800a63:	83 fb 7e             	cmp    $0x7e,%ebx
  800a66:	7e 12                	jle    800a7a <vprintfmt+0x207>
					putch('?', putdat);
  800a68:	83 ec 08             	sub    $0x8,%esp
  800a6b:	ff 75 0c             	pushl  0xc(%ebp)
  800a6e:	6a 3f                	push   $0x3f
  800a70:	8b 45 08             	mov    0x8(%ebp),%eax
  800a73:	ff d0                	call   *%eax
  800a75:	83 c4 10             	add    $0x10,%esp
  800a78:	eb 0f                	jmp    800a89 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	ff 75 0c             	pushl  0xc(%ebp)
  800a80:	53                   	push   %ebx
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	ff d0                	call   *%eax
  800a86:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a89:	ff 4d e4             	decl   -0x1c(%ebp)
  800a8c:	89 f0                	mov    %esi,%eax
  800a8e:	8d 70 01             	lea    0x1(%eax),%esi
  800a91:	8a 00                	mov    (%eax),%al
  800a93:	0f be d8             	movsbl %al,%ebx
  800a96:	85 db                	test   %ebx,%ebx
  800a98:	74 24                	je     800abe <vprintfmt+0x24b>
  800a9a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a9e:	78 b8                	js     800a58 <vprintfmt+0x1e5>
  800aa0:	ff 4d e0             	decl   -0x20(%ebp)
  800aa3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aa7:	79 af                	jns    800a58 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aa9:	eb 13                	jmp    800abe <vprintfmt+0x24b>
				putch(' ', putdat);
  800aab:	83 ec 08             	sub    $0x8,%esp
  800aae:	ff 75 0c             	pushl  0xc(%ebp)
  800ab1:	6a 20                	push   $0x20
  800ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab6:	ff d0                	call   *%eax
  800ab8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800abb:	ff 4d e4             	decl   -0x1c(%ebp)
  800abe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac2:	7f e7                	jg     800aab <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ac4:	e9 78 01 00 00       	jmp    800c41 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ac9:	83 ec 08             	sub    $0x8,%esp
  800acc:	ff 75 e8             	pushl  -0x18(%ebp)
  800acf:	8d 45 14             	lea    0x14(%ebp),%eax
  800ad2:	50                   	push   %eax
  800ad3:	e8 3c fd ff ff       	call   800814 <getint>
  800ad8:	83 c4 10             	add    $0x10,%esp
  800adb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ade:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ae1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ae7:	85 d2                	test   %edx,%edx
  800ae9:	79 23                	jns    800b0e <vprintfmt+0x29b>
				putch('-', putdat);
  800aeb:	83 ec 08             	sub    $0x8,%esp
  800aee:	ff 75 0c             	pushl  0xc(%ebp)
  800af1:	6a 2d                	push   $0x2d
  800af3:	8b 45 08             	mov    0x8(%ebp),%eax
  800af6:	ff d0                	call   *%eax
  800af8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800afb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800afe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b01:	f7 d8                	neg    %eax
  800b03:	83 d2 00             	adc    $0x0,%edx
  800b06:	f7 da                	neg    %edx
  800b08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b0e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b15:	e9 bc 00 00 00       	jmp    800bd6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b1a:	83 ec 08             	sub    $0x8,%esp
  800b1d:	ff 75 e8             	pushl  -0x18(%ebp)
  800b20:	8d 45 14             	lea    0x14(%ebp),%eax
  800b23:	50                   	push   %eax
  800b24:	e8 84 fc ff ff       	call   8007ad <getuint>
  800b29:	83 c4 10             	add    $0x10,%esp
  800b2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b32:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b39:	e9 98 00 00 00       	jmp    800bd6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b3e:	83 ec 08             	sub    $0x8,%esp
  800b41:	ff 75 0c             	pushl  0xc(%ebp)
  800b44:	6a 58                	push   $0x58
  800b46:	8b 45 08             	mov    0x8(%ebp),%eax
  800b49:	ff d0                	call   *%eax
  800b4b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b4e:	83 ec 08             	sub    $0x8,%esp
  800b51:	ff 75 0c             	pushl  0xc(%ebp)
  800b54:	6a 58                	push   $0x58
  800b56:	8b 45 08             	mov    0x8(%ebp),%eax
  800b59:	ff d0                	call   *%eax
  800b5b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b5e:	83 ec 08             	sub    $0x8,%esp
  800b61:	ff 75 0c             	pushl  0xc(%ebp)
  800b64:	6a 58                	push   $0x58
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	ff d0                	call   *%eax
  800b6b:	83 c4 10             	add    $0x10,%esp
			break;
  800b6e:	e9 ce 00 00 00       	jmp    800c41 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b73:	83 ec 08             	sub    $0x8,%esp
  800b76:	ff 75 0c             	pushl  0xc(%ebp)
  800b79:	6a 30                	push   $0x30
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	ff d0                	call   *%eax
  800b80:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b83:	83 ec 08             	sub    $0x8,%esp
  800b86:	ff 75 0c             	pushl  0xc(%ebp)
  800b89:	6a 78                	push   $0x78
  800b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8e:	ff d0                	call   *%eax
  800b90:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b93:	8b 45 14             	mov    0x14(%ebp),%eax
  800b96:	83 c0 04             	add    $0x4,%eax
  800b99:	89 45 14             	mov    %eax,0x14(%ebp)
  800b9c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9f:	83 e8 04             	sub    $0x4,%eax
  800ba2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ba4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bae:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bb5:	eb 1f                	jmp    800bd6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bb7:	83 ec 08             	sub    $0x8,%esp
  800bba:	ff 75 e8             	pushl  -0x18(%ebp)
  800bbd:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc0:	50                   	push   %eax
  800bc1:	e8 e7 fb ff ff       	call   8007ad <getuint>
  800bc6:	83 c4 10             	add    $0x10,%esp
  800bc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bcc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bcf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bd6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bdd:	83 ec 04             	sub    $0x4,%esp
  800be0:	52                   	push   %edx
  800be1:	ff 75 e4             	pushl  -0x1c(%ebp)
  800be4:	50                   	push   %eax
  800be5:	ff 75 f4             	pushl  -0xc(%ebp)
  800be8:	ff 75 f0             	pushl  -0x10(%ebp)
  800beb:	ff 75 0c             	pushl  0xc(%ebp)
  800bee:	ff 75 08             	pushl  0x8(%ebp)
  800bf1:	e8 00 fb ff ff       	call   8006f6 <printnum>
  800bf6:	83 c4 20             	add    $0x20,%esp
			break;
  800bf9:	eb 46                	jmp    800c41 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bfb:	83 ec 08             	sub    $0x8,%esp
  800bfe:	ff 75 0c             	pushl  0xc(%ebp)
  800c01:	53                   	push   %ebx
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	ff d0                	call   *%eax
  800c07:	83 c4 10             	add    $0x10,%esp
			break;
  800c0a:	eb 35                	jmp    800c41 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c0c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c13:	eb 2c                	jmp    800c41 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c15:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c1c:	eb 23                	jmp    800c41 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c1e:	83 ec 08             	sub    $0x8,%esp
  800c21:	ff 75 0c             	pushl  0xc(%ebp)
  800c24:	6a 25                	push   $0x25
  800c26:	8b 45 08             	mov    0x8(%ebp),%eax
  800c29:	ff d0                	call   *%eax
  800c2b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c2e:	ff 4d 10             	decl   0x10(%ebp)
  800c31:	eb 03                	jmp    800c36 <vprintfmt+0x3c3>
  800c33:	ff 4d 10             	decl   0x10(%ebp)
  800c36:	8b 45 10             	mov    0x10(%ebp),%eax
  800c39:	48                   	dec    %eax
  800c3a:	8a 00                	mov    (%eax),%al
  800c3c:	3c 25                	cmp    $0x25,%al
  800c3e:	75 f3                	jne    800c33 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c40:	90                   	nop
		}
	}
  800c41:	e9 35 fc ff ff       	jmp    80087b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c46:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c47:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c4a:	5b                   	pop    %ebx
  800c4b:	5e                   	pop    %esi
  800c4c:	5d                   	pop    %ebp
  800c4d:	c3                   	ret    

00800c4e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c4e:	55                   	push   %ebp
  800c4f:	89 e5                	mov    %esp,%ebp
  800c51:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c54:	8d 45 10             	lea    0x10(%ebp),%eax
  800c57:	83 c0 04             	add    $0x4,%eax
  800c5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c5d:	8b 45 10             	mov    0x10(%ebp),%eax
  800c60:	ff 75 f4             	pushl  -0xc(%ebp)
  800c63:	50                   	push   %eax
  800c64:	ff 75 0c             	pushl  0xc(%ebp)
  800c67:	ff 75 08             	pushl  0x8(%ebp)
  800c6a:	e8 04 fc ff ff       	call   800873 <vprintfmt>
  800c6f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c72:	90                   	nop
  800c73:	c9                   	leave  
  800c74:	c3                   	ret    

00800c75 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c75:	55                   	push   %ebp
  800c76:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7b:	8b 40 08             	mov    0x8(%eax),%eax
  800c7e:	8d 50 01             	lea    0x1(%eax),%edx
  800c81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c84:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8a:	8b 10                	mov    (%eax),%edx
  800c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8f:	8b 40 04             	mov    0x4(%eax),%eax
  800c92:	39 c2                	cmp    %eax,%edx
  800c94:	73 12                	jae    800ca8 <sprintputch+0x33>
		*b->buf++ = ch;
  800c96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c99:	8b 00                	mov    (%eax),%eax
  800c9b:	8d 48 01             	lea    0x1(%eax),%ecx
  800c9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca1:	89 0a                	mov    %ecx,(%edx)
  800ca3:	8b 55 08             	mov    0x8(%ebp),%edx
  800ca6:	88 10                	mov    %dl,(%eax)
}
  800ca8:	90                   	nop
  800ca9:	5d                   	pop    %ebp
  800caa:	c3                   	ret    

00800cab <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	01 d0                	add    %edx,%eax
  800cc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ccc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cd0:	74 06                	je     800cd8 <vsnprintf+0x2d>
  800cd2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cd6:	7f 07                	jg     800cdf <vsnprintf+0x34>
		return -E_INVAL;
  800cd8:	b8 03 00 00 00       	mov    $0x3,%eax
  800cdd:	eb 20                	jmp    800cff <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cdf:	ff 75 14             	pushl  0x14(%ebp)
  800ce2:	ff 75 10             	pushl  0x10(%ebp)
  800ce5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ce8:	50                   	push   %eax
  800ce9:	68 75 0c 80 00       	push   $0x800c75
  800cee:	e8 80 fb ff ff       	call   800873 <vprintfmt>
  800cf3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cf9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cff:	c9                   	leave  
  800d00:	c3                   	ret    

00800d01 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d01:	55                   	push   %ebp
  800d02:	89 e5                	mov    %esp,%ebp
  800d04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d07:	8d 45 10             	lea    0x10(%ebp),%eax
  800d0a:	83 c0 04             	add    $0x4,%eax
  800d0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d10:	8b 45 10             	mov    0x10(%ebp),%eax
  800d13:	ff 75 f4             	pushl  -0xc(%ebp)
  800d16:	50                   	push   %eax
  800d17:	ff 75 0c             	pushl  0xc(%ebp)
  800d1a:	ff 75 08             	pushl  0x8(%ebp)
  800d1d:	e8 89 ff ff ff       	call   800cab <vsnprintf>
  800d22:	83 c4 10             	add    $0x10,%esp
  800d25:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d28:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d2b:	c9                   	leave  
  800d2c:	c3                   	ret    

00800d2d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d2d:	55                   	push   %ebp
  800d2e:	89 e5                	mov    %esp,%ebp
  800d30:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d3a:	eb 06                	jmp    800d42 <strlen+0x15>
		n++;
  800d3c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d3f:	ff 45 08             	incl   0x8(%ebp)
  800d42:	8b 45 08             	mov    0x8(%ebp),%eax
  800d45:	8a 00                	mov    (%eax),%al
  800d47:	84 c0                	test   %al,%al
  800d49:	75 f1                	jne    800d3c <strlen+0xf>
		n++;
	return n;
  800d4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4e:	c9                   	leave  
  800d4f:	c3                   	ret    

00800d50 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d50:	55                   	push   %ebp
  800d51:	89 e5                	mov    %esp,%ebp
  800d53:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d56:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5d:	eb 09                	jmp    800d68 <strnlen+0x18>
		n++;
  800d5f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d62:	ff 45 08             	incl   0x8(%ebp)
  800d65:	ff 4d 0c             	decl   0xc(%ebp)
  800d68:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d6c:	74 09                	je     800d77 <strnlen+0x27>
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	8a 00                	mov    (%eax),%al
  800d73:	84 c0                	test   %al,%al
  800d75:	75 e8                	jne    800d5f <strnlen+0xf>
		n++;
	return n;
  800d77:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d7a:	c9                   	leave  
  800d7b:	c3                   	ret    

00800d7c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d7c:	55                   	push   %ebp
  800d7d:	89 e5                	mov    %esp,%ebp
  800d7f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d82:	8b 45 08             	mov    0x8(%ebp),%eax
  800d85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d88:	90                   	nop
  800d89:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8c:	8d 50 01             	lea    0x1(%eax),%edx
  800d8f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d92:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d95:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d98:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d9b:	8a 12                	mov    (%edx),%dl
  800d9d:	88 10                	mov    %dl,(%eax)
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	84 c0                	test   %al,%al
  800da3:	75 e4                	jne    800d89 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800da5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da8:	c9                   	leave  
  800da9:	c3                   	ret    

00800daa <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800daa:	55                   	push   %ebp
  800dab:	89 e5                	mov    %esp,%ebp
  800dad:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800db0:	8b 45 08             	mov    0x8(%ebp),%eax
  800db3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800db6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbd:	eb 1f                	jmp    800dde <strncpy+0x34>
		*dst++ = *src;
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	8d 50 01             	lea    0x1(%eax),%edx
  800dc5:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dcb:	8a 12                	mov    (%edx),%dl
  800dcd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd2:	8a 00                	mov    (%eax),%al
  800dd4:	84 c0                	test   %al,%al
  800dd6:	74 03                	je     800ddb <strncpy+0x31>
			src++;
  800dd8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ddb:	ff 45 fc             	incl   -0x4(%ebp)
  800dde:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de4:	72 d9                	jb     800dbf <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800de6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800de9:	c9                   	leave  
  800dea:	c3                   	ret    

00800deb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800deb:	55                   	push   %ebp
  800dec:	89 e5                	mov    %esp,%ebp
  800dee:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800df7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dfb:	74 30                	je     800e2d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dfd:	eb 16                	jmp    800e15 <strlcpy+0x2a>
			*dst++ = *src++;
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	8d 50 01             	lea    0x1(%eax),%edx
  800e05:	89 55 08             	mov    %edx,0x8(%ebp)
  800e08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e0b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e11:	8a 12                	mov    (%edx),%dl
  800e13:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e15:	ff 4d 10             	decl   0x10(%ebp)
  800e18:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1c:	74 09                	je     800e27 <strlcpy+0x3c>
  800e1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e21:	8a 00                	mov    (%eax),%al
  800e23:	84 c0                	test   %al,%al
  800e25:	75 d8                	jne    800dff <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e2d:	8b 55 08             	mov    0x8(%ebp),%edx
  800e30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e33:	29 c2                	sub    %eax,%edx
  800e35:	89 d0                	mov    %edx,%eax
}
  800e37:	c9                   	leave  
  800e38:	c3                   	ret    

00800e39 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e39:	55                   	push   %ebp
  800e3a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e3c:	eb 06                	jmp    800e44 <strcmp+0xb>
		p++, q++;
  800e3e:	ff 45 08             	incl   0x8(%ebp)
  800e41:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	8a 00                	mov    (%eax),%al
  800e49:	84 c0                	test   %al,%al
  800e4b:	74 0e                	je     800e5b <strcmp+0x22>
  800e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e50:	8a 10                	mov    (%eax),%dl
  800e52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	38 c2                	cmp    %al,%dl
  800e59:	74 e3                	je     800e3e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	0f b6 d0             	movzbl %al,%edx
  800e63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e66:	8a 00                	mov    (%eax),%al
  800e68:	0f b6 c0             	movzbl %al,%eax
  800e6b:	29 c2                	sub    %eax,%edx
  800e6d:	89 d0                	mov    %edx,%eax
}
  800e6f:	5d                   	pop    %ebp
  800e70:	c3                   	ret    

00800e71 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e71:	55                   	push   %ebp
  800e72:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e74:	eb 09                	jmp    800e7f <strncmp+0xe>
		n--, p++, q++;
  800e76:	ff 4d 10             	decl   0x10(%ebp)
  800e79:	ff 45 08             	incl   0x8(%ebp)
  800e7c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e7f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e83:	74 17                	je     800e9c <strncmp+0x2b>
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8a 00                	mov    (%eax),%al
  800e8a:	84 c0                	test   %al,%al
  800e8c:	74 0e                	je     800e9c <strncmp+0x2b>
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	8a 10                	mov    (%eax),%dl
  800e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e96:	8a 00                	mov    (%eax),%al
  800e98:	38 c2                	cmp    %al,%dl
  800e9a:	74 da                	je     800e76 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e9c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea0:	75 07                	jne    800ea9 <strncmp+0x38>
		return 0;
  800ea2:	b8 00 00 00 00       	mov    $0x0,%eax
  800ea7:	eb 14                	jmp    800ebd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	0f b6 d0             	movzbl %al,%edx
  800eb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb4:	8a 00                	mov    (%eax),%al
  800eb6:	0f b6 c0             	movzbl %al,%eax
  800eb9:	29 c2                	sub    %eax,%edx
  800ebb:	89 d0                	mov    %edx,%eax
}
  800ebd:	5d                   	pop    %ebp
  800ebe:	c3                   	ret    

00800ebf <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ebf:	55                   	push   %ebp
  800ec0:	89 e5                	mov    %esp,%ebp
  800ec2:	83 ec 04             	sub    $0x4,%esp
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ecb:	eb 12                	jmp    800edf <strchr+0x20>
		if (*s == c)
  800ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed5:	75 05                	jne    800edc <strchr+0x1d>
			return (char *) s;
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	eb 11                	jmp    800eed <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800edc:	ff 45 08             	incl   0x8(%ebp)
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	8a 00                	mov    (%eax),%al
  800ee4:	84 c0                	test   %al,%al
  800ee6:	75 e5                	jne    800ecd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ee8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eed:	c9                   	leave  
  800eee:	c3                   	ret    

00800eef <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800eef:	55                   	push   %ebp
  800ef0:	89 e5                	mov    %esp,%ebp
  800ef2:	83 ec 04             	sub    $0x4,%esp
  800ef5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800efb:	eb 0d                	jmp    800f0a <strfind+0x1b>
		if (*s == c)
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f05:	74 0e                	je     800f15 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f07:	ff 45 08             	incl   0x8(%ebp)
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	8a 00                	mov    (%eax),%al
  800f0f:	84 c0                	test   %al,%al
  800f11:	75 ea                	jne    800efd <strfind+0xe>
  800f13:	eb 01                	jmp    800f16 <strfind+0x27>
		if (*s == c)
			break;
  800f15:	90                   	nop
	return (char *) s;
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f19:	c9                   	leave  
  800f1a:	c3                   	ret    

00800f1b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f1b:	55                   	push   %ebp
  800f1c:	89 e5                	mov    %esp,%ebp
  800f1e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f27:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f2b:	76 63                	jbe    800f90 <memset+0x75>
		uint64 data_block = c;
  800f2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f30:	99                   	cltd   
  800f31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f34:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f41:	c1 e0 08             	shl    $0x8,%eax
  800f44:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f47:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f50:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f54:	c1 e0 10             	shl    $0x10,%eax
  800f57:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f63:	89 c2                	mov    %eax,%edx
  800f65:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f6d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f70:	eb 18                	jmp    800f8a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f72:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f75:	8d 41 08             	lea    0x8(%ecx),%eax
  800f78:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f81:	89 01                	mov    %eax,(%ecx)
  800f83:	89 51 04             	mov    %edx,0x4(%ecx)
  800f86:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f8a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8e:	77 e2                	ja     800f72 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f90:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f94:	74 23                	je     800fb9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f99:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f9c:	eb 0e                	jmp    800fac <memset+0x91>
			*p8++ = (uint8)c;
  800f9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa1:	8d 50 01             	lea    0x1(%eax),%edx
  800fa4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fa7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800faa:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fac:	8b 45 10             	mov    0x10(%ebp),%eax
  800faf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb2:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb5:	85 c0                	test   %eax,%eax
  800fb7:	75 e5                	jne    800f9e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fbc:	c9                   	leave  
  800fbd:	c3                   	ret    

00800fbe <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fbe:	55                   	push   %ebp
  800fbf:	89 e5                	mov    %esp,%ebp
  800fc1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fca:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fd0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd4:	76 24                	jbe    800ffa <memcpy+0x3c>
		while(n >= 8){
  800fd6:	eb 1c                	jmp    800ff4 <memcpy+0x36>
			*d64 = *s64;
  800fd8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdb:	8b 50 04             	mov    0x4(%eax),%edx
  800fde:	8b 00                	mov    (%eax),%eax
  800fe0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe3:	89 01                	mov    %eax,(%ecx)
  800fe5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fe8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fec:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ff0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff8:	77 de                	ja     800fd8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800ffa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffe:	74 31                	je     801031 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801000:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801003:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801006:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801009:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80100c:	eb 16                	jmp    801024 <memcpy+0x66>
			*d8++ = *s8++;
  80100e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801011:	8d 50 01             	lea    0x1(%eax),%edx
  801014:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801017:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80101a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80101d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801020:	8a 12                	mov    (%edx),%dl
  801022:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801024:	8b 45 10             	mov    0x10(%ebp),%eax
  801027:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102a:	89 55 10             	mov    %edx,0x10(%ebp)
  80102d:	85 c0                	test   %eax,%eax
  80102f:	75 dd                	jne    80100e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801031:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801034:	c9                   	leave  
  801035:	c3                   	ret    

00801036 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801036:	55                   	push   %ebp
  801037:	89 e5                	mov    %esp,%ebp
  801039:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80103c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801048:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80104e:	73 50                	jae    8010a0 <memmove+0x6a>
  801050:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801053:	8b 45 10             	mov    0x10(%ebp),%eax
  801056:	01 d0                	add    %edx,%eax
  801058:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80105b:	76 43                	jbe    8010a0 <memmove+0x6a>
		s += n;
  80105d:	8b 45 10             	mov    0x10(%ebp),%eax
  801060:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801063:	8b 45 10             	mov    0x10(%ebp),%eax
  801066:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801069:	eb 10                	jmp    80107b <memmove+0x45>
			*--d = *--s;
  80106b:	ff 4d f8             	decl   -0x8(%ebp)
  80106e:	ff 4d fc             	decl   -0x4(%ebp)
  801071:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801074:	8a 10                	mov    (%eax),%dl
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80107b:	8b 45 10             	mov    0x10(%ebp),%eax
  80107e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801081:	89 55 10             	mov    %edx,0x10(%ebp)
  801084:	85 c0                	test   %eax,%eax
  801086:	75 e3                	jne    80106b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801088:	eb 23                	jmp    8010ad <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80108a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108d:	8d 50 01             	lea    0x1(%eax),%edx
  801090:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801093:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801096:	8d 4a 01             	lea    0x1(%edx),%ecx
  801099:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80109c:	8a 12                	mov    (%edx),%dl
  80109e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a6:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a9:	85 c0                	test   %eax,%eax
  8010ab:	75 dd                	jne    80108a <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b0:	c9                   	leave  
  8010b1:	c3                   	ret    

008010b2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010b2:	55                   	push   %ebp
  8010b3:	89 e5                	mov    %esp,%ebp
  8010b5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c4:	eb 2a                	jmp    8010f0 <memcmp+0x3e>
		if (*s1 != *s2)
  8010c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c9:	8a 10                	mov    (%eax),%dl
  8010cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ce:	8a 00                	mov    (%eax),%al
  8010d0:	38 c2                	cmp    %al,%dl
  8010d2:	74 16                	je     8010ea <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d7:	8a 00                	mov    (%eax),%al
  8010d9:	0f b6 d0             	movzbl %al,%edx
  8010dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010df:	8a 00                	mov    (%eax),%al
  8010e1:	0f b6 c0             	movzbl %al,%eax
  8010e4:	29 c2                	sub    %eax,%edx
  8010e6:	89 d0                	mov    %edx,%eax
  8010e8:	eb 18                	jmp    801102 <memcmp+0x50>
		s1++, s2++;
  8010ea:	ff 45 fc             	incl   -0x4(%ebp)
  8010ed:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f6:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f9:	85 c0                	test   %eax,%eax
  8010fb:	75 c9                	jne    8010c6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010fd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801102:	c9                   	leave  
  801103:	c3                   	ret    

00801104 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801104:	55                   	push   %ebp
  801105:	89 e5                	mov    %esp,%ebp
  801107:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80110a:	8b 55 08             	mov    0x8(%ebp),%edx
  80110d:	8b 45 10             	mov    0x10(%ebp),%eax
  801110:	01 d0                	add    %edx,%eax
  801112:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801115:	eb 15                	jmp    80112c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	8a 00                	mov    (%eax),%al
  80111c:	0f b6 d0             	movzbl %al,%edx
  80111f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801122:	0f b6 c0             	movzbl %al,%eax
  801125:	39 c2                	cmp    %eax,%edx
  801127:	74 0d                	je     801136 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801129:	ff 45 08             	incl   0x8(%ebp)
  80112c:	8b 45 08             	mov    0x8(%ebp),%eax
  80112f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801132:	72 e3                	jb     801117 <memfind+0x13>
  801134:	eb 01                	jmp    801137 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801136:	90                   	nop
	return (void *) s;
  801137:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80113a:	c9                   	leave  
  80113b:	c3                   	ret    

0080113c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80113c:	55                   	push   %ebp
  80113d:	89 e5                	mov    %esp,%ebp
  80113f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801142:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801149:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801150:	eb 03                	jmp    801155 <strtol+0x19>
		s++;
  801152:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801155:	8b 45 08             	mov    0x8(%ebp),%eax
  801158:	8a 00                	mov    (%eax),%al
  80115a:	3c 20                	cmp    $0x20,%al
  80115c:	74 f4                	je     801152 <strtol+0x16>
  80115e:	8b 45 08             	mov    0x8(%ebp),%eax
  801161:	8a 00                	mov    (%eax),%al
  801163:	3c 09                	cmp    $0x9,%al
  801165:	74 eb                	je     801152 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801167:	8b 45 08             	mov    0x8(%ebp),%eax
  80116a:	8a 00                	mov    (%eax),%al
  80116c:	3c 2b                	cmp    $0x2b,%al
  80116e:	75 05                	jne    801175 <strtol+0x39>
		s++;
  801170:	ff 45 08             	incl   0x8(%ebp)
  801173:	eb 13                	jmp    801188 <strtol+0x4c>
	else if (*s == '-')
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	3c 2d                	cmp    $0x2d,%al
  80117c:	75 0a                	jne    801188 <strtol+0x4c>
		s++, neg = 1;
  80117e:	ff 45 08             	incl   0x8(%ebp)
  801181:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801188:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80118c:	74 06                	je     801194 <strtol+0x58>
  80118e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801192:	75 20                	jne    8011b4 <strtol+0x78>
  801194:	8b 45 08             	mov    0x8(%ebp),%eax
  801197:	8a 00                	mov    (%eax),%al
  801199:	3c 30                	cmp    $0x30,%al
  80119b:	75 17                	jne    8011b4 <strtol+0x78>
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	40                   	inc    %eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	3c 78                	cmp    $0x78,%al
  8011a5:	75 0d                	jne    8011b4 <strtol+0x78>
		s += 2, base = 16;
  8011a7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011ab:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011b2:	eb 28                	jmp    8011dc <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b8:	75 15                	jne    8011cf <strtol+0x93>
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 30                	cmp    $0x30,%al
  8011c1:	75 0c                	jne    8011cf <strtol+0x93>
		s++, base = 8;
  8011c3:	ff 45 08             	incl   0x8(%ebp)
  8011c6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011cd:	eb 0d                	jmp    8011dc <strtol+0xa0>
	else if (base == 0)
  8011cf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d3:	75 07                	jne    8011dc <strtol+0xa0>
		base = 10;
  8011d5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 2f                	cmp    $0x2f,%al
  8011e3:	7e 19                	jle    8011fe <strtol+0xc2>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	3c 39                	cmp    $0x39,%al
  8011ec:	7f 10                	jg     8011fe <strtol+0xc2>
			dig = *s - '0';
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	0f be c0             	movsbl %al,%eax
  8011f6:	83 e8 30             	sub    $0x30,%eax
  8011f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011fc:	eb 42                	jmp    801240 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	3c 60                	cmp    $0x60,%al
  801205:	7e 19                	jle    801220 <strtol+0xe4>
  801207:	8b 45 08             	mov    0x8(%ebp),%eax
  80120a:	8a 00                	mov    (%eax),%al
  80120c:	3c 7a                	cmp    $0x7a,%al
  80120e:	7f 10                	jg     801220 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801210:	8b 45 08             	mov    0x8(%ebp),%eax
  801213:	8a 00                	mov    (%eax),%al
  801215:	0f be c0             	movsbl %al,%eax
  801218:	83 e8 57             	sub    $0x57,%eax
  80121b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121e:	eb 20                	jmp    801240 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	8a 00                	mov    (%eax),%al
  801225:	3c 40                	cmp    $0x40,%al
  801227:	7e 39                	jle    801262 <strtol+0x126>
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	8a 00                	mov    (%eax),%al
  80122e:	3c 5a                	cmp    $0x5a,%al
  801230:	7f 30                	jg     801262 <strtol+0x126>
			dig = *s - 'A' + 10;
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	8a 00                	mov    (%eax),%al
  801237:	0f be c0             	movsbl %al,%eax
  80123a:	83 e8 37             	sub    $0x37,%eax
  80123d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801240:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801243:	3b 45 10             	cmp    0x10(%ebp),%eax
  801246:	7d 19                	jge    801261 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801248:	ff 45 08             	incl   0x8(%ebp)
  80124b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801252:	89 c2                	mov    %eax,%edx
  801254:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801257:	01 d0                	add    %edx,%eax
  801259:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80125c:	e9 7b ff ff ff       	jmp    8011dc <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801261:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801262:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801266:	74 08                	je     801270 <strtol+0x134>
		*endptr = (char *) s;
  801268:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126b:	8b 55 08             	mov    0x8(%ebp),%edx
  80126e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801270:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801274:	74 07                	je     80127d <strtol+0x141>
  801276:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801279:	f7 d8                	neg    %eax
  80127b:	eb 03                	jmp    801280 <strtol+0x144>
  80127d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801280:	c9                   	leave  
  801281:	c3                   	ret    

00801282 <ltostr>:

void
ltostr(long value, char *str)
{
  801282:	55                   	push   %ebp
  801283:	89 e5                	mov    %esp,%ebp
  801285:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801288:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80128f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801296:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129a:	79 13                	jns    8012af <ltostr+0x2d>
	{
		neg = 1;
  80129c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012a9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012ac:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012b7:	99                   	cltd   
  8012b8:	f7 f9                	idiv   %ecx
  8012ba:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c0:	8d 50 01             	lea    0x1(%eax),%edx
  8012c3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012c6:	89 c2                	mov    %eax,%edx
  8012c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cb:	01 d0                	add    %edx,%eax
  8012cd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d0:	83 c2 30             	add    $0x30,%edx
  8012d3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012d5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012d8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012dd:	f7 e9                	imul   %ecx
  8012df:	c1 fa 02             	sar    $0x2,%edx
  8012e2:	89 c8                	mov    %ecx,%eax
  8012e4:	c1 f8 1f             	sar    $0x1f,%eax
  8012e7:	29 c2                	sub    %eax,%edx
  8012e9:	89 d0                	mov    %edx,%eax
  8012eb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f2:	75 bb                	jne    8012af <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012fe:	48                   	dec    %eax
  8012ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801302:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801306:	74 3d                	je     801345 <ltostr+0xc3>
		start = 1 ;
  801308:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80130f:	eb 34                	jmp    801345 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801311:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801314:	8b 45 0c             	mov    0xc(%ebp),%eax
  801317:	01 d0                	add    %edx,%eax
  801319:	8a 00                	mov    (%eax),%al
  80131b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80131e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	01 c2                	add    %eax,%edx
  801326:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801329:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132c:	01 c8                	add    %ecx,%eax
  80132e:	8a 00                	mov    (%eax),%al
  801330:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801332:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801335:	8b 45 0c             	mov    0xc(%ebp),%eax
  801338:	01 c2                	add    %eax,%edx
  80133a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80133d:	88 02                	mov    %al,(%edx)
		start++ ;
  80133f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801342:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801345:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801348:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80134b:	7c c4                	jl     801311 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80134d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801350:	8b 45 0c             	mov    0xc(%ebp),%eax
  801353:	01 d0                	add    %edx,%eax
  801355:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801358:	90                   	nop
  801359:	c9                   	leave  
  80135a:	c3                   	ret    

0080135b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80135b:	55                   	push   %ebp
  80135c:	89 e5                	mov    %esp,%ebp
  80135e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801361:	ff 75 08             	pushl  0x8(%ebp)
  801364:	e8 c4 f9 ff ff       	call   800d2d <strlen>
  801369:	83 c4 04             	add    $0x4,%esp
  80136c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80136f:	ff 75 0c             	pushl  0xc(%ebp)
  801372:	e8 b6 f9 ff ff       	call   800d2d <strlen>
  801377:	83 c4 04             	add    $0x4,%esp
  80137a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80137d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801384:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138b:	eb 17                	jmp    8013a4 <strcconcat+0x49>
		final[s] = str1[s] ;
  80138d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801390:	8b 45 10             	mov    0x10(%ebp),%eax
  801393:	01 c2                	add    %eax,%edx
  801395:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	01 c8                	add    %ecx,%eax
  80139d:	8a 00                	mov    (%eax),%al
  80139f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013a1:	ff 45 fc             	incl   -0x4(%ebp)
  8013a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013aa:	7c e1                	jl     80138d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013ac:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013ba:	eb 1f                	jmp    8013db <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013bf:	8d 50 01             	lea    0x1(%eax),%edx
  8013c2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013c5:	89 c2                	mov    %eax,%edx
  8013c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ca:	01 c2                	add    %eax,%edx
  8013cc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d2:	01 c8                	add    %ecx,%eax
  8013d4:	8a 00                	mov    (%eax),%al
  8013d6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013d8:	ff 45 f8             	incl   -0x8(%ebp)
  8013db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013de:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013e1:	7c d9                	jl     8013bc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e9:	01 d0                	add    %edx,%eax
  8013eb:	c6 00 00             	movb   $0x0,(%eax)
}
  8013ee:	90                   	nop
  8013ef:	c9                   	leave  
  8013f0:	c3                   	ret    

008013f1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013f1:	55                   	push   %ebp
  8013f2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013fd:	8b 45 14             	mov    0x14(%ebp),%eax
  801400:	8b 00                	mov    (%eax),%eax
  801402:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801409:	8b 45 10             	mov    0x10(%ebp),%eax
  80140c:	01 d0                	add    %edx,%eax
  80140e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801414:	eb 0c                	jmp    801422 <strsplit+0x31>
			*string++ = 0;
  801416:	8b 45 08             	mov    0x8(%ebp),%eax
  801419:	8d 50 01             	lea    0x1(%eax),%edx
  80141c:	89 55 08             	mov    %edx,0x8(%ebp)
  80141f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
  801425:	8a 00                	mov    (%eax),%al
  801427:	84 c0                	test   %al,%al
  801429:	74 18                	je     801443 <strsplit+0x52>
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	0f be c0             	movsbl %al,%eax
  801433:	50                   	push   %eax
  801434:	ff 75 0c             	pushl  0xc(%ebp)
  801437:	e8 83 fa ff ff       	call   800ebf <strchr>
  80143c:	83 c4 08             	add    $0x8,%esp
  80143f:	85 c0                	test   %eax,%eax
  801441:	75 d3                	jne    801416 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	84 c0                	test   %al,%al
  80144a:	74 5a                	je     8014a6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80144c:	8b 45 14             	mov    0x14(%ebp),%eax
  80144f:	8b 00                	mov    (%eax),%eax
  801451:	83 f8 0f             	cmp    $0xf,%eax
  801454:	75 07                	jne    80145d <strsplit+0x6c>
		{
			return 0;
  801456:	b8 00 00 00 00       	mov    $0x0,%eax
  80145b:	eb 66                	jmp    8014c3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80145d:	8b 45 14             	mov    0x14(%ebp),%eax
  801460:	8b 00                	mov    (%eax),%eax
  801462:	8d 48 01             	lea    0x1(%eax),%ecx
  801465:	8b 55 14             	mov    0x14(%ebp),%edx
  801468:	89 0a                	mov    %ecx,(%edx)
  80146a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801471:	8b 45 10             	mov    0x10(%ebp),%eax
  801474:	01 c2                	add    %eax,%edx
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80147b:	eb 03                	jmp    801480 <strsplit+0x8f>
			string++;
  80147d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801480:	8b 45 08             	mov    0x8(%ebp),%eax
  801483:	8a 00                	mov    (%eax),%al
  801485:	84 c0                	test   %al,%al
  801487:	74 8b                	je     801414 <strsplit+0x23>
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	8a 00                	mov    (%eax),%al
  80148e:	0f be c0             	movsbl %al,%eax
  801491:	50                   	push   %eax
  801492:	ff 75 0c             	pushl  0xc(%ebp)
  801495:	e8 25 fa ff ff       	call   800ebf <strchr>
  80149a:	83 c4 08             	add    $0x8,%esp
  80149d:	85 c0                	test   %eax,%eax
  80149f:	74 dc                	je     80147d <strsplit+0x8c>
			string++;
	}
  8014a1:	e9 6e ff ff ff       	jmp    801414 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014a6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8014aa:	8b 00                	mov    (%eax),%eax
  8014ac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b6:	01 d0                	add    %edx,%eax
  8014b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014be:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c3:	c9                   	leave  
  8014c4:	c3                   	ret    

008014c5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014c5:	55                   	push   %ebp
  8014c6:	89 e5                	mov    %esp,%ebp
  8014c8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d8:	eb 4a                	jmp    801524 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e0:	01 c2                	add    %eax,%edx
  8014e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e8:	01 c8                	add    %ecx,%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	01 d0                	add    %edx,%eax
  8014f6:	8a 00                	mov    (%eax),%al
  8014f8:	3c 40                	cmp    $0x40,%al
  8014fa:	7e 25                	jle    801521 <str2lower+0x5c>
  8014fc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801502:	01 d0                	add    %edx,%eax
  801504:	8a 00                	mov    (%eax),%al
  801506:	3c 5a                	cmp    $0x5a,%al
  801508:	7f 17                	jg     801521 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80150a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150d:	8b 45 08             	mov    0x8(%ebp),%eax
  801510:	01 d0                	add    %edx,%eax
  801512:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801515:	8b 55 08             	mov    0x8(%ebp),%edx
  801518:	01 ca                	add    %ecx,%edx
  80151a:	8a 12                	mov    (%edx),%dl
  80151c:	83 c2 20             	add    $0x20,%edx
  80151f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801521:	ff 45 fc             	incl   -0x4(%ebp)
  801524:	ff 75 0c             	pushl  0xc(%ebp)
  801527:	e8 01 f8 ff ff       	call   800d2d <strlen>
  80152c:	83 c4 04             	add    $0x4,%esp
  80152f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801532:	7f a6                	jg     8014da <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801534:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801537:	c9                   	leave  
  801538:	c3                   	ret    

00801539 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
  80153c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80153f:	a1 10 40 80 00       	mov    0x804010,%eax
  801544:	85 c0                	test   %eax,%eax
  801546:	74 2d                	je     801575 <uheap_init+0x3c>
	{
		buddy_init();
  801548:	e8 42 0c 00 00       	call   80218f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80154d:	e8 ec 0a 00 00       	call   80203e <sys_get_uheap_strategy>
  801552:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801557:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  80155e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801561:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801568:	00 00 80 
		__firstTimeFlag = 0;
  80156b:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801572:	00 00 00 
	}
}
  801575:	90                   	nop
  801576:	c9                   	leave  
  801577:	c3                   	ret    

00801578 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801578:	55                   	push   %ebp
  801579:	89 e5                	mov    %esp,%ebp
  80157b:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80157e:	8b 45 08             	mov    0x8(%ebp),%eax
  801581:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801584:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801587:	05 00 00 00 80       	add    $0x80000000,%eax
  80158c:	c1 e8 0c             	shr    $0xc,%eax
  80158f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801592:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801595:	c9                   	leave  
  801596:	c3                   	ret    

00801597 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801597:	55                   	push   %ebp
  801598:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80159a:	8b 45 08             	mov    0x8(%ebp),%eax
  80159d:	05 00 00 08 00       	add    $0x80000,%eax
  8015a2:	c1 e0 0c             	shl    $0xc,%eax
}
  8015a5:	5d                   	pop    %ebp
  8015a6:	c3                   	ret    

008015a7 <uremgap>:

void uremgap(uint32 curgap)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8015aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ad:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015b4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015b9:	74 1d                	je     8015d8 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8015bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015be:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8015c8:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  8015cf:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  8015d6:	eb 0f                	jmp    8015e7 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8015e2:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8015f1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015f6:	74 1d                	je     801615 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fb:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801602:	8b 55 08             	mov    0x8(%ebp),%edx
  801605:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  80160c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801613:	eb 0f                	jmp    801624 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80161f:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  80162e:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  80163c:	00 00 00 a0 
}
  801640:	90                   	nop
  801641:	5d                   	pop    %ebp
  801642:	c3                   	ret    

00801643 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801646:	8b 45 0c             	mov    0xc(%ebp),%eax
  801649:	8b 55 08             	mov    0x8(%ebp),%edx
  80164c:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801653:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80165a:	75 1a                	jne    801676 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80165c:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801662:	8b 45 0c             	mov    0xc(%ebp),%eax
  801665:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  80166c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166f:	a3 08 40 80 00       	mov    %eax,0x804008
  801674:	eb 21                	jmp    801697 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801676:	8b 45 08             	mov    0x8(%ebp),%eax
  801679:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801680:	8b 45 0c             	mov    0xc(%ebp),%eax
  801683:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801690:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801697:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016a1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016a6:	74 16                	je     8016be <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ab:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8016bc:	eb 08                	jmp    8016c6 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8016be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c1:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8016c6:	90                   	nop
  8016c7:	5d                   	pop    %ebp
  8016c8:	c3                   	ret    

008016c9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8016c9:	55                   	push   %ebp
  8016ca:	89 e5                	mov    %esp,%ebp
  8016cc:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8016cf:	83 ec 0c             	sub    $0xc,%esp
  8016d2:	68 00 10 00 00       	push   $0x1000
  8016d7:	e8 6a 00 00 00       	call   801746 <malloc>
  8016dc:	83 c4 10             	add    $0x10,%esp
  8016df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8016e2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8016e6:	75 07                	jne    8016ef <create_buddy_space+0x26>
  8016e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8016ed:	eb 22                	jmp    801711 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8016ef:	83 ec 0c             	sub    $0xc,%esp
  8016f2:	ff 75 f4             	pushl  -0xc(%ebp)
  8016f5:	e8 7e fe ff ff       	call   801578 <ugetindex>
  8016fa:	83 c4 10             	add    $0x10,%esp
  8016fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801700:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801703:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80170a:	01 00 00 00 
	return va;
  80170e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
  801716:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801719:	ff 75 08             	pushl  0x8(%ebp)
  80171c:	e8 57 fe ff ff       	call   801578 <ugetindex>
  801721:	83 c4 04             	add    $0x4,%esp
  801724:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801727:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80172a:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801731:	00 00 00 00 
	free(va);
  801735:	83 ec 0c             	sub    $0xc,%esp
  801738:	ff 75 08             	pushl  0x8(%ebp)
  80173b:	e8 4c 02 00 00       	call   80198c <free>
  801740:	83 c4 10             	add    $0x10,%esp
}
  801743:	90                   	nop
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
  801749:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80174c:	e8 e8 fd ff ff       	call   801539 <uheap_init>
	if (size == 0) return NULL ;
  801751:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801755:	75 0a                	jne    801761 <malloc+0x1b>
  801757:	b8 00 00 00 00       	mov    $0x0,%eax
  80175c:	e9 29 02 00 00       	jmp    80198a <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801761:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801768:	77 13                	ja     80177d <malloc+0x37>
  80176a:	83 ec 0c             	sub    $0xc,%esp
  80176d:	ff 75 08             	pushl  0x8(%ebp)
  801770:	e8 d4 0a 00 00       	call   802249 <alloc_block>
  801775:	83 c4 10             	add    $0x10,%esp
  801778:	e9 0d 02 00 00       	jmp    80198a <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80177d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801784:	76 0a                	jbe    801790 <malloc+0x4a>
  801786:	b8 00 00 00 00       	mov    $0x0,%eax
  80178b:	e9 fa 01 00 00       	jmp    80198a <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801790:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801797:	8b 55 08             	mov    0x8(%ebp),%edx
  80179a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80179d:	01 d0                	add    %edx,%eax
  80179f:	48                   	dec    %eax
  8017a0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017a6:	ba 00 00 00 00       	mov    $0x0,%edx
  8017ab:	f7 75 ec             	divl   -0x14(%ebp)
  8017ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017b1:	29 d0                	sub    %edx,%eax
  8017b3:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8017b6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017bd:	a1 08 40 80 00       	mov    0x804008,%eax
  8017c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017c5:	eb 4b                	jmp    801812 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8017c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ca:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017d1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017d4:	75 08                	jne    8017de <malloc+0x98>
			mx = cur;
  8017d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8017dc:	eb 3d                	jmp    80181b <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8017de:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017e5:	74 18                	je     8017ff <malloc+0xb9>
  8017e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ea:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8017f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017f4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017fb:	39 c2                	cmp    %eax,%edx
  8017fd:	73 06                	jae    801805 <malloc+0xbf>
  8017ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801802:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801805:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801808:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80180f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801812:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801819:	75 ac                	jne    8017c7 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80181b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801822:	0f 84 a3 00 00 00    	je     8018cb <malloc+0x185>
  801828:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80182b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801832:	3b 45 08             	cmp    0x8(%ebp),%eax
  801835:	0f 86 90 00 00 00    	jbe    8018cb <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80183b:	83 ec 0c             	sub    $0xc,%esp
  80183e:	ff 75 f0             	pushl  -0x10(%ebp)
  801841:	e8 51 fd ff ff       	call   801597 <ugetaddr>
  801846:	83 c4 10             	add    $0x10,%esp
  801849:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80184c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801856:	2b 45 08             	sub    0x8(%ebp),%eax
  801859:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80185c:	8b 45 08             	mov    0x8(%ebp),%eax
  80185f:	c1 e8 0c             	shr    $0xc,%eax
  801862:	89 c2                	mov    %eax,%edx
  801864:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801867:	01 d0                	add    %edx,%eax
  801869:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80186c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80186f:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801876:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801879:	83 ec 0c             	sub    $0xc,%esp
  80187c:	ff 75 f0             	pushl  -0x10(%ebp)
  80187f:	e8 23 fd ff ff       	call   8015a7 <uremgap>
  801884:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801887:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188a:	8b 55 08             	mov    0x8(%ebp),%edx
  80188d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801894:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801897:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80189a:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8018a1:	83 ec 08             	sub    $0x8,%esp
  8018a4:	ff 75 dc             	pushl  -0x24(%ebp)
  8018a7:	ff 75 d8             	pushl  -0x28(%ebp)
  8018aa:	e8 94 fd ff ff       	call   801643 <uaddgap>
  8018af:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8018b2:	83 ec 08             	sub    $0x8,%esp
  8018b5:	ff 75 08             	pushl  0x8(%ebp)
  8018b8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018bb:	e8 b3 08 00 00       	call   802173 <sys_allocate_user_mem>
  8018c0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018c6:	e9 bf 00 00 00       	jmp    80198a <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8018cb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018d2:	74 51                	je     801925 <malloc+0x1df>
  8018d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018de:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e1:	75 42                	jne    801925 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8018e3:	83 ec 0c             	sub    $0xc,%esp
  8018e6:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e9:	e8 a9 fc ff ff       	call   801597 <ugetaddr>
  8018ee:	83 c4 10             	add    $0x10,%esp
  8018f1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8018f4:	83 ec 0c             	sub    $0xc,%esp
  8018f7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018fa:	e8 a8 fc ff ff       	call   8015a7 <uremgap>
  8018ff:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801902:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801905:	8b 55 08             	mov    0x8(%ebp),%edx
  801908:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80190f:	83 ec 08             	sub    $0x8,%esp
  801912:	ff 75 08             	pushl  0x8(%ebp)
  801915:	ff 75 d4             	pushl  -0x2c(%ebp)
  801918:	e8 56 08 00 00       	call   802173 <sys_allocate_user_mem>
  80191d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801920:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801923:	eb 65                	jmp    80198a <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801925:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80192a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80192f:	29 c2                	sub    %eax,%edx
  801931:	89 d0                	mov    %edx,%eax
  801933:	3b 45 08             	cmp    0x8(%ebp),%eax
  801936:	73 07                	jae    80193f <malloc+0x1f9>
  801938:	b8 00 00 00 00       	mov    $0x0,%eax
  80193d:	eb 4b                	jmp    80198a <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80193f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801944:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801947:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80194a:	83 ec 0c             	sub    $0xc,%esp
  80194d:	50                   	push   %eax
  80194e:	e8 25 fc ff ff       	call   801578 <ugetindex>
  801953:	83 c4 10             	add    $0x10,%esp
  801956:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801959:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80195c:	8b 55 08             	mov    0x8(%ebp),%edx
  80195f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801966:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	01 d0                	add    %edx,%eax
  801971:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801976:	83 ec 08             	sub    $0x8,%esp
  801979:	ff 75 08             	pushl  0x8(%ebp)
  80197c:	ff 75 d0             	pushl  -0x30(%ebp)
  80197f:	e8 ef 07 00 00       	call   802173 <sys_allocate_user_mem>
  801984:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801987:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
  80198f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801992:	8b 45 08             	mov    0x8(%ebp),%eax
  801995:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801998:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80199b:	85 c0                	test   %eax,%eax
  80199d:	0f 89 fd 01 00 00    	jns    801ba0 <free+0x214>
  8019a3:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019a8:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8019ab:	0f 83 ef 01 00 00    	jae    801ba0 <free+0x214>
  8019b1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019b5:	0f 84 e5 01 00 00    	je     801ba0 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8019bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019be:	50                   	push   %eax
  8019bf:	e8 b4 fb ff ff       	call   801578 <ugetindex>
  8019c4:	83 c4 04             	add    $0x4,%esp
  8019c7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8019ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019cd:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8019d4:	85 c0                	test   %eax,%eax
  8019d6:	74 13                	je     8019eb <free+0x5f>
		free_block(virtual_address);
  8019d8:	83 ec 0c             	sub    $0xc,%esp
  8019db:	ff 75 08             	pushl  0x8(%ebp)
  8019de:	e8 1c 0d 00 00       	call   8026ff <free_block>
  8019e3:	83 c4 10             	add    $0x10,%esp
		return;
  8019e6:	e9 b9 01 00 00       	jmp    801ba4 <free+0x218>
	}
	uint32 size = usz[index];
  8019eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ee:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019f5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019fb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019fe:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a05:	a1 08 40 80 00       	mov    0x804008,%eax
  801a0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a0d:	eb 1b                	jmp    801a2a <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a12:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a15:	73 1e                	jae    801a35 <free+0xa9>
  801a17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a20:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a27:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a2a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a31:	75 dc                	jne    801a0f <free+0x83>
  801a33:	eb 01                	jmp    801a36 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a35:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a36:	83 ec 08             	sub    $0x8,%esp
  801a39:	ff 75 e0             	pushl  -0x20(%ebp)
  801a3c:	ff 75 f0             	pushl  -0x10(%ebp)
  801a3f:	e8 ff fb ff ff       	call   801643 <uaddgap>
  801a44:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801a47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a51:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a54:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a57:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801a5e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a61:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a68:	74 55                	je     801abf <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a6d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a74:	c1 e8 0c             	shr    $0xc,%eax
  801a77:	89 c2                	mov    %eax,%edx
  801a79:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a7c:	01 d0                	add    %edx,%eax
  801a7e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a81:	75 3c                	jne    801abf <free+0x133>
			usz[cur] += usz[nxt];
  801a83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a86:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a8d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a90:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a97:	01 c2                	add    %eax,%edx
  801a99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9c:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801aa3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aa6:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801aad:	00 00 00 00 
			uremgap(nxt);
  801ab1:	83 ec 0c             	sub    $0xc,%esp
  801ab4:	ff 75 dc             	pushl  -0x24(%ebp)
  801ab7:	e8 eb fa ff ff       	call   8015a7 <uremgap>
  801abc:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801abf:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801ac6:	74 5b                	je     801b23 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801ac8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801acb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ad2:	c1 e8 0c             	shr    $0xc,%eax
  801ad5:	89 c2                	mov    %eax,%edx
  801ad7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ada:	01 d0                	add    %edx,%eax
  801adc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801adf:	75 42                	jne    801b23 <free+0x197>
			usz[prv] += usz[cur];
  801ae1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ae4:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801aeb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aee:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801af5:	01 c2                	add    %eax,%edx
  801af7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801afa:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b04:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b0b:	00 00 00 00 
			uremgap(cur);
  801b0f:	83 ec 0c             	sub    $0xc,%esp
  801b12:	ff 75 e0             	pushl  -0x20(%ebp)
  801b15:	e8 8d fa ff ff       	call   8015a7 <uremgap>
  801b1a:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b1d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b20:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b23:	83 ec 08             	sub    $0x8,%esp
  801b26:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b29:	ff 75 ec             	pushl  -0x14(%ebp)
  801b2c:	e8 26 06 00 00       	call   802157 <sys_free_user_mem>
  801b31:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b34:	eb 5c                	jmp    801b92 <free+0x206>
		uint32 tmp = ULastGap;
  801b36:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b3b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b3e:	83 ec 0c             	sub    $0xc,%esp
  801b41:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b44:	e8 4e fa ff ff       	call   801597 <ugetaddr>
  801b49:	83 c4 10             	add    $0x10,%esp
  801b4c:	89 c2                	mov    %eax,%edx
  801b4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b51:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b58:	01 c2                	add    %eax,%edx
  801b5a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801b5f:	39 c2                	cmp    %eax,%edx
  801b61:	75 40                	jne    801ba3 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b63:	83 ec 0c             	sub    $0xc,%esp
  801b66:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b69:	e8 29 fa ff ff       	call   801597 <ugetaddr>
  801b6e:	83 c4 10             	add    $0x10,%esp
  801b71:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801b76:	83 ec 0c             	sub    $0xc,%esp
  801b79:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b7c:	e8 26 fa ff ff       	call   8015a7 <uremgap>
  801b81:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b87:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b8e:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b92:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b97:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b9c:	75 98                	jne    801b36 <free+0x1aa>
  801b9e:	eb 04                	jmp    801ba4 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ba0:	90                   	nop
  801ba1:	eb 01                	jmp    801ba4 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba3:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801ba4:	c9                   	leave  
  801ba5:	c3                   	ret    

00801ba6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801ba6:	55                   	push   %ebp
  801ba7:	89 e5                	mov    %esp,%ebp
  801ba9:	83 ec 18             	sub    $0x18,%esp
  801bac:	8b 45 10             	mov    0x10(%ebp),%eax
  801baf:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bb2:	e8 82 f9 ff ff       	call   801539 <uheap_init>
	if (size == 0) return NULL ;
  801bb7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bbb:	75 07                	jne    801bc4 <smalloc+0x1e>
  801bbd:	b8 00 00 00 00       	mov    $0x0,%eax
  801bc2:	eb 17                	jmp    801bdb <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801bc4:	83 ec 04             	sub    $0x4,%esp
  801bc7:	68 68 35 80 00       	push   $0x803568
  801bcc:	68 e4 00 00 00       	push   $0xe4
  801bd1:	68 8e 35 80 00       	push   $0x80358e
  801bd6:	e8 8f 0e 00 00       	call   802a6a <_panic>
}
  801bdb:	c9                   	leave  
  801bdc:	c3                   	ret    

00801bdd <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
  801be0:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801be3:	e8 51 f9 ff ff       	call   801539 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801be8:	83 ec 04             	sub    $0x4,%esp
  801beb:	68 9c 35 80 00       	push   $0x80359c
  801bf0:	68 f4 00 00 00       	push   $0xf4
  801bf5:	68 8e 35 80 00       	push   $0x80358e
  801bfa:	e8 6b 0e 00 00       	call   802a6a <_panic>

00801bff <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801bff:	55                   	push   %ebp
  801c00:	89 e5                	mov    %esp,%ebp
  801c02:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c05:	83 ec 04             	sub    $0x4,%esp
  801c08:	68 c0 35 80 00       	push   $0x8035c0
  801c0d:	68 03 01 00 00       	push   $0x103
  801c12:	68 8e 35 80 00       	push   $0x80358e
  801c17:	e8 4e 0e 00 00       	call   802a6a <_panic>

00801c1c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c1c:	55                   	push   %ebp
  801c1d:	89 e5                	mov    %esp,%ebp
  801c1f:	57                   	push   %edi
  801c20:	56                   	push   %esi
  801c21:	53                   	push   %ebx
  801c22:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c25:	8b 45 08             	mov    0x8(%ebp),%eax
  801c28:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c2b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c2e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c31:	8b 7d 18             	mov    0x18(%ebp),%edi
  801c34:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801c37:	cd 30                	int    $0x30
  801c39:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801c3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801c3f:	83 c4 10             	add    $0x10,%esp
  801c42:	5b                   	pop    %ebx
  801c43:	5e                   	pop    %esi
  801c44:	5f                   	pop    %edi
  801c45:	5d                   	pop    %ebp
  801c46:	c3                   	ret    

00801c47 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801c47:	55                   	push   %ebp
  801c48:	89 e5                	mov    %esp,%ebp
  801c4a:	83 ec 04             	sub    $0x4,%esp
  801c4d:	8b 45 10             	mov    0x10(%ebp),%eax
  801c50:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801c53:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c56:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	6a 00                	push   $0x0
  801c5f:	51                   	push   %ecx
  801c60:	52                   	push   %edx
  801c61:	ff 75 0c             	pushl  0xc(%ebp)
  801c64:	50                   	push   %eax
  801c65:	6a 00                	push   $0x0
  801c67:	e8 b0 ff ff ff       	call   801c1c <syscall>
  801c6c:	83 c4 18             	add    $0x18,%esp
}
  801c6f:	90                   	nop
  801c70:	c9                   	leave  
  801c71:	c3                   	ret    

00801c72 <sys_cgetc>:

int
sys_cgetc(void)
{
  801c72:	55                   	push   %ebp
  801c73:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	6a 00                	push   $0x0
  801c7b:	6a 00                	push   $0x0
  801c7d:	6a 00                	push   $0x0
  801c7f:	6a 02                	push   $0x2
  801c81:	e8 96 ff ff ff       	call   801c1c <syscall>
  801c86:	83 c4 18             	add    $0x18,%esp
}
  801c89:	c9                   	leave  
  801c8a:	c3                   	ret    

00801c8b <sys_lock_cons>:

void sys_lock_cons(void)
{
  801c8b:	55                   	push   %ebp
  801c8c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801c8e:	6a 00                	push   $0x0
  801c90:	6a 00                	push   $0x0
  801c92:	6a 00                	push   $0x0
  801c94:	6a 00                	push   $0x0
  801c96:	6a 00                	push   $0x0
  801c98:	6a 03                	push   $0x3
  801c9a:	e8 7d ff ff ff       	call   801c1c <syscall>
  801c9f:	83 c4 18             	add    $0x18,%esp
}
  801ca2:	90                   	nop
  801ca3:	c9                   	leave  
  801ca4:	c3                   	ret    

00801ca5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ca5:	55                   	push   %ebp
  801ca6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ca8:	6a 00                	push   $0x0
  801caa:	6a 00                	push   $0x0
  801cac:	6a 00                	push   $0x0
  801cae:	6a 00                	push   $0x0
  801cb0:	6a 00                	push   $0x0
  801cb2:	6a 04                	push   $0x4
  801cb4:	e8 63 ff ff ff       	call   801c1c <syscall>
  801cb9:	83 c4 18             	add    $0x18,%esp
}
  801cbc:	90                   	nop
  801cbd:	c9                   	leave  
  801cbe:	c3                   	ret    

00801cbf <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801cbf:	55                   	push   %ebp
  801cc0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801cc2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc8:	6a 00                	push   $0x0
  801cca:	6a 00                	push   $0x0
  801ccc:	6a 00                	push   $0x0
  801cce:	52                   	push   %edx
  801ccf:	50                   	push   %eax
  801cd0:	6a 08                	push   $0x8
  801cd2:	e8 45 ff ff ff       	call   801c1c <syscall>
  801cd7:	83 c4 18             	add    $0x18,%esp
}
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
  801cdf:	56                   	push   %esi
  801ce0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ce1:	8b 75 18             	mov    0x18(%ebp),%esi
  801ce4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ce7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cea:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ced:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf0:	56                   	push   %esi
  801cf1:	53                   	push   %ebx
  801cf2:	51                   	push   %ecx
  801cf3:	52                   	push   %edx
  801cf4:	50                   	push   %eax
  801cf5:	6a 09                	push   $0x9
  801cf7:	e8 20 ff ff ff       	call   801c1c <syscall>
  801cfc:	83 c4 18             	add    $0x18,%esp
}
  801cff:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d02:	5b                   	pop    %ebx
  801d03:	5e                   	pop    %esi
  801d04:	5d                   	pop    %ebp
  801d05:	c3                   	ret    

00801d06 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d06:	55                   	push   %ebp
  801d07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d09:	6a 00                	push   $0x0
  801d0b:	6a 00                	push   $0x0
  801d0d:	6a 00                	push   $0x0
  801d0f:	6a 00                	push   $0x0
  801d11:	ff 75 08             	pushl  0x8(%ebp)
  801d14:	6a 0a                	push   $0xa
  801d16:	e8 01 ff ff ff       	call   801c1c <syscall>
  801d1b:	83 c4 18             	add    $0x18,%esp
}
  801d1e:	c9                   	leave  
  801d1f:	c3                   	ret    

00801d20 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d20:	55                   	push   %ebp
  801d21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d23:	6a 00                	push   $0x0
  801d25:	6a 00                	push   $0x0
  801d27:	6a 00                	push   $0x0
  801d29:	ff 75 0c             	pushl  0xc(%ebp)
  801d2c:	ff 75 08             	pushl  0x8(%ebp)
  801d2f:	6a 0b                	push   $0xb
  801d31:	e8 e6 fe ff ff       	call   801c1c <syscall>
  801d36:	83 c4 18             	add    $0x18,%esp
}
  801d39:	c9                   	leave  
  801d3a:	c3                   	ret    

00801d3b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801d3b:	55                   	push   %ebp
  801d3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801d3e:	6a 00                	push   $0x0
  801d40:	6a 00                	push   $0x0
  801d42:	6a 00                	push   $0x0
  801d44:	6a 00                	push   $0x0
  801d46:	6a 00                	push   $0x0
  801d48:	6a 0c                	push   $0xc
  801d4a:	e8 cd fe ff ff       	call   801c1c <syscall>
  801d4f:	83 c4 18             	add    $0x18,%esp
}
  801d52:	c9                   	leave  
  801d53:	c3                   	ret    

00801d54 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801d54:	55                   	push   %ebp
  801d55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801d57:	6a 00                	push   $0x0
  801d59:	6a 00                	push   $0x0
  801d5b:	6a 00                	push   $0x0
  801d5d:	6a 00                	push   $0x0
  801d5f:	6a 00                	push   $0x0
  801d61:	6a 0d                	push   $0xd
  801d63:	e8 b4 fe ff ff       	call   801c1c <syscall>
  801d68:	83 c4 18             	add    $0x18,%esp
}
  801d6b:	c9                   	leave  
  801d6c:	c3                   	ret    

00801d6d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801d6d:	55                   	push   %ebp
  801d6e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801d70:	6a 00                	push   $0x0
  801d72:	6a 00                	push   $0x0
  801d74:	6a 00                	push   $0x0
  801d76:	6a 00                	push   $0x0
  801d78:	6a 00                	push   $0x0
  801d7a:	6a 0e                	push   $0xe
  801d7c:	e8 9b fe ff ff       	call   801c1c <syscall>
  801d81:	83 c4 18             	add    $0x18,%esp
}
  801d84:	c9                   	leave  
  801d85:	c3                   	ret    

00801d86 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801d86:	55                   	push   %ebp
  801d87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801d89:	6a 00                	push   $0x0
  801d8b:	6a 00                	push   $0x0
  801d8d:	6a 00                	push   $0x0
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 0f                	push   $0xf
  801d95:	e8 82 fe ff ff       	call   801c1c <syscall>
  801d9a:	83 c4 18             	add    $0x18,%esp
}
  801d9d:	c9                   	leave  
  801d9e:	c3                   	ret    

00801d9f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801d9f:	55                   	push   %ebp
  801da0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801da2:	6a 00                	push   $0x0
  801da4:	6a 00                	push   $0x0
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	ff 75 08             	pushl  0x8(%ebp)
  801dad:	6a 10                	push   $0x10
  801daf:	e8 68 fe ff ff       	call   801c1c <syscall>
  801db4:	83 c4 18             	add    $0x18,%esp
}
  801db7:	c9                   	leave  
  801db8:	c3                   	ret    

00801db9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801db9:	55                   	push   %ebp
  801dba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 00                	push   $0x0
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 11                	push   $0x11
  801dc8:	e8 4f fe ff ff       	call   801c1c <syscall>
  801dcd:	83 c4 18             	add    $0x18,%esp
}
  801dd0:	90                   	nop
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <sys_cputc>:

void
sys_cputc(const char c)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
  801dd6:	83 ec 04             	sub    $0x4,%esp
  801dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ddf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801de3:	6a 00                	push   $0x0
  801de5:	6a 00                	push   $0x0
  801de7:	6a 00                	push   $0x0
  801de9:	6a 00                	push   $0x0
  801deb:	50                   	push   %eax
  801dec:	6a 01                	push   $0x1
  801dee:	e8 29 fe ff ff       	call   801c1c <syscall>
  801df3:	83 c4 18             	add    $0x18,%esp
}
  801df6:	90                   	nop
  801df7:	c9                   	leave  
  801df8:	c3                   	ret    

00801df9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801df9:	55                   	push   %ebp
  801dfa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 00                	push   $0x0
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 14                	push   $0x14
  801e08:	e8 0f fe ff ff       	call   801c1c <syscall>
  801e0d:	83 c4 18             	add    $0x18,%esp
}
  801e10:	90                   	nop
  801e11:	c9                   	leave  
  801e12:	c3                   	ret    

00801e13 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e13:	55                   	push   %ebp
  801e14:	89 e5                	mov    %esp,%ebp
  801e16:	83 ec 04             	sub    $0x4,%esp
  801e19:	8b 45 10             	mov    0x10(%ebp),%eax
  801e1c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e1f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e22:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e26:	8b 45 08             	mov    0x8(%ebp),%eax
  801e29:	6a 00                	push   $0x0
  801e2b:	51                   	push   %ecx
  801e2c:	52                   	push   %edx
  801e2d:	ff 75 0c             	pushl  0xc(%ebp)
  801e30:	50                   	push   %eax
  801e31:	6a 15                	push   $0x15
  801e33:	e8 e4 fd ff ff       	call   801c1c <syscall>
  801e38:	83 c4 18             	add    $0x18,%esp
}
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801e40:	8b 55 10             	mov    0x10(%ebp),%edx
  801e43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	52                   	push   %edx
  801e4b:	50                   	push   %eax
  801e4c:	ff 75 08             	pushl  0x8(%ebp)
  801e4f:	6a 16                	push   $0x16
  801e51:	e8 c6 fd ff ff       	call   801c1c <syscall>
  801e56:	83 c4 18             	add    $0x18,%esp
}
  801e59:	c9                   	leave  
  801e5a:	c3                   	ret    

00801e5b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801e5b:	55                   	push   %ebp
  801e5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e5e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e61:	8b 45 08             	mov    0x8(%ebp),%eax
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	52                   	push   %edx
  801e6b:	50                   	push   %eax
  801e6c:	6a 17                	push   $0x17
  801e6e:	e8 a9 fd ff ff       	call   801c1c <syscall>
  801e73:	83 c4 18             	add    $0x18,%esp
}
  801e76:	c9                   	leave  
  801e77:	c3                   	ret    

00801e78 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801e78:	55                   	push   %ebp
  801e79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	52                   	push   %edx
  801e88:	50                   	push   %eax
  801e89:	6a 18                	push   $0x18
  801e8b:	e8 8c fd ff ff       	call   801c1c <syscall>
  801e90:	83 c4 18             	add    $0x18,%esp
}
  801e93:	c9                   	leave  
  801e94:	c3                   	ret    

00801e95 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801e95:	55                   	push   %ebp
  801e96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801e98:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9b:	6a 00                	push   $0x0
  801e9d:	ff 75 14             	pushl  0x14(%ebp)
  801ea0:	ff 75 10             	pushl  0x10(%ebp)
  801ea3:	ff 75 0c             	pushl  0xc(%ebp)
  801ea6:	50                   	push   %eax
  801ea7:	6a 19                	push   $0x19
  801ea9:	e8 6e fd ff ff       	call   801c1c <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	c9                   	leave  
  801eb2:	c3                   	ret    

00801eb3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801eb3:	55                   	push   %ebp
  801eb4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	50                   	push   %eax
  801ec2:	6a 1a                	push   $0x1a
  801ec4:	e8 53 fd ff ff       	call   801c1c <syscall>
  801ec9:	83 c4 18             	add    $0x18,%esp
}
  801ecc:	90                   	nop
  801ecd:	c9                   	leave  
  801ece:	c3                   	ret    

00801ecf <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801ecf:	55                   	push   %ebp
  801ed0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	50                   	push   %eax
  801ede:	6a 1b                	push   $0x1b
  801ee0:	e8 37 fd ff ff       	call   801c1c <syscall>
  801ee5:	83 c4 18             	add    $0x18,%esp
}
  801ee8:	c9                   	leave  
  801ee9:	c3                   	ret    

00801eea <sys_getenvid>:

int32 sys_getenvid(void)
{
  801eea:	55                   	push   %ebp
  801eeb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 00                	push   $0x0
  801ef7:	6a 05                	push   $0x5
  801ef9:	e8 1e fd ff ff       	call   801c1c <syscall>
  801efe:	83 c4 18             	add    $0x18,%esp
}
  801f01:	c9                   	leave  
  801f02:	c3                   	ret    

00801f03 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f03:	55                   	push   %ebp
  801f04:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 06                	push   $0x6
  801f12:	e8 05 fd ff ff       	call   801c1c <syscall>
  801f17:	83 c4 18             	add    $0x18,%esp
}
  801f1a:	c9                   	leave  
  801f1b:	c3                   	ret    

00801f1c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f1c:	55                   	push   %ebp
  801f1d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 07                	push   $0x7
  801f2b:	e8 ec fc ff ff       	call   801c1c <syscall>
  801f30:	83 c4 18             	add    $0x18,%esp
}
  801f33:	c9                   	leave  
  801f34:	c3                   	ret    

00801f35 <sys_exit_env>:


void sys_exit_env(void)
{
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 1c                	push   $0x1c
  801f44:	e8 d3 fc ff ff       	call   801c1c <syscall>
  801f49:	83 c4 18             	add    $0x18,%esp
}
  801f4c:	90                   	nop
  801f4d:	c9                   	leave  
  801f4e:	c3                   	ret    

00801f4f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801f4f:	55                   	push   %ebp
  801f50:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	ff 75 10             	pushl  0x10(%ebp)
  801f59:	ff 75 0c             	pushl  0xc(%ebp)
  801f5c:	ff 75 08             	pushl  0x8(%ebp)
  801f5f:	6a 13                	push   $0x13
  801f61:	e8 b6 fc ff ff       	call   801c1c <syscall>
  801f66:	83 c4 18             	add    $0x18,%esp
	return ;
  801f69:	90                   	nop
}
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <sys_rcr2>:
uint32 sys_rcr2()
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 1e                	push   $0x1e
  801f7b:	e8 9c fc ff ff       	call   801c1c <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
  801f88:	83 ec 04             	sub    $0x4,%esp
  801f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801f91:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	50                   	push   %eax
  801f9e:	6a 1f                	push   $0x1f
  801fa0:	e8 77 fc ff ff       	call   801c1c <syscall>
  801fa5:	83 c4 18             	add    $0x18,%esp
	return ;
  801fa8:	90                   	nop
}
  801fa9:	c9                   	leave  
  801faa:	c3                   	ret    

00801fab <rsttst>:
void rsttst()
{
  801fab:	55                   	push   %ebp
  801fac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	6a 21                	push   $0x21
  801fba:	e8 5d fc ff ff       	call   801c1c <syscall>
  801fbf:	83 c4 18             	add    $0x18,%esp
	return ;
  801fc2:	90                   	nop
}
  801fc3:	c9                   	leave  
  801fc4:	c3                   	ret    

00801fc5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801fc5:	55                   	push   %ebp
  801fc6:	89 e5                	mov    %esp,%ebp
  801fc8:	83 ec 04             	sub    $0x4,%esp
  801fcb:	8b 45 14             	mov    0x14(%ebp),%eax
  801fce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801fd1:	8b 55 18             	mov    0x18(%ebp),%edx
  801fd4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fd8:	52                   	push   %edx
  801fd9:	50                   	push   %eax
  801fda:	ff 75 10             	pushl  0x10(%ebp)
  801fdd:	ff 75 0c             	pushl  0xc(%ebp)
  801fe0:	ff 75 08             	pushl  0x8(%ebp)
  801fe3:	6a 20                	push   $0x20
  801fe5:	e8 32 fc ff ff       	call   801c1c <syscall>
  801fea:	83 c4 18             	add    $0x18,%esp
	return ;
  801fed:	90                   	nop
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <chktst>:
void chktst(uint32 n)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	ff 75 08             	pushl  0x8(%ebp)
  801ffe:	6a 22                	push   $0x22
  802000:	e8 17 fc ff ff       	call   801c1c <syscall>
  802005:	83 c4 18             	add    $0x18,%esp
	return ;
  802008:	90                   	nop
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <inctst>:

void inctst()
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 23                	push   $0x23
  80201a:	e8 fd fb ff ff       	call   801c1c <syscall>
  80201f:	83 c4 18             	add    $0x18,%esp
	return ;
  802022:	90                   	nop
}
  802023:	c9                   	leave  
  802024:	c3                   	ret    

00802025 <gettst>:
uint32 gettst()
{
  802025:	55                   	push   %ebp
  802026:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	6a 24                	push   $0x24
  802034:	e8 e3 fb ff ff       	call   801c1c <syscall>
  802039:	83 c4 18             	add    $0x18,%esp
}
  80203c:	c9                   	leave  
  80203d:	c3                   	ret    

0080203e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80203e:	55                   	push   %ebp
  80203f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 25                	push   $0x25
  80204d:	e8 ca fb ff ff       	call   801c1c <syscall>
  802052:	83 c4 18             	add    $0x18,%esp
  802055:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80205a:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80205f:	c9                   	leave  
  802060:	c3                   	ret    

00802061 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802061:	55                   	push   %ebp
  802062:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802064:	8b 45 08             	mov    0x8(%ebp),%eax
  802067:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	ff 75 08             	pushl  0x8(%ebp)
  802077:	6a 26                	push   $0x26
  802079:	e8 9e fb ff ff       	call   801c1c <syscall>
  80207e:	83 c4 18             	add    $0x18,%esp
	return ;
  802081:	90                   	nop
}
  802082:	c9                   	leave  
  802083:	c3                   	ret    

00802084 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802084:	55                   	push   %ebp
  802085:	89 e5                	mov    %esp,%ebp
  802087:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802088:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80208b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80208e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	6a 00                	push   $0x0
  802096:	53                   	push   %ebx
  802097:	51                   	push   %ecx
  802098:	52                   	push   %edx
  802099:	50                   	push   %eax
  80209a:	6a 27                	push   $0x27
  80209c:	e8 7b fb ff ff       	call   801c1c <syscall>
  8020a1:	83 c4 18             	add    $0x18,%esp
}
  8020a4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8020a7:	c9                   	leave  
  8020a8:	c3                   	ret    

008020a9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8020a9:	55                   	push   %ebp
  8020aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8020ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020af:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	52                   	push   %edx
  8020b9:	50                   	push   %eax
  8020ba:	6a 28                	push   $0x28
  8020bc:	e8 5b fb ff ff       	call   801c1c <syscall>
  8020c1:	83 c4 18             	add    $0x18,%esp
}
  8020c4:	c9                   	leave  
  8020c5:	c3                   	ret    

008020c6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8020c6:	55                   	push   %ebp
  8020c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8020c9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d2:	6a 00                	push   $0x0
  8020d4:	51                   	push   %ecx
  8020d5:	ff 75 10             	pushl  0x10(%ebp)
  8020d8:	52                   	push   %edx
  8020d9:	50                   	push   %eax
  8020da:	6a 29                	push   $0x29
  8020dc:	e8 3b fb ff ff       	call   801c1c <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
}
  8020e4:	c9                   	leave  
  8020e5:	c3                   	ret    

008020e6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8020e6:	55                   	push   %ebp
  8020e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 00                	push   $0x0
  8020ed:	ff 75 10             	pushl  0x10(%ebp)
  8020f0:	ff 75 0c             	pushl  0xc(%ebp)
  8020f3:	ff 75 08             	pushl  0x8(%ebp)
  8020f6:	6a 12                	push   $0x12
  8020f8:	e8 1f fb ff ff       	call   801c1c <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802100:	90                   	nop
}
  802101:	c9                   	leave  
  802102:	c3                   	ret    

00802103 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802103:	55                   	push   %ebp
  802104:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802106:	8b 55 0c             	mov    0xc(%ebp),%edx
  802109:	8b 45 08             	mov    0x8(%ebp),%eax
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	52                   	push   %edx
  802113:	50                   	push   %eax
  802114:	6a 2a                	push   $0x2a
  802116:	e8 01 fb ff ff       	call   801c1c <syscall>
  80211b:	83 c4 18             	add    $0x18,%esp
	return;
  80211e:	90                   	nop
}
  80211f:	c9                   	leave  
  802120:	c3                   	ret    

00802121 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802121:	55                   	push   %ebp
  802122:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	6a 2b                	push   $0x2b
  802130:	e8 e7 fa ff ff       	call   801c1c <syscall>
  802135:	83 c4 18             	add    $0x18,%esp
}
  802138:	c9                   	leave  
  802139:	c3                   	ret    

0080213a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80213a:	55                   	push   %ebp
  80213b:	89 e5                	mov    %esp,%ebp
  80213d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802140:	83 ec 04             	sub    $0x4,%esp
  802143:	68 e4 35 80 00       	push   $0x8035e4
  802148:	68 0a 01 00 00       	push   $0x10a
  80214d:	68 f4 35 80 00       	push   $0x8035f4
  802152:	e8 13 09 00 00       	call   802a6a <_panic>

00802157 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802157:	55                   	push   %ebp
  802158:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80215a:	6a 00                	push   $0x0
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	ff 75 0c             	pushl  0xc(%ebp)
  802163:	ff 75 08             	pushl  0x8(%ebp)
  802166:	6a 33                	push   $0x33
  802168:	e8 af fa ff ff       	call   801c1c <syscall>
  80216d:	83 c4 18             	add    $0x18,%esp
	return;
  802170:	90                   	nop
}
  802171:	c9                   	leave  
  802172:	c3                   	ret    

00802173 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802173:	55                   	push   %ebp
  802174:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	ff 75 0c             	pushl  0xc(%ebp)
  80217f:	ff 75 08             	pushl  0x8(%ebp)
  802182:	6a 34                	push   $0x34
  802184:	e8 93 fa ff ff       	call   801c1c <syscall>
  802189:	83 c4 18             	add    $0x18,%esp
	return ;
  80218c:	90                   	nop
}
  80218d:	c9                   	leave  
  80218e:	c3                   	ret    

0080218f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80218f:	55                   	push   %ebp
  802190:	89 e5                	mov    %esp,%ebp
  802192:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802195:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80219c:	eb 36                	jmp    8021d4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80219e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021a1:	c1 e0 04             	shl    $0x4,%eax
  8021a4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8021a9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8021af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021b2:	c1 e0 04             	shl    $0x4,%eax
  8021b5:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8021ba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8021c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021c3:	c1 e0 04             	shl    $0x4,%eax
  8021c6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8021cb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8021d1:	ff 45 fc             	incl   -0x4(%ebp)
  8021d4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8021d8:	7e c4                	jle    80219e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8021da:	90                   	nop
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
  8021e0:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8021e3:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8021ea:	eb 24                	jmp    802210 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8021ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ef:	c1 e0 04             	shl    $0x4,%eax
  8021f2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8021f7:	8b 00                	mov    (%eax),%eax
  8021f9:	83 ec 04             	sub    $0x4,%esp
  8021fc:	50                   	push   %eax
  8021fd:	ff 75 f4             	pushl  -0xc(%ebp)
  802200:	68 04 36 80 00       	push   $0x803604
  802205:	e8 4a e4 ff ff       	call   800654 <cprintf>
  80220a:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80220d:	ff 45 f4             	incl   -0xc(%ebp)
  802210:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802214:	7e d6                	jle    8021ec <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802216:	90                   	nop
  802217:	c9                   	leave  
  802218:	c3                   	ret    

00802219 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802219:	55                   	push   %ebp
  80221a:	89 e5                	mov    %esp,%ebp
  80221c:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80221f:	8b 45 08             	mov    0x8(%ebp),%eax
  802222:	83 e8 0a             	sub    $0xa,%eax
  802225:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802228:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80222b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80222e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802231:	8a 00                	mov    (%eax),%al
  802233:	0f b6 c0             	movzbl %al,%eax
  802236:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802239:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223c:	ba 01 00 00 00       	mov    $0x1,%edx
  802241:	88 c1                	mov    %al,%cl
  802243:	d3 e2                	shl    %cl,%edx
  802245:	89 d0                	mov    %edx,%eax

}
  802247:	c9                   	leave  
  802248:	c3                   	ret    

00802249 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802249:	55                   	push   %ebp
  80224a:	89 e5                	mov    %esp,%ebp
  80224c:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80224f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802253:	75 0a                	jne    80225f <alloc_block+0x16>
  802255:	b8 00 00 00 00       	mov    $0x0,%eax
  80225a:	e9 9e 04 00 00       	jmp    8026fd <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80225f:	8b 45 08             	mov    0x8(%ebp),%eax
  802262:	83 c0 0a             	add    $0xa,%eax
  802265:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802268:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80226f:	eb 1e                	jmp    80228f <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802271:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802274:	ba 01 00 00 00       	mov    $0x1,%edx
  802279:	88 c1                	mov    %al,%cl
  80227b:	d3 e2                	shl    %cl,%edx
  80227d:	89 d0                	mov    %edx,%eax
  80227f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802282:	72 08                	jb     80228c <alloc_block+0x43>
			level=i;
  802284:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802287:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80228a:	eb 09                	jmp    802295 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80228c:	ff 45 f0             	incl   -0x10(%ebp)
  80228f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802293:	7e dc                	jle    802271 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802295:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80229c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80229f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8022a2:	eb 23                	jmp    8022c7 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8022a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022a7:	c1 e0 04             	shl    $0x4,%eax
  8022aa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8022af:	8b 00                	mov    (%eax),%eax
  8022b1:	85 c0                	test   %eax,%eax
  8022b3:	74 0f                	je     8022c4 <alloc_block+0x7b>
			found = 1;
  8022b5:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8022bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022bf:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8022c2:	eb 09                	jmp    8022cd <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8022c4:	ff 45 e4             	incl   -0x1c(%ebp)
  8022c7:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8022cb:	7e d7                	jle    8022a4 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8022cd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022d1:	0f 85 4e 03 00 00    	jne    802625 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8022d7:	e8 ed f3 ff ff       	call   8016c9 <create_buddy_space>
  8022dc:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8022df:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8022e3:	75 0a                	jne    8022ef <alloc_block+0xa6>
  8022e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ea:	e9 0e 04 00 00       	jmp    8026fd <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8022ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022f2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8022f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022f8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8022fb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022fe:	05 00 08 00 00       	add    $0x800,%eax
  802303:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802306:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802309:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80230c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80230f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802313:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802316:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802319:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80231c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802320:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802323:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802326:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80232a:	75 14                	jne    802340 <alloc_block+0xf7>
  80232c:	83 ec 04             	sub    $0x4,%esp
  80232f:	68 14 36 80 00       	push   $0x803614
  802334:	6a 5a                	push   $0x5a
  802336:	68 37 36 80 00       	push   $0x803637
  80233b:	e8 2a 07 00 00       	call   802a6a <_panic>
  802340:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802346:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802349:	89 50 02             	mov    %edx,0x2(%eax)
  80234c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80234f:	8b 40 02             	mov    0x2(%eax),%eax
  802352:	85 c0                	test   %eax,%eax
  802354:	74 0d                	je     802363 <alloc_block+0x11a>
  802356:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80235b:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80235e:	89 50 06             	mov    %edx,0x6(%eax)
  802361:	eb 08                	jmp    80236b <alloc_block+0x122>
  802363:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802366:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80236b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80236e:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802373:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802376:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80237d:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802382:	40                   	inc    %eax
  802383:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802388:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80238c:	75 14                	jne    8023a2 <alloc_block+0x159>
  80238e:	83 ec 04             	sub    $0x4,%esp
  802391:	68 14 36 80 00       	push   $0x803614
  802396:	6a 5b                	push   $0x5b
  802398:	68 37 36 80 00       	push   $0x803637
  80239d:	e8 c8 06 00 00       	call   802a6a <_panic>
  8023a2:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8023a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023ab:	89 50 02             	mov    %edx,0x2(%eax)
  8023ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b1:	8b 40 02             	mov    0x2(%eax),%eax
  8023b4:	85 c0                	test   %eax,%eax
  8023b6:	74 0d                	je     8023c5 <alloc_block+0x17c>
  8023b8:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8023bd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8023c0:	89 50 06             	mov    %edx,0x6(%eax)
  8023c3:	eb 08                	jmp    8023cd <alloc_block+0x184>
  8023c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023c8:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8023cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023d0:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8023d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023d8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023df:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8023e4:	40                   	inc    %eax
  8023e5:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  8023ea:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8023f1:	e9 2f 02 00 00       	jmp    802625 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8023f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023f9:	c1 e0 04             	shl    $0x4,%eax
  8023fc:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802401:	8b 00                	mov    (%eax),%eax
  802403:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802406:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80240a:	75 14                	jne    802420 <alloc_block+0x1d7>
  80240c:	83 ec 04             	sub    $0x4,%esp
  80240f:	68 4f 36 80 00       	push   $0x80364f
  802414:	6a 62                	push   $0x62
  802416:	68 37 36 80 00       	push   $0x803637
  80241b:	e8 4a 06 00 00       	call   802a6a <_panic>
  802420:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802423:	8b 40 02             	mov    0x2(%eax),%eax
  802426:	85 c0                	test   %eax,%eax
  802428:	74 11                	je     80243b <alloc_block+0x1f2>
  80242a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80242d:	8b 40 02             	mov    0x2(%eax),%eax
  802430:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802433:	8b 52 06             	mov    0x6(%edx),%edx
  802436:	89 50 06             	mov    %edx,0x6(%eax)
  802439:	eb 14                	jmp    80244f <alloc_block+0x206>
  80243b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80243e:	8b 40 06             	mov    0x6(%eax),%eax
  802441:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802444:	c1 e2 04             	shl    $0x4,%edx
  802447:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80244d:	89 02                	mov    %eax,(%edx)
  80244f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802452:	8b 40 06             	mov    0x6(%eax),%eax
  802455:	85 c0                	test   %eax,%eax
  802457:	74 11                	je     80246a <alloc_block+0x221>
  802459:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80245c:	8b 40 06             	mov    0x6(%eax),%eax
  80245f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802462:	8b 52 02             	mov    0x2(%edx),%edx
  802465:	89 50 02             	mov    %edx,0x2(%eax)
  802468:	eb 14                	jmp    80247e <alloc_block+0x235>
  80246a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80246d:	8b 40 02             	mov    0x2(%eax),%eax
  802470:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802473:	c1 e2 04             	shl    $0x4,%edx
  802476:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80247c:	89 02                	mov    %eax,(%edx)
  80247e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802481:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802488:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80248b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802492:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802495:	c1 e0 04             	shl    $0x4,%eax
  802498:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80249d:	8b 00                	mov    (%eax),%eax
  80249f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024a5:	c1 e0 04             	shl    $0x4,%eax
  8024a8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8024ad:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8024af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024b2:	48                   	dec    %eax
  8024b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8024b8:	88 c1                	mov    %al,%cl
  8024ba:	d3 e2                	shl    %cl,%edx
  8024bc:	89 d0                	mov    %edx,%eax
  8024be:	89 c2                	mov    %eax,%edx
  8024c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c3:	31 d0                	xor    %edx,%eax
  8024c5:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8024c8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8024cb:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8024ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024d4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024d7:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8024d9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024dc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8024e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8024e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024ed:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f0:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8024f2:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8024f6:	75 14                	jne    80250c <alloc_block+0x2c3>
  8024f8:	83 ec 04             	sub    $0x4,%esp
  8024fb:	68 14 36 80 00       	push   $0x803614
  802500:	6a 69                	push   $0x69
  802502:	68 37 36 80 00       	push   $0x803637
  802507:	e8 5e 05 00 00       	call   802a6a <_panic>
  80250c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80250f:	48                   	dec    %eax
  802510:	c1 e0 04             	shl    $0x4,%eax
  802513:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802518:	8b 10                	mov    (%eax),%edx
  80251a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80251d:	89 50 02             	mov    %edx,0x2(%eax)
  802520:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802523:	8b 40 02             	mov    0x2(%eax),%eax
  802526:	85 c0                	test   %eax,%eax
  802528:	74 16                	je     802540 <alloc_block+0x2f7>
  80252a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252d:	48                   	dec    %eax
  80252e:	c1 e0 04             	shl    $0x4,%eax
  802531:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802536:	8b 00                	mov    (%eax),%eax
  802538:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80253b:	89 50 06             	mov    %edx,0x6(%eax)
  80253e:	eb 12                	jmp    802552 <alloc_block+0x309>
  802540:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802543:	48                   	dec    %eax
  802544:	c1 e0 04             	shl    $0x4,%eax
  802547:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80254d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802550:	89 02                	mov    %eax,(%edx)
  802552:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802555:	48                   	dec    %eax
  802556:	c1 e0 04             	shl    $0x4,%eax
  802559:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80255f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802562:	89 02                	mov    %eax,(%edx)
  802564:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802567:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80256e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802571:	48                   	dec    %eax
  802572:	89 c2                	mov    %eax,%edx
  802574:	c1 e2 04             	shl    $0x4,%edx
  802577:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80257d:	8b 12                	mov    (%edx),%edx
  80257f:	42                   	inc    %edx
  802580:	c1 e0 04             	shl    $0x4,%eax
  802583:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802588:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80258a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80258e:	75 14                	jne    8025a4 <alloc_block+0x35b>
  802590:	83 ec 04             	sub    $0x4,%esp
  802593:	68 14 36 80 00       	push   $0x803614
  802598:	6a 6a                	push   $0x6a
  80259a:	68 37 36 80 00       	push   $0x803637
  80259f:	e8 c6 04 00 00       	call   802a6a <_panic>
  8025a4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025a7:	48                   	dec    %eax
  8025a8:	c1 e0 04             	shl    $0x4,%eax
  8025ab:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025b0:	8b 10                	mov    (%eax),%edx
  8025b2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b5:	89 50 02             	mov    %edx,0x2(%eax)
  8025b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bb:	8b 40 02             	mov    0x2(%eax),%eax
  8025be:	85 c0                	test   %eax,%eax
  8025c0:	74 16                	je     8025d8 <alloc_block+0x38f>
  8025c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c5:	48                   	dec    %eax
  8025c6:	c1 e0 04             	shl    $0x4,%eax
  8025c9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025ce:	8b 00                	mov    (%eax),%eax
  8025d0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025d3:	89 50 06             	mov    %edx,0x6(%eax)
  8025d6:	eb 12                	jmp    8025ea <alloc_block+0x3a1>
  8025d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025db:	48                   	dec    %eax
  8025dc:	c1 e0 04             	shl    $0x4,%eax
  8025df:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8025e5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e8:	89 02                	mov    %eax,(%edx)
  8025ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ed:	48                   	dec    %eax
  8025ee:	c1 e0 04             	shl    $0x4,%eax
  8025f1:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8025f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fa:	89 02                	mov    %eax,(%edx)
  8025fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802606:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802609:	48                   	dec    %eax
  80260a:	89 c2                	mov    %eax,%edx
  80260c:	c1 e2 04             	shl    $0x4,%edx
  80260f:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802615:	8b 12                	mov    (%edx),%edx
  802617:	42                   	inc    %edx
  802618:	c1 e0 04             	shl    $0x4,%eax
  80261b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802620:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802622:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802625:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802628:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80262b:	0f 87 c5 fd ff ff    	ja     8023f6 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802631:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802634:	c1 e0 04             	shl    $0x4,%eax
  802637:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80263c:	8b 00                	mov    (%eax),%eax
  80263e:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802641:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802645:	75 14                	jne    80265b <alloc_block+0x412>
  802647:	83 ec 04             	sub    $0x4,%esp
  80264a:	68 4f 36 80 00       	push   $0x80364f
  80264f:	6a 6e                	push   $0x6e
  802651:	68 37 36 80 00       	push   $0x803637
  802656:	e8 0f 04 00 00       	call   802a6a <_panic>
  80265b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80265e:	8b 40 02             	mov    0x2(%eax),%eax
  802661:	85 c0                	test   %eax,%eax
  802663:	74 11                	je     802676 <alloc_block+0x42d>
  802665:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802668:	8b 40 02             	mov    0x2(%eax),%eax
  80266b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80266e:	8b 52 06             	mov    0x6(%edx),%edx
  802671:	89 50 06             	mov    %edx,0x6(%eax)
  802674:	eb 14                	jmp    80268a <alloc_block+0x441>
  802676:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802679:	8b 40 06             	mov    0x6(%eax),%eax
  80267c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80267f:	c1 e2 04             	shl    $0x4,%edx
  802682:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802688:	89 02                	mov    %eax,(%edx)
  80268a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80268d:	8b 40 06             	mov    0x6(%eax),%eax
  802690:	85 c0                	test   %eax,%eax
  802692:	74 11                	je     8026a5 <alloc_block+0x45c>
  802694:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802697:	8b 40 06             	mov    0x6(%eax),%eax
  80269a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80269d:	8b 52 02             	mov    0x2(%edx),%edx
  8026a0:	89 50 02             	mov    %edx,0x2(%eax)
  8026a3:	eb 14                	jmp    8026b9 <alloc_block+0x470>
  8026a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026a8:	8b 40 02             	mov    0x2(%eax),%eax
  8026ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ae:	c1 e2 04             	shl    $0x4,%edx
  8026b1:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8026b7:	89 02                	mov    %eax,(%edx)
  8026b9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026bc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026c6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d0:	c1 e0 04             	shl    $0x4,%eax
  8026d3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026d8:	8b 00                	mov    (%eax),%eax
  8026da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e0:	c1 e0 04             	shl    $0x4,%eax
  8026e3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026e8:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8026ea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ed:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8026f1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026f4:	83 c0 0a             	add    $0xa,%eax
  8026f7:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8026fa:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8026fd:	c9                   	leave  
  8026fe:	c3                   	ret    

008026ff <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8026ff:	55                   	push   %ebp
  802700:	89 e5                	mov    %esp,%ebp
  802702:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802705:	8b 45 08             	mov    0x8(%ebp),%eax
  802708:	83 e8 0a             	sub    $0xa,%eax
  80270b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80270e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802711:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802714:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802717:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80271b:	e9 1a 01 00 00       	jmp    80283a <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802720:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802723:	83 c0 0a             	add    $0xa,%eax
  802726:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802729:	ff 75 ec             	pushl  -0x14(%ebp)
  80272c:	e8 e8 fa ff ff       	call   802219 <get_block_size>
  802731:	83 c4 04             	add    $0x4,%esp
  802734:	33 45 f4             	xor    -0xc(%ebp),%eax
  802737:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80273a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80273d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802740:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802743:	8a 40 01             	mov    0x1(%eax),%al
  802746:	3c 01                	cmp    $0x1,%al
  802748:	0f 85 f9 00 00 00    	jne    802847 <free_block+0x148>
  80274e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802751:	8a 10                	mov    (%eax),%dl
  802753:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802756:	8a 00                	mov    (%eax),%al
  802758:	38 c2                	cmp    %al,%dl
  80275a:	0f 85 e7 00 00 00    	jne    802847 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802760:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802763:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802766:	73 06                	jae    80276e <free_block+0x6f>
  802768:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80276b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80276e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802772:	75 17                	jne    80278b <free_block+0x8c>
  802774:	83 ec 04             	sub    $0x4,%esp
  802777:	68 4f 36 80 00       	push   $0x80364f
  80277c:	68 83 00 00 00       	push   $0x83
  802781:	68 37 36 80 00       	push   $0x803637
  802786:	e8 df 02 00 00       	call   802a6a <_panic>
  80278b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80278e:	8b 40 02             	mov    0x2(%eax),%eax
  802791:	85 c0                	test   %eax,%eax
  802793:	74 11                	je     8027a6 <free_block+0xa7>
  802795:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802798:	8b 40 02             	mov    0x2(%eax),%eax
  80279b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80279e:	8b 52 06             	mov    0x6(%edx),%edx
  8027a1:	89 50 06             	mov    %edx,0x6(%eax)
  8027a4:	eb 19                	jmp    8027bf <free_block+0xc0>
  8027a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027a9:	8a 00                	mov    (%eax),%al
  8027ab:	0f b6 d0             	movzbl %al,%edx
  8027ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027b1:	8b 40 06             	mov    0x6(%eax),%eax
  8027b4:	c1 e2 04             	shl    $0x4,%edx
  8027b7:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8027bd:	89 02                	mov    %eax,(%edx)
  8027bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c2:	8b 40 06             	mov    0x6(%eax),%eax
  8027c5:	85 c0                	test   %eax,%eax
  8027c7:	74 11                	je     8027da <free_block+0xdb>
  8027c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027cc:	8b 40 06             	mov    0x6(%eax),%eax
  8027cf:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027d2:	8b 52 02             	mov    0x2(%edx),%edx
  8027d5:	89 50 02             	mov    %edx,0x2(%eax)
  8027d8:	eb 19                	jmp    8027f3 <free_block+0xf4>
  8027da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027dd:	8a 00                	mov    (%eax),%al
  8027df:	0f b6 d0             	movzbl %al,%edx
  8027e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027e5:	8b 40 02             	mov    0x2(%eax),%eax
  8027e8:	c1 e2 04             	shl    $0x4,%edx
  8027eb:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8027f1:	89 02                	mov    %eax,(%edx)
  8027f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802800:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802807:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80280a:	8a 00                	mov    (%eax),%al
  80280c:	0f b6 c0             	movzbl %al,%eax
  80280f:	89 c2                	mov    %eax,%edx
  802811:	c1 e2 04             	shl    $0x4,%edx
  802814:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80281a:	8b 12                	mov    (%edx),%edx
  80281c:	4a                   	dec    %edx
  80281d:	c1 e0 04             	shl    $0x4,%eax
  802820:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802825:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802827:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80282d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802830:	8a 00                	mov    (%eax),%al
  802832:	8d 50 01             	lea    0x1(%eax),%edx
  802835:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802838:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80283a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283d:	8a 00                	mov    (%eax),%al
  80283f:	3c 0b                	cmp    $0xb,%al
  802841:	0f 86 d9 fe ff ff    	jbe    802720 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802847:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284a:	8a 00                	mov    (%eax),%al
  80284c:	3c 0b                	cmp    $0xb,%al
  80284e:	76 1c                	jbe    80286c <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802850:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802853:	83 c0 0a             	add    $0xa,%eax
  802856:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802859:	83 ec 0c             	sub    $0xc,%esp
  80285c:	ff 75 e0             	pushl  -0x20(%ebp)
  80285f:	e8 af ee ff ff       	call   801713 <delete_buddy_space>
  802864:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802867:	e9 af 00 00 00       	jmp    80291b <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80286c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802870:	75 17                	jne    802889 <free_block+0x18a>
  802872:	83 ec 04             	sub    $0x4,%esp
  802875:	68 14 36 80 00       	push   $0x803614
  80287a:	68 8d 00 00 00       	push   $0x8d
  80287f:	68 37 36 80 00       	push   $0x803637
  802884:	e8 e1 01 00 00       	call   802a6a <_panic>
  802889:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80288c:	8a 00                	mov    (%eax),%al
  80288e:	0f b6 c0             	movzbl %al,%eax
  802891:	c1 e0 04             	shl    $0x4,%eax
  802894:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802899:	8b 10                	mov    (%eax),%edx
  80289b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80289e:	89 50 02             	mov    %edx,0x2(%eax)
  8028a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a4:	8b 40 02             	mov    0x2(%eax),%eax
  8028a7:	85 c0                	test   %eax,%eax
  8028a9:	74 1a                	je     8028c5 <free_block+0x1c6>
  8028ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ae:	8a 00                	mov    (%eax),%al
  8028b0:	0f b6 c0             	movzbl %al,%eax
  8028b3:	c1 e0 04             	shl    $0x4,%eax
  8028b6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028bb:	8b 00                	mov    (%eax),%eax
  8028bd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8028c0:	89 50 06             	mov    %edx,0x6(%eax)
  8028c3:	eb 16                	jmp    8028db <free_block+0x1dc>
  8028c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c8:	8a 00                	mov    (%eax),%al
  8028ca:	0f b6 c0             	movzbl %al,%eax
  8028cd:	c1 e0 04             	shl    $0x4,%eax
  8028d0:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8028d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d9:	89 02                	mov    %eax,(%edx)
  8028db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028de:	8a 00                	mov    (%eax),%al
  8028e0:	0f b6 c0             	movzbl %al,%eax
  8028e3:	c1 e0 04             	shl    $0x4,%eax
  8028e6:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8028ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ef:	89 02                	mov    %eax,(%edx)
  8028f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fe:	8a 00                	mov    (%eax),%al
  802900:	0f b6 c0             	movzbl %al,%eax
  802903:	89 c2                	mov    %eax,%edx
  802905:	c1 e2 04             	shl    $0x4,%edx
  802908:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80290e:	8b 12                	mov    (%edx),%edx
  802910:	42                   	inc    %edx
  802911:	c1 e0 04             	shl    $0x4,%eax
  802914:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802919:	89 10                	mov    %edx,(%eax)
}
  80291b:	90                   	nop
  80291c:	c9                   	leave  
  80291d:	c3                   	ret    

0080291e <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80291e:	55                   	push   %ebp
  80291f:	89 e5                	mov    %esp,%ebp
  802921:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802924:	83 ec 04             	sub    $0x4,%esp
  802927:	68 70 36 80 00       	push   $0x803670
  80292c:	68 9c 00 00 00       	push   $0x9c
  802931:	68 37 36 80 00       	push   $0x803637
  802936:	e8 2f 01 00 00       	call   802a6a <_panic>

0080293b <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80293b:	55                   	push   %ebp
  80293c:	89 e5                	mov    %esp,%ebp
  80293e:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802941:	83 ec 04             	sub    $0x4,%esp
  802944:	68 94 36 80 00       	push   $0x803694
  802949:	6a 07                	push   $0x7
  80294b:	68 c3 36 80 00       	push   $0x8036c3
  802950:	e8 15 01 00 00       	call   802a6a <_panic>

00802955 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802955:	55                   	push   %ebp
  802956:	89 e5                	mov    %esp,%ebp
  802958:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80295b:	83 ec 04             	sub    $0x4,%esp
  80295e:	68 d4 36 80 00       	push   $0x8036d4
  802963:	6a 0b                	push   $0xb
  802965:	68 c3 36 80 00       	push   $0x8036c3
  80296a:	e8 fb 00 00 00       	call   802a6a <_panic>

0080296f <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  80296f:	55                   	push   %ebp
  802970:	89 e5                	mov    %esp,%ebp
  802972:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802975:	83 ec 04             	sub    $0x4,%esp
  802978:	68 00 37 80 00       	push   $0x803700
  80297d:	6a 10                	push   $0x10
  80297f:	68 c3 36 80 00       	push   $0x8036c3
  802984:	e8 e1 00 00 00       	call   802a6a <_panic>

00802989 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802989:	55                   	push   %ebp
  80298a:	89 e5                	mov    %esp,%ebp
  80298c:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80298f:	83 ec 04             	sub    $0x4,%esp
  802992:	68 30 37 80 00       	push   $0x803730
  802997:	6a 15                	push   $0x15
  802999:	68 c3 36 80 00       	push   $0x8036c3
  80299e:	e8 c7 00 00 00       	call   802a6a <_panic>

008029a3 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	8b 40 10             	mov    0x10(%eax),%eax
}
  8029ac:	5d                   	pop    %ebp
  8029ad:	c3                   	ret    

008029ae <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  8029ae:	55                   	push   %ebp
  8029af:	89 e5                	mov    %esp,%ebp
  8029b1:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  8029b4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029b8:	74 1c                	je     8029d6 <init_uspinlock+0x28>
  8029ba:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  8029be:	74 16                	je     8029d6 <init_uspinlock+0x28>
  8029c0:	68 60 37 80 00       	push   $0x803760
  8029c5:	68 7f 37 80 00       	push   $0x80377f
  8029ca:	6a 15                	push   $0x15
  8029cc:	68 94 37 80 00       	push   $0x803794
  8029d1:	e8 94 00 00 00       	call   802a6a <_panic>
	strcpy(lk->name, name);
  8029d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d9:	83 c0 04             	add    $0x4,%eax
  8029dc:	83 ec 08             	sub    $0x8,%esp
  8029df:	ff 75 0c             	pushl  0xc(%ebp)
  8029e2:	50                   	push   %eax
  8029e3:	e8 94 e3 ff ff       	call   800d7c <strcpy>
  8029e8:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  8029eb:	b8 01 00 00 00       	mov    $0x1,%eax
  8029f0:	2b 45 10             	sub    0x10(%ebp),%eax
  8029f3:	89 c2                	mov    %eax,%edx
  8029f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f8:	89 10                	mov    %edx,(%eax)
}
  8029fa:	90                   	nop
  8029fb:	c9                   	leave  
  8029fc:	c3                   	ret    

008029fd <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  8029fd:	55                   	push   %ebp
  8029fe:	89 e5                	mov    %esp,%ebp
  802a00:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802a03:	90                   	nop
  802a04:	8b 45 08             	mov    0x8(%ebp),%eax
  802a07:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a0a:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802a11:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a14:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a17:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a1a:	f0 87 02             	lock xchg %eax,(%edx)
  802a1d:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802a20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a23:	85 c0                	test   %eax,%eax
  802a25:	75 dd                	jne    802a04 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802a27:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802a2c:	90                   	nop
  802a2d:	c9                   	leave  
  802a2e:	c3                   	ret    

00802a2f <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802a2f:	55                   	push   %ebp
  802a30:	89 e5                	mov    %esp,%ebp
  802a32:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802a35:	8b 45 08             	mov    0x8(%ebp),%eax
  802a38:	8b 00                	mov    (%eax),%eax
  802a3a:	85 c0                	test   %eax,%eax
  802a3c:	75 18                	jne    802a56 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a41:	83 c0 04             	add    $0x4,%eax
  802a44:	50                   	push   %eax
  802a45:	68 a4 37 80 00       	push   $0x8037a4
  802a4a:	6a 30                	push   $0x30
  802a4c:	68 94 37 80 00       	push   $0x803794
  802a51:	e8 14 00 00 00       	call   802a6a <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802a56:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5e:	8b 55 08             	mov    0x8(%ebp),%edx
  802a61:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802a67:	90                   	nop
  802a68:	c9                   	leave  
  802a69:	c3                   	ret    

00802a6a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802a6a:	55                   	push   %ebp
  802a6b:	89 e5                	mov    %esp,%ebp
  802a6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802a70:	8d 45 10             	lea    0x10(%ebp),%eax
  802a73:	83 c0 04             	add    $0x4,%eax
  802a76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802a79:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802a7e:	85 c0                	test   %eax,%eax
  802a80:	74 16                	je     802a98 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802a82:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802a87:	83 ec 08             	sub    $0x8,%esp
  802a8a:	50                   	push   %eax
  802a8b:	68 c4 37 80 00       	push   $0x8037c4
  802a90:	e8 bf db ff ff       	call   800654 <cprintf>
  802a95:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802a98:	a1 04 40 80 00       	mov    0x804004,%eax
  802a9d:	83 ec 0c             	sub    $0xc,%esp
  802aa0:	ff 75 0c             	pushl  0xc(%ebp)
  802aa3:	ff 75 08             	pushl  0x8(%ebp)
  802aa6:	50                   	push   %eax
  802aa7:	68 cc 37 80 00       	push   $0x8037cc
  802aac:	6a 74                	push   $0x74
  802aae:	e8 ce db ff ff       	call   800681 <cprintf_colored>
  802ab3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802ab6:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab9:	83 ec 08             	sub    $0x8,%esp
  802abc:	ff 75 f4             	pushl  -0xc(%ebp)
  802abf:	50                   	push   %eax
  802ac0:	e8 20 db ff ff       	call   8005e5 <vcprintf>
  802ac5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802ac8:	83 ec 08             	sub    $0x8,%esp
  802acb:	6a 00                	push   $0x0
  802acd:	68 f4 37 80 00       	push   $0x8037f4
  802ad2:	e8 0e db ff ff       	call   8005e5 <vcprintf>
  802ad7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802ada:	e8 87 da ff ff       	call   800566 <exit>

	// should not return here
	while (1) ;
  802adf:	eb fe                	jmp    802adf <_panic+0x75>

00802ae1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802ae1:	55                   	push   %ebp
  802ae2:	89 e5                	mov    %esp,%ebp
  802ae4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802ae7:	a1 20 40 80 00       	mov    0x804020,%eax
  802aec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802af2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af5:	39 c2                	cmp    %eax,%edx
  802af7:	74 14                	je     802b0d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802af9:	83 ec 04             	sub    $0x4,%esp
  802afc:	68 f8 37 80 00       	push   $0x8037f8
  802b01:	6a 26                	push   $0x26
  802b03:	68 44 38 80 00       	push   $0x803844
  802b08:	e8 5d ff ff ff       	call   802a6a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b14:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b1b:	e9 c5 00 00 00       	jmp    802be5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b23:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2d:	01 d0                	add    %edx,%eax
  802b2f:	8b 00                	mov    (%eax),%eax
  802b31:	85 c0                	test   %eax,%eax
  802b33:	75 08                	jne    802b3d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802b35:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802b38:	e9 a5 00 00 00       	jmp    802be2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802b3d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b44:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802b4b:	eb 69                	jmp    802bb6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802b4d:	a1 20 40 80 00       	mov    0x804020,%eax
  802b52:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b58:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b5b:	89 d0                	mov    %edx,%eax
  802b5d:	01 c0                	add    %eax,%eax
  802b5f:	01 d0                	add    %edx,%eax
  802b61:	c1 e0 03             	shl    $0x3,%eax
  802b64:	01 c8                	add    %ecx,%eax
  802b66:	8a 40 04             	mov    0x4(%eax),%al
  802b69:	84 c0                	test   %al,%al
  802b6b:	75 46                	jne    802bb3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802b6d:	a1 20 40 80 00       	mov    0x804020,%eax
  802b72:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b78:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b7b:	89 d0                	mov    %edx,%eax
  802b7d:	01 c0                	add    %eax,%eax
  802b7f:	01 d0                	add    %edx,%eax
  802b81:	c1 e0 03             	shl    $0x3,%eax
  802b84:	01 c8                	add    %ecx,%eax
  802b86:	8b 00                	mov    (%eax),%eax
  802b88:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802b8b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b8e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802b93:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b98:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	01 c8                	add    %ecx,%eax
  802ba4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802ba6:	39 c2                	cmp    %eax,%edx
  802ba8:	75 09                	jne    802bb3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802baa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802bb1:	eb 15                	jmp    802bc8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bb3:	ff 45 e8             	incl   -0x18(%ebp)
  802bb6:	a1 20 40 80 00       	mov    0x804020,%eax
  802bbb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802bc1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802bc4:	39 c2                	cmp    %eax,%edx
  802bc6:	77 85                	ja     802b4d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802bc8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802bcc:	75 14                	jne    802be2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802bce:	83 ec 04             	sub    $0x4,%esp
  802bd1:	68 50 38 80 00       	push   $0x803850
  802bd6:	6a 3a                	push   $0x3a
  802bd8:	68 44 38 80 00       	push   $0x803844
  802bdd:	e8 88 fe ff ff       	call   802a6a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802be2:	ff 45 f0             	incl   -0x10(%ebp)
  802be5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802beb:	0f 8c 2f ff ff ff    	jl     802b20 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802bf1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bf8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802bff:	eb 26                	jmp    802c27 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c01:	a1 20 40 80 00       	mov    0x804020,%eax
  802c06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c0c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c0f:	89 d0                	mov    %edx,%eax
  802c11:	01 c0                	add    %eax,%eax
  802c13:	01 d0                	add    %edx,%eax
  802c15:	c1 e0 03             	shl    $0x3,%eax
  802c18:	01 c8                	add    %ecx,%eax
  802c1a:	8a 40 04             	mov    0x4(%eax),%al
  802c1d:	3c 01                	cmp    $0x1,%al
  802c1f:	75 03                	jne    802c24 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c21:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c24:	ff 45 e0             	incl   -0x20(%ebp)
  802c27:	a1 20 40 80 00       	mov    0x804020,%eax
  802c2c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c35:	39 c2                	cmp    %eax,%edx
  802c37:	77 c8                	ja     802c01 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802c39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c3c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802c3f:	74 14                	je     802c55 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802c41:	83 ec 04             	sub    $0x4,%esp
  802c44:	68 a4 38 80 00       	push   $0x8038a4
  802c49:	6a 44                	push   $0x44
  802c4b:	68 44 38 80 00       	push   $0x803844
  802c50:	e8 15 fe ff ff       	call   802a6a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802c55:	90                   	nop
  802c56:	c9                   	leave  
  802c57:	c3                   	ret    

00802c58 <__udivdi3>:
  802c58:	55                   	push   %ebp
  802c59:	57                   	push   %edi
  802c5a:	56                   	push   %esi
  802c5b:	53                   	push   %ebx
  802c5c:	83 ec 1c             	sub    $0x1c,%esp
  802c5f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802c63:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802c67:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c6b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802c6f:	89 ca                	mov    %ecx,%edx
  802c71:	89 f8                	mov    %edi,%eax
  802c73:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802c77:	85 f6                	test   %esi,%esi
  802c79:	75 2d                	jne    802ca8 <__udivdi3+0x50>
  802c7b:	39 cf                	cmp    %ecx,%edi
  802c7d:	77 65                	ja     802ce4 <__udivdi3+0x8c>
  802c7f:	89 fd                	mov    %edi,%ebp
  802c81:	85 ff                	test   %edi,%edi
  802c83:	75 0b                	jne    802c90 <__udivdi3+0x38>
  802c85:	b8 01 00 00 00       	mov    $0x1,%eax
  802c8a:	31 d2                	xor    %edx,%edx
  802c8c:	f7 f7                	div    %edi
  802c8e:	89 c5                	mov    %eax,%ebp
  802c90:	31 d2                	xor    %edx,%edx
  802c92:	89 c8                	mov    %ecx,%eax
  802c94:	f7 f5                	div    %ebp
  802c96:	89 c1                	mov    %eax,%ecx
  802c98:	89 d8                	mov    %ebx,%eax
  802c9a:	f7 f5                	div    %ebp
  802c9c:	89 cf                	mov    %ecx,%edi
  802c9e:	89 fa                	mov    %edi,%edx
  802ca0:	83 c4 1c             	add    $0x1c,%esp
  802ca3:	5b                   	pop    %ebx
  802ca4:	5e                   	pop    %esi
  802ca5:	5f                   	pop    %edi
  802ca6:	5d                   	pop    %ebp
  802ca7:	c3                   	ret    
  802ca8:	39 ce                	cmp    %ecx,%esi
  802caa:	77 28                	ja     802cd4 <__udivdi3+0x7c>
  802cac:	0f bd fe             	bsr    %esi,%edi
  802caf:	83 f7 1f             	xor    $0x1f,%edi
  802cb2:	75 40                	jne    802cf4 <__udivdi3+0x9c>
  802cb4:	39 ce                	cmp    %ecx,%esi
  802cb6:	72 0a                	jb     802cc2 <__udivdi3+0x6a>
  802cb8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802cbc:	0f 87 9e 00 00 00    	ja     802d60 <__udivdi3+0x108>
  802cc2:	b8 01 00 00 00       	mov    $0x1,%eax
  802cc7:	89 fa                	mov    %edi,%edx
  802cc9:	83 c4 1c             	add    $0x1c,%esp
  802ccc:	5b                   	pop    %ebx
  802ccd:	5e                   	pop    %esi
  802cce:	5f                   	pop    %edi
  802ccf:	5d                   	pop    %ebp
  802cd0:	c3                   	ret    
  802cd1:	8d 76 00             	lea    0x0(%esi),%esi
  802cd4:	31 ff                	xor    %edi,%edi
  802cd6:	31 c0                	xor    %eax,%eax
  802cd8:	89 fa                	mov    %edi,%edx
  802cda:	83 c4 1c             	add    $0x1c,%esp
  802cdd:	5b                   	pop    %ebx
  802cde:	5e                   	pop    %esi
  802cdf:	5f                   	pop    %edi
  802ce0:	5d                   	pop    %ebp
  802ce1:	c3                   	ret    
  802ce2:	66 90                	xchg   %ax,%ax
  802ce4:	89 d8                	mov    %ebx,%eax
  802ce6:	f7 f7                	div    %edi
  802ce8:	31 ff                	xor    %edi,%edi
  802cea:	89 fa                	mov    %edi,%edx
  802cec:	83 c4 1c             	add    $0x1c,%esp
  802cef:	5b                   	pop    %ebx
  802cf0:	5e                   	pop    %esi
  802cf1:	5f                   	pop    %edi
  802cf2:	5d                   	pop    %ebp
  802cf3:	c3                   	ret    
  802cf4:	bd 20 00 00 00       	mov    $0x20,%ebp
  802cf9:	89 eb                	mov    %ebp,%ebx
  802cfb:	29 fb                	sub    %edi,%ebx
  802cfd:	89 f9                	mov    %edi,%ecx
  802cff:	d3 e6                	shl    %cl,%esi
  802d01:	89 c5                	mov    %eax,%ebp
  802d03:	88 d9                	mov    %bl,%cl
  802d05:	d3 ed                	shr    %cl,%ebp
  802d07:	89 e9                	mov    %ebp,%ecx
  802d09:	09 f1                	or     %esi,%ecx
  802d0b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d0f:	89 f9                	mov    %edi,%ecx
  802d11:	d3 e0                	shl    %cl,%eax
  802d13:	89 c5                	mov    %eax,%ebp
  802d15:	89 d6                	mov    %edx,%esi
  802d17:	88 d9                	mov    %bl,%cl
  802d19:	d3 ee                	shr    %cl,%esi
  802d1b:	89 f9                	mov    %edi,%ecx
  802d1d:	d3 e2                	shl    %cl,%edx
  802d1f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d23:	88 d9                	mov    %bl,%cl
  802d25:	d3 e8                	shr    %cl,%eax
  802d27:	09 c2                	or     %eax,%edx
  802d29:	89 d0                	mov    %edx,%eax
  802d2b:	89 f2                	mov    %esi,%edx
  802d2d:	f7 74 24 0c          	divl   0xc(%esp)
  802d31:	89 d6                	mov    %edx,%esi
  802d33:	89 c3                	mov    %eax,%ebx
  802d35:	f7 e5                	mul    %ebp
  802d37:	39 d6                	cmp    %edx,%esi
  802d39:	72 19                	jb     802d54 <__udivdi3+0xfc>
  802d3b:	74 0b                	je     802d48 <__udivdi3+0xf0>
  802d3d:	89 d8                	mov    %ebx,%eax
  802d3f:	31 ff                	xor    %edi,%edi
  802d41:	e9 58 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d46:	66 90                	xchg   %ax,%ax
  802d48:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d4c:	89 f9                	mov    %edi,%ecx
  802d4e:	d3 e2                	shl    %cl,%edx
  802d50:	39 c2                	cmp    %eax,%edx
  802d52:	73 e9                	jae    802d3d <__udivdi3+0xe5>
  802d54:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d57:	31 ff                	xor    %edi,%edi
  802d59:	e9 40 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d5e:	66 90                	xchg   %ax,%ax
  802d60:	31 c0                	xor    %eax,%eax
  802d62:	e9 37 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d67:	90                   	nop

00802d68 <__umoddi3>:
  802d68:	55                   	push   %ebp
  802d69:	57                   	push   %edi
  802d6a:	56                   	push   %esi
  802d6b:	53                   	push   %ebx
  802d6c:	83 ec 1c             	sub    $0x1c,%esp
  802d6f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802d73:	8b 74 24 34          	mov    0x34(%esp),%esi
  802d77:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d7b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d7f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d83:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d87:	89 f3                	mov    %esi,%ebx
  802d89:	89 fa                	mov    %edi,%edx
  802d8b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d8f:	89 34 24             	mov    %esi,(%esp)
  802d92:	85 c0                	test   %eax,%eax
  802d94:	75 1a                	jne    802db0 <__umoddi3+0x48>
  802d96:	39 f7                	cmp    %esi,%edi
  802d98:	0f 86 a2 00 00 00    	jbe    802e40 <__umoddi3+0xd8>
  802d9e:	89 c8                	mov    %ecx,%eax
  802da0:	89 f2                	mov    %esi,%edx
  802da2:	f7 f7                	div    %edi
  802da4:	89 d0                	mov    %edx,%eax
  802da6:	31 d2                	xor    %edx,%edx
  802da8:	83 c4 1c             	add    $0x1c,%esp
  802dab:	5b                   	pop    %ebx
  802dac:	5e                   	pop    %esi
  802dad:	5f                   	pop    %edi
  802dae:	5d                   	pop    %ebp
  802daf:	c3                   	ret    
  802db0:	39 f0                	cmp    %esi,%eax
  802db2:	0f 87 ac 00 00 00    	ja     802e64 <__umoddi3+0xfc>
  802db8:	0f bd e8             	bsr    %eax,%ebp
  802dbb:	83 f5 1f             	xor    $0x1f,%ebp
  802dbe:	0f 84 ac 00 00 00    	je     802e70 <__umoddi3+0x108>
  802dc4:	bf 20 00 00 00       	mov    $0x20,%edi
  802dc9:	29 ef                	sub    %ebp,%edi
  802dcb:	89 fe                	mov    %edi,%esi
  802dcd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802dd1:	89 e9                	mov    %ebp,%ecx
  802dd3:	d3 e0                	shl    %cl,%eax
  802dd5:	89 d7                	mov    %edx,%edi
  802dd7:	89 f1                	mov    %esi,%ecx
  802dd9:	d3 ef                	shr    %cl,%edi
  802ddb:	09 c7                	or     %eax,%edi
  802ddd:	89 e9                	mov    %ebp,%ecx
  802ddf:	d3 e2                	shl    %cl,%edx
  802de1:	89 14 24             	mov    %edx,(%esp)
  802de4:	89 d8                	mov    %ebx,%eax
  802de6:	d3 e0                	shl    %cl,%eax
  802de8:	89 c2                	mov    %eax,%edx
  802dea:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dee:	d3 e0                	shl    %cl,%eax
  802df0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802df4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802df8:	89 f1                	mov    %esi,%ecx
  802dfa:	d3 e8                	shr    %cl,%eax
  802dfc:	09 d0                	or     %edx,%eax
  802dfe:	d3 eb                	shr    %cl,%ebx
  802e00:	89 da                	mov    %ebx,%edx
  802e02:	f7 f7                	div    %edi
  802e04:	89 d3                	mov    %edx,%ebx
  802e06:	f7 24 24             	mull   (%esp)
  802e09:	89 c6                	mov    %eax,%esi
  802e0b:	89 d1                	mov    %edx,%ecx
  802e0d:	39 d3                	cmp    %edx,%ebx
  802e0f:	0f 82 87 00 00 00    	jb     802e9c <__umoddi3+0x134>
  802e15:	0f 84 91 00 00 00    	je     802eac <__umoddi3+0x144>
  802e1b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e1f:	29 f2                	sub    %esi,%edx
  802e21:	19 cb                	sbb    %ecx,%ebx
  802e23:	89 d8                	mov    %ebx,%eax
  802e25:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e29:	d3 e0                	shl    %cl,%eax
  802e2b:	89 e9                	mov    %ebp,%ecx
  802e2d:	d3 ea                	shr    %cl,%edx
  802e2f:	09 d0                	or     %edx,%eax
  802e31:	89 e9                	mov    %ebp,%ecx
  802e33:	d3 eb                	shr    %cl,%ebx
  802e35:	89 da                	mov    %ebx,%edx
  802e37:	83 c4 1c             	add    $0x1c,%esp
  802e3a:	5b                   	pop    %ebx
  802e3b:	5e                   	pop    %esi
  802e3c:	5f                   	pop    %edi
  802e3d:	5d                   	pop    %ebp
  802e3e:	c3                   	ret    
  802e3f:	90                   	nop
  802e40:	89 fd                	mov    %edi,%ebp
  802e42:	85 ff                	test   %edi,%edi
  802e44:	75 0b                	jne    802e51 <__umoddi3+0xe9>
  802e46:	b8 01 00 00 00       	mov    $0x1,%eax
  802e4b:	31 d2                	xor    %edx,%edx
  802e4d:	f7 f7                	div    %edi
  802e4f:	89 c5                	mov    %eax,%ebp
  802e51:	89 f0                	mov    %esi,%eax
  802e53:	31 d2                	xor    %edx,%edx
  802e55:	f7 f5                	div    %ebp
  802e57:	89 c8                	mov    %ecx,%eax
  802e59:	f7 f5                	div    %ebp
  802e5b:	89 d0                	mov    %edx,%eax
  802e5d:	e9 44 ff ff ff       	jmp    802da6 <__umoddi3+0x3e>
  802e62:	66 90                	xchg   %ax,%ax
  802e64:	89 c8                	mov    %ecx,%eax
  802e66:	89 f2                	mov    %esi,%edx
  802e68:	83 c4 1c             	add    $0x1c,%esp
  802e6b:	5b                   	pop    %ebx
  802e6c:	5e                   	pop    %esi
  802e6d:	5f                   	pop    %edi
  802e6e:	5d                   	pop    %ebp
  802e6f:	c3                   	ret    
  802e70:	3b 04 24             	cmp    (%esp),%eax
  802e73:	72 06                	jb     802e7b <__umoddi3+0x113>
  802e75:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e79:	77 0f                	ja     802e8a <__umoddi3+0x122>
  802e7b:	89 f2                	mov    %esi,%edx
  802e7d:	29 f9                	sub    %edi,%ecx
  802e7f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e83:	89 14 24             	mov    %edx,(%esp)
  802e86:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e8a:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e8e:	8b 14 24             	mov    (%esp),%edx
  802e91:	83 c4 1c             	add    $0x1c,%esp
  802e94:	5b                   	pop    %ebx
  802e95:	5e                   	pop    %esi
  802e96:	5f                   	pop    %edi
  802e97:	5d                   	pop    %ebp
  802e98:	c3                   	ret    
  802e99:	8d 76 00             	lea    0x0(%esi),%esi
  802e9c:	2b 04 24             	sub    (%esp),%eax
  802e9f:	19 fa                	sbb    %edi,%edx
  802ea1:	89 d1                	mov    %edx,%ecx
  802ea3:	89 c6                	mov    %eax,%esi
  802ea5:	e9 71 ff ff ff       	jmp    802e1b <__umoddi3+0xb3>
  802eaa:	66 90                	xchg   %ax,%ax
  802eac:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802eb0:	72 ea                	jb     802e9c <__umoddi3+0x134>
  802eb2:	89 d9                	mov    %ebx,%ecx
  802eb4:	e9 62 ff ff ff       	jmp    802e1b <__umoddi3+0xb3>
