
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
  800045:	68 c0 2f 80 00       	push   $0x802fc0
  80004a:	e8 58 1b 00 00       	call   801ba7 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 1f 1d 00 00       	call   801d82 <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 c4 2f 80 00       	push   $0x802fc4
  80006b:	e8 e5 05 00 00       	call   800655 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 01 30 80 00       	push   $0x803001
  80007b:	e8 d5 05 00 00       	call   800655 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 0f 30 80 00       	push   $0x80300f
  80008b:	e8 c5 05 00 00       	call   800655 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 20 30 80 00       	push   $0x803020
  80009b:	e8 b5 05 00 00       	call   800655 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 2f 30 80 00       	push   $0x80302f
  8000ab:	e8 a5 05 00 00       	call   800655 <cprintf>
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
  8000d8:	e8 bf 1c 00 00       	call   801d9c <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 49 30 80 00       	push   $0x803049
  8000e9:	e8 b9 1a 00 00       	call   801ba7 <smalloc>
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
  80012f:	68 52 30 80 00       	push   $0x803052
  800134:	50                   	push   %eax
  800135:	e8 f8 28 00 00       	call   802a32 <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 54 30 80 00       	push   $0x803054
  80014a:	50                   	push   %eax
  80014b:	e8 e2 28 00 00       	call   802a32 <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 5d 30 80 00       	push   $0x80305d
  800160:	50                   	push   %eax
  800161:	e8 cc 28 00 00       	call   802a32 <create_semaphore>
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
  80017c:	68 52 30 80 00       	push   $0x803052
  800181:	e8 21 1a 00 00       	call   801ba7 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 52 30 80 00       	push   $0x803052
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 07 29 00 00       	call   802aa5 <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 5d 30 80 00       	push   $0x80305d
  8001ad:	e8 f5 19 00 00       	call   801ba7 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 5d 30 80 00       	push   $0x80305d
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 db 28 00 00       	call   802aa5 <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 70 30 80 00       	push   $0x803070
  8001d9:	e8 c9 19 00 00       	call   801ba7 <smalloc>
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
  800211:	68 7e 30 80 00       	push   $0x80307e
  800216:	e8 71 1d 00 00       	call   801f8c <sys_create_env>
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
  800245:	68 88 30 80 00       	push   $0x803088
  80024a:	e8 3d 1d 00 00       	call   801f8c <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 4a 1d 00 00       	call   801faa <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 3c 1d 00 00       	call   801faa <sys_run_env>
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
  800281:	e8 e0 27 00 00       	call   802a66 <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 d2 27 00 00       	call   802a66 <wait_semaphore>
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
  8002c2:	68 92 30 80 00       	push   $0x803092
  8002c7:	e8 fb 03 00 00       	call   8006c7 <atomic_cprintf>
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
  8002e6:	e8 df 1b 00 00       	call   801eca <sys_cputc>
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
  8002f7:	e8 6d 1a 00 00       	call   801d69 <sys_cgetc>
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
  800320:	e8 d5 1c 00 00       	call   801ffa <sys_getenvindex>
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
  800385:	0f 84 b8 01 00 00    	je     800543 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80038b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800391:	bb e8 31 80 00       	mov    $0x8031e8,%ebx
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
  8003c9:	e8 2c 1e 00 00       	call   8021fa <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 ac 19 00 00       	call   801d82 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 c4 30 80 00       	push   $0x8030c4
  8003de:	e8 72 02 00 00       	call   800655 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 26 1e 00 00       	call   802218 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb 4c 32 80 00       	mov    $0x80324c,%ebx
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
  800428:	e8 cd 1d 00 00       	call   8021fa <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 ec 30 80 00       	push   $0x8030ec
  80043b:	e8 15 02 00 00       	call   800655 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	eb 59                	jmp    80049e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800450:	a1 20 40 80 00       	mov    0x804020,%eax
  800455:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	52                   	push   %edx
  80045f:	50                   	push   %eax
  800460:	68 10 31 80 00       	push   $0x803110
  800465:	e8 eb 01 00 00       	call   800655 <cprintf>
  80046a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046d:	a1 20 40 80 00       	mov    0x804020,%eax
  800472:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800478:	a1 20 40 80 00       	mov    0x804020,%eax
  80047d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800483:	a1 20 40 80 00       	mov    0x804020,%eax
  800488:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80048e:	51                   	push   %ecx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	68 38 31 80 00       	push   $0x803138
  800496:	e8 ba 01 00 00       	call   800655 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 90 31 80 00       	push   $0x803190
  8004b2:	e8 9e 01 00 00       	call   800655 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 a4 31 80 00       	push   $0x8031a4
  8004c2:	e8 8e 01 00 00       	call   800655 <cprintf>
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
  8004ec:	68 bb 31 80 00       	push   $0x8031bb
  8004f1:	e8 5f 01 00 00       	call   800655 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f9:	ff 45 e4             	incl   -0x1c(%ebp)
  8004fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800500:	7e d1                	jle    8004d3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800502:	83 ec 0c             	sub    $0xc,%esp
  800505:	68 ca 31 80 00       	push   $0x8031ca
  80050a:	e8 46 01 00 00       	call   800655 <cprintf>
  80050f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800512:	a1 20 40 80 00       	mov    0x804020,%eax
  800517:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80051d:	83 ec 08             	sub    $0x8,%esp
  800520:	50                   	push   %eax
  800521:	68 ce 31 80 00       	push   $0x8031ce
  800526:	e8 2a 01 00 00       	call   800655 <cprintf>
  80052b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80052e:	83 ec 0c             	sub    $0xc,%esp
  800531:	68 c4 30 80 00       	push   $0x8030c4
  800536:	e8 1a 01 00 00       	call   800655 <cprintf>
  80053b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80053e:	e8 59 18 00 00       	call   801d9c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800543:	e8 1f 00 00 00       	call   800567 <exit>
}
  800548:	90                   	nop
  800549:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80054c:	5b                   	pop    %ebx
  80054d:	5e                   	pop    %esi
  80054e:	5f                   	pop    %edi
  80054f:	5d                   	pop    %ebp
  800550:	c3                   	ret    

00800551 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800551:	55                   	push   %ebp
  800552:	89 e5                	mov    %esp,%ebp
  800554:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800557:	83 ec 0c             	sub    $0xc,%esp
  80055a:	6a 00                	push   $0x0
  80055c:	e8 65 1a 00 00       	call   801fc6 <sys_destroy_env>
  800561:	83 c4 10             	add    $0x10,%esp
}
  800564:	90                   	nop
  800565:	c9                   	leave  
  800566:	c3                   	ret    

00800567 <exit>:

void
exit(void)
{
  800567:	55                   	push   %ebp
  800568:	89 e5                	mov    %esp,%ebp
  80056a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80056d:	e8 ba 1a 00 00       	call   80202c <sys_exit_env>
}
  800572:	90                   	nop
  800573:	c9                   	leave  
  800574:	c3                   	ret    

00800575 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
  800578:	53                   	push   %ebx
  800579:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80057c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	8d 48 01             	lea    0x1(%eax),%ecx
  800584:	8b 55 0c             	mov    0xc(%ebp),%edx
  800587:	89 0a                	mov    %ecx,(%edx)
  800589:	8b 55 08             	mov    0x8(%ebp),%edx
  80058c:	88 d1                	mov    %dl,%cl
  80058e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800591:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800595:	8b 45 0c             	mov    0xc(%ebp),%eax
  800598:	8b 00                	mov    (%eax),%eax
  80059a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80059f:	75 30                	jne    8005d1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005a1:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8005a7:	a0 40 40 80 00       	mov    0x804040,%al
  8005ac:	0f b6 c0             	movzbl %al,%eax
  8005af:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005b2:	8b 09                	mov    (%ecx),%ecx
  8005b4:	89 cb                	mov    %ecx,%ebx
  8005b6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005b9:	83 c1 08             	add    $0x8,%ecx
  8005bc:	52                   	push   %edx
  8005bd:	50                   	push   %eax
  8005be:	53                   	push   %ebx
  8005bf:	51                   	push   %ecx
  8005c0:	e8 79 17 00 00       	call   801d3e <sys_cputs>
  8005c5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d4:	8b 40 04             	mov    0x4(%eax),%eax
  8005d7:	8d 50 01             	lea    0x1(%eax),%edx
  8005da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dd:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005e0:	90                   	nop
  8005e1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005e4:	c9                   	leave  
  8005e5:	c3                   	ret    

008005e6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005e6:	55                   	push   %ebp
  8005e7:	89 e5                	mov    %esp,%ebp
  8005e9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005ef:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005f6:	00 00 00 
	b.cnt = 0;
  8005f9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800600:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800603:	ff 75 0c             	pushl  0xc(%ebp)
  800606:	ff 75 08             	pushl  0x8(%ebp)
  800609:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80060f:	50                   	push   %eax
  800610:	68 75 05 80 00       	push   $0x800575
  800615:	e8 5a 02 00 00       	call   800874 <vprintfmt>
  80061a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80061d:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800623:	a0 40 40 80 00       	mov    0x804040,%al
  800628:	0f b6 c0             	movzbl %al,%eax
  80062b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800631:	52                   	push   %edx
  800632:	50                   	push   %eax
  800633:	51                   	push   %ecx
  800634:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80063a:	83 c0 08             	add    $0x8,%eax
  80063d:	50                   	push   %eax
  80063e:	e8 fb 16 00 00       	call   801d3e <sys_cputs>
  800643:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800646:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80064d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800653:	c9                   	leave  
  800654:	c3                   	ret    

00800655 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800655:	55                   	push   %ebp
  800656:	89 e5                	mov    %esp,%ebp
  800658:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80065b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800662:	8d 45 0c             	lea    0xc(%ebp),%eax
  800665:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800668:	8b 45 08             	mov    0x8(%ebp),%eax
  80066b:	83 ec 08             	sub    $0x8,%esp
  80066e:	ff 75 f4             	pushl  -0xc(%ebp)
  800671:	50                   	push   %eax
  800672:	e8 6f ff ff ff       	call   8005e6 <vcprintf>
  800677:	83 c4 10             	add    $0x10,%esp
  80067a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80067d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800680:	c9                   	leave  
  800681:	c3                   	ret    

00800682 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800682:	55                   	push   %ebp
  800683:	89 e5                	mov    %esp,%ebp
  800685:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800688:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80068f:	8b 45 08             	mov    0x8(%ebp),%eax
  800692:	c1 e0 08             	shl    $0x8,%eax
  800695:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  80069a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80069d:	83 c0 04             	add    $0x4,%eax
  8006a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a6:	83 ec 08             	sub    $0x8,%esp
  8006a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ac:	50                   	push   %eax
  8006ad:	e8 34 ff ff ff       	call   8005e6 <vcprintf>
  8006b2:	83 c4 10             	add    $0x10,%esp
  8006b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006b8:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  8006bf:	07 00 00 

	return cnt;
  8006c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c5:	c9                   	leave  
  8006c6:	c3                   	ret    

008006c7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006c7:	55                   	push   %ebp
  8006c8:	89 e5                	mov    %esp,%ebp
  8006ca:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006cd:	e8 b0 16 00 00       	call   801d82 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006d2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	83 ec 08             	sub    $0x8,%esp
  8006de:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e1:	50                   	push   %eax
  8006e2:	e8 ff fe ff ff       	call   8005e6 <vcprintf>
  8006e7:	83 c4 10             	add    $0x10,%esp
  8006ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006ed:	e8 aa 16 00 00       	call   801d9c <sys_unlock_cons>
	return cnt;
  8006f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f5:	c9                   	leave  
  8006f6:	c3                   	ret    

008006f7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006f7:	55                   	push   %ebp
  8006f8:	89 e5                	mov    %esp,%ebp
  8006fa:	53                   	push   %ebx
  8006fb:	83 ec 14             	sub    $0x14,%esp
  8006fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800701:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800704:	8b 45 14             	mov    0x14(%ebp),%eax
  800707:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80070a:	8b 45 18             	mov    0x18(%ebp),%eax
  80070d:	ba 00 00 00 00       	mov    $0x0,%edx
  800712:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800715:	77 55                	ja     80076c <printnum+0x75>
  800717:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80071a:	72 05                	jb     800721 <printnum+0x2a>
  80071c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80071f:	77 4b                	ja     80076c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800721:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800724:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800727:	8b 45 18             	mov    0x18(%ebp),%eax
  80072a:	ba 00 00 00 00       	mov    $0x0,%edx
  80072f:	52                   	push   %edx
  800730:	50                   	push   %eax
  800731:	ff 75 f4             	pushl  -0xc(%ebp)
  800734:	ff 75 f0             	pushl  -0x10(%ebp)
  800737:	e8 14 26 00 00       	call   802d50 <__udivdi3>
  80073c:	83 c4 10             	add    $0x10,%esp
  80073f:	83 ec 04             	sub    $0x4,%esp
  800742:	ff 75 20             	pushl  0x20(%ebp)
  800745:	53                   	push   %ebx
  800746:	ff 75 18             	pushl  0x18(%ebp)
  800749:	52                   	push   %edx
  80074a:	50                   	push   %eax
  80074b:	ff 75 0c             	pushl  0xc(%ebp)
  80074e:	ff 75 08             	pushl  0x8(%ebp)
  800751:	e8 a1 ff ff ff       	call   8006f7 <printnum>
  800756:	83 c4 20             	add    $0x20,%esp
  800759:	eb 1a                	jmp    800775 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80075b:	83 ec 08             	sub    $0x8,%esp
  80075e:	ff 75 0c             	pushl  0xc(%ebp)
  800761:	ff 75 20             	pushl  0x20(%ebp)
  800764:	8b 45 08             	mov    0x8(%ebp),%eax
  800767:	ff d0                	call   *%eax
  800769:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80076c:	ff 4d 1c             	decl   0x1c(%ebp)
  80076f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800773:	7f e6                	jg     80075b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800775:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800778:	bb 00 00 00 00       	mov    $0x0,%ebx
  80077d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800780:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800783:	53                   	push   %ebx
  800784:	51                   	push   %ecx
  800785:	52                   	push   %edx
  800786:	50                   	push   %eax
  800787:	e8 d4 26 00 00       	call   802e60 <__umoddi3>
  80078c:	83 c4 10             	add    $0x10,%esp
  80078f:	05 d4 34 80 00       	add    $0x8034d4,%eax
  800794:	8a 00                	mov    (%eax),%al
  800796:	0f be c0             	movsbl %al,%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	ff 75 0c             	pushl  0xc(%ebp)
  80079f:	50                   	push   %eax
  8007a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a3:	ff d0                	call   *%eax
  8007a5:	83 c4 10             	add    $0x10,%esp
}
  8007a8:	90                   	nop
  8007a9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ac:	c9                   	leave  
  8007ad:	c3                   	ret    

008007ae <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007ae:	55                   	push   %ebp
  8007af:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007b5:	7e 1c                	jle    8007d3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ba:	8b 00                	mov    (%eax),%eax
  8007bc:	8d 50 08             	lea    0x8(%eax),%edx
  8007bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c2:	89 10                	mov    %edx,(%eax)
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	8b 00                	mov    (%eax),%eax
  8007c9:	83 e8 08             	sub    $0x8,%eax
  8007cc:	8b 50 04             	mov    0x4(%eax),%edx
  8007cf:	8b 00                	mov    (%eax),%eax
  8007d1:	eb 40                	jmp    800813 <getuint+0x65>
	else if (lflag)
  8007d3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007d7:	74 1e                	je     8007f7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dc:	8b 00                	mov    (%eax),%eax
  8007de:	8d 50 04             	lea    0x4(%eax),%edx
  8007e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e4:	89 10                	mov    %edx,(%eax)
  8007e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e9:	8b 00                	mov    (%eax),%eax
  8007eb:	83 e8 04             	sub    $0x4,%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f5:	eb 1c                	jmp    800813 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	8b 00                	mov    (%eax),%eax
  8007fc:	8d 50 04             	lea    0x4(%eax),%edx
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	89 10                	mov    %edx,(%eax)
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	83 e8 04             	sub    $0x4,%eax
  80080c:	8b 00                	mov    (%eax),%eax
  80080e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800813:	5d                   	pop    %ebp
  800814:	c3                   	ret    

00800815 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800815:	55                   	push   %ebp
  800816:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800818:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80081c:	7e 1c                	jle    80083a <getint+0x25>
		return va_arg(*ap, long long);
  80081e:	8b 45 08             	mov    0x8(%ebp),%eax
  800821:	8b 00                	mov    (%eax),%eax
  800823:	8d 50 08             	lea    0x8(%eax),%edx
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	89 10                	mov    %edx,(%eax)
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	83 e8 08             	sub    $0x8,%eax
  800833:	8b 50 04             	mov    0x4(%eax),%edx
  800836:	8b 00                	mov    (%eax),%eax
  800838:	eb 38                	jmp    800872 <getint+0x5d>
	else if (lflag)
  80083a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80083e:	74 1a                	je     80085a <getint+0x45>
		return va_arg(*ap, long);
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	8b 00                	mov    (%eax),%eax
  800845:	8d 50 04             	lea    0x4(%eax),%edx
  800848:	8b 45 08             	mov    0x8(%ebp),%eax
  80084b:	89 10                	mov    %edx,(%eax)
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	8b 00                	mov    (%eax),%eax
  800852:	83 e8 04             	sub    $0x4,%eax
  800855:	8b 00                	mov    (%eax),%eax
  800857:	99                   	cltd   
  800858:	eb 18                	jmp    800872 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8d 50 04             	lea    0x4(%eax),%edx
  800862:	8b 45 08             	mov    0x8(%ebp),%eax
  800865:	89 10                	mov    %edx,(%eax)
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	83 e8 04             	sub    $0x4,%eax
  80086f:	8b 00                	mov    (%eax),%eax
  800871:	99                   	cltd   
}
  800872:	5d                   	pop    %ebp
  800873:	c3                   	ret    

00800874 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800874:	55                   	push   %ebp
  800875:	89 e5                	mov    %esp,%ebp
  800877:	56                   	push   %esi
  800878:	53                   	push   %ebx
  800879:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80087c:	eb 17                	jmp    800895 <vprintfmt+0x21>
			if (ch == '\0')
  80087e:	85 db                	test   %ebx,%ebx
  800880:	0f 84 c1 03 00 00    	je     800c47 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800886:	83 ec 08             	sub    $0x8,%esp
  800889:	ff 75 0c             	pushl  0xc(%ebp)
  80088c:	53                   	push   %ebx
  80088d:	8b 45 08             	mov    0x8(%ebp),%eax
  800890:	ff d0                	call   *%eax
  800892:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800895:	8b 45 10             	mov    0x10(%ebp),%eax
  800898:	8d 50 01             	lea    0x1(%eax),%edx
  80089b:	89 55 10             	mov    %edx,0x10(%ebp)
  80089e:	8a 00                	mov    (%eax),%al
  8008a0:	0f b6 d8             	movzbl %al,%ebx
  8008a3:	83 fb 25             	cmp    $0x25,%ebx
  8008a6:	75 d6                	jne    80087e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008a8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008ac:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008b3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008ba:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008c1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cb:	8d 50 01             	lea    0x1(%eax),%edx
  8008ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8008d1:	8a 00                	mov    (%eax),%al
  8008d3:	0f b6 d8             	movzbl %al,%ebx
  8008d6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008d9:	83 f8 5b             	cmp    $0x5b,%eax
  8008dc:	0f 87 3d 03 00 00    	ja     800c1f <vprintfmt+0x3ab>
  8008e2:	8b 04 85 f8 34 80 00 	mov    0x8034f8(,%eax,4),%eax
  8008e9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008eb:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008ef:	eb d7                	jmp    8008c8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008f1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008f5:	eb d1                	jmp    8008c8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008f7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008fe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800901:	89 d0                	mov    %edx,%eax
  800903:	c1 e0 02             	shl    $0x2,%eax
  800906:	01 d0                	add    %edx,%eax
  800908:	01 c0                	add    %eax,%eax
  80090a:	01 d8                	add    %ebx,%eax
  80090c:	83 e8 30             	sub    $0x30,%eax
  80090f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800912:	8b 45 10             	mov    0x10(%ebp),%eax
  800915:	8a 00                	mov    (%eax),%al
  800917:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80091a:	83 fb 2f             	cmp    $0x2f,%ebx
  80091d:	7e 3e                	jle    80095d <vprintfmt+0xe9>
  80091f:	83 fb 39             	cmp    $0x39,%ebx
  800922:	7f 39                	jg     80095d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800924:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800927:	eb d5                	jmp    8008fe <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800929:	8b 45 14             	mov    0x14(%ebp),%eax
  80092c:	83 c0 04             	add    $0x4,%eax
  80092f:	89 45 14             	mov    %eax,0x14(%ebp)
  800932:	8b 45 14             	mov    0x14(%ebp),%eax
  800935:	83 e8 04             	sub    $0x4,%eax
  800938:	8b 00                	mov    (%eax),%eax
  80093a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80093d:	eb 1f                	jmp    80095e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80093f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800943:	79 83                	jns    8008c8 <vprintfmt+0x54>
				width = 0;
  800945:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80094c:	e9 77 ff ff ff       	jmp    8008c8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800951:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800958:	e9 6b ff ff ff       	jmp    8008c8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80095d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80095e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800962:	0f 89 60 ff ff ff    	jns    8008c8 <vprintfmt+0x54>
				width = precision, precision = -1;
  800968:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80096b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80096e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800975:	e9 4e ff ff ff       	jmp    8008c8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80097a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80097d:	e9 46 ff ff ff       	jmp    8008c8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800982:	8b 45 14             	mov    0x14(%ebp),%eax
  800985:	83 c0 04             	add    $0x4,%eax
  800988:	89 45 14             	mov    %eax,0x14(%ebp)
  80098b:	8b 45 14             	mov    0x14(%ebp),%eax
  80098e:	83 e8 04             	sub    $0x4,%eax
  800991:	8b 00                	mov    (%eax),%eax
  800993:	83 ec 08             	sub    $0x8,%esp
  800996:	ff 75 0c             	pushl  0xc(%ebp)
  800999:	50                   	push   %eax
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	ff d0                	call   *%eax
  80099f:	83 c4 10             	add    $0x10,%esp
			break;
  8009a2:	e9 9b 02 00 00       	jmp    800c42 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009aa:	83 c0 04             	add    $0x4,%eax
  8009ad:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b3:	83 e8 04             	sub    $0x4,%eax
  8009b6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009b8:	85 db                	test   %ebx,%ebx
  8009ba:	79 02                	jns    8009be <vprintfmt+0x14a>
				err = -err;
  8009bc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009be:	83 fb 64             	cmp    $0x64,%ebx
  8009c1:	7f 0b                	jg     8009ce <vprintfmt+0x15a>
  8009c3:	8b 34 9d 40 33 80 00 	mov    0x803340(,%ebx,4),%esi
  8009ca:	85 f6                	test   %esi,%esi
  8009cc:	75 19                	jne    8009e7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009ce:	53                   	push   %ebx
  8009cf:	68 e5 34 80 00       	push   $0x8034e5
  8009d4:	ff 75 0c             	pushl  0xc(%ebp)
  8009d7:	ff 75 08             	pushl  0x8(%ebp)
  8009da:	e8 70 02 00 00       	call   800c4f <printfmt>
  8009df:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009e2:	e9 5b 02 00 00       	jmp    800c42 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009e7:	56                   	push   %esi
  8009e8:	68 ee 34 80 00       	push   $0x8034ee
  8009ed:	ff 75 0c             	pushl  0xc(%ebp)
  8009f0:	ff 75 08             	pushl  0x8(%ebp)
  8009f3:	e8 57 02 00 00       	call   800c4f <printfmt>
  8009f8:	83 c4 10             	add    $0x10,%esp
			break;
  8009fb:	e9 42 02 00 00       	jmp    800c42 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a00:	8b 45 14             	mov    0x14(%ebp),%eax
  800a03:	83 c0 04             	add    $0x4,%eax
  800a06:	89 45 14             	mov    %eax,0x14(%ebp)
  800a09:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0c:	83 e8 04             	sub    $0x4,%eax
  800a0f:	8b 30                	mov    (%eax),%esi
  800a11:	85 f6                	test   %esi,%esi
  800a13:	75 05                	jne    800a1a <vprintfmt+0x1a6>
				p = "(null)";
  800a15:	be f1 34 80 00       	mov    $0x8034f1,%esi
			if (width > 0 && padc != '-')
  800a1a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a1e:	7e 6d                	jle    800a8d <vprintfmt+0x219>
  800a20:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a24:	74 67                	je     800a8d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a29:	83 ec 08             	sub    $0x8,%esp
  800a2c:	50                   	push   %eax
  800a2d:	56                   	push   %esi
  800a2e:	e8 1e 03 00 00       	call   800d51 <strnlen>
  800a33:	83 c4 10             	add    $0x10,%esp
  800a36:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a39:	eb 16                	jmp    800a51 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a3b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a3f:	83 ec 08             	sub    $0x8,%esp
  800a42:	ff 75 0c             	pushl  0xc(%ebp)
  800a45:	50                   	push   %eax
  800a46:	8b 45 08             	mov    0x8(%ebp),%eax
  800a49:	ff d0                	call   *%eax
  800a4b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a4e:	ff 4d e4             	decl   -0x1c(%ebp)
  800a51:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a55:	7f e4                	jg     800a3b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a57:	eb 34                	jmp    800a8d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a59:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a5d:	74 1c                	je     800a7b <vprintfmt+0x207>
  800a5f:	83 fb 1f             	cmp    $0x1f,%ebx
  800a62:	7e 05                	jle    800a69 <vprintfmt+0x1f5>
  800a64:	83 fb 7e             	cmp    $0x7e,%ebx
  800a67:	7e 12                	jle    800a7b <vprintfmt+0x207>
					putch('?', putdat);
  800a69:	83 ec 08             	sub    $0x8,%esp
  800a6c:	ff 75 0c             	pushl  0xc(%ebp)
  800a6f:	6a 3f                	push   $0x3f
  800a71:	8b 45 08             	mov    0x8(%ebp),%eax
  800a74:	ff d0                	call   *%eax
  800a76:	83 c4 10             	add    $0x10,%esp
  800a79:	eb 0f                	jmp    800a8a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a7b:	83 ec 08             	sub    $0x8,%esp
  800a7e:	ff 75 0c             	pushl  0xc(%ebp)
  800a81:	53                   	push   %ebx
  800a82:	8b 45 08             	mov    0x8(%ebp),%eax
  800a85:	ff d0                	call   *%eax
  800a87:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a8a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a8d:	89 f0                	mov    %esi,%eax
  800a8f:	8d 70 01             	lea    0x1(%eax),%esi
  800a92:	8a 00                	mov    (%eax),%al
  800a94:	0f be d8             	movsbl %al,%ebx
  800a97:	85 db                	test   %ebx,%ebx
  800a99:	74 24                	je     800abf <vprintfmt+0x24b>
  800a9b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a9f:	78 b8                	js     800a59 <vprintfmt+0x1e5>
  800aa1:	ff 4d e0             	decl   -0x20(%ebp)
  800aa4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aa8:	79 af                	jns    800a59 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aaa:	eb 13                	jmp    800abf <vprintfmt+0x24b>
				putch(' ', putdat);
  800aac:	83 ec 08             	sub    $0x8,%esp
  800aaf:	ff 75 0c             	pushl  0xc(%ebp)
  800ab2:	6a 20                	push   $0x20
  800ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab7:	ff d0                	call   *%eax
  800ab9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800abc:	ff 4d e4             	decl   -0x1c(%ebp)
  800abf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac3:	7f e7                	jg     800aac <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ac5:	e9 78 01 00 00       	jmp    800c42 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800aca:	83 ec 08             	sub    $0x8,%esp
  800acd:	ff 75 e8             	pushl  -0x18(%ebp)
  800ad0:	8d 45 14             	lea    0x14(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	e8 3c fd ff ff       	call   800815 <getint>
  800ad9:	83 c4 10             	add    $0x10,%esp
  800adc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800adf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ae8:	85 d2                	test   %edx,%edx
  800aea:	79 23                	jns    800b0f <vprintfmt+0x29b>
				putch('-', putdat);
  800aec:	83 ec 08             	sub    $0x8,%esp
  800aef:	ff 75 0c             	pushl  0xc(%ebp)
  800af2:	6a 2d                	push   $0x2d
  800af4:	8b 45 08             	mov    0x8(%ebp),%eax
  800af7:	ff d0                	call   *%eax
  800af9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800afc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b02:	f7 d8                	neg    %eax
  800b04:	83 d2 00             	adc    $0x0,%edx
  800b07:	f7 da                	neg    %edx
  800b09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b0f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b16:	e9 bc 00 00 00       	jmp    800bd7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b1b:	83 ec 08             	sub    $0x8,%esp
  800b1e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b21:	8d 45 14             	lea    0x14(%ebp),%eax
  800b24:	50                   	push   %eax
  800b25:	e8 84 fc ff ff       	call   8007ae <getuint>
  800b2a:	83 c4 10             	add    $0x10,%esp
  800b2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b33:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b3a:	e9 98 00 00 00       	jmp    800bd7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b3f:	83 ec 08             	sub    $0x8,%esp
  800b42:	ff 75 0c             	pushl  0xc(%ebp)
  800b45:	6a 58                	push   $0x58
  800b47:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4a:	ff d0                	call   *%eax
  800b4c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 0c             	pushl  0xc(%ebp)
  800b55:	6a 58                	push   $0x58
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	ff d0                	call   *%eax
  800b5c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b5f:	83 ec 08             	sub    $0x8,%esp
  800b62:	ff 75 0c             	pushl  0xc(%ebp)
  800b65:	6a 58                	push   $0x58
  800b67:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6a:	ff d0                	call   *%eax
  800b6c:	83 c4 10             	add    $0x10,%esp
			break;
  800b6f:	e9 ce 00 00 00       	jmp    800c42 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	ff 75 0c             	pushl  0xc(%ebp)
  800b7a:	6a 30                	push   $0x30
  800b7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7f:	ff d0                	call   *%eax
  800b81:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b84:	83 ec 08             	sub    $0x8,%esp
  800b87:	ff 75 0c             	pushl  0xc(%ebp)
  800b8a:	6a 78                	push   $0x78
  800b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8f:	ff d0                	call   *%eax
  800b91:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b94:	8b 45 14             	mov    0x14(%ebp),%eax
  800b97:	83 c0 04             	add    $0x4,%eax
  800b9a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b9d:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba0:	83 e8 04             	sub    $0x4,%eax
  800ba3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ba5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800baf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bb6:	eb 1f                	jmp    800bd7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 e8             	pushl  -0x18(%ebp)
  800bbe:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc1:	50                   	push   %eax
  800bc2:	e8 e7 fb ff ff       	call   8007ae <getuint>
  800bc7:	83 c4 10             	add    $0x10,%esp
  800bca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bcd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bd0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bd7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bdb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bde:	83 ec 04             	sub    $0x4,%esp
  800be1:	52                   	push   %edx
  800be2:	ff 75 e4             	pushl  -0x1c(%ebp)
  800be5:	50                   	push   %eax
  800be6:	ff 75 f4             	pushl  -0xc(%ebp)
  800be9:	ff 75 f0             	pushl  -0x10(%ebp)
  800bec:	ff 75 0c             	pushl  0xc(%ebp)
  800bef:	ff 75 08             	pushl  0x8(%ebp)
  800bf2:	e8 00 fb ff ff       	call   8006f7 <printnum>
  800bf7:	83 c4 20             	add    $0x20,%esp
			break;
  800bfa:	eb 46                	jmp    800c42 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bfc:	83 ec 08             	sub    $0x8,%esp
  800bff:	ff 75 0c             	pushl  0xc(%ebp)
  800c02:	53                   	push   %ebx
  800c03:	8b 45 08             	mov    0x8(%ebp),%eax
  800c06:	ff d0                	call   *%eax
  800c08:	83 c4 10             	add    $0x10,%esp
			break;
  800c0b:	eb 35                	jmp    800c42 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c0d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c14:	eb 2c                	jmp    800c42 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c16:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c1d:	eb 23                	jmp    800c42 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c1f:	83 ec 08             	sub    $0x8,%esp
  800c22:	ff 75 0c             	pushl  0xc(%ebp)
  800c25:	6a 25                	push   $0x25
  800c27:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2a:	ff d0                	call   *%eax
  800c2c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c2f:	ff 4d 10             	decl   0x10(%ebp)
  800c32:	eb 03                	jmp    800c37 <vprintfmt+0x3c3>
  800c34:	ff 4d 10             	decl   0x10(%ebp)
  800c37:	8b 45 10             	mov    0x10(%ebp),%eax
  800c3a:	48                   	dec    %eax
  800c3b:	8a 00                	mov    (%eax),%al
  800c3d:	3c 25                	cmp    $0x25,%al
  800c3f:	75 f3                	jne    800c34 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c41:	90                   	nop
		}
	}
  800c42:	e9 35 fc ff ff       	jmp    80087c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c47:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c48:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c4b:	5b                   	pop    %ebx
  800c4c:	5e                   	pop    %esi
  800c4d:	5d                   	pop    %ebp
  800c4e:	c3                   	ret    

00800c4f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c4f:	55                   	push   %ebp
  800c50:	89 e5                	mov    %esp,%ebp
  800c52:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c55:	8d 45 10             	lea    0x10(%ebp),%eax
  800c58:	83 c0 04             	add    $0x4,%eax
  800c5b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c61:	ff 75 f4             	pushl  -0xc(%ebp)
  800c64:	50                   	push   %eax
  800c65:	ff 75 0c             	pushl  0xc(%ebp)
  800c68:	ff 75 08             	pushl  0x8(%ebp)
  800c6b:	e8 04 fc ff ff       	call   800874 <vprintfmt>
  800c70:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c73:	90                   	nop
  800c74:	c9                   	leave  
  800c75:	c3                   	ret    

00800c76 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c76:	55                   	push   %ebp
  800c77:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7c:	8b 40 08             	mov    0x8(%eax),%eax
  800c7f:	8d 50 01             	lea    0x1(%eax),%edx
  800c82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c85:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8b:	8b 10                	mov    (%eax),%edx
  800c8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c90:	8b 40 04             	mov    0x4(%eax),%eax
  800c93:	39 c2                	cmp    %eax,%edx
  800c95:	73 12                	jae    800ca9 <sprintputch+0x33>
		*b->buf++ = ch;
  800c97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9a:	8b 00                	mov    (%eax),%eax
  800c9c:	8d 48 01             	lea    0x1(%eax),%ecx
  800c9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca2:	89 0a                	mov    %ecx,(%edx)
  800ca4:	8b 55 08             	mov    0x8(%ebp),%edx
  800ca7:	88 10                	mov    %dl,(%eax)
}
  800ca9:	90                   	nop
  800caa:	5d                   	pop    %ebp
  800cab:	c3                   	ret    

00800cac <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	01 d0                	add    %edx,%eax
  800cc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ccd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cd1:	74 06                	je     800cd9 <vsnprintf+0x2d>
  800cd3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cd7:	7f 07                	jg     800ce0 <vsnprintf+0x34>
		return -E_INVAL;
  800cd9:	b8 03 00 00 00       	mov    $0x3,%eax
  800cde:	eb 20                	jmp    800d00 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ce0:	ff 75 14             	pushl  0x14(%ebp)
  800ce3:	ff 75 10             	pushl  0x10(%ebp)
  800ce6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ce9:	50                   	push   %eax
  800cea:	68 76 0c 80 00       	push   $0x800c76
  800cef:	e8 80 fb ff ff       	call   800874 <vprintfmt>
  800cf4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cfa:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cfd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d00:	c9                   	leave  
  800d01:	c3                   	ret    

00800d02 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d02:	55                   	push   %ebp
  800d03:	89 e5                	mov    %esp,%ebp
  800d05:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d08:	8d 45 10             	lea    0x10(%ebp),%eax
  800d0b:	83 c0 04             	add    $0x4,%eax
  800d0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d11:	8b 45 10             	mov    0x10(%ebp),%eax
  800d14:	ff 75 f4             	pushl  -0xc(%ebp)
  800d17:	50                   	push   %eax
  800d18:	ff 75 0c             	pushl  0xc(%ebp)
  800d1b:	ff 75 08             	pushl  0x8(%ebp)
  800d1e:	e8 89 ff ff ff       	call   800cac <vsnprintf>
  800d23:	83 c4 10             	add    $0x10,%esp
  800d26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d29:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d2c:	c9                   	leave  
  800d2d:	c3                   	ret    

00800d2e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d34:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d3b:	eb 06                	jmp    800d43 <strlen+0x15>
		n++;
  800d3d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d40:	ff 45 08             	incl   0x8(%ebp)
  800d43:	8b 45 08             	mov    0x8(%ebp),%eax
  800d46:	8a 00                	mov    (%eax),%al
  800d48:	84 c0                	test   %al,%al
  800d4a:	75 f1                	jne    800d3d <strlen+0xf>
		n++;
	return n;
  800d4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4f:	c9                   	leave  
  800d50:	c3                   	ret    

00800d51 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d51:	55                   	push   %ebp
  800d52:	89 e5                	mov    %esp,%ebp
  800d54:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5e:	eb 09                	jmp    800d69 <strnlen+0x18>
		n++;
  800d60:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d63:	ff 45 08             	incl   0x8(%ebp)
  800d66:	ff 4d 0c             	decl   0xc(%ebp)
  800d69:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d6d:	74 09                	je     800d78 <strnlen+0x27>
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d72:	8a 00                	mov    (%eax),%al
  800d74:	84 c0                	test   %al,%al
  800d76:	75 e8                	jne    800d60 <strnlen+0xf>
		n++;
	return n;
  800d78:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d7b:	c9                   	leave  
  800d7c:	c3                   	ret    

00800d7d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d7d:	55                   	push   %ebp
  800d7e:	89 e5                	mov    %esp,%ebp
  800d80:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d83:	8b 45 08             	mov    0x8(%ebp),%eax
  800d86:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d89:	90                   	nop
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	8d 50 01             	lea    0x1(%eax),%edx
  800d90:	89 55 08             	mov    %edx,0x8(%ebp)
  800d93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d96:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d99:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d9c:	8a 12                	mov    (%edx),%dl
  800d9e:	88 10                	mov    %dl,(%eax)
  800da0:	8a 00                	mov    (%eax),%al
  800da2:	84 c0                	test   %al,%al
  800da4:	75 e4                	jne    800d8a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800da6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da9:	c9                   	leave  
  800daa:	c3                   	ret    

00800dab <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dab:	55                   	push   %ebp
  800dac:	89 e5                	mov    %esp,%ebp
  800dae:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800db1:	8b 45 08             	mov    0x8(%ebp),%eax
  800db4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800db7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbe:	eb 1f                	jmp    800ddf <strncpy+0x34>
		*dst++ = *src;
  800dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc3:	8d 50 01             	lea    0x1(%eax),%edx
  800dc6:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dcc:	8a 12                	mov    (%edx),%dl
  800dce:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd3:	8a 00                	mov    (%eax),%al
  800dd5:	84 c0                	test   %al,%al
  800dd7:	74 03                	je     800ddc <strncpy+0x31>
			src++;
  800dd9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ddc:	ff 45 fc             	incl   -0x4(%ebp)
  800ddf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de2:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de5:	72 d9                	jb     800dc0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800de7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dea:	c9                   	leave  
  800deb:	c3                   	ret    

00800dec <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dec:	55                   	push   %ebp
  800ded:	89 e5                	mov    %esp,%ebp
  800def:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800df2:	8b 45 08             	mov    0x8(%ebp),%eax
  800df5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800df8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dfc:	74 30                	je     800e2e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dfe:	eb 16                	jmp    800e16 <strlcpy+0x2a>
			*dst++ = *src++;
  800e00:	8b 45 08             	mov    0x8(%ebp),%eax
  800e03:	8d 50 01             	lea    0x1(%eax),%edx
  800e06:	89 55 08             	mov    %edx,0x8(%ebp)
  800e09:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e0c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e12:	8a 12                	mov    (%edx),%dl
  800e14:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e16:	ff 4d 10             	decl   0x10(%ebp)
  800e19:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1d:	74 09                	je     800e28 <strlcpy+0x3c>
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	8a 00                	mov    (%eax),%al
  800e24:	84 c0                	test   %al,%al
  800e26:	75 d8                	jne    800e00 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e2e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e34:	29 c2                	sub    %eax,%edx
  800e36:	89 d0                	mov    %edx,%eax
}
  800e38:	c9                   	leave  
  800e39:	c3                   	ret    

00800e3a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e3a:	55                   	push   %ebp
  800e3b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e3d:	eb 06                	jmp    800e45 <strcmp+0xb>
		p++, q++;
  800e3f:	ff 45 08             	incl   0x8(%ebp)
  800e42:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8a 00                	mov    (%eax),%al
  800e4a:	84 c0                	test   %al,%al
  800e4c:	74 0e                	je     800e5c <strcmp+0x22>
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	8a 10                	mov    (%eax),%dl
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	38 c2                	cmp    %al,%dl
  800e5a:	74 e3                	je     800e3f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 d0             	movzbl %al,%edx
  800e64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	0f b6 c0             	movzbl %al,%eax
  800e6c:	29 c2                	sub    %eax,%edx
  800e6e:	89 d0                	mov    %edx,%eax
}
  800e70:	5d                   	pop    %ebp
  800e71:	c3                   	ret    

00800e72 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e75:	eb 09                	jmp    800e80 <strncmp+0xe>
		n--, p++, q++;
  800e77:	ff 4d 10             	decl   0x10(%ebp)
  800e7a:	ff 45 08             	incl   0x8(%ebp)
  800e7d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e80:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e84:	74 17                	je     800e9d <strncmp+0x2b>
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	8a 00                	mov    (%eax),%al
  800e8b:	84 c0                	test   %al,%al
  800e8d:	74 0e                	je     800e9d <strncmp+0x2b>
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	8a 10                	mov    (%eax),%dl
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	8a 00                	mov    (%eax),%al
  800e99:	38 c2                	cmp    %al,%dl
  800e9b:	74 da                	je     800e77 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e9d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea1:	75 07                	jne    800eaa <strncmp+0x38>
		return 0;
  800ea3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ea8:	eb 14                	jmp    800ebe <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8a 00                	mov    (%eax),%al
  800eaf:	0f b6 d0             	movzbl %al,%edx
  800eb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f b6 c0             	movzbl %al,%eax
  800eba:	29 c2                	sub    %eax,%edx
  800ebc:	89 d0                	mov    %edx,%eax
}
  800ebe:	5d                   	pop    %ebp
  800ebf:	c3                   	ret    

00800ec0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
  800ec3:	83 ec 04             	sub    $0x4,%esp
  800ec6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ecc:	eb 12                	jmp    800ee0 <strchr+0x20>
		if (*s == c)
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed6:	75 05                	jne    800edd <strchr+0x1d>
			return (char *) s;
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	eb 11                	jmp    800eee <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800edd:	ff 45 08             	incl   0x8(%ebp)
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	8a 00                	mov    (%eax),%al
  800ee5:	84 c0                	test   %al,%al
  800ee7:	75 e5                	jne    800ece <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ee9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eee:	c9                   	leave  
  800eef:	c3                   	ret    

00800ef0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ef0:	55                   	push   %ebp
  800ef1:	89 e5                	mov    %esp,%ebp
  800ef3:	83 ec 04             	sub    $0x4,%esp
  800ef6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800efc:	eb 0d                	jmp    800f0b <strfind+0x1b>
		if (*s == c)
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f06:	74 0e                	je     800f16 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f08:	ff 45 08             	incl   0x8(%ebp)
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	84 c0                	test   %al,%al
  800f12:	75 ea                	jne    800efe <strfind+0xe>
  800f14:	eb 01                	jmp    800f17 <strfind+0x27>
		if (*s == c)
			break;
  800f16:	90                   	nop
	return (char *) s;
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f1a:	c9                   	leave  
  800f1b:	c3                   	ret    

00800f1c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f1c:	55                   	push   %ebp
  800f1d:	89 e5                	mov    %esp,%ebp
  800f1f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f28:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f2c:	76 63                	jbe    800f91 <memset+0x75>
		uint64 data_block = c;
  800f2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f31:	99                   	cltd   
  800f32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f35:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f42:	c1 e0 08             	shl    $0x8,%eax
  800f45:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f48:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f51:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f55:	c1 e0 10             	shl    $0x10,%eax
  800f58:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f61:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f64:	89 c2                	mov    %eax,%edx
  800f66:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f6e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f71:	eb 18                	jmp    800f8b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f73:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f76:	8d 41 08             	lea    0x8(%ecx),%eax
  800f79:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f82:	89 01                	mov    %eax,(%ecx)
  800f84:	89 51 04             	mov    %edx,0x4(%ecx)
  800f87:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8f:	77 e2                	ja     800f73 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f95:	74 23                	je     800fba <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f9d:	eb 0e                	jmp    800fad <memset+0x91>
			*p8++ = (uint8)c;
  800f9f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa2:	8d 50 01             	lea    0x1(%eax),%edx
  800fa5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fab:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fad:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb3:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb6:	85 c0                	test   %eax,%eax
  800fb8:	75 e5                	jne    800f9f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fbd:	c9                   	leave  
  800fbe:	c3                   	ret    

00800fbf <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fbf:	55                   	push   %ebp
  800fc0:	89 e5                	mov    %esp,%ebp
  800fc2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fd1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd5:	76 24                	jbe    800ffb <memcpy+0x3c>
		while(n >= 8){
  800fd7:	eb 1c                	jmp    800ff5 <memcpy+0x36>
			*d64 = *s64;
  800fd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdc:	8b 50 04             	mov    0x4(%eax),%edx
  800fdf:	8b 00                	mov    (%eax),%eax
  800fe1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe4:	89 01                	mov    %eax,(%ecx)
  800fe6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fe9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fed:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ff1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff9:	77 de                	ja     800fd9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800ffb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fff:	74 31                	je     801032 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801001:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801004:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801007:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80100d:	eb 16                	jmp    801025 <memcpy+0x66>
			*d8++ = *s8++;
  80100f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801012:	8d 50 01             	lea    0x1(%eax),%edx
  801015:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801018:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80101b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80101e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801021:	8a 12                	mov    (%edx),%dl
  801023:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801025:	8b 45 10             	mov    0x10(%ebp),%eax
  801028:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102b:	89 55 10             	mov    %edx,0x10(%ebp)
  80102e:	85 c0                	test   %eax,%eax
  801030:	75 dd                	jne    80100f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801032:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801035:	c9                   	leave  
  801036:	c3                   	ret    

00801037 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801037:	55                   	push   %ebp
  801038:	89 e5                	mov    %esp,%ebp
  80103a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801049:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80104f:	73 50                	jae    8010a1 <memmove+0x6a>
  801051:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801054:	8b 45 10             	mov    0x10(%ebp),%eax
  801057:	01 d0                	add    %edx,%eax
  801059:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80105c:	76 43                	jbe    8010a1 <memmove+0x6a>
		s += n;
  80105e:	8b 45 10             	mov    0x10(%ebp),%eax
  801061:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801064:	8b 45 10             	mov    0x10(%ebp),%eax
  801067:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80106a:	eb 10                	jmp    80107c <memmove+0x45>
			*--d = *--s;
  80106c:	ff 4d f8             	decl   -0x8(%ebp)
  80106f:	ff 4d fc             	decl   -0x4(%ebp)
  801072:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801075:	8a 10                	mov    (%eax),%dl
  801077:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80107c:	8b 45 10             	mov    0x10(%ebp),%eax
  80107f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801082:	89 55 10             	mov    %edx,0x10(%ebp)
  801085:	85 c0                	test   %eax,%eax
  801087:	75 e3                	jne    80106c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801089:	eb 23                	jmp    8010ae <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80108b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108e:	8d 50 01             	lea    0x1(%eax),%edx
  801091:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801094:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801097:	8d 4a 01             	lea    0x1(%edx),%ecx
  80109a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80109d:	8a 12                	mov    (%edx),%dl
  80109f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010aa:	85 c0                	test   %eax,%eax
  8010ac:	75 dd                	jne    80108b <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b1:	c9                   	leave  
  8010b2:	c3                   	ret    

008010b3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010b3:	55                   	push   %ebp
  8010b4:	89 e5                	mov    %esp,%ebp
  8010b6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c5:	eb 2a                	jmp    8010f1 <memcmp+0x3e>
		if (*s1 != *s2)
  8010c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ca:	8a 10                	mov    (%eax),%dl
  8010cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cf:	8a 00                	mov    (%eax),%al
  8010d1:	38 c2                	cmp    %al,%dl
  8010d3:	74 16                	je     8010eb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d8:	8a 00                	mov    (%eax),%al
  8010da:	0f b6 d0             	movzbl %al,%edx
  8010dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	0f b6 c0             	movzbl %al,%eax
  8010e5:	29 c2                	sub    %eax,%edx
  8010e7:	89 d0                	mov    %edx,%eax
  8010e9:	eb 18                	jmp    801103 <memcmp+0x50>
		s1++, s2++;
  8010eb:	ff 45 fc             	incl   -0x4(%ebp)
  8010ee:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fa:	85 c0                	test   %eax,%eax
  8010fc:	75 c9                	jne    8010c7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010fe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801103:	c9                   	leave  
  801104:	c3                   	ret    

00801105 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801105:	55                   	push   %ebp
  801106:	89 e5                	mov    %esp,%ebp
  801108:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80110b:	8b 55 08             	mov    0x8(%ebp),%edx
  80110e:	8b 45 10             	mov    0x10(%ebp),%eax
  801111:	01 d0                	add    %edx,%eax
  801113:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801116:	eb 15                	jmp    80112d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	8a 00                	mov    (%eax),%al
  80111d:	0f b6 d0             	movzbl %al,%edx
  801120:	8b 45 0c             	mov    0xc(%ebp),%eax
  801123:	0f b6 c0             	movzbl %al,%eax
  801126:	39 c2                	cmp    %eax,%edx
  801128:	74 0d                	je     801137 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80112a:	ff 45 08             	incl   0x8(%ebp)
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801133:	72 e3                	jb     801118 <memfind+0x13>
  801135:	eb 01                	jmp    801138 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801137:	90                   	nop
	return (void *) s;
  801138:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80113b:	c9                   	leave  
  80113c:	c3                   	ret    

0080113d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80113d:	55                   	push   %ebp
  80113e:	89 e5                	mov    %esp,%ebp
  801140:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801143:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80114a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801151:	eb 03                	jmp    801156 <strtol+0x19>
		s++;
  801153:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801156:	8b 45 08             	mov    0x8(%ebp),%eax
  801159:	8a 00                	mov    (%eax),%al
  80115b:	3c 20                	cmp    $0x20,%al
  80115d:	74 f4                	je     801153 <strtol+0x16>
  80115f:	8b 45 08             	mov    0x8(%ebp),%eax
  801162:	8a 00                	mov    (%eax),%al
  801164:	3c 09                	cmp    $0x9,%al
  801166:	74 eb                	je     801153 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	3c 2b                	cmp    $0x2b,%al
  80116f:	75 05                	jne    801176 <strtol+0x39>
		s++;
  801171:	ff 45 08             	incl   0x8(%ebp)
  801174:	eb 13                	jmp    801189 <strtol+0x4c>
	else if (*s == '-')
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	3c 2d                	cmp    $0x2d,%al
  80117d:	75 0a                	jne    801189 <strtol+0x4c>
		s++, neg = 1;
  80117f:	ff 45 08             	incl   0x8(%ebp)
  801182:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801189:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80118d:	74 06                	je     801195 <strtol+0x58>
  80118f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801193:	75 20                	jne    8011b5 <strtol+0x78>
  801195:	8b 45 08             	mov    0x8(%ebp),%eax
  801198:	8a 00                	mov    (%eax),%al
  80119a:	3c 30                	cmp    $0x30,%al
  80119c:	75 17                	jne    8011b5 <strtol+0x78>
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	40                   	inc    %eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	3c 78                	cmp    $0x78,%al
  8011a6:	75 0d                	jne    8011b5 <strtol+0x78>
		s += 2, base = 16;
  8011a8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011ac:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011b3:	eb 28                	jmp    8011dd <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b9:	75 15                	jne    8011d0 <strtol+0x93>
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	3c 30                	cmp    $0x30,%al
  8011c2:	75 0c                	jne    8011d0 <strtol+0x93>
		s++, base = 8;
  8011c4:	ff 45 08             	incl   0x8(%ebp)
  8011c7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011ce:	eb 0d                	jmp    8011dd <strtol+0xa0>
	else if (base == 0)
  8011d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d4:	75 07                	jne    8011dd <strtol+0xa0>
		base = 10;
  8011d6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	3c 2f                	cmp    $0x2f,%al
  8011e4:	7e 19                	jle    8011ff <strtol+0xc2>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	3c 39                	cmp    $0x39,%al
  8011ed:	7f 10                	jg     8011ff <strtol+0xc2>
			dig = *s - '0';
  8011ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f2:	8a 00                	mov    (%eax),%al
  8011f4:	0f be c0             	movsbl %al,%eax
  8011f7:	83 e8 30             	sub    $0x30,%eax
  8011fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011fd:	eb 42                	jmp    801241 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	8a 00                	mov    (%eax),%al
  801204:	3c 60                	cmp    $0x60,%al
  801206:	7e 19                	jle    801221 <strtol+0xe4>
  801208:	8b 45 08             	mov    0x8(%ebp),%eax
  80120b:	8a 00                	mov    (%eax),%al
  80120d:	3c 7a                	cmp    $0x7a,%al
  80120f:	7f 10                	jg     801221 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	0f be c0             	movsbl %al,%eax
  801219:	83 e8 57             	sub    $0x57,%eax
  80121c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121f:	eb 20                	jmp    801241 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801221:	8b 45 08             	mov    0x8(%ebp),%eax
  801224:	8a 00                	mov    (%eax),%al
  801226:	3c 40                	cmp    $0x40,%al
  801228:	7e 39                	jle    801263 <strtol+0x126>
  80122a:	8b 45 08             	mov    0x8(%ebp),%eax
  80122d:	8a 00                	mov    (%eax),%al
  80122f:	3c 5a                	cmp    $0x5a,%al
  801231:	7f 30                	jg     801263 <strtol+0x126>
			dig = *s - 'A' + 10;
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	0f be c0             	movsbl %al,%eax
  80123b:	83 e8 37             	sub    $0x37,%eax
  80123e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801241:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801244:	3b 45 10             	cmp    0x10(%ebp),%eax
  801247:	7d 19                	jge    801262 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801249:	ff 45 08             	incl   0x8(%ebp)
  80124c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801253:	89 c2                	mov    %eax,%edx
  801255:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801258:	01 d0                	add    %edx,%eax
  80125a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80125d:	e9 7b ff ff ff       	jmp    8011dd <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801262:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801263:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801267:	74 08                	je     801271 <strtol+0x134>
		*endptr = (char *) s;
  801269:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126c:	8b 55 08             	mov    0x8(%ebp),%edx
  80126f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801271:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801275:	74 07                	je     80127e <strtol+0x141>
  801277:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80127a:	f7 d8                	neg    %eax
  80127c:	eb 03                	jmp    801281 <strtol+0x144>
  80127e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801281:	c9                   	leave  
  801282:	c3                   	ret    

00801283 <ltostr>:

void
ltostr(long value, char *str)
{
  801283:	55                   	push   %ebp
  801284:	89 e5                	mov    %esp,%ebp
  801286:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801289:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801290:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801297:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129b:	79 13                	jns    8012b0 <ltostr+0x2d>
	{
		neg = 1;
  80129d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012aa:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012ad:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012b8:	99                   	cltd   
  8012b9:	f7 f9                	idiv   %ecx
  8012bb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c1:	8d 50 01             	lea    0x1(%eax),%edx
  8012c4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012c7:	89 c2                	mov    %eax,%edx
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	01 d0                	add    %edx,%eax
  8012ce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d1:	83 c2 30             	add    $0x30,%edx
  8012d4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012d6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012d9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012de:	f7 e9                	imul   %ecx
  8012e0:	c1 fa 02             	sar    $0x2,%edx
  8012e3:	89 c8                	mov    %ecx,%eax
  8012e5:	c1 f8 1f             	sar    $0x1f,%eax
  8012e8:	29 c2                	sub    %eax,%edx
  8012ea:	89 d0                	mov    %edx,%eax
  8012ec:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012ef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f3:	75 bb                	jne    8012b0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ff:	48                   	dec    %eax
  801300:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801303:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801307:	74 3d                	je     801346 <ltostr+0xc3>
		start = 1 ;
  801309:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801310:	eb 34                	jmp    801346 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801312:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801315:	8b 45 0c             	mov    0xc(%ebp),%eax
  801318:	01 d0                	add    %edx,%eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80131f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801322:	8b 45 0c             	mov    0xc(%ebp),%eax
  801325:	01 c2                	add    %eax,%edx
  801327:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	01 c8                	add    %ecx,%eax
  80132f:	8a 00                	mov    (%eax),%al
  801331:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801333:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801336:	8b 45 0c             	mov    0xc(%ebp),%eax
  801339:	01 c2                	add    %eax,%edx
  80133b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80133e:	88 02                	mov    %al,(%edx)
		start++ ;
  801340:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801343:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801346:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801349:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80134c:	7c c4                	jl     801312 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80134e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801351:	8b 45 0c             	mov    0xc(%ebp),%eax
  801354:	01 d0                	add    %edx,%eax
  801356:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801359:	90                   	nop
  80135a:	c9                   	leave  
  80135b:	c3                   	ret    

0080135c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80135c:	55                   	push   %ebp
  80135d:	89 e5                	mov    %esp,%ebp
  80135f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801362:	ff 75 08             	pushl  0x8(%ebp)
  801365:	e8 c4 f9 ff ff       	call   800d2e <strlen>
  80136a:	83 c4 04             	add    $0x4,%esp
  80136d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801370:	ff 75 0c             	pushl  0xc(%ebp)
  801373:	e8 b6 f9 ff ff       	call   800d2e <strlen>
  801378:	83 c4 04             	add    $0x4,%esp
  80137b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80137e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801385:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138c:	eb 17                	jmp    8013a5 <strcconcat+0x49>
		final[s] = str1[s] ;
  80138e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801391:	8b 45 10             	mov    0x10(%ebp),%eax
  801394:	01 c2                	add    %eax,%edx
  801396:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	01 c8                	add    %ecx,%eax
  80139e:	8a 00                	mov    (%eax),%al
  8013a0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013a2:	ff 45 fc             	incl   -0x4(%ebp)
  8013a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013ab:	7c e1                	jl     80138e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013ad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013bb:	eb 1f                	jmp    8013dc <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c0:	8d 50 01             	lea    0x1(%eax),%edx
  8013c3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013c6:	89 c2                	mov    %eax,%edx
  8013c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8013cb:	01 c2                	add    %eax,%edx
  8013cd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d3:	01 c8                	add    %ecx,%eax
  8013d5:	8a 00                	mov    (%eax),%al
  8013d7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013d9:	ff 45 f8             	incl   -0x8(%ebp)
  8013dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013df:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013e2:	7c d9                	jl     8013bd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ea:	01 d0                	add    %edx,%eax
  8013ec:	c6 00 00             	movb   $0x0,(%eax)
}
  8013ef:	90                   	nop
  8013f0:	c9                   	leave  
  8013f1:	c3                   	ret    

008013f2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013f2:	55                   	push   %ebp
  8013f3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801401:	8b 00                	mov    (%eax),%eax
  801403:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80140a:	8b 45 10             	mov    0x10(%ebp),%eax
  80140d:	01 d0                	add    %edx,%eax
  80140f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801415:	eb 0c                	jmp    801423 <strsplit+0x31>
			*string++ = 0;
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	8d 50 01             	lea    0x1(%eax),%edx
  80141d:	89 55 08             	mov    %edx,0x8(%ebp)
  801420:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801423:	8b 45 08             	mov    0x8(%ebp),%eax
  801426:	8a 00                	mov    (%eax),%al
  801428:	84 c0                	test   %al,%al
  80142a:	74 18                	je     801444 <strsplit+0x52>
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	8a 00                	mov    (%eax),%al
  801431:	0f be c0             	movsbl %al,%eax
  801434:	50                   	push   %eax
  801435:	ff 75 0c             	pushl  0xc(%ebp)
  801438:	e8 83 fa ff ff       	call   800ec0 <strchr>
  80143d:	83 c4 08             	add    $0x8,%esp
  801440:	85 c0                	test   %eax,%eax
  801442:	75 d3                	jne    801417 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801444:	8b 45 08             	mov    0x8(%ebp),%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	84 c0                	test   %al,%al
  80144b:	74 5a                	je     8014a7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80144d:	8b 45 14             	mov    0x14(%ebp),%eax
  801450:	8b 00                	mov    (%eax),%eax
  801452:	83 f8 0f             	cmp    $0xf,%eax
  801455:	75 07                	jne    80145e <strsplit+0x6c>
		{
			return 0;
  801457:	b8 00 00 00 00       	mov    $0x0,%eax
  80145c:	eb 66                	jmp    8014c4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80145e:	8b 45 14             	mov    0x14(%ebp),%eax
  801461:	8b 00                	mov    (%eax),%eax
  801463:	8d 48 01             	lea    0x1(%eax),%ecx
  801466:	8b 55 14             	mov    0x14(%ebp),%edx
  801469:	89 0a                	mov    %ecx,(%edx)
  80146b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801472:	8b 45 10             	mov    0x10(%ebp),%eax
  801475:	01 c2                	add    %eax,%edx
  801477:	8b 45 08             	mov    0x8(%ebp),%eax
  80147a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80147c:	eb 03                	jmp    801481 <strsplit+0x8f>
			string++;
  80147e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801481:	8b 45 08             	mov    0x8(%ebp),%eax
  801484:	8a 00                	mov    (%eax),%al
  801486:	84 c0                	test   %al,%al
  801488:	74 8b                	je     801415 <strsplit+0x23>
  80148a:	8b 45 08             	mov    0x8(%ebp),%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	0f be c0             	movsbl %al,%eax
  801492:	50                   	push   %eax
  801493:	ff 75 0c             	pushl  0xc(%ebp)
  801496:	e8 25 fa ff ff       	call   800ec0 <strchr>
  80149b:	83 c4 08             	add    $0x8,%esp
  80149e:	85 c0                	test   %eax,%eax
  8014a0:	74 dc                	je     80147e <strsplit+0x8c>
			string++;
	}
  8014a2:	e9 6e ff ff ff       	jmp    801415 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014a7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014ab:	8b 00                	mov    (%eax),%eax
  8014ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b7:	01 d0                	add    %edx,%eax
  8014b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014bf:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c4:	c9                   	leave  
  8014c5:	c3                   	ret    

008014c6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014c6:	55                   	push   %ebp
  8014c7:	89 e5                	mov    %esp,%ebp
  8014c9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d9:	eb 4a                	jmp    801525 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	01 c2                	add    %eax,%edx
  8014e3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e9:	01 c8                	add    %ecx,%eax
  8014eb:	8a 00                	mov    (%eax),%al
  8014ed:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f5:	01 d0                	add    %edx,%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	3c 40                	cmp    $0x40,%al
  8014fb:	7e 25                	jle    801522 <str2lower+0x5c>
  8014fd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801500:	8b 45 0c             	mov    0xc(%ebp),%eax
  801503:	01 d0                	add    %edx,%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	3c 5a                	cmp    $0x5a,%al
  801509:	7f 17                	jg     801522 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80150b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	01 d0                	add    %edx,%eax
  801513:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801516:	8b 55 08             	mov    0x8(%ebp),%edx
  801519:	01 ca                	add    %ecx,%edx
  80151b:	8a 12                	mov    (%edx),%dl
  80151d:	83 c2 20             	add    $0x20,%edx
  801520:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801522:	ff 45 fc             	incl   -0x4(%ebp)
  801525:	ff 75 0c             	pushl  0xc(%ebp)
  801528:	e8 01 f8 ff ff       	call   800d2e <strlen>
  80152d:	83 c4 04             	add    $0x4,%esp
  801530:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801533:	7f a6                	jg     8014db <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801535:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801538:	c9                   	leave  
  801539:	c3                   	ret    

0080153a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80153a:	55                   	push   %ebp
  80153b:	89 e5                	mov    %esp,%ebp
  80153d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801540:	a1 10 40 80 00       	mov    0x804010,%eax
  801545:	85 c0                	test   %eax,%eax
  801547:	74 2d                	je     801576 <uheap_init+0x3c>
	{
		buddy_init();
  801549:	e8 38 0d 00 00       	call   802286 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80154e:	e8 e2 0b 00 00       	call   802135 <sys_get_uheap_strategy>
  801553:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801558:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  80155f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801562:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801569:	00 00 80 
		__firstTimeFlag = 0;
  80156c:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801573:	00 00 00 
	}
}
  801576:	90                   	nop
  801577:	c9                   	leave  
  801578:	c3                   	ret    

00801579 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801579:	55                   	push   %ebp
  80157a:	89 e5                	mov    %esp,%ebp
  80157c:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801585:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801588:	05 00 00 00 80       	add    $0x80000000,%eax
  80158d:	c1 e8 0c             	shr    $0xc,%eax
  801590:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801593:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801596:	c9                   	leave  
  801597:	c3                   	ret    

00801598 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80159b:	8b 45 08             	mov    0x8(%ebp),%eax
  80159e:	05 00 00 08 00       	add    $0x80000,%eax
  8015a3:	c1 e0 0c             	shl    $0xc,%eax
}
  8015a6:	5d                   	pop    %ebp
  8015a7:	c3                   	ret    

008015a8 <uremgap>:

void uremgap(uint32 curgap)
{
  8015a8:	55                   	push   %ebp
  8015a9:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015b5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015ba:	74 1d                	je     8015d9 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8015bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bf:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8015c9:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  8015d0:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  8015d7:	eb 0f                	jmp    8015e8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8015e3:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  8015e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015eb:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8015f2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015f7:	74 1d                	je     801616 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fc:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801603:	8b 55 08             	mov    0x8(%ebp),%edx
  801606:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  80160d:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801614:	eb 0f                	jmp    801625 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801620:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  80162f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  80163d:	00 00 00 a0 
}
  801641:	90                   	nop
  801642:	5d                   	pop    %ebp
  801643:	c3                   	ret    

00801644 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801647:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164a:	8b 55 08             	mov    0x8(%ebp),%edx
  80164d:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801654:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80165b:	75 1a                	jne    801677 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80165d:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801663:	8b 45 0c             	mov    0xc(%ebp),%eax
  801666:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  80166d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801670:	a3 08 40 80 00       	mov    %eax,0x804008
  801675:	eb 21                	jmp    801698 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
  80167a:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801681:	8b 45 0c             	mov    0xc(%ebp),%eax
  801684:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  80168b:	8b 45 08             	mov    0x8(%ebp),%eax
  80168e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801691:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801698:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016a2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016a7:	74 16                	je     8016bf <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ac:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b6:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8016bd:	eb 08                	jmp    8016c7 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8016bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c2:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8016c7:	90                   	nop
  8016c8:	5d                   	pop    %ebp
  8016c9:	c3                   	ret    

008016ca <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
  8016cd:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8016d0:	83 ec 0c             	sub    $0xc,%esp
  8016d3:	68 00 10 00 00       	push   $0x1000
  8016d8:	e8 6a 00 00 00       	call   801747 <malloc>
  8016dd:	83 c4 10             	add    $0x10,%esp
  8016e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8016e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8016e7:	75 07                	jne    8016f0 <create_buddy_space+0x26>
  8016e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8016ee:	eb 22                	jmp    801712 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8016f0:	83 ec 0c             	sub    $0xc,%esp
  8016f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8016f6:	e8 7e fe ff ff       	call   801579 <ugetindex>
  8016fb:	83 c4 10             	add    $0x10,%esp
  8016fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801701:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801704:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80170b:	01 00 00 00 
	return va;
  80170f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801712:	c9                   	leave  
  801713:	c3                   	ret    

00801714 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801714:	55                   	push   %ebp
  801715:	89 e5                	mov    %esp,%ebp
  801717:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80171a:	ff 75 08             	pushl  0x8(%ebp)
  80171d:	e8 57 fe ff ff       	call   801579 <ugetindex>
  801722:	83 c4 04             	add    $0x4,%esp
  801725:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801728:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80172b:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801732:	00 00 00 00 
	free(va);
  801736:	83 ec 0c             	sub    $0xc,%esp
  801739:	ff 75 08             	pushl  0x8(%ebp)
  80173c:	e8 4c 02 00 00       	call   80198d <free>
  801741:	83 c4 10             	add    $0x10,%esp
}
  801744:	90                   	nop
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80174d:	e8 e8 fd ff ff       	call   80153a <uheap_init>
	if (size == 0) return NULL ;
  801752:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801756:	75 0a                	jne    801762 <malloc+0x1b>
  801758:	b8 00 00 00 00       	mov    $0x0,%eax
  80175d:	e9 29 02 00 00       	jmp    80198b <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801762:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801769:	77 13                	ja     80177e <malloc+0x37>
  80176b:	83 ec 0c             	sub    $0xc,%esp
  80176e:	ff 75 08             	pushl  0x8(%ebp)
  801771:	e8 ca 0b 00 00       	call   802340 <alloc_block>
  801776:	83 c4 10             	add    $0x10,%esp
  801779:	e9 0d 02 00 00       	jmp    80198b <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80177e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801785:	76 0a                	jbe    801791 <malloc+0x4a>
  801787:	b8 00 00 00 00       	mov    $0x0,%eax
  80178c:	e9 fa 01 00 00       	jmp    80198b <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801791:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801798:	8b 55 08             	mov    0x8(%ebp),%edx
  80179b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80179e:	01 d0                	add    %edx,%eax
  8017a0:	48                   	dec    %eax
  8017a1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017a7:	ba 00 00 00 00       	mov    $0x0,%edx
  8017ac:	f7 75 ec             	divl   -0x14(%ebp)
  8017af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017b2:	29 d0                	sub    %edx,%eax
  8017b4:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8017b7:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017be:	a1 08 40 80 00       	mov    0x804008,%eax
  8017c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017c6:	eb 4b                	jmp    801813 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8017c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017cb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017d2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017d5:	75 08                	jne    8017df <malloc+0x98>
			mx = cur;
  8017d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017da:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8017dd:	eb 3d                	jmp    80181c <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8017df:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017e6:	74 18                	je     801800 <malloc+0xb9>
  8017e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017eb:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8017f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017f5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017fc:	39 c2                	cmp    %eax,%edx
  8017fe:	73 06                	jae    801806 <malloc+0xbf>
  801800:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801803:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801806:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801809:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801810:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801813:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80181a:	75 ac                	jne    8017c8 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80181c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801823:	0f 84 a3 00 00 00    	je     8018cc <malloc+0x185>
  801829:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80182c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801833:	3b 45 08             	cmp    0x8(%ebp),%eax
  801836:	0f 86 90 00 00 00    	jbe    8018cc <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80183c:	83 ec 0c             	sub    $0xc,%esp
  80183f:	ff 75 f0             	pushl  -0x10(%ebp)
  801842:	e8 51 fd ff ff       	call   801598 <ugetaddr>
  801847:	83 c4 10             	add    $0x10,%esp
  80184a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80184d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801850:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801857:	2b 45 08             	sub    0x8(%ebp),%eax
  80185a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80185d:	8b 45 08             	mov    0x8(%ebp),%eax
  801860:	c1 e8 0c             	shr    $0xc,%eax
  801863:	89 c2                	mov    %eax,%edx
  801865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801868:	01 d0                	add    %edx,%eax
  80186a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80186d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801870:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801877:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80187a:	83 ec 0c             	sub    $0xc,%esp
  80187d:	ff 75 f0             	pushl  -0x10(%ebp)
  801880:	e8 23 fd ff ff       	call   8015a8 <uremgap>
  801885:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801888:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188b:	8b 55 08             	mov    0x8(%ebp),%edx
  80188e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801895:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801898:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80189b:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8018a2:	83 ec 08             	sub    $0x8,%esp
  8018a5:	ff 75 dc             	pushl  -0x24(%ebp)
  8018a8:	ff 75 d8             	pushl  -0x28(%ebp)
  8018ab:	e8 94 fd ff ff       	call   801644 <uaddgap>
  8018b0:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8018b3:	83 ec 08             	sub    $0x8,%esp
  8018b6:	ff 75 08             	pushl  0x8(%ebp)
  8018b9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018bc:	e8 a9 09 00 00       	call   80226a <sys_allocate_user_mem>
  8018c1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018c7:	e9 bf 00 00 00       	jmp    80198b <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8018cc:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018d3:	74 51                	je     801926 <malloc+0x1df>
  8018d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d8:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018df:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e2:	75 42                	jne    801926 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8018e4:	83 ec 0c             	sub    $0xc,%esp
  8018e7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018ea:	e8 a9 fc ff ff       	call   801598 <ugetaddr>
  8018ef:	83 c4 10             	add    $0x10,%esp
  8018f2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8018f5:	83 ec 0c             	sub    $0xc,%esp
  8018f8:	ff 75 f0             	pushl  -0x10(%ebp)
  8018fb:	e8 a8 fc ff ff       	call   8015a8 <uremgap>
  801900:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801903:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801906:	8b 55 08             	mov    0x8(%ebp),%edx
  801909:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801910:	83 ec 08             	sub    $0x8,%esp
  801913:	ff 75 08             	pushl  0x8(%ebp)
  801916:	ff 75 d4             	pushl  -0x2c(%ebp)
  801919:	e8 4c 09 00 00       	call   80226a <sys_allocate_user_mem>
  80191e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801921:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801924:	eb 65                	jmp    80198b <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801926:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80192b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801930:	29 c2                	sub    %eax,%edx
  801932:	89 d0                	mov    %edx,%eax
  801934:	3b 45 08             	cmp    0x8(%ebp),%eax
  801937:	73 07                	jae    801940 <malloc+0x1f9>
  801939:	b8 00 00 00 00       	mov    $0x0,%eax
  80193e:	eb 4b                	jmp    80198b <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801940:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801945:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801948:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80194b:	83 ec 0c             	sub    $0xc,%esp
  80194e:	50                   	push   %eax
  80194f:	e8 25 fc ff ff       	call   801579 <ugetindex>
  801954:	83 c4 10             	add    $0x10,%esp
  801957:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80195a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80195d:	8b 55 08             	mov    0x8(%ebp),%edx
  801960:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801967:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  80196d:	8b 45 08             	mov    0x8(%ebp),%eax
  801970:	01 d0                	add    %edx,%eax
  801972:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801977:	83 ec 08             	sub    $0x8,%esp
  80197a:	ff 75 08             	pushl  0x8(%ebp)
  80197d:	ff 75 d0             	pushl  -0x30(%ebp)
  801980:	e8 e5 08 00 00       	call   80226a <sys_allocate_user_mem>
  801985:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801988:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80198b:	c9                   	leave  
  80198c:	c3                   	ret    

0080198d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80198d:	55                   	push   %ebp
  80198e:	89 e5                	mov    %esp,%ebp
  801990:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801993:	8b 45 08             	mov    0x8(%ebp),%eax
  801996:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801999:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80199c:	85 c0                	test   %eax,%eax
  80199e:	0f 89 fd 01 00 00    	jns    801ba1 <free+0x214>
  8019a4:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019a9:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8019ac:	0f 83 ef 01 00 00    	jae    801ba1 <free+0x214>
  8019b2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019b6:	0f 84 e5 01 00 00    	je     801ba1 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8019bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019bf:	50                   	push   %eax
  8019c0:	e8 b4 fb ff ff       	call   801579 <ugetindex>
  8019c5:	83 c4 04             	add    $0x4,%esp
  8019c8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8019cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ce:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8019d5:	85 c0                	test   %eax,%eax
  8019d7:	74 13                	je     8019ec <free+0x5f>
		free_block(virtual_address);
  8019d9:	83 ec 0c             	sub    $0xc,%esp
  8019dc:	ff 75 08             	pushl  0x8(%ebp)
  8019df:	e8 12 0e 00 00       	call   8027f6 <free_block>
  8019e4:	83 c4 10             	add    $0x10,%esp
		return;
  8019e7:	e9 b9 01 00 00       	jmp    801ba5 <free+0x218>
	}
	uint32 size = usz[index];
  8019ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ef:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019f6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019fc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019ff:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a06:	a1 08 40 80 00       	mov    0x804008,%eax
  801a0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a0e:	eb 1b                	jmp    801a2b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a13:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a16:	73 1e                	jae    801a36 <free+0xa9>
  801a18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a21:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a28:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a2b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a32:	75 dc                	jne    801a10 <free+0x83>
  801a34:	eb 01                	jmp    801a37 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a36:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a37:	83 ec 08             	sub    $0x8,%esp
  801a3a:	ff 75 e0             	pushl  -0x20(%ebp)
  801a3d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a40:	e8 ff fb ff ff       	call   801644 <uaddgap>
  801a45:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801a48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a52:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a58:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801a5f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a62:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a69:	74 55                	je     801ac0 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a6b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a6e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a75:	c1 e8 0c             	shr    $0xc,%eax
  801a78:	89 c2                	mov    %eax,%edx
  801a7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a7d:	01 d0                	add    %edx,%eax
  801a7f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a82:	75 3c                	jne    801ac0 <free+0x133>
			usz[cur] += usz[nxt];
  801a84:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a87:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a8e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a91:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a98:	01 c2                	add    %eax,%edx
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801aa4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aa7:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801aae:	00 00 00 00 
			uremgap(nxt);
  801ab2:	83 ec 0c             	sub    $0xc,%esp
  801ab5:	ff 75 dc             	pushl  -0x24(%ebp)
  801ab8:	e8 eb fa ff ff       	call   8015a8 <uremgap>
  801abd:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801ac0:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801ac7:	74 5b                	je     801b24 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801ac9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801acc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ad3:	c1 e8 0c             	shr    $0xc,%eax
  801ad6:	89 c2                	mov    %eax,%edx
  801ad8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801adb:	01 d0                	add    %edx,%eax
  801add:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ae0:	75 42                	jne    801b24 <free+0x197>
			usz[prv] += usz[cur];
  801ae2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ae5:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801aec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aef:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801af6:	01 c2                	add    %eax,%edx
  801af8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801afb:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b05:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b0c:	00 00 00 00 
			uremgap(cur);
  801b10:	83 ec 0c             	sub    $0xc,%esp
  801b13:	ff 75 e0             	pushl  -0x20(%ebp)
  801b16:	e8 8d fa ff ff       	call   8015a8 <uremgap>
  801b1b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b21:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b24:	83 ec 08             	sub    $0x8,%esp
  801b27:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b2a:	ff 75 ec             	pushl  -0x14(%ebp)
  801b2d:	e8 1c 07 00 00       	call   80224e <sys_free_user_mem>
  801b32:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b35:	eb 5c                	jmp    801b93 <free+0x206>
		uint32 tmp = ULastGap;
  801b37:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b3c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b3f:	83 ec 0c             	sub    $0xc,%esp
  801b42:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b45:	e8 4e fa ff ff       	call   801598 <ugetaddr>
  801b4a:	83 c4 10             	add    $0x10,%esp
  801b4d:	89 c2                	mov    %eax,%edx
  801b4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b52:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b59:	01 c2                	add    %eax,%edx
  801b5b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801b60:	39 c2                	cmp    %eax,%edx
  801b62:	75 40                	jne    801ba4 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b64:	83 ec 0c             	sub    $0xc,%esp
  801b67:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b6a:	e8 29 fa ff ff       	call   801598 <ugetaddr>
  801b6f:	83 c4 10             	add    $0x10,%esp
  801b72:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801b77:	83 ec 0c             	sub    $0xc,%esp
  801b7a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b7d:	e8 26 fa ff ff       	call   8015a8 <uremgap>
  801b82:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b85:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b88:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b8f:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b93:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b98:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b9d:	75 98                	jne    801b37 <free+0x1aa>
  801b9f:	eb 04                	jmp    801ba5 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ba1:	90                   	nop
  801ba2:	eb 01                	jmp    801ba5 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba4:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801ba5:	c9                   	leave  
  801ba6:	c3                   	ret    

00801ba7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801ba7:	55                   	push   %ebp
  801ba8:	89 e5                	mov    %esp,%ebp
  801baa:	83 ec 38             	sub    $0x38,%esp
  801bad:	8b 45 10             	mov    0x10(%ebp),%eax
  801bb0:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bb3:	e8 82 f9 ff ff       	call   80153a <uheap_init>
	if (size == 0) return NULL ;
  801bb8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bbc:	75 0a                	jne    801bc8 <smalloc+0x21>
  801bbe:	b8 00 00 00 00       	mov    $0x0,%eax
  801bc3:	e9 87 00 00 00       	jmp    801c4f <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801bc8:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801bcf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd5:	01 d0                	add    %edx,%eax
  801bd7:	48                   	dec    %eax
  801bd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bde:	ba 00 00 00 00       	mov    $0x0,%edx
  801be3:	f7 75 f4             	divl   -0xc(%ebp)
  801be6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be9:	29 d0                	sub    %edx,%eax
  801beb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801bee:	83 ec 0c             	sub    $0xc,%esp
  801bf1:	ff 75 ec             	pushl  -0x14(%ebp)
  801bf4:	e8 4e fb ff ff       	call   801747 <malloc>
  801bf9:	83 c4 10             	add    $0x10,%esp
  801bfc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801bff:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c03:	75 07                	jne    801c0c <smalloc+0x65>
  801c05:	b8 00 00 00 00       	mov    $0x0,%eax
  801c0a:	eb 43                	jmp    801c4f <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c0c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c10:	ff 75 e8             	pushl  -0x18(%ebp)
  801c13:	50                   	push   %eax
  801c14:	ff 75 0c             	pushl  0xc(%ebp)
  801c17:	ff 75 08             	pushl  0x8(%ebp)
  801c1a:	e8 eb 02 00 00       	call   801f0a <sys_create_shared_object>
  801c1f:	83 c4 10             	add    $0x10,%esp
  801c22:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c25:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c29:	74 0c                	je     801c37 <smalloc+0x90>
  801c2b:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c2f:	74 06                	je     801c37 <smalloc+0x90>
  801c31:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c35:	75 15                	jne    801c4c <smalloc+0xa5>
		free(va);
  801c37:	83 ec 0c             	sub    $0xc,%esp
  801c3a:	ff 75 e8             	pushl  -0x18(%ebp)
  801c3d:	e8 4b fd ff ff       	call   80198d <free>
  801c42:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c45:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4a:	eb 03                	jmp    801c4f <smalloc+0xa8>
	}
	return va;
  801c4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c4f:	c9                   	leave  
  801c50:	c3                   	ret    

00801c51 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c51:	55                   	push   %ebp
  801c52:	89 e5                	mov    %esp,%ebp
  801c54:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c57:	e8 de f8 ff ff       	call   80153a <uheap_init>
	//==============================================================
	int size = 0;
  801c5c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c63:	8b 45 08             	mov    0x8(%ebp),%eax
  801c66:	83 ec 04             	sub    $0x4,%esp
  801c69:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c6c:	52                   	push   %edx
  801c6d:	ff 75 0c             	pushl  0xc(%ebp)
  801c70:	50                   	push   %eax
  801c71:	e8 be 02 00 00       	call   801f34 <sys_get_share_info>
  801c76:	83 c4 10             	add    $0x10,%esp
  801c79:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c7c:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c80:	75 07                	jne    801c89 <sget+0x38>
  801c82:	b8 00 00 00 00       	mov    $0x0,%eax
  801c87:	eb 6b                	jmp    801cf4 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c89:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c90:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c93:	89 c2                	mov    %eax,%edx
  801c95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c98:	01 d0                	add    %edx,%eax
  801c9a:	48                   	dec    %eax
  801c9b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ca1:	ba 00 00 00 00       	mov    $0x0,%edx
  801ca6:	f7 75 f0             	divl   -0x10(%ebp)
  801ca9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cac:	29 d0                	sub    %edx,%eax
  801cae:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801cb1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb4:	83 ec 0c             	sub    $0xc,%esp
  801cb7:	50                   	push   %eax
  801cb8:	e8 8a fa ff ff       	call   801747 <malloc>
  801cbd:	83 c4 10             	add    $0x10,%esp
  801cc0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cc3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cc7:	75 07                	jne    801cd0 <sget+0x7f>
  801cc9:	b8 00 00 00 00       	mov    $0x0,%eax
  801cce:	eb 24                	jmp    801cf4 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801cd0:	83 ec 08             	sub    $0x8,%esp
  801cd3:	ff 75 e8             	pushl  -0x18(%ebp)
  801cd6:	ff 75 f4             	pushl  -0xc(%ebp)
  801cd9:	e8 74 02 00 00       	call   801f52 <sys_get_shared_object>
  801cde:	83 c4 10             	add    $0x10,%esp
  801ce1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801ce4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ce8:	75 05                	jne    801cef <sget+0x9e>
  801cea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ced:	eb 05                	jmp    801cf4 <sget+0xa3>
	else return NULL;
  801cef:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801cf4:	c9                   	leave  
  801cf5:	c3                   	ret    

00801cf6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801cf6:	55                   	push   %ebp
  801cf7:	89 e5                	mov    %esp,%ebp
  801cf9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801cfc:	83 ec 04             	sub    $0x4,%esp
  801cff:	68 68 36 80 00       	push   $0x803668
  801d04:	68 0b 01 00 00       	push   $0x10b
  801d09:	68 8c 36 80 00       	push   $0x80368c
  801d0e:	e8 4e 0e 00 00       	call   802b61 <_panic>

00801d13 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d13:	55                   	push   %ebp
  801d14:	89 e5                	mov    %esp,%ebp
  801d16:	57                   	push   %edi
  801d17:	56                   	push   %esi
  801d18:	53                   	push   %ebx
  801d19:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d22:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d25:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d28:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d2b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d2e:	cd 30                	int    $0x30
  801d30:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d33:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d36:	83 c4 10             	add    $0x10,%esp
  801d39:	5b                   	pop    %ebx
  801d3a:	5e                   	pop    %esi
  801d3b:	5f                   	pop    %edi
  801d3c:	5d                   	pop    %ebp
  801d3d:	c3                   	ret    

00801d3e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d3e:	55                   	push   %ebp
  801d3f:	89 e5                	mov    %esp,%ebp
  801d41:	83 ec 04             	sub    $0x4,%esp
  801d44:	8b 45 10             	mov    0x10(%ebp),%eax
  801d47:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d4a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d4d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d51:	8b 45 08             	mov    0x8(%ebp),%eax
  801d54:	6a 00                	push   $0x0
  801d56:	51                   	push   %ecx
  801d57:	52                   	push   %edx
  801d58:	ff 75 0c             	pushl  0xc(%ebp)
  801d5b:	50                   	push   %eax
  801d5c:	6a 00                	push   $0x0
  801d5e:	e8 b0 ff ff ff       	call   801d13 <syscall>
  801d63:	83 c4 18             	add    $0x18,%esp
}
  801d66:	90                   	nop
  801d67:	c9                   	leave  
  801d68:	c3                   	ret    

00801d69 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d69:	55                   	push   %ebp
  801d6a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d6c:	6a 00                	push   $0x0
  801d6e:	6a 00                	push   $0x0
  801d70:	6a 00                	push   $0x0
  801d72:	6a 00                	push   $0x0
  801d74:	6a 00                	push   $0x0
  801d76:	6a 02                	push   $0x2
  801d78:	e8 96 ff ff ff       	call   801d13 <syscall>
  801d7d:	83 c4 18             	add    $0x18,%esp
}
  801d80:	c9                   	leave  
  801d81:	c3                   	ret    

00801d82 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d82:	55                   	push   %ebp
  801d83:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d85:	6a 00                	push   $0x0
  801d87:	6a 00                	push   $0x0
  801d89:	6a 00                	push   $0x0
  801d8b:	6a 00                	push   $0x0
  801d8d:	6a 00                	push   $0x0
  801d8f:	6a 03                	push   $0x3
  801d91:	e8 7d ff ff ff       	call   801d13 <syscall>
  801d96:	83 c4 18             	add    $0x18,%esp
}
  801d99:	90                   	nop
  801d9a:	c9                   	leave  
  801d9b:	c3                   	ret    

00801d9c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d9c:	55                   	push   %ebp
  801d9d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d9f:	6a 00                	push   $0x0
  801da1:	6a 00                	push   $0x0
  801da3:	6a 00                	push   $0x0
  801da5:	6a 00                	push   $0x0
  801da7:	6a 00                	push   $0x0
  801da9:	6a 04                	push   $0x4
  801dab:	e8 63 ff ff ff       	call   801d13 <syscall>
  801db0:	83 c4 18             	add    $0x18,%esp
}
  801db3:	90                   	nop
  801db4:	c9                   	leave  
  801db5:	c3                   	ret    

00801db6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801db6:	55                   	push   %ebp
  801db7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801db9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	52                   	push   %edx
  801dc6:	50                   	push   %eax
  801dc7:	6a 08                	push   $0x8
  801dc9:	e8 45 ff ff ff       	call   801d13 <syscall>
  801dce:	83 c4 18             	add    $0x18,%esp
}
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
  801dd6:	56                   	push   %esi
  801dd7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801dd8:	8b 75 18             	mov    0x18(%ebp),%esi
  801ddb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dde:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801de1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801de4:	8b 45 08             	mov    0x8(%ebp),%eax
  801de7:	56                   	push   %esi
  801de8:	53                   	push   %ebx
  801de9:	51                   	push   %ecx
  801dea:	52                   	push   %edx
  801deb:	50                   	push   %eax
  801dec:	6a 09                	push   $0x9
  801dee:	e8 20 ff ff ff       	call   801d13 <syscall>
  801df3:	83 c4 18             	add    $0x18,%esp
}
  801df6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801df9:	5b                   	pop    %ebx
  801dfa:	5e                   	pop    %esi
  801dfb:	5d                   	pop    %ebp
  801dfc:	c3                   	ret    

00801dfd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801dfd:	55                   	push   %ebp
  801dfe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e00:	6a 00                	push   $0x0
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	ff 75 08             	pushl  0x8(%ebp)
  801e0b:	6a 0a                	push   $0xa
  801e0d:	e8 01 ff ff ff       	call   801d13 <syscall>
  801e12:	83 c4 18             	add    $0x18,%esp
}
  801e15:	c9                   	leave  
  801e16:	c3                   	ret    

00801e17 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e17:	55                   	push   %ebp
  801e18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 00                	push   $0x0
  801e20:	ff 75 0c             	pushl  0xc(%ebp)
  801e23:	ff 75 08             	pushl  0x8(%ebp)
  801e26:	6a 0b                	push   $0xb
  801e28:	e8 e6 fe ff ff       	call   801d13 <syscall>
  801e2d:	83 c4 18             	add    $0x18,%esp
}
  801e30:	c9                   	leave  
  801e31:	c3                   	ret    

00801e32 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e32:	55                   	push   %ebp
  801e33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 0c                	push   $0xc
  801e41:	e8 cd fe ff ff       	call   801d13 <syscall>
  801e46:	83 c4 18             	add    $0x18,%esp
}
  801e49:	c9                   	leave  
  801e4a:	c3                   	ret    

00801e4b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e4b:	55                   	push   %ebp
  801e4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 0d                	push   $0xd
  801e5a:	e8 b4 fe ff ff       	call   801d13 <syscall>
  801e5f:	83 c4 18             	add    $0x18,%esp
}
  801e62:	c9                   	leave  
  801e63:	c3                   	ret    

00801e64 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e64:	55                   	push   %ebp
  801e65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 0e                	push   $0xe
  801e73:	e8 9b fe ff ff       	call   801d13 <syscall>
  801e78:	83 c4 18             	add    $0x18,%esp
}
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 0f                	push   $0xf
  801e8c:	e8 82 fe ff ff       	call   801d13 <syscall>
  801e91:	83 c4 18             	add    $0x18,%esp
}
  801e94:	c9                   	leave  
  801e95:	c3                   	ret    

00801e96 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e96:	55                   	push   %ebp
  801e97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	ff 75 08             	pushl  0x8(%ebp)
  801ea4:	6a 10                	push   $0x10
  801ea6:	e8 68 fe ff ff       	call   801d13 <syscall>
  801eab:	83 c4 18             	add    $0x18,%esp
}
  801eae:	c9                   	leave  
  801eaf:	c3                   	ret    

00801eb0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801eb0:	55                   	push   %ebp
  801eb1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 11                	push   $0x11
  801ebf:	e8 4f fe ff ff       	call   801d13 <syscall>
  801ec4:	83 c4 18             	add    $0x18,%esp
}
  801ec7:	90                   	nop
  801ec8:	c9                   	leave  
  801ec9:	c3                   	ret    

00801eca <sys_cputc>:

void
sys_cputc(const char c)
{
  801eca:	55                   	push   %ebp
  801ecb:	89 e5                	mov    %esp,%ebp
  801ecd:	83 ec 04             	sub    $0x4,%esp
  801ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ed6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801eda:	6a 00                	push   $0x0
  801edc:	6a 00                	push   $0x0
  801ede:	6a 00                	push   $0x0
  801ee0:	6a 00                	push   $0x0
  801ee2:	50                   	push   %eax
  801ee3:	6a 01                	push   $0x1
  801ee5:	e8 29 fe ff ff       	call   801d13 <syscall>
  801eea:	83 c4 18             	add    $0x18,%esp
}
  801eed:	90                   	nop
  801eee:	c9                   	leave  
  801eef:	c3                   	ret    

00801ef0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801ef0:	55                   	push   %ebp
  801ef1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 00                	push   $0x0
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	6a 14                	push   $0x14
  801eff:	e8 0f fe ff ff       	call   801d13 <syscall>
  801f04:	83 c4 18             	add    $0x18,%esp
}
  801f07:	90                   	nop
  801f08:	c9                   	leave  
  801f09:	c3                   	ret    

00801f0a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f0a:	55                   	push   %ebp
  801f0b:	89 e5                	mov    %esp,%ebp
  801f0d:	83 ec 04             	sub    $0x4,%esp
  801f10:	8b 45 10             	mov    0x10(%ebp),%eax
  801f13:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f16:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f19:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f20:	6a 00                	push   $0x0
  801f22:	51                   	push   %ecx
  801f23:	52                   	push   %edx
  801f24:	ff 75 0c             	pushl  0xc(%ebp)
  801f27:	50                   	push   %eax
  801f28:	6a 15                	push   $0x15
  801f2a:	e8 e4 fd ff ff       	call   801d13 <syscall>
  801f2f:	83 c4 18             	add    $0x18,%esp
}
  801f32:	c9                   	leave  
  801f33:	c3                   	ret    

00801f34 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f34:	55                   	push   %ebp
  801f35:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f37:	8b 55 10             	mov    0x10(%ebp),%edx
  801f3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	52                   	push   %edx
  801f42:	50                   	push   %eax
  801f43:	ff 75 08             	pushl  0x8(%ebp)
  801f46:	6a 16                	push   $0x16
  801f48:	e8 c6 fd ff ff       	call   801d13 <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	52                   	push   %edx
  801f62:	50                   	push   %eax
  801f63:	6a 17                	push   $0x17
  801f65:	e8 a9 fd ff ff       	call   801d13 <syscall>
  801f6a:	83 c4 18             	add    $0x18,%esp
}
  801f6d:	c9                   	leave  
  801f6e:	c3                   	ret    

00801f6f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f6f:	55                   	push   %ebp
  801f70:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f72:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f75:	8b 45 08             	mov    0x8(%ebp),%eax
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	52                   	push   %edx
  801f7f:	50                   	push   %eax
  801f80:	6a 18                	push   $0x18
  801f82:	e8 8c fd ff ff       	call   801d13 <syscall>
  801f87:	83 c4 18             	add    $0x18,%esp
}
  801f8a:	c9                   	leave  
  801f8b:	c3                   	ret    

00801f8c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f8c:	55                   	push   %ebp
  801f8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f92:	6a 00                	push   $0x0
  801f94:	ff 75 14             	pushl  0x14(%ebp)
  801f97:	ff 75 10             	pushl  0x10(%ebp)
  801f9a:	ff 75 0c             	pushl  0xc(%ebp)
  801f9d:	50                   	push   %eax
  801f9e:	6a 19                	push   $0x19
  801fa0:	e8 6e fd ff ff       	call   801d13 <syscall>
  801fa5:	83 c4 18             	add    $0x18,%esp
}
  801fa8:	c9                   	leave  
  801fa9:	c3                   	ret    

00801faa <sys_run_env>:

void sys_run_env(int32 envId)
{
  801faa:	55                   	push   %ebp
  801fab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801fad:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	50                   	push   %eax
  801fb9:	6a 1a                	push   $0x1a
  801fbb:	e8 53 fd ff ff       	call   801d13 <syscall>
  801fc0:	83 c4 18             	add    $0x18,%esp
}
  801fc3:	90                   	nop
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	50                   	push   %eax
  801fd5:	6a 1b                	push   $0x1b
  801fd7:	e8 37 fd ff ff       	call   801d13 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
}
  801fdf:	c9                   	leave  
  801fe0:	c3                   	ret    

00801fe1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801fe1:	55                   	push   %ebp
  801fe2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 00                	push   $0x0
  801fee:	6a 05                	push   $0x5
  801ff0:	e8 1e fd ff ff       	call   801d13 <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 06                	push   $0x6
  802009:	e8 05 fd ff ff       	call   801d13 <syscall>
  80200e:	83 c4 18             	add    $0x18,%esp
}
  802011:	c9                   	leave  
  802012:	c3                   	ret    

00802013 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802013:	55                   	push   %ebp
  802014:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 07                	push   $0x7
  802022:	e8 ec fc ff ff       	call   801d13 <syscall>
  802027:	83 c4 18             	add    $0x18,%esp
}
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_exit_env>:


void sys_exit_env(void)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 1c                	push   $0x1c
  80203b:	e8 d3 fc ff ff       	call   801d13 <syscall>
  802040:	83 c4 18             	add    $0x18,%esp
}
  802043:	90                   	nop
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	ff 75 10             	pushl  0x10(%ebp)
  802050:	ff 75 0c             	pushl  0xc(%ebp)
  802053:	ff 75 08             	pushl  0x8(%ebp)
  802056:	6a 13                	push   $0x13
  802058:	e8 b6 fc ff ff       	call   801d13 <syscall>
  80205d:	83 c4 18             	add    $0x18,%esp
	return ;
  802060:	90                   	nop
}
  802061:	c9                   	leave  
  802062:	c3                   	ret    

00802063 <sys_rcr2>:
uint32 sys_rcr2()
{
  802063:	55                   	push   %ebp
  802064:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 1e                	push   $0x1e
  802072:	e8 9c fc ff ff       	call   801d13 <syscall>
  802077:	83 c4 18             	add    $0x18,%esp
}
  80207a:	c9                   	leave  
  80207b:	c3                   	ret    

0080207c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
  80207f:	83 ec 04             	sub    $0x4,%esp
  802082:	8b 45 08             	mov    0x8(%ebp),%eax
  802085:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802088:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	50                   	push   %eax
  802095:	6a 1f                	push   $0x1f
  802097:	e8 77 fc ff ff       	call   801d13 <syscall>
  80209c:	83 c4 18             	add    $0x18,%esp
	return ;
  80209f:	90                   	nop
}
  8020a0:	c9                   	leave  
  8020a1:	c3                   	ret    

008020a2 <rsttst>:
void rsttst()
{
  8020a2:	55                   	push   %ebp
  8020a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 00                	push   $0x0
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 21                	push   $0x21
  8020b1:	e8 5d fc ff ff       	call   801d13 <syscall>
  8020b6:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b9:	90                   	nop
}
  8020ba:	c9                   	leave  
  8020bb:	c3                   	ret    

008020bc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8020bc:	55                   	push   %ebp
  8020bd:	89 e5                	mov    %esp,%ebp
  8020bf:	83 ec 04             	sub    $0x4,%esp
  8020c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8020c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8020c8:	8b 55 18             	mov    0x18(%ebp),%edx
  8020cb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8020cf:	52                   	push   %edx
  8020d0:	50                   	push   %eax
  8020d1:	ff 75 10             	pushl  0x10(%ebp)
  8020d4:	ff 75 0c             	pushl  0xc(%ebp)
  8020d7:	ff 75 08             	pushl  0x8(%ebp)
  8020da:	6a 20                	push   $0x20
  8020dc:	e8 32 fc ff ff       	call   801d13 <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e4:	90                   	nop
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <chktst>:
void chktst(uint32 n)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	ff 75 08             	pushl  0x8(%ebp)
  8020f5:	6a 22                	push   $0x22
  8020f7:	e8 17 fc ff ff       	call   801d13 <syscall>
  8020fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ff:	90                   	nop
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <inctst>:

void inctst()
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 00                	push   $0x0
  80210f:	6a 23                	push   $0x23
  802111:	e8 fd fb ff ff       	call   801d13 <syscall>
  802116:	83 c4 18             	add    $0x18,%esp
	return ;
  802119:	90                   	nop
}
  80211a:	c9                   	leave  
  80211b:	c3                   	ret    

0080211c <gettst>:
uint32 gettst()
{
  80211c:	55                   	push   %ebp
  80211d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80211f:	6a 00                	push   $0x0
  802121:	6a 00                	push   $0x0
  802123:	6a 00                	push   $0x0
  802125:	6a 00                	push   $0x0
  802127:	6a 00                	push   $0x0
  802129:	6a 24                	push   $0x24
  80212b:	e8 e3 fb ff ff       	call   801d13 <syscall>
  802130:	83 c4 18             	add    $0x18,%esp
}
  802133:	c9                   	leave  
  802134:	c3                   	ret    

00802135 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802135:	55                   	push   %ebp
  802136:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	6a 00                	push   $0x0
  802140:	6a 00                	push   $0x0
  802142:	6a 25                	push   $0x25
  802144:	e8 ca fb ff ff       	call   801d13 <syscall>
  802149:	83 c4 18             	add    $0x18,%esp
  80214c:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802151:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802156:	c9                   	leave  
  802157:	c3                   	ret    

00802158 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802158:	55                   	push   %ebp
  802159:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80215b:	8b 45 08             	mov    0x8(%ebp),%eax
  80215e:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	ff 75 08             	pushl  0x8(%ebp)
  80216e:	6a 26                	push   $0x26
  802170:	e8 9e fb ff ff       	call   801d13 <syscall>
  802175:	83 c4 18             	add    $0x18,%esp
	return ;
  802178:	90                   	nop
}
  802179:	c9                   	leave  
  80217a:	c3                   	ret    

0080217b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80217b:	55                   	push   %ebp
  80217c:	89 e5                	mov    %esp,%ebp
  80217e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80217f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802182:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802185:	8b 55 0c             	mov    0xc(%ebp),%edx
  802188:	8b 45 08             	mov    0x8(%ebp),%eax
  80218b:	6a 00                	push   $0x0
  80218d:	53                   	push   %ebx
  80218e:	51                   	push   %ecx
  80218f:	52                   	push   %edx
  802190:	50                   	push   %eax
  802191:	6a 27                	push   $0x27
  802193:	e8 7b fb ff ff       	call   801d13 <syscall>
  802198:	83 c4 18             	add    $0x18,%esp
}
  80219b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	52                   	push   %edx
  8021b0:	50                   	push   %eax
  8021b1:	6a 28                	push   $0x28
  8021b3:	e8 5b fb ff ff       	call   801d13 <syscall>
  8021b8:	83 c4 18             	add    $0x18,%esp
}
  8021bb:	c9                   	leave  
  8021bc:	c3                   	ret    

008021bd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8021bd:	55                   	push   %ebp
  8021be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8021c0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c9:	6a 00                	push   $0x0
  8021cb:	51                   	push   %ecx
  8021cc:	ff 75 10             	pushl  0x10(%ebp)
  8021cf:	52                   	push   %edx
  8021d0:	50                   	push   %eax
  8021d1:	6a 29                	push   $0x29
  8021d3:	e8 3b fb ff ff       	call   801d13 <syscall>
  8021d8:	83 c4 18             	add    $0x18,%esp
}
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	ff 75 10             	pushl  0x10(%ebp)
  8021e7:	ff 75 0c             	pushl  0xc(%ebp)
  8021ea:	ff 75 08             	pushl  0x8(%ebp)
  8021ed:	6a 12                	push   $0x12
  8021ef:	e8 1f fb ff ff       	call   801d13 <syscall>
  8021f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f7:	90                   	nop
}
  8021f8:	c9                   	leave  
  8021f9:	c3                   	ret    

008021fa <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8021fa:	55                   	push   %ebp
  8021fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8021fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802200:	8b 45 08             	mov    0x8(%ebp),%eax
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	6a 00                	push   $0x0
  802209:	52                   	push   %edx
  80220a:	50                   	push   %eax
  80220b:	6a 2a                	push   $0x2a
  80220d:	e8 01 fb ff ff       	call   801d13 <syscall>
  802212:	83 c4 18             	add    $0x18,%esp
	return;
  802215:	90                   	nop
}
  802216:	c9                   	leave  
  802217:	c3                   	ret    

00802218 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802218:	55                   	push   %ebp
  802219:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80221b:	6a 00                	push   $0x0
  80221d:	6a 00                	push   $0x0
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 2b                	push   $0x2b
  802227:	e8 e7 fa ff ff       	call   801d13 <syscall>
  80222c:	83 c4 18             	add    $0x18,%esp
}
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
  802234:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802237:	83 ec 04             	sub    $0x4,%esp
  80223a:	68 98 36 80 00       	push   $0x803698
  80223f:	68 0a 01 00 00       	push   $0x10a
  802244:	68 a8 36 80 00       	push   $0x8036a8
  802249:	e8 13 09 00 00       	call   802b61 <_panic>

0080224e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80224e:	55                   	push   %ebp
  80224f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	ff 75 0c             	pushl  0xc(%ebp)
  80225a:	ff 75 08             	pushl  0x8(%ebp)
  80225d:	6a 33                	push   $0x33
  80225f:	e8 af fa ff ff       	call   801d13 <syscall>
  802264:	83 c4 18             	add    $0x18,%esp
	return;
  802267:	90                   	nop
}
  802268:	c9                   	leave  
  802269:	c3                   	ret    

0080226a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80226a:	55                   	push   %ebp
  80226b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	6a 00                	push   $0x0
  802273:	ff 75 0c             	pushl  0xc(%ebp)
  802276:	ff 75 08             	pushl  0x8(%ebp)
  802279:	6a 34                	push   $0x34
  80227b:	e8 93 fa ff ff       	call   801d13 <syscall>
  802280:	83 c4 18             	add    $0x18,%esp
	return ;
  802283:	90                   	nop
}
  802284:	c9                   	leave  
  802285:	c3                   	ret    

00802286 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
  802289:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80228c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802293:	eb 36                	jmp    8022cb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802295:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802298:	c1 e0 04             	shl    $0x4,%eax
  80229b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8022a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022a9:	c1 e0 04             	shl    $0x4,%eax
  8022ac:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8022b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ba:	c1 e0 04             	shl    $0x4,%eax
  8022bd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8022c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022c8:	ff 45 fc             	incl   -0x4(%ebp)
  8022cb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8022cf:	7e c4                	jle    802295 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8022d1:	90                   	nop
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
  8022d7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022da:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8022e1:	eb 24                	jmp    802307 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8022e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e6:	c1 e0 04             	shl    $0x4,%eax
  8022e9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8022ee:	8b 00                	mov    (%eax),%eax
  8022f0:	83 ec 04             	sub    $0x4,%esp
  8022f3:	50                   	push   %eax
  8022f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8022f7:	68 b8 36 80 00       	push   $0x8036b8
  8022fc:	e8 54 e3 ff ff       	call   800655 <cprintf>
  802301:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802304:	ff 45 f4             	incl   -0xc(%ebp)
  802307:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80230b:	7e d6                	jle    8022e3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80230d:	90                   	nop
  80230e:	c9                   	leave  
  80230f:	c3                   	ret    

00802310 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802310:	55                   	push   %ebp
  802311:	89 e5                	mov    %esp,%ebp
  802313:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802316:	8b 45 08             	mov    0x8(%ebp),%eax
  802319:	83 e8 0a             	sub    $0xa,%eax
  80231c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80231f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802322:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802325:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802328:	8a 00                	mov    (%eax),%al
  80232a:	0f b6 c0             	movzbl %al,%eax
  80232d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802330:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802333:	ba 01 00 00 00       	mov    $0x1,%edx
  802338:	88 c1                	mov    %al,%cl
  80233a:	d3 e2                	shl    %cl,%edx
  80233c:	89 d0                	mov    %edx,%eax

}
  80233e:	c9                   	leave  
  80233f:	c3                   	ret    

00802340 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802340:	55                   	push   %ebp
  802341:	89 e5                	mov    %esp,%ebp
  802343:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802346:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80234a:	75 0a                	jne    802356 <alloc_block+0x16>
  80234c:	b8 00 00 00 00       	mov    $0x0,%eax
  802351:	e9 9e 04 00 00       	jmp    8027f4 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802356:	8b 45 08             	mov    0x8(%ebp),%eax
  802359:	83 c0 0a             	add    $0xa,%eax
  80235c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80235f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802366:	eb 1e                	jmp    802386 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802368:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80236b:	ba 01 00 00 00       	mov    $0x1,%edx
  802370:	88 c1                	mov    %al,%cl
  802372:	d3 e2                	shl    %cl,%edx
  802374:	89 d0                	mov    %edx,%eax
  802376:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802379:	72 08                	jb     802383 <alloc_block+0x43>
			level=i;
  80237b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80237e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802381:	eb 09                	jmp    80238c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802383:	ff 45 f0             	incl   -0x10(%ebp)
  802386:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80238a:	7e dc                	jle    802368 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80238c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802393:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802396:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802399:	eb 23                	jmp    8023be <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80239b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80239e:	c1 e0 04             	shl    $0x4,%eax
  8023a1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023a6:	8b 00                	mov    (%eax),%eax
  8023a8:	85 c0                	test   %eax,%eax
  8023aa:	74 0f                	je     8023bb <alloc_block+0x7b>
			found = 1;
  8023ac:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8023b9:	eb 09                	jmp    8023c4 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023bb:	ff 45 e4             	incl   -0x1c(%ebp)
  8023be:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8023c2:	7e d7                	jle    80239b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8023c4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023c8:	0f 85 4e 03 00 00    	jne    80271c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8023ce:	e8 f7 f2 ff ff       	call   8016ca <create_buddy_space>
  8023d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8023d6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023da:	75 0a                	jne    8023e6 <alloc_block+0xa6>
  8023dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8023e1:	e9 0e 04 00 00       	jmp    8027f4 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8023e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023e9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8023ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023ef:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8023f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f5:	05 00 08 00 00       	add    $0x800,%eax
  8023fa:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8023fd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802400:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802403:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802406:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80240a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80240d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802410:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802413:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802417:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80241a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80241d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802421:	75 14                	jne    802437 <alloc_block+0xf7>
  802423:	83 ec 04             	sub    $0x4,%esp
  802426:	68 c8 36 80 00       	push   $0x8036c8
  80242b:	6a 5a                	push   $0x5a
  80242d:	68 eb 36 80 00       	push   $0x8036eb
  802432:	e8 2a 07 00 00       	call   802b61 <_panic>
  802437:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80243d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802440:	89 50 02             	mov    %edx,0x2(%eax)
  802443:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802446:	8b 40 02             	mov    0x2(%eax),%eax
  802449:	85 c0                	test   %eax,%eax
  80244b:	74 0d                	je     80245a <alloc_block+0x11a>
  80244d:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802452:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802455:	89 50 06             	mov    %edx,0x6(%eax)
  802458:	eb 08                	jmp    802462 <alloc_block+0x122>
  80245a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245d:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802462:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802465:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80246a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80246d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802474:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802479:	40                   	inc    %eax
  80247a:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80247f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802483:	75 14                	jne    802499 <alloc_block+0x159>
  802485:	83 ec 04             	sub    $0x4,%esp
  802488:	68 c8 36 80 00       	push   $0x8036c8
  80248d:	6a 5b                	push   $0x5b
  80248f:	68 eb 36 80 00       	push   $0x8036eb
  802494:	e8 c8 06 00 00       	call   802b61 <_panic>
  802499:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80249f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a2:	89 50 02             	mov    %edx,0x2(%eax)
  8024a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a8:	8b 40 02             	mov    0x2(%eax),%eax
  8024ab:	85 c0                	test   %eax,%eax
  8024ad:	74 0d                	je     8024bc <alloc_block+0x17c>
  8024af:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024b4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024b7:	89 50 06             	mov    %edx,0x6(%eax)
  8024ba:	eb 08                	jmp    8024c4 <alloc_block+0x184>
  8024bc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024bf:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8024c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c7:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8024cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024d6:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8024db:	40                   	inc    %eax
  8024dc:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  8024e1:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8024e8:	e9 2f 02 00 00       	jmp    80271c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8024ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024f0:	c1 e0 04             	shl    $0x4,%eax
  8024f3:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8024f8:	8b 00                	mov    (%eax),%eax
  8024fa:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8024fd:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802501:	75 14                	jne    802517 <alloc_block+0x1d7>
  802503:	83 ec 04             	sub    $0x4,%esp
  802506:	68 03 37 80 00       	push   $0x803703
  80250b:	6a 62                	push   $0x62
  80250d:	68 eb 36 80 00       	push   $0x8036eb
  802512:	e8 4a 06 00 00       	call   802b61 <_panic>
  802517:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80251a:	8b 40 02             	mov    0x2(%eax),%eax
  80251d:	85 c0                	test   %eax,%eax
  80251f:	74 11                	je     802532 <alloc_block+0x1f2>
  802521:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802524:	8b 40 02             	mov    0x2(%eax),%eax
  802527:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80252a:	8b 52 06             	mov    0x6(%edx),%edx
  80252d:	89 50 06             	mov    %edx,0x6(%eax)
  802530:	eb 14                	jmp    802546 <alloc_block+0x206>
  802532:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802535:	8b 40 06             	mov    0x6(%eax),%eax
  802538:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80253b:	c1 e2 04             	shl    $0x4,%edx
  80253e:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802544:	89 02                	mov    %eax,(%edx)
  802546:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802549:	8b 40 06             	mov    0x6(%eax),%eax
  80254c:	85 c0                	test   %eax,%eax
  80254e:	74 11                	je     802561 <alloc_block+0x221>
  802550:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802553:	8b 40 06             	mov    0x6(%eax),%eax
  802556:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802559:	8b 52 02             	mov    0x2(%edx),%edx
  80255c:	89 50 02             	mov    %edx,0x2(%eax)
  80255f:	eb 14                	jmp    802575 <alloc_block+0x235>
  802561:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802564:	8b 40 02             	mov    0x2(%eax),%eax
  802567:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80256a:	c1 e2 04             	shl    $0x4,%edx
  80256d:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802573:	89 02                	mov    %eax,(%edx)
  802575:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802578:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80257f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802582:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802589:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80258c:	c1 e0 04             	shl    $0x4,%eax
  80258f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802594:	8b 00                	mov    (%eax),%eax
  802596:	8d 50 ff             	lea    -0x1(%eax),%edx
  802599:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80259c:	c1 e0 04             	shl    $0x4,%eax
  80259f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025a4:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025a9:	48                   	dec    %eax
  8025aa:	ba 01 00 00 00       	mov    $0x1,%edx
  8025af:	88 c1                	mov    %al,%cl
  8025b1:	d3 e2                	shl    %cl,%edx
  8025b3:	89 d0                	mov    %edx,%eax
  8025b5:	89 c2                	mov    %eax,%edx
  8025b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ba:	31 d0                	xor    %edx,%eax
  8025bc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8025bf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025c2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8025c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025cb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025ce:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8025d0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025d3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8025d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025da:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8025de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025e4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e7:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8025e9:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8025ed:	75 14                	jne    802603 <alloc_block+0x2c3>
  8025ef:	83 ec 04             	sub    $0x4,%esp
  8025f2:	68 c8 36 80 00       	push   $0x8036c8
  8025f7:	6a 69                	push   $0x69
  8025f9:	68 eb 36 80 00       	push   $0x8036eb
  8025fe:	e8 5e 05 00 00       	call   802b61 <_panic>
  802603:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802606:	48                   	dec    %eax
  802607:	c1 e0 04             	shl    $0x4,%eax
  80260a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80260f:	8b 10                	mov    (%eax),%edx
  802611:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802614:	89 50 02             	mov    %edx,0x2(%eax)
  802617:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80261a:	8b 40 02             	mov    0x2(%eax),%eax
  80261d:	85 c0                	test   %eax,%eax
  80261f:	74 16                	je     802637 <alloc_block+0x2f7>
  802621:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802624:	48                   	dec    %eax
  802625:	c1 e0 04             	shl    $0x4,%eax
  802628:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80262d:	8b 00                	mov    (%eax),%eax
  80262f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802632:	89 50 06             	mov    %edx,0x6(%eax)
  802635:	eb 12                	jmp    802649 <alloc_block+0x309>
  802637:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80263a:	48                   	dec    %eax
  80263b:	c1 e0 04             	shl    $0x4,%eax
  80263e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802644:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802647:	89 02                	mov    %eax,(%edx)
  802649:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264c:	48                   	dec    %eax
  80264d:	c1 e0 04             	shl    $0x4,%eax
  802650:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802656:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802659:	89 02                	mov    %eax,(%edx)
  80265b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802665:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802668:	48                   	dec    %eax
  802669:	89 c2                	mov    %eax,%edx
  80266b:	c1 e2 04             	shl    $0x4,%edx
  80266e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802674:	8b 12                	mov    (%edx),%edx
  802676:	42                   	inc    %edx
  802677:	c1 e0 04             	shl    $0x4,%eax
  80267a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80267f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802681:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802685:	75 14                	jne    80269b <alloc_block+0x35b>
  802687:	83 ec 04             	sub    $0x4,%esp
  80268a:	68 c8 36 80 00       	push   $0x8036c8
  80268f:	6a 6a                	push   $0x6a
  802691:	68 eb 36 80 00       	push   $0x8036eb
  802696:	e8 c6 04 00 00       	call   802b61 <_panic>
  80269b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269e:	48                   	dec    %eax
  80269f:	c1 e0 04             	shl    $0x4,%eax
  8026a2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026a7:	8b 10                	mov    (%eax),%edx
  8026a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ac:	89 50 02             	mov    %edx,0x2(%eax)
  8026af:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b2:	8b 40 02             	mov    0x2(%eax),%eax
  8026b5:	85 c0                	test   %eax,%eax
  8026b7:	74 16                	je     8026cf <alloc_block+0x38f>
  8026b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026bc:	48                   	dec    %eax
  8026bd:	c1 e0 04             	shl    $0x4,%eax
  8026c0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026c5:	8b 00                	mov    (%eax),%eax
  8026c7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026ca:	89 50 06             	mov    %edx,0x6(%eax)
  8026cd:	eb 12                	jmp    8026e1 <alloc_block+0x3a1>
  8026cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d2:	48                   	dec    %eax
  8026d3:	c1 e0 04             	shl    $0x4,%eax
  8026d6:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8026dc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026df:	89 02                	mov    %eax,(%edx)
  8026e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e4:	48                   	dec    %eax
  8026e5:	c1 e0 04             	shl    $0x4,%eax
  8026e8:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8026ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f1:	89 02                	mov    %eax,(%edx)
  8026f3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802700:	48                   	dec    %eax
  802701:	89 c2                	mov    %eax,%edx
  802703:	c1 e2 04             	shl    $0x4,%edx
  802706:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80270c:	8b 12                	mov    (%edx),%edx
  80270e:	42                   	inc    %edx
  80270f:	c1 e0 04             	shl    $0x4,%eax
  802712:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802717:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802719:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80271c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802722:	0f 87 c5 fd ff ff    	ja     8024ed <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802728:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80272b:	c1 e0 04             	shl    $0x4,%eax
  80272e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802733:	8b 00                	mov    (%eax),%eax
  802735:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802738:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80273c:	75 14                	jne    802752 <alloc_block+0x412>
  80273e:	83 ec 04             	sub    $0x4,%esp
  802741:	68 03 37 80 00       	push   $0x803703
  802746:	6a 6e                	push   $0x6e
  802748:	68 eb 36 80 00       	push   $0x8036eb
  80274d:	e8 0f 04 00 00       	call   802b61 <_panic>
  802752:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802755:	8b 40 02             	mov    0x2(%eax),%eax
  802758:	85 c0                	test   %eax,%eax
  80275a:	74 11                	je     80276d <alloc_block+0x42d>
  80275c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80275f:	8b 40 02             	mov    0x2(%eax),%eax
  802762:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802765:	8b 52 06             	mov    0x6(%edx),%edx
  802768:	89 50 06             	mov    %edx,0x6(%eax)
  80276b:	eb 14                	jmp    802781 <alloc_block+0x441>
  80276d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802770:	8b 40 06             	mov    0x6(%eax),%eax
  802773:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802776:	c1 e2 04             	shl    $0x4,%edx
  802779:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80277f:	89 02                	mov    %eax,(%edx)
  802781:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802784:	8b 40 06             	mov    0x6(%eax),%eax
  802787:	85 c0                	test   %eax,%eax
  802789:	74 11                	je     80279c <alloc_block+0x45c>
  80278b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80278e:	8b 40 06             	mov    0x6(%eax),%eax
  802791:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802794:	8b 52 02             	mov    0x2(%edx),%edx
  802797:	89 50 02             	mov    %edx,0x2(%eax)
  80279a:	eb 14                	jmp    8027b0 <alloc_block+0x470>
  80279c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80279f:	8b 40 02             	mov    0x2(%eax),%eax
  8027a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027a5:	c1 e2 04             	shl    $0x4,%edx
  8027a8:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8027ae:	89 02                	mov    %eax,(%edx)
  8027b0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027b3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027ba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027bd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c7:	c1 e0 04             	shl    $0x4,%eax
  8027ca:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027cf:	8b 00                	mov    (%eax),%eax
  8027d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d7:	c1 e0 04             	shl    $0x4,%eax
  8027da:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027df:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8027e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8027e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027eb:	83 c0 0a             	add    $0xa,%eax
  8027ee:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8027f1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
  8027f9:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8027fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ff:	83 e8 0a             	sub    $0xa,%eax
  802802:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802805:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802808:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80280b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802812:	e9 1a 01 00 00       	jmp    802931 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802817:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80281a:	83 c0 0a             	add    $0xa,%eax
  80281d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802820:	ff 75 ec             	pushl  -0x14(%ebp)
  802823:	e8 e8 fa ff ff       	call   802310 <get_block_size>
  802828:	83 c4 04             	add    $0x4,%esp
  80282b:	33 45 f4             	xor    -0xc(%ebp),%eax
  80282e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802831:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802834:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802837:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80283a:	8a 40 01             	mov    0x1(%eax),%al
  80283d:	3c 01                	cmp    $0x1,%al
  80283f:	0f 85 f9 00 00 00    	jne    80293e <free_block+0x148>
  802845:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802848:	8a 10                	mov    (%eax),%dl
  80284a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284d:	8a 00                	mov    (%eax),%al
  80284f:	38 c2                	cmp    %al,%dl
  802851:	0f 85 e7 00 00 00    	jne    80293e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802857:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80285a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80285d:	73 06                	jae    802865 <free_block+0x6f>
  80285f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802862:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802865:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802869:	75 17                	jne    802882 <free_block+0x8c>
  80286b:	83 ec 04             	sub    $0x4,%esp
  80286e:	68 03 37 80 00       	push   $0x803703
  802873:	68 83 00 00 00       	push   $0x83
  802878:	68 eb 36 80 00       	push   $0x8036eb
  80287d:	e8 df 02 00 00       	call   802b61 <_panic>
  802882:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802885:	8b 40 02             	mov    0x2(%eax),%eax
  802888:	85 c0                	test   %eax,%eax
  80288a:	74 11                	je     80289d <free_block+0xa7>
  80288c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288f:	8b 40 02             	mov    0x2(%eax),%eax
  802892:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802895:	8b 52 06             	mov    0x6(%edx),%edx
  802898:	89 50 06             	mov    %edx,0x6(%eax)
  80289b:	eb 19                	jmp    8028b6 <free_block+0xc0>
  80289d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a0:	8a 00                	mov    (%eax),%al
  8028a2:	0f b6 d0             	movzbl %al,%edx
  8028a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a8:	8b 40 06             	mov    0x6(%eax),%eax
  8028ab:	c1 e2 04             	shl    $0x4,%edx
  8028ae:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8028b4:	89 02                	mov    %eax,(%edx)
  8028b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b9:	8b 40 06             	mov    0x6(%eax),%eax
  8028bc:	85 c0                	test   %eax,%eax
  8028be:	74 11                	je     8028d1 <free_block+0xdb>
  8028c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c3:	8b 40 06             	mov    0x6(%eax),%eax
  8028c6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028c9:	8b 52 02             	mov    0x2(%edx),%edx
  8028cc:	89 50 02             	mov    %edx,0x2(%eax)
  8028cf:	eb 19                	jmp    8028ea <free_block+0xf4>
  8028d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d4:	8a 00                	mov    (%eax),%al
  8028d6:	0f b6 d0             	movzbl %al,%edx
  8028d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028dc:	8b 40 02             	mov    0x2(%eax),%eax
  8028df:	c1 e2 04             	shl    $0x4,%edx
  8028e2:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8028e8:	89 02                	mov    %eax,(%edx)
  8028ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028f4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802901:	8a 00                	mov    (%eax),%al
  802903:	0f b6 c0             	movzbl %al,%eax
  802906:	89 c2                	mov    %eax,%edx
  802908:	c1 e2 04             	shl    $0x4,%edx
  80290b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802911:	8b 12                	mov    (%edx),%edx
  802913:	4a                   	dec    %edx
  802914:	c1 e0 04             	shl    $0x4,%eax
  802917:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80291c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80291e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802921:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802924:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802927:	8a 00                	mov    (%eax),%al
  802929:	8d 50 01             	lea    0x1(%eax),%edx
  80292c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802934:	8a 00                	mov    (%eax),%al
  802936:	3c 0b                	cmp    $0xb,%al
  802938:	0f 86 d9 fe ff ff    	jbe    802817 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80293e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802941:	8a 00                	mov    (%eax),%al
  802943:	3c 0b                	cmp    $0xb,%al
  802945:	76 1c                	jbe    802963 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802947:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80294a:	83 c0 0a             	add    $0xa,%eax
  80294d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802950:	83 ec 0c             	sub    $0xc,%esp
  802953:	ff 75 e0             	pushl  -0x20(%ebp)
  802956:	e8 b9 ed ff ff       	call   801714 <delete_buddy_space>
  80295b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80295e:	e9 af 00 00 00       	jmp    802a12 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802963:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802967:	75 17                	jne    802980 <free_block+0x18a>
  802969:	83 ec 04             	sub    $0x4,%esp
  80296c:	68 c8 36 80 00       	push   $0x8036c8
  802971:	68 8d 00 00 00       	push   $0x8d
  802976:	68 eb 36 80 00       	push   $0x8036eb
  80297b:	e8 e1 01 00 00       	call   802b61 <_panic>
  802980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802983:	8a 00                	mov    (%eax),%al
  802985:	0f b6 c0             	movzbl %al,%eax
  802988:	c1 e0 04             	shl    $0x4,%eax
  80298b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802990:	8b 10                	mov    (%eax),%edx
  802992:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802995:	89 50 02             	mov    %edx,0x2(%eax)
  802998:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299b:	8b 40 02             	mov    0x2(%eax),%eax
  80299e:	85 c0                	test   %eax,%eax
  8029a0:	74 1a                	je     8029bc <free_block+0x1c6>
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	0f b6 c0             	movzbl %al,%eax
  8029aa:	c1 e0 04             	shl    $0x4,%eax
  8029ad:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029b2:	8b 00                	mov    (%eax),%eax
  8029b4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029b7:	89 50 06             	mov    %edx,0x6(%eax)
  8029ba:	eb 16                	jmp    8029d2 <free_block+0x1dc>
  8029bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029bf:	8a 00                	mov    (%eax),%al
  8029c1:	0f b6 c0             	movzbl %al,%eax
  8029c4:	c1 e0 04             	shl    $0x4,%eax
  8029c7:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8029cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d0:	89 02                	mov    %eax,(%edx)
  8029d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d5:	8a 00                	mov    (%eax),%al
  8029d7:	0f b6 c0             	movzbl %al,%eax
  8029da:	c1 e0 04             	shl    $0x4,%eax
  8029dd:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8029e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e6:	89 02                	mov    %eax,(%edx)
  8029e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029eb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f5:	8a 00                	mov    (%eax),%al
  8029f7:	0f b6 c0             	movzbl %al,%eax
  8029fa:	89 c2                	mov    %eax,%edx
  8029fc:	c1 e2 04             	shl    $0x4,%edx
  8029ff:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a05:	8b 12                	mov    (%edx),%edx
  802a07:	42                   	inc    %edx
  802a08:	c1 e0 04             	shl    $0x4,%eax
  802a0b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a10:	89 10                	mov    %edx,(%eax)
}
  802a12:	90                   	nop
  802a13:	c9                   	leave  
  802a14:	c3                   	ret    

00802a15 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a15:	55                   	push   %ebp
  802a16:	89 e5                	mov    %esp,%ebp
  802a18:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a1b:	83 ec 04             	sub    $0x4,%esp
  802a1e:	68 24 37 80 00       	push   $0x803724
  802a23:	68 9c 00 00 00       	push   $0x9c
  802a28:	68 eb 36 80 00       	push   $0x8036eb
  802a2d:	e8 2f 01 00 00       	call   802b61 <_panic>

00802a32 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802a32:	55                   	push   %ebp
  802a33:	89 e5                	mov    %esp,%ebp
  802a35:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802a38:	83 ec 04             	sub    $0x4,%esp
  802a3b:	68 48 37 80 00       	push   $0x803748
  802a40:	6a 07                	push   $0x7
  802a42:	68 77 37 80 00       	push   $0x803777
  802a47:	e8 15 01 00 00       	call   802b61 <_panic>

00802a4c <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802a4c:	55                   	push   %ebp
  802a4d:	89 e5                	mov    %esp,%ebp
  802a4f:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802a52:	83 ec 04             	sub    $0x4,%esp
  802a55:	68 88 37 80 00       	push   $0x803788
  802a5a:	6a 0b                	push   $0xb
  802a5c:	68 77 37 80 00       	push   $0x803777
  802a61:	e8 fb 00 00 00       	call   802b61 <_panic>

00802a66 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802a66:	55                   	push   %ebp
  802a67:	89 e5                	mov    %esp,%ebp
  802a69:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802a6c:	83 ec 04             	sub    $0x4,%esp
  802a6f:	68 b4 37 80 00       	push   $0x8037b4
  802a74:	6a 10                	push   $0x10
  802a76:	68 77 37 80 00       	push   $0x803777
  802a7b:	e8 e1 00 00 00       	call   802b61 <_panic>

00802a80 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802a80:	55                   	push   %ebp
  802a81:	89 e5                	mov    %esp,%ebp
  802a83:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802a86:	83 ec 04             	sub    $0x4,%esp
  802a89:	68 e4 37 80 00       	push   $0x8037e4
  802a8e:	6a 15                	push   $0x15
  802a90:	68 77 37 80 00       	push   $0x803777
  802a95:	e8 c7 00 00 00       	call   802b61 <_panic>

00802a9a <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802a9a:	55                   	push   %ebp
  802a9b:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa0:	8b 40 10             	mov    0x10(%eax),%eax
}
  802aa3:	5d                   	pop    %ebp
  802aa4:	c3                   	ret    

00802aa5 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802aa5:	55                   	push   %ebp
  802aa6:	89 e5                	mov    %esp,%ebp
  802aa8:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802aab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802aaf:	74 1c                	je     802acd <init_uspinlock+0x28>
  802ab1:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802ab5:	74 16                	je     802acd <init_uspinlock+0x28>
  802ab7:	68 14 38 80 00       	push   $0x803814
  802abc:	68 33 38 80 00       	push   $0x803833
  802ac1:	6a 15                	push   $0x15
  802ac3:	68 48 38 80 00       	push   $0x803848
  802ac8:	e8 94 00 00 00       	call   802b61 <_panic>
	strcpy(lk->name, name);
  802acd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad0:	83 c0 04             	add    $0x4,%eax
  802ad3:	83 ec 08             	sub    $0x8,%esp
  802ad6:	ff 75 0c             	pushl  0xc(%ebp)
  802ad9:	50                   	push   %eax
  802ada:	e8 9e e2 ff ff       	call   800d7d <strcpy>
  802adf:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802ae2:	b8 01 00 00 00       	mov    $0x1,%eax
  802ae7:	2b 45 10             	sub    0x10(%ebp),%eax
  802aea:	89 c2                	mov    %eax,%edx
  802aec:	8b 45 08             	mov    0x8(%ebp),%eax
  802aef:	89 10                	mov    %edx,(%eax)
}
  802af1:	90                   	nop
  802af2:	c9                   	leave  
  802af3:	c3                   	ret    

00802af4 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802af4:	55                   	push   %ebp
  802af5:	89 e5                	mov    %esp,%ebp
  802af7:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802afa:	90                   	nop
  802afb:	8b 45 08             	mov    0x8(%ebp),%eax
  802afe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b01:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802b08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b0e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b11:	f0 87 02             	lock xchg %eax,(%edx)
  802b14:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802b17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b1a:	85 c0                	test   %eax,%eax
  802b1c:	75 dd                	jne    802afb <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802b1e:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802b23:	90                   	nop
  802b24:	c9                   	leave  
  802b25:	c3                   	ret    

00802b26 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802b26:	55                   	push   %ebp
  802b27:	89 e5                	mov    %esp,%ebp
  802b29:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2f:	8b 00                	mov    (%eax),%eax
  802b31:	85 c0                	test   %eax,%eax
  802b33:	75 18                	jne    802b4d <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802b35:	8b 45 08             	mov    0x8(%ebp),%eax
  802b38:	83 c0 04             	add    $0x4,%eax
  802b3b:	50                   	push   %eax
  802b3c:	68 58 38 80 00       	push   $0x803858
  802b41:	6a 30                	push   $0x30
  802b43:	68 48 38 80 00       	push   $0x803848
  802b48:	e8 14 00 00 00       	call   802b61 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802b4d:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802b52:	8b 45 08             	mov    0x8(%ebp),%eax
  802b55:	8b 55 08             	mov    0x8(%ebp),%edx
  802b58:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802b5e:	90                   	nop
  802b5f:	c9                   	leave  
  802b60:	c3                   	ret    

00802b61 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802b61:	55                   	push   %ebp
  802b62:	89 e5                	mov    %esp,%ebp
  802b64:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802b67:	8d 45 10             	lea    0x10(%ebp),%eax
  802b6a:	83 c0 04             	add    $0x4,%eax
  802b6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802b70:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b75:	85 c0                	test   %eax,%eax
  802b77:	74 16                	je     802b8f <_panic+0x2e>
		cprintf("%s: ", argv0);
  802b79:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b7e:	83 ec 08             	sub    $0x8,%esp
  802b81:	50                   	push   %eax
  802b82:	68 78 38 80 00       	push   $0x803878
  802b87:	e8 c9 da ff ff       	call   800655 <cprintf>
  802b8c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b8f:	a1 04 40 80 00       	mov    0x804004,%eax
  802b94:	83 ec 0c             	sub    $0xc,%esp
  802b97:	ff 75 0c             	pushl  0xc(%ebp)
  802b9a:	ff 75 08             	pushl  0x8(%ebp)
  802b9d:	50                   	push   %eax
  802b9e:	68 80 38 80 00       	push   $0x803880
  802ba3:	6a 74                	push   $0x74
  802ba5:	e8 d8 da ff ff       	call   800682 <cprintf_colored>
  802baa:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802bad:	8b 45 10             	mov    0x10(%ebp),%eax
  802bb0:	83 ec 08             	sub    $0x8,%esp
  802bb3:	ff 75 f4             	pushl  -0xc(%ebp)
  802bb6:	50                   	push   %eax
  802bb7:	e8 2a da ff ff       	call   8005e6 <vcprintf>
  802bbc:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802bbf:	83 ec 08             	sub    $0x8,%esp
  802bc2:	6a 00                	push   $0x0
  802bc4:	68 a8 38 80 00       	push   $0x8038a8
  802bc9:	e8 18 da ff ff       	call   8005e6 <vcprintf>
  802bce:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802bd1:	e8 91 d9 ff ff       	call   800567 <exit>

	// should not return here
	while (1) ;
  802bd6:	eb fe                	jmp    802bd6 <_panic+0x75>

00802bd8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802bd8:	55                   	push   %ebp
  802bd9:	89 e5                	mov    %esp,%ebp
  802bdb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802bde:	a1 20 40 80 00       	mov    0x804020,%eax
  802be3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802be9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bec:	39 c2                	cmp    %eax,%edx
  802bee:	74 14                	je     802c04 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802bf0:	83 ec 04             	sub    $0x4,%esp
  802bf3:	68 ac 38 80 00       	push   $0x8038ac
  802bf8:	6a 26                	push   $0x26
  802bfa:	68 f8 38 80 00       	push   $0x8038f8
  802bff:	e8 5d ff ff ff       	call   802b61 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802c04:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802c0b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802c12:	e9 c5 00 00 00       	jmp    802cdc <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802c17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c1a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c21:	8b 45 08             	mov    0x8(%ebp),%eax
  802c24:	01 d0                	add    %edx,%eax
  802c26:	8b 00                	mov    (%eax),%eax
  802c28:	85 c0                	test   %eax,%eax
  802c2a:	75 08                	jne    802c34 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802c2c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802c2f:	e9 a5 00 00 00       	jmp    802cd9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802c34:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c3b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802c42:	eb 69                	jmp    802cad <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802c44:	a1 20 40 80 00       	mov    0x804020,%eax
  802c49:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c4f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c52:	89 d0                	mov    %edx,%eax
  802c54:	01 c0                	add    %eax,%eax
  802c56:	01 d0                	add    %edx,%eax
  802c58:	c1 e0 03             	shl    $0x3,%eax
  802c5b:	01 c8                	add    %ecx,%eax
  802c5d:	8a 40 04             	mov    0x4(%eax),%al
  802c60:	84 c0                	test   %al,%al
  802c62:	75 46                	jne    802caa <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c64:	a1 20 40 80 00       	mov    0x804020,%eax
  802c69:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c6f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c72:	89 d0                	mov    %edx,%eax
  802c74:	01 c0                	add    %eax,%eax
  802c76:	01 d0                	add    %edx,%eax
  802c78:	c1 e0 03             	shl    $0x3,%eax
  802c7b:	01 c8                	add    %ecx,%eax
  802c7d:	8b 00                	mov    (%eax),%eax
  802c7f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c82:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c85:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c8a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c8f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c96:	8b 45 08             	mov    0x8(%ebp),%eax
  802c99:	01 c8                	add    %ecx,%eax
  802c9b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c9d:	39 c2                	cmp    %eax,%edx
  802c9f:	75 09                	jne    802caa <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802ca1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802ca8:	eb 15                	jmp    802cbf <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802caa:	ff 45 e8             	incl   -0x18(%ebp)
  802cad:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802cb8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cbb:	39 c2                	cmp    %eax,%edx
  802cbd:	77 85                	ja     802c44 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802cbf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802cc3:	75 14                	jne    802cd9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802cc5:	83 ec 04             	sub    $0x4,%esp
  802cc8:	68 04 39 80 00       	push   $0x803904
  802ccd:	6a 3a                	push   $0x3a
  802ccf:	68 f8 38 80 00       	push   $0x8038f8
  802cd4:	e8 88 fe ff ff       	call   802b61 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802cd9:	ff 45 f0             	incl   -0x10(%ebp)
  802cdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cdf:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802ce2:	0f 8c 2f ff ff ff    	jl     802c17 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802ce8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cef:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802cf6:	eb 26                	jmp    802d1e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802cf8:	a1 20 40 80 00       	mov    0x804020,%eax
  802cfd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802d03:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d06:	89 d0                	mov    %edx,%eax
  802d08:	01 c0                	add    %eax,%eax
  802d0a:	01 d0                	add    %edx,%eax
  802d0c:	c1 e0 03             	shl    $0x3,%eax
  802d0f:	01 c8                	add    %ecx,%eax
  802d11:	8a 40 04             	mov    0x4(%eax),%al
  802d14:	3c 01                	cmp    $0x1,%al
  802d16:	75 03                	jne    802d1b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802d18:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d1b:	ff 45 e0             	incl   -0x20(%ebp)
  802d1e:	a1 20 40 80 00       	mov    0x804020,%eax
  802d23:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d2c:	39 c2                	cmp    %eax,%edx
  802d2e:	77 c8                	ja     802cf8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802d30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d33:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802d36:	74 14                	je     802d4c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802d38:	83 ec 04             	sub    $0x4,%esp
  802d3b:	68 58 39 80 00       	push   $0x803958
  802d40:	6a 44                	push   $0x44
  802d42:	68 f8 38 80 00       	push   $0x8038f8
  802d47:	e8 15 fe ff ff       	call   802b61 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d4c:	90                   	nop
  802d4d:	c9                   	leave  
  802d4e:	c3                   	ret    
  802d4f:	90                   	nop

00802d50 <__udivdi3>:
  802d50:	55                   	push   %ebp
  802d51:	57                   	push   %edi
  802d52:	56                   	push   %esi
  802d53:	53                   	push   %ebx
  802d54:	83 ec 1c             	sub    $0x1c,%esp
  802d57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802d5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802d5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802d67:	89 ca                	mov    %ecx,%edx
  802d69:	89 f8                	mov    %edi,%eax
  802d6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802d6f:	85 f6                	test   %esi,%esi
  802d71:	75 2d                	jne    802da0 <__udivdi3+0x50>
  802d73:	39 cf                	cmp    %ecx,%edi
  802d75:	77 65                	ja     802ddc <__udivdi3+0x8c>
  802d77:	89 fd                	mov    %edi,%ebp
  802d79:	85 ff                	test   %edi,%edi
  802d7b:	75 0b                	jne    802d88 <__udivdi3+0x38>
  802d7d:	b8 01 00 00 00       	mov    $0x1,%eax
  802d82:	31 d2                	xor    %edx,%edx
  802d84:	f7 f7                	div    %edi
  802d86:	89 c5                	mov    %eax,%ebp
  802d88:	31 d2                	xor    %edx,%edx
  802d8a:	89 c8                	mov    %ecx,%eax
  802d8c:	f7 f5                	div    %ebp
  802d8e:	89 c1                	mov    %eax,%ecx
  802d90:	89 d8                	mov    %ebx,%eax
  802d92:	f7 f5                	div    %ebp
  802d94:	89 cf                	mov    %ecx,%edi
  802d96:	89 fa                	mov    %edi,%edx
  802d98:	83 c4 1c             	add    $0x1c,%esp
  802d9b:	5b                   	pop    %ebx
  802d9c:	5e                   	pop    %esi
  802d9d:	5f                   	pop    %edi
  802d9e:	5d                   	pop    %ebp
  802d9f:	c3                   	ret    
  802da0:	39 ce                	cmp    %ecx,%esi
  802da2:	77 28                	ja     802dcc <__udivdi3+0x7c>
  802da4:	0f bd fe             	bsr    %esi,%edi
  802da7:	83 f7 1f             	xor    $0x1f,%edi
  802daa:	75 40                	jne    802dec <__udivdi3+0x9c>
  802dac:	39 ce                	cmp    %ecx,%esi
  802dae:	72 0a                	jb     802dba <__udivdi3+0x6a>
  802db0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802db4:	0f 87 9e 00 00 00    	ja     802e58 <__udivdi3+0x108>
  802dba:	b8 01 00 00 00       	mov    $0x1,%eax
  802dbf:	89 fa                	mov    %edi,%edx
  802dc1:	83 c4 1c             	add    $0x1c,%esp
  802dc4:	5b                   	pop    %ebx
  802dc5:	5e                   	pop    %esi
  802dc6:	5f                   	pop    %edi
  802dc7:	5d                   	pop    %ebp
  802dc8:	c3                   	ret    
  802dc9:	8d 76 00             	lea    0x0(%esi),%esi
  802dcc:	31 ff                	xor    %edi,%edi
  802dce:	31 c0                	xor    %eax,%eax
  802dd0:	89 fa                	mov    %edi,%edx
  802dd2:	83 c4 1c             	add    $0x1c,%esp
  802dd5:	5b                   	pop    %ebx
  802dd6:	5e                   	pop    %esi
  802dd7:	5f                   	pop    %edi
  802dd8:	5d                   	pop    %ebp
  802dd9:	c3                   	ret    
  802dda:	66 90                	xchg   %ax,%ax
  802ddc:	89 d8                	mov    %ebx,%eax
  802dde:	f7 f7                	div    %edi
  802de0:	31 ff                	xor    %edi,%edi
  802de2:	89 fa                	mov    %edi,%edx
  802de4:	83 c4 1c             	add    $0x1c,%esp
  802de7:	5b                   	pop    %ebx
  802de8:	5e                   	pop    %esi
  802de9:	5f                   	pop    %edi
  802dea:	5d                   	pop    %ebp
  802deb:	c3                   	ret    
  802dec:	bd 20 00 00 00       	mov    $0x20,%ebp
  802df1:	89 eb                	mov    %ebp,%ebx
  802df3:	29 fb                	sub    %edi,%ebx
  802df5:	89 f9                	mov    %edi,%ecx
  802df7:	d3 e6                	shl    %cl,%esi
  802df9:	89 c5                	mov    %eax,%ebp
  802dfb:	88 d9                	mov    %bl,%cl
  802dfd:	d3 ed                	shr    %cl,%ebp
  802dff:	89 e9                	mov    %ebp,%ecx
  802e01:	09 f1                	or     %esi,%ecx
  802e03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802e07:	89 f9                	mov    %edi,%ecx
  802e09:	d3 e0                	shl    %cl,%eax
  802e0b:	89 c5                	mov    %eax,%ebp
  802e0d:	89 d6                	mov    %edx,%esi
  802e0f:	88 d9                	mov    %bl,%cl
  802e11:	d3 ee                	shr    %cl,%esi
  802e13:	89 f9                	mov    %edi,%ecx
  802e15:	d3 e2                	shl    %cl,%edx
  802e17:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e1b:	88 d9                	mov    %bl,%cl
  802e1d:	d3 e8                	shr    %cl,%eax
  802e1f:	09 c2                	or     %eax,%edx
  802e21:	89 d0                	mov    %edx,%eax
  802e23:	89 f2                	mov    %esi,%edx
  802e25:	f7 74 24 0c          	divl   0xc(%esp)
  802e29:	89 d6                	mov    %edx,%esi
  802e2b:	89 c3                	mov    %eax,%ebx
  802e2d:	f7 e5                	mul    %ebp
  802e2f:	39 d6                	cmp    %edx,%esi
  802e31:	72 19                	jb     802e4c <__udivdi3+0xfc>
  802e33:	74 0b                	je     802e40 <__udivdi3+0xf0>
  802e35:	89 d8                	mov    %ebx,%eax
  802e37:	31 ff                	xor    %edi,%edi
  802e39:	e9 58 ff ff ff       	jmp    802d96 <__udivdi3+0x46>
  802e3e:	66 90                	xchg   %ax,%ax
  802e40:	8b 54 24 08          	mov    0x8(%esp),%edx
  802e44:	89 f9                	mov    %edi,%ecx
  802e46:	d3 e2                	shl    %cl,%edx
  802e48:	39 c2                	cmp    %eax,%edx
  802e4a:	73 e9                	jae    802e35 <__udivdi3+0xe5>
  802e4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802e4f:	31 ff                	xor    %edi,%edi
  802e51:	e9 40 ff ff ff       	jmp    802d96 <__udivdi3+0x46>
  802e56:	66 90                	xchg   %ax,%ax
  802e58:	31 c0                	xor    %eax,%eax
  802e5a:	e9 37 ff ff ff       	jmp    802d96 <__udivdi3+0x46>
  802e5f:	90                   	nop

00802e60 <__umoddi3>:
  802e60:	55                   	push   %ebp
  802e61:	57                   	push   %edi
  802e62:	56                   	push   %esi
  802e63:	53                   	push   %ebx
  802e64:	83 ec 1c             	sub    $0x1c,%esp
  802e67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802e6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802e6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802e77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802e7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802e7f:	89 f3                	mov    %esi,%ebx
  802e81:	89 fa                	mov    %edi,%edx
  802e83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e87:	89 34 24             	mov    %esi,(%esp)
  802e8a:	85 c0                	test   %eax,%eax
  802e8c:	75 1a                	jne    802ea8 <__umoddi3+0x48>
  802e8e:	39 f7                	cmp    %esi,%edi
  802e90:	0f 86 a2 00 00 00    	jbe    802f38 <__umoddi3+0xd8>
  802e96:	89 c8                	mov    %ecx,%eax
  802e98:	89 f2                	mov    %esi,%edx
  802e9a:	f7 f7                	div    %edi
  802e9c:	89 d0                	mov    %edx,%eax
  802e9e:	31 d2                	xor    %edx,%edx
  802ea0:	83 c4 1c             	add    $0x1c,%esp
  802ea3:	5b                   	pop    %ebx
  802ea4:	5e                   	pop    %esi
  802ea5:	5f                   	pop    %edi
  802ea6:	5d                   	pop    %ebp
  802ea7:	c3                   	ret    
  802ea8:	39 f0                	cmp    %esi,%eax
  802eaa:	0f 87 ac 00 00 00    	ja     802f5c <__umoddi3+0xfc>
  802eb0:	0f bd e8             	bsr    %eax,%ebp
  802eb3:	83 f5 1f             	xor    $0x1f,%ebp
  802eb6:	0f 84 ac 00 00 00    	je     802f68 <__umoddi3+0x108>
  802ebc:	bf 20 00 00 00       	mov    $0x20,%edi
  802ec1:	29 ef                	sub    %ebp,%edi
  802ec3:	89 fe                	mov    %edi,%esi
  802ec5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802ec9:	89 e9                	mov    %ebp,%ecx
  802ecb:	d3 e0                	shl    %cl,%eax
  802ecd:	89 d7                	mov    %edx,%edi
  802ecf:	89 f1                	mov    %esi,%ecx
  802ed1:	d3 ef                	shr    %cl,%edi
  802ed3:	09 c7                	or     %eax,%edi
  802ed5:	89 e9                	mov    %ebp,%ecx
  802ed7:	d3 e2                	shl    %cl,%edx
  802ed9:	89 14 24             	mov    %edx,(%esp)
  802edc:	89 d8                	mov    %ebx,%eax
  802ede:	d3 e0                	shl    %cl,%eax
  802ee0:	89 c2                	mov    %eax,%edx
  802ee2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ee6:	d3 e0                	shl    %cl,%eax
  802ee8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802eec:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ef0:	89 f1                	mov    %esi,%ecx
  802ef2:	d3 e8                	shr    %cl,%eax
  802ef4:	09 d0                	or     %edx,%eax
  802ef6:	d3 eb                	shr    %cl,%ebx
  802ef8:	89 da                	mov    %ebx,%edx
  802efa:	f7 f7                	div    %edi
  802efc:	89 d3                	mov    %edx,%ebx
  802efe:	f7 24 24             	mull   (%esp)
  802f01:	89 c6                	mov    %eax,%esi
  802f03:	89 d1                	mov    %edx,%ecx
  802f05:	39 d3                	cmp    %edx,%ebx
  802f07:	0f 82 87 00 00 00    	jb     802f94 <__umoddi3+0x134>
  802f0d:	0f 84 91 00 00 00    	je     802fa4 <__umoddi3+0x144>
  802f13:	8b 54 24 04          	mov    0x4(%esp),%edx
  802f17:	29 f2                	sub    %esi,%edx
  802f19:	19 cb                	sbb    %ecx,%ebx
  802f1b:	89 d8                	mov    %ebx,%eax
  802f1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802f21:	d3 e0                	shl    %cl,%eax
  802f23:	89 e9                	mov    %ebp,%ecx
  802f25:	d3 ea                	shr    %cl,%edx
  802f27:	09 d0                	or     %edx,%eax
  802f29:	89 e9                	mov    %ebp,%ecx
  802f2b:	d3 eb                	shr    %cl,%ebx
  802f2d:	89 da                	mov    %ebx,%edx
  802f2f:	83 c4 1c             	add    $0x1c,%esp
  802f32:	5b                   	pop    %ebx
  802f33:	5e                   	pop    %esi
  802f34:	5f                   	pop    %edi
  802f35:	5d                   	pop    %ebp
  802f36:	c3                   	ret    
  802f37:	90                   	nop
  802f38:	89 fd                	mov    %edi,%ebp
  802f3a:	85 ff                	test   %edi,%edi
  802f3c:	75 0b                	jne    802f49 <__umoddi3+0xe9>
  802f3e:	b8 01 00 00 00       	mov    $0x1,%eax
  802f43:	31 d2                	xor    %edx,%edx
  802f45:	f7 f7                	div    %edi
  802f47:	89 c5                	mov    %eax,%ebp
  802f49:	89 f0                	mov    %esi,%eax
  802f4b:	31 d2                	xor    %edx,%edx
  802f4d:	f7 f5                	div    %ebp
  802f4f:	89 c8                	mov    %ecx,%eax
  802f51:	f7 f5                	div    %ebp
  802f53:	89 d0                	mov    %edx,%eax
  802f55:	e9 44 ff ff ff       	jmp    802e9e <__umoddi3+0x3e>
  802f5a:	66 90                	xchg   %ax,%ax
  802f5c:	89 c8                	mov    %ecx,%eax
  802f5e:	89 f2                	mov    %esi,%edx
  802f60:	83 c4 1c             	add    $0x1c,%esp
  802f63:	5b                   	pop    %ebx
  802f64:	5e                   	pop    %esi
  802f65:	5f                   	pop    %edi
  802f66:	5d                   	pop    %ebp
  802f67:	c3                   	ret    
  802f68:	3b 04 24             	cmp    (%esp),%eax
  802f6b:	72 06                	jb     802f73 <__umoddi3+0x113>
  802f6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802f71:	77 0f                	ja     802f82 <__umoddi3+0x122>
  802f73:	89 f2                	mov    %esi,%edx
  802f75:	29 f9                	sub    %edi,%ecx
  802f77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802f7b:	89 14 24             	mov    %edx,(%esp)
  802f7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f82:	8b 44 24 04          	mov    0x4(%esp),%eax
  802f86:	8b 14 24             	mov    (%esp),%edx
  802f89:	83 c4 1c             	add    $0x1c,%esp
  802f8c:	5b                   	pop    %ebx
  802f8d:	5e                   	pop    %esi
  802f8e:	5f                   	pop    %edi
  802f8f:	5d                   	pop    %ebp
  802f90:	c3                   	ret    
  802f91:	8d 76 00             	lea    0x0(%esi),%esi
  802f94:	2b 04 24             	sub    (%esp),%eax
  802f97:	19 fa                	sbb    %edi,%edx
  802f99:	89 d1                	mov    %edx,%ecx
  802f9b:	89 c6                	mov    %eax,%esi
  802f9d:	e9 71 ff ff ff       	jmp    802f13 <__umoddi3+0xb3>
  802fa2:	66 90                	xchg   %ax,%ax
  802fa4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802fa8:	72 ea                	jb     802f94 <__umoddi3+0x134>
  802faa:	89 d9                	mov    %ebx,%ecx
  802fac:	e9 62 ff ff ff       	jmp    802f13 <__umoddi3+0xb3>
