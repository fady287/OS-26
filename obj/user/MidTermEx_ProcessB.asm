
obj/user/MidTermEx_ProcessB:     file format elf32-i386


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
  800031:	e8 6c 02 00 00       	call   8002a2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 68             	sub    $0x68,%esp
	printStats = 0;
  80003e:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  800045:	00 00 00 

	int32 parentenvID = sys_getparentenvid();
  800048:	e8 10 20 00 00       	call   80205d <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 80 34 80 00       	push   $0x803480
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 ab 1b 00 00       	call   801c0b <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 82 34 80 00       	push   $0x803482
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 95 1b 00 00       	call   801c0b <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 8b 34 80 00       	push   $0x80348b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 7f 1b 00 00       	call   801c0b <sget>
  80008c:	83 c4 10             	add    $0x10,%esp
  80008f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	struct semaphore T, finished, finishedCountMutex ;
	struct uspinlock *sT, *sfinishedCountMutex;

	if (*protType == 1)
  800092:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800095:	8b 00                	mov    (%eax),%eax
  800097:	83 f8 01             	cmp    $0x1,%eax
  80009a:	75 47                	jne    8000e3 <_main+0xab>
	{
		T = get_semaphore(parentenvID, "T");
  80009c:	8d 45 bc             	lea    -0x44(%ebp),%eax
  80009f:	83 ec 04             	sub    $0x4,%esp
  8000a2:	68 99 34 80 00       	push   $0x803499
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 91 2d 00 00       	call   802e41 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 9b 34 80 00       	push   $0x80349b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 7a 2d 00 00       	call   802e41 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 a4 34 80 00       	push   $0x8034a4
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 63 2d 00 00       	call   802e41 <get_semaphore>
  8000de:	83 c4 0c             	add    $0xc,%esp
  8000e1:	eb 36                	jmp    800119 <_main+0xe1>
	}
	else if (*protType == 2)
  8000e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8000e6:	8b 00                	mov    (%eax),%eax
  8000e8:	83 f8 02             	cmp    $0x2,%eax
  8000eb:	75 2c                	jne    800119 <_main+0xe1>
	{
		sT = sget(parentenvID, "T");
  8000ed:	83 ec 08             	sub    $0x8,%esp
  8000f0:	68 99 34 80 00       	push   $0x803499
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 0e 1b 00 00       	call   801c0b <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 a4 34 80 00       	push   $0x8034a4
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 f8 1a 00 00       	call   801c0b <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	}

	/*[2] DO THE JOB*/
	int Z ;
	if (*protType == 1)
  800119:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	83 f8 01             	cmp    $0x1,%eax
  800121:	75 10                	jne    800133 <_main+0xfb>
	{
		wait_semaphore(T);
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	ff 75 bc             	pushl  -0x44(%ebp)
  800129:	e8 2d 2d 00 00       	call   802e5b <wait_semaphore>
  80012e:	83 c4 10             	add    $0x10,%esp
  800131:	eb 18                	jmp    80014b <_main+0x113>
	}
	else if (*protType == 2)
  800133:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800136:	8b 00                	mov    (%eax),%eax
  800138:	83 f8 02             	cmp    $0x2,%eax
  80013b:	75 0e                	jne    80014b <_main+0x113>
	{
		acquire_uspinlock(sT);
  80013d:	83 ec 0c             	sub    $0xc,%esp
  800140:	ff 75 f4             	pushl  -0xc(%ebp)
  800143:	e8 5f 2e 00 00       	call   802fa7 <acquire_uspinlock>
  800148:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80014b:	0f 31                	rdtsc  
  80014d:	89 45 ac             	mov    %eax,-0x54(%ebp)
  800150:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800153:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800156:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800159:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80015c:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	//random delay
	delay = RAND(2000, 10000);
  80015f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800162:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800167:	ba 00 00 00 00       	mov    $0x0,%edx
  80016c:	f7 f1                	div    %ecx
  80016e:	89 d0                	mov    %edx,%eax
  800170:	05 d0 07 00 00       	add    $0x7d0,%eax
  800175:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800178:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80017b:	83 ec 0c             	sub    $0xc,%esp
  80017e:	50                   	push   %eax
  80017f:	e8 16 2d 00 00       	call   802e9a <env_sleep>
  800184:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Z = (*X) + 1 ;
  800187:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	40                   	inc    %eax
  80018d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800190:	0f 31                	rdtsc  
  800192:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800195:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800198:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80019b:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80019e:	89 45 c8             	mov    %eax,-0x38(%ebp)
  8001a1:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001a7:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8001b1:	f7 f1                	div    %ecx
  8001b3:	89 d0                	mov    %edx,%eax
  8001b5:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 d1 2c 00 00       	call   802e9a <env_sleep>
  8001c9:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Z ;
  8001cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001cf:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001d2:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001d4:	0f 31                	rdtsc  
  8001d6:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001d9:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001dc:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001df:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001e2:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001e5:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001eb:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8001f5:	f7 f1                	div    %ecx
  8001f7:	89 d0                	mov    %edx,%eax
  8001f9:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001fe:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800201:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800204:	83 ec 0c             	sub    $0xc,%esp
  800207:	50                   	push   %eax
  800208:	e8 8d 2c 00 00       	call   802e9a <env_sleep>
  80020d:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800210:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800213:	8b 00                	mov    (%eax),%eax
  800215:	83 f8 01             	cmp    $0x1,%eax
  800218:	75 39                	jne    800253 <_main+0x21b>
	{
		signal_semaphore(finished);
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	ff 75 b8             	pushl  -0x48(%ebp)
  800220:	e8 50 2c 00 00       	call   802e75 <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 28 2c 00 00       	call   802e5b <wait_semaphore>
  800233:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800236:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800239:	8b 00                	mov    (%eax),%eax
  80023b:	8d 50 01             	lea    0x1(%eax),%edx
  80023e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800241:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800243:	83 ec 0c             	sub    $0xc,%esp
  800246:	ff 75 b4             	pushl  -0x4c(%ebp)
  800249:	e8 27 2c 00 00       	call   802e75 <signal_semaphore>
  80024e:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800251:	eb 4c                	jmp    80029f <_main+0x267>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800253:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800256:	8b 00                	mov    (%eax),%eax
  800258:	83 f8 02             	cmp    $0x2,%eax
  80025b:	75 2b                	jne    800288 <_main+0x250>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025d:	83 ec 0c             	sub    $0xc,%esp
  800260:	ff 75 f0             	pushl  -0x10(%ebp)
  800263:	e8 3f 2d 00 00       	call   802fa7 <acquire_uspinlock>
  800268:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026e:	8b 00                	mov    (%eax),%eax
  800270:	8d 50 01             	lea    0x1(%eax),%edx
  800273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800276:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	ff 75 f0             	pushl  -0x10(%ebp)
  80027e:	e8 56 2d 00 00       	call   802fd9 <release_uspinlock>
  800283:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800286:	eb 17                	jmp    80029f <_main+0x267>
			(*finishedCount)++ ;
		}
		release_uspinlock(sfinishedCountMutex);
	}else
	{
		sys_lock_cons();
  800288:	e8 3f 1b 00 00       	call   801dcc <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 47 1b 00 00       	call   801de6 <sys_unlock_cons>
	}
}
  80029f:	90                   	nop
  8002a0:	c9                   	leave  
  8002a1:	c3                   	ret    

008002a2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a2:	55                   	push   %ebp
  8002a3:	89 e5                	mov    %esp,%ebp
  8002a5:	57                   	push   %edi
  8002a6:	56                   	push   %esi
  8002a7:	53                   	push   %ebx
  8002a8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002ae:	e8 91 1d 00 00       	call   802044 <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 07             	shl    $0x7,%eax
  8002c3:	01 d0                	add    %edx,%eax
  8002c5:	c1 e0 02             	shl    $0x2,%eax
  8002c8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002cd:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8a 40 18             	mov    0x18(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e3:	83 c0 18             	add    $0x18,%eax
  8002e6:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002ef:	7e 0a                	jle    8002fb <libmain+0x59>
		binaryname = argv[0];
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	e8 2f fd ff ff       	call   800038 <_main>
  800309:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030c:	a1 00 40 80 00       	mov    0x804000,%eax
  800311:	85 c0                	test   %eax,%eax
  800313:	0f 84 d4 01 00 00    	je     8004ed <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb 33 36 80 00       	mov    $0x803633,%ebx
  800324:	ba 0e 00 00 00       	mov    $0xe,%edx
  800329:	89 c7                	mov    %eax,%edi
  80032b:	89 de                	mov    %ebx,%esi
  80032d:	89 d1                	mov    %edx,%ecx
  80032f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800331:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800337:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033c:	b0 00                	mov    $0x0,%al
  80033e:	89 d7                	mov    %edx,%edi
  800340:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800342:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800349:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034c:	83 ec 08             	sub    $0x8,%esp
  80034f:	50                   	push   %eax
  800350:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800356:	50                   	push   %eax
  800357:	e8 e8 1e 00 00       	call   802244 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 68 1a 00 00       	call   801dcc <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 d0 34 80 00       	push   $0x8034d0
  80036c:	e8 8e 02 00 00       	call   8005ff <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 e2 1e 00 00       	call   802262 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 97 36 80 00       	mov    $0x803697,%ebx
  80038e:	ba 11 00 00 00       	mov    $0x11,%edx
  800393:	89 c7                	mov    %eax,%edi
  800395:	89 de                	mov    %ebx,%esi
  800397:	89 d1                	mov    %edx,%ecx
  800399:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039e:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a3:	b0 00                	mov    $0x0,%al
  8003a5:	89 d7                	mov    %edx,%edi
  8003a7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b5:	50                   	push   %eax
  8003b6:	e8 89 1e 00 00       	call   802244 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 f8 34 80 00       	push   $0x8034f8
  8003c9:	e8 31 02 00 00       	call   8005ff <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003de:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 1c 35 80 00       	push   $0x80351c
  8003f3:	e8 07 02 00 00       	call   8005ff <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800400:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800406:	a1 20 40 80 00       	mov    0x804020,%eax
  80040b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800411:	a1 20 40 80 00       	mov    0x804020,%eax
  800416:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 48 35 80 00       	push   $0x803548
  800424:	e8 d6 01 00 00       	call   8005ff <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 a5 35 80 00       	push   $0x8035a5
  800440:	e8 ba 01 00 00       	call   8005ff <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 be 35 80 00       	push   $0x8035be
  800450:	e8 aa 01 00 00       	call   8005ff <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 29                	jmp    80048a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	50                   	push   %eax
  800477:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047a:	68 da 35 80 00       	push   $0x8035da
  80047f:	e8 7b 01 00 00       	call   8005ff <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048e:	7e d1                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 e9 35 80 00       	push   $0x8035e9
  800498:	e8 62 01 00 00       	call   8005ff <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 f0 35 80 00       	push   $0x8035f0
  8004b4:	e8 46 01 00 00       	call   8005ff <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c1:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 10 36 80 00       	push   $0x803610
  8004d0:	e8 2a 01 00 00       	call   8005ff <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 d0 34 80 00       	push   $0x8034d0
  8004e0:	e8 1a 01 00 00       	call   8005ff <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 f9 18 00 00       	call   801de6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ed:	e8 1f 00 00 00       	call   800511 <exit>
}
  8004f2:	90                   	nop
  8004f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f6:	5b                   	pop    %ebx
  8004f7:	5e                   	pop    %esi
  8004f8:	5f                   	pop    %edi
  8004f9:	5d                   	pop    %ebp
  8004fa:	c3                   	ret    

008004fb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	6a 00                	push   $0x0
  800506:	e8 05 1b 00 00       	call   802010 <sys_destroy_env>
  80050b:	83 c4 10             	add    $0x10,%esp
}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <exit>:

void
exit(void)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800517:	e8 5a 1b 00 00       	call   802076 <sys_exit_env>
}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	53                   	push   %ebx
  800523:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800526:	8b 45 0c             	mov    0xc(%ebp),%eax
  800529:	8b 00                	mov    (%eax),%eax
  80052b:	8d 48 01             	lea    0x1(%eax),%ecx
  80052e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800531:	89 0a                	mov    %ecx,(%edx)
  800533:	8b 55 08             	mov    0x8(%ebp),%edx
  800536:	88 d1                	mov    %dl,%cl
  800538:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80053f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800542:	8b 00                	mov    (%eax),%eax
  800544:	3d ff 00 00 00       	cmp    $0xff,%eax
  800549:	75 30                	jne    80057b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054b:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800551:	a0 40 40 80 00       	mov    0x804040,%al
  800556:	0f b6 c0             	movzbl %al,%eax
  800559:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055c:	8b 09                	mov    (%ecx),%ecx
  80055e:	89 cb                	mov    %ecx,%ebx
  800560:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800563:	83 c1 08             	add    $0x8,%ecx
  800566:	52                   	push   %edx
  800567:	50                   	push   %eax
  800568:	53                   	push   %ebx
  800569:	51                   	push   %ecx
  80056a:	e8 19 18 00 00       	call   801d88 <sys_cputs>
  80056f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800572:	8b 45 0c             	mov    0xc(%ebp),%eax
  800575:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057e:	8b 40 04             	mov    0x4(%eax),%eax
  800581:	8d 50 01             	lea    0x1(%eax),%edx
  800584:	8b 45 0c             	mov    0xc(%ebp),%eax
  800587:	89 50 04             	mov    %edx,0x4(%eax)
}
  80058a:	90                   	nop
  80058b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800599:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a0:	00 00 00 
	b.cnt = 0;
  8005a3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005aa:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ad:	ff 75 0c             	pushl  0xc(%ebp)
  8005b0:	ff 75 08             	pushl  0x8(%ebp)
  8005b3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b9:	50                   	push   %eax
  8005ba:	68 1f 05 80 00       	push   $0x80051f
  8005bf:	e8 5a 02 00 00       	call   80081e <vprintfmt>
  8005c4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c7:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005cd:	a0 40 40 80 00       	mov    0x804040,%al
  8005d2:	0f b6 c0             	movzbl %al,%eax
  8005d5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005db:	52                   	push   %edx
  8005dc:	50                   	push   %eax
  8005dd:	51                   	push   %ecx
  8005de:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e4:	83 c0 08             	add    $0x8,%eax
  8005e7:	50                   	push   %eax
  8005e8:	e8 9b 17 00 00       	call   801d88 <sys_cputs>
  8005ed:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f0:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005f7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fd:	c9                   	leave  
  8005fe:	c3                   	ret    

008005ff <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005ff:	55                   	push   %ebp
  800600:	89 e5                	mov    %esp,%ebp
  800602:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800605:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80060c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80060f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	83 ec 08             	sub    $0x8,%esp
  800618:	ff 75 f4             	pushl  -0xc(%ebp)
  80061b:	50                   	push   %eax
  80061c:	e8 6f ff ff ff       	call   800590 <vcprintf>
  800621:	83 c4 10             	add    $0x10,%esp
  800624:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800627:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80062a:	c9                   	leave  
  80062b:	c3                   	ret    

0080062c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062c:	55                   	push   %ebp
  80062d:	89 e5                	mov    %esp,%ebp
  80062f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800632:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800639:	8b 45 08             	mov    0x8(%ebp),%eax
  80063c:	c1 e0 08             	shl    $0x8,%eax
  80063f:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800644:	8d 45 0c             	lea    0xc(%ebp),%eax
  800647:	83 c0 04             	add    $0x4,%eax
  80064a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800650:	83 ec 08             	sub    $0x8,%esp
  800653:	ff 75 f4             	pushl  -0xc(%ebp)
  800656:	50                   	push   %eax
  800657:	e8 34 ff ff ff       	call   800590 <vcprintf>
  80065c:	83 c4 10             	add    $0x10,%esp
  80065f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800662:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  800669:	07 00 00 

	return cnt;
  80066c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80066f:	c9                   	leave  
  800670:	c3                   	ret    

00800671 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800671:	55                   	push   %ebp
  800672:	89 e5                	mov    %esp,%ebp
  800674:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800677:	e8 50 17 00 00       	call   801dcc <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	83 ec 08             	sub    $0x8,%esp
  800688:	ff 75 f4             	pushl  -0xc(%ebp)
  80068b:	50                   	push   %eax
  80068c:	e8 ff fe ff ff       	call   800590 <vcprintf>
  800691:	83 c4 10             	add    $0x10,%esp
  800694:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800697:	e8 4a 17 00 00       	call   801de6 <sys_unlock_cons>
	return cnt;
  80069c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069f:	c9                   	leave  
  8006a0:	c3                   	ret    

008006a1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a1:	55                   	push   %ebp
  8006a2:	89 e5                	mov    %esp,%ebp
  8006a4:	53                   	push   %ebx
  8006a5:	83 ec 14             	sub    $0x14,%esp
  8006a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b4:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006bf:	77 55                	ja     800716 <printnum+0x75>
  8006c1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c4:	72 05                	jb     8006cb <printnum+0x2a>
  8006c6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c9:	77 4b                	ja     800716 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006cb:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006ce:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d1:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d9:	52                   	push   %edx
  8006da:	50                   	push   %eax
  8006db:	ff 75 f4             	pushl  -0xc(%ebp)
  8006de:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e1:	e8 1e 2b 00 00       	call   803204 <__udivdi3>
  8006e6:	83 c4 10             	add    $0x10,%esp
  8006e9:	83 ec 04             	sub    $0x4,%esp
  8006ec:	ff 75 20             	pushl  0x20(%ebp)
  8006ef:	53                   	push   %ebx
  8006f0:	ff 75 18             	pushl  0x18(%ebp)
  8006f3:	52                   	push   %edx
  8006f4:	50                   	push   %eax
  8006f5:	ff 75 0c             	pushl  0xc(%ebp)
  8006f8:	ff 75 08             	pushl  0x8(%ebp)
  8006fb:	e8 a1 ff ff ff       	call   8006a1 <printnum>
  800700:	83 c4 20             	add    $0x20,%esp
  800703:	eb 1a                	jmp    80071f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 0c             	pushl  0xc(%ebp)
  80070b:	ff 75 20             	pushl  0x20(%ebp)
  80070e:	8b 45 08             	mov    0x8(%ebp),%eax
  800711:	ff d0                	call   *%eax
  800713:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800716:	ff 4d 1c             	decl   0x1c(%ebp)
  800719:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071d:	7f e6                	jg     800705 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80071f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800722:	bb 00 00 00 00       	mov    $0x0,%ebx
  800727:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80072a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072d:	53                   	push   %ebx
  80072e:	51                   	push   %ecx
  80072f:	52                   	push   %edx
  800730:	50                   	push   %eax
  800731:	e8 de 2b 00 00       	call   803314 <__umoddi3>
  800736:	83 c4 10             	add    $0x10,%esp
  800739:	05 14 39 80 00       	add    $0x803914,%eax
  80073e:	8a 00                	mov    (%eax),%al
  800740:	0f be c0             	movsbl %al,%eax
  800743:	83 ec 08             	sub    $0x8,%esp
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	50                   	push   %eax
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	ff d0                	call   *%eax
  80074f:	83 c4 10             	add    $0x10,%esp
}
  800752:	90                   	nop
  800753:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800756:	c9                   	leave  
  800757:	c3                   	ret    

00800758 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800758:	55                   	push   %ebp
  800759:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075f:	7e 1c                	jle    80077d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	8b 00                	mov    (%eax),%eax
  800766:	8d 50 08             	lea    0x8(%eax),%edx
  800769:	8b 45 08             	mov    0x8(%ebp),%eax
  80076c:	89 10                	mov    %edx,(%eax)
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	8b 00                	mov    (%eax),%eax
  800773:	83 e8 08             	sub    $0x8,%eax
  800776:	8b 50 04             	mov    0x4(%eax),%edx
  800779:	8b 00                	mov    (%eax),%eax
  80077b:	eb 40                	jmp    8007bd <getuint+0x65>
	else if (lflag)
  80077d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800781:	74 1e                	je     8007a1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	8d 50 04             	lea    0x4(%eax),%edx
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	89 10                	mov    %edx,(%eax)
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	8b 00                	mov    (%eax),%eax
  800795:	83 e8 04             	sub    $0x4,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	ba 00 00 00 00       	mov    $0x0,%edx
  80079f:	eb 1c                	jmp    8007bd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	8b 00                	mov    (%eax),%eax
  8007a6:	8d 50 04             	lea    0x4(%eax),%edx
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	89 10                	mov    %edx,(%eax)
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	8b 00                	mov    (%eax),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007bd:	5d                   	pop    %ebp
  8007be:	c3                   	ret    

008007bf <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c6:	7e 1c                	jle    8007e4 <getint+0x25>
		return va_arg(*ap, long long);
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	8b 00                	mov    (%eax),%eax
  8007cd:	8d 50 08             	lea    0x8(%eax),%edx
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	89 10                	mov    %edx,(%eax)
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	8b 00                	mov    (%eax),%eax
  8007da:	83 e8 08             	sub    $0x8,%eax
  8007dd:	8b 50 04             	mov    0x4(%eax),%edx
  8007e0:	8b 00                	mov    (%eax),%eax
  8007e2:	eb 38                	jmp    80081c <getint+0x5d>
	else if (lflag)
  8007e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e8:	74 1a                	je     800804 <getint+0x45>
		return va_arg(*ap, long);
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	8d 50 04             	lea    0x4(%eax),%edx
  8007f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f5:	89 10                	mov    %edx,(%eax)
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	8b 00                	mov    (%eax),%eax
  8007fc:	83 e8 04             	sub    $0x4,%eax
  8007ff:	8b 00                	mov    (%eax),%eax
  800801:	99                   	cltd   
  800802:	eb 18                	jmp    80081c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	8d 50 04             	lea    0x4(%eax),%edx
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	89 10                	mov    %edx,(%eax)
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	8b 00                	mov    (%eax),%eax
  800816:	83 e8 04             	sub    $0x4,%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	99                   	cltd   
}
  80081c:	5d                   	pop    %ebp
  80081d:	c3                   	ret    

0080081e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081e:	55                   	push   %ebp
  80081f:	89 e5                	mov    %esp,%ebp
  800821:	56                   	push   %esi
  800822:	53                   	push   %ebx
  800823:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800826:	eb 17                	jmp    80083f <vprintfmt+0x21>
			if (ch == '\0')
  800828:	85 db                	test   %ebx,%ebx
  80082a:	0f 84 c1 03 00 00    	je     800bf1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800830:	83 ec 08             	sub    $0x8,%esp
  800833:	ff 75 0c             	pushl  0xc(%ebp)
  800836:	53                   	push   %ebx
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	ff d0                	call   *%eax
  80083c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80083f:	8b 45 10             	mov    0x10(%ebp),%eax
  800842:	8d 50 01             	lea    0x1(%eax),%edx
  800845:	89 55 10             	mov    %edx,0x10(%ebp)
  800848:	8a 00                	mov    (%eax),%al
  80084a:	0f b6 d8             	movzbl %al,%ebx
  80084d:	83 fb 25             	cmp    $0x25,%ebx
  800850:	75 d6                	jne    800828 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800852:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800856:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800864:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800872:	8b 45 10             	mov    0x10(%ebp),%eax
  800875:	8d 50 01             	lea    0x1(%eax),%edx
  800878:	89 55 10             	mov    %edx,0x10(%ebp)
  80087b:	8a 00                	mov    (%eax),%al
  80087d:	0f b6 d8             	movzbl %al,%ebx
  800880:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800883:	83 f8 5b             	cmp    $0x5b,%eax
  800886:	0f 87 3d 03 00 00    	ja     800bc9 <vprintfmt+0x3ab>
  80088c:	8b 04 85 38 39 80 00 	mov    0x803938(,%eax,4),%eax
  800893:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800895:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800899:	eb d7                	jmp    800872 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80089f:	eb d1                	jmp    800872 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008ab:	89 d0                	mov    %edx,%eax
  8008ad:	c1 e0 02             	shl    $0x2,%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	01 c0                	add    %eax,%eax
  8008b4:	01 d8                	add    %ebx,%eax
  8008b6:	83 e8 30             	sub    $0x30,%eax
  8008b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bf:	8a 00                	mov    (%eax),%al
  8008c1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c4:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c7:	7e 3e                	jle    800907 <vprintfmt+0xe9>
  8008c9:	83 fb 39             	cmp    $0x39,%ebx
  8008cc:	7f 39                	jg     800907 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008ce:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d1:	eb d5                	jmp    8008a8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 c0 04             	add    $0x4,%eax
  8008d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008df:	83 e8 04             	sub    $0x4,%eax
  8008e2:	8b 00                	mov    (%eax),%eax
  8008e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e7:	eb 1f                	jmp    800908 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ed:	79 83                	jns    800872 <vprintfmt+0x54>
				width = 0;
  8008ef:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f6:	e9 77 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800902:	e9 6b ff ff ff       	jmp    800872 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800907:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800908:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090c:	0f 89 60 ff ff ff    	jns    800872 <vprintfmt+0x54>
				width = precision, precision = -1;
  800912:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800915:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800918:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80091f:	e9 4e ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800924:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800927:	e9 46 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 c0 04             	add    $0x4,%eax
  800932:	89 45 14             	mov    %eax,0x14(%ebp)
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	83 ec 08             	sub    $0x8,%esp
  800940:	ff 75 0c             	pushl  0xc(%ebp)
  800943:	50                   	push   %eax
  800944:	8b 45 08             	mov    0x8(%ebp),%eax
  800947:	ff d0                	call   *%eax
  800949:	83 c4 10             	add    $0x10,%esp
			break;
  80094c:	e9 9b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 c0 04             	add    $0x4,%eax
  800957:	89 45 14             	mov    %eax,0x14(%ebp)
  80095a:	8b 45 14             	mov    0x14(%ebp),%eax
  80095d:	83 e8 04             	sub    $0x4,%eax
  800960:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800962:	85 db                	test   %ebx,%ebx
  800964:	79 02                	jns    800968 <vprintfmt+0x14a>
				err = -err;
  800966:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800968:	83 fb 64             	cmp    $0x64,%ebx
  80096b:	7f 0b                	jg     800978 <vprintfmt+0x15a>
  80096d:	8b 34 9d 80 37 80 00 	mov    0x803780(,%ebx,4),%esi
  800974:	85 f6                	test   %esi,%esi
  800976:	75 19                	jne    800991 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800978:	53                   	push   %ebx
  800979:	68 25 39 80 00       	push   $0x803925
  80097e:	ff 75 0c             	pushl  0xc(%ebp)
  800981:	ff 75 08             	pushl  0x8(%ebp)
  800984:	e8 70 02 00 00       	call   800bf9 <printfmt>
  800989:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098c:	e9 5b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800991:	56                   	push   %esi
  800992:	68 2e 39 80 00       	push   $0x80392e
  800997:	ff 75 0c             	pushl  0xc(%ebp)
  80099a:	ff 75 08             	pushl  0x8(%ebp)
  80099d:	e8 57 02 00 00       	call   800bf9 <printfmt>
  8009a2:	83 c4 10             	add    $0x10,%esp
			break;
  8009a5:	e9 42 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ad:	83 c0 04             	add    $0x4,%eax
  8009b0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b6:	83 e8 04             	sub    $0x4,%eax
  8009b9:	8b 30                	mov    (%eax),%esi
  8009bb:	85 f6                	test   %esi,%esi
  8009bd:	75 05                	jne    8009c4 <vprintfmt+0x1a6>
				p = "(null)";
  8009bf:	be 31 39 80 00       	mov    $0x803931,%esi
			if (width > 0 && padc != '-')
  8009c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c8:	7e 6d                	jle    800a37 <vprintfmt+0x219>
  8009ca:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009ce:	74 67                	je     800a37 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	50                   	push   %eax
  8009d7:	56                   	push   %esi
  8009d8:	e8 1e 03 00 00       	call   800cfb <strnlen>
  8009dd:	83 c4 10             	add    $0x10,%esp
  8009e0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e3:	eb 16                	jmp    8009fb <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e9:	83 ec 08             	sub    $0x8,%esp
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	50                   	push   %eax
  8009f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f3:	ff d0                	call   *%eax
  8009f5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f8:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ff:	7f e4                	jg     8009e5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a01:	eb 34                	jmp    800a37 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a03:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a07:	74 1c                	je     800a25 <vprintfmt+0x207>
  800a09:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0c:	7e 05                	jle    800a13 <vprintfmt+0x1f5>
  800a0e:	83 fb 7e             	cmp    $0x7e,%ebx
  800a11:	7e 12                	jle    800a25 <vprintfmt+0x207>
					putch('?', putdat);
  800a13:	83 ec 08             	sub    $0x8,%esp
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	6a 3f                	push   $0x3f
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	ff d0                	call   *%eax
  800a20:	83 c4 10             	add    $0x10,%esp
  800a23:	eb 0f                	jmp    800a34 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a25:	83 ec 08             	sub    $0x8,%esp
  800a28:	ff 75 0c             	pushl  0xc(%ebp)
  800a2b:	53                   	push   %ebx
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	ff d0                	call   *%eax
  800a31:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a34:	ff 4d e4             	decl   -0x1c(%ebp)
  800a37:	89 f0                	mov    %esi,%eax
  800a39:	8d 70 01             	lea    0x1(%eax),%esi
  800a3c:	8a 00                	mov    (%eax),%al
  800a3e:	0f be d8             	movsbl %al,%ebx
  800a41:	85 db                	test   %ebx,%ebx
  800a43:	74 24                	je     800a69 <vprintfmt+0x24b>
  800a45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a49:	78 b8                	js     800a03 <vprintfmt+0x1e5>
  800a4b:	ff 4d e0             	decl   -0x20(%ebp)
  800a4e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a52:	79 af                	jns    800a03 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a54:	eb 13                	jmp    800a69 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a56:	83 ec 08             	sub    $0x8,%esp
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	6a 20                	push   $0x20
  800a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a61:	ff d0                	call   *%eax
  800a63:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a66:	ff 4d e4             	decl   -0x1c(%ebp)
  800a69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6d:	7f e7                	jg     800a56 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a6f:	e9 78 01 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7d:	50                   	push   %eax
  800a7e:	e8 3c fd ff ff       	call   8007bf <getint>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a92:	85 d2                	test   %edx,%edx
  800a94:	79 23                	jns    800ab9 <vprintfmt+0x29b>
				putch('-', putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	6a 2d                	push   $0x2d
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	ff d0                	call   *%eax
  800aa3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aac:	f7 d8                	neg    %eax
  800aae:	83 d2 00             	adc    $0x0,%edx
  800ab1:	f7 da                	neg    %edx
  800ab3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac0:	e9 bc 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	ff 75 e8             	pushl  -0x18(%ebp)
  800acb:	8d 45 14             	lea    0x14(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 84 fc ff ff       	call   800758 <getuint>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ada:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800add:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae4:	e9 98 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ae9:	83 ec 08             	sub    $0x8,%esp
  800aec:	ff 75 0c             	pushl  0xc(%ebp)
  800aef:	6a 58                	push   $0x58
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	ff d0                	call   *%eax
  800af6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	6a 58                	push   $0x58
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	6a 58                	push   $0x58
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	ff d0                	call   *%eax
  800b16:	83 c4 10             	add    $0x10,%esp
			break;
  800b19:	e9 ce 00 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1e:	83 ec 08             	sub    $0x8,%esp
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	6a 30                	push   $0x30
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	ff d0                	call   *%eax
  800b2b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 0c             	pushl  0xc(%ebp)
  800b34:	6a 78                	push   $0x78
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	ff d0                	call   *%eax
  800b3b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b52:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b59:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b60:	eb 1f                	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 e8             	pushl  -0x18(%ebp)
  800b68:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6b:	50                   	push   %eax
  800b6c:	e8 e7 fb ff ff       	call   800758 <getuint>
  800b71:	83 c4 10             	add    $0x10,%esp
  800b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b7a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b81:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b88:	83 ec 04             	sub    $0x4,%esp
  800b8b:	52                   	push   %edx
  800b8c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b8f:	50                   	push   %eax
  800b90:	ff 75 f4             	pushl  -0xc(%ebp)
  800b93:	ff 75 f0             	pushl  -0x10(%ebp)
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	ff 75 08             	pushl  0x8(%ebp)
  800b9c:	e8 00 fb ff ff       	call   8006a1 <printnum>
  800ba1:	83 c4 20             	add    $0x20,%esp
			break;
  800ba4:	eb 46                	jmp    800bec <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	53                   	push   %ebx
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
			break;
  800bb5:	eb 35                	jmp    800bec <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800bbe:	eb 2c                	jmp    800bec <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bc7:	eb 23                	jmp    800bec <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	6a 25                	push   $0x25
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	ff d0                	call   *%eax
  800bd6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd9:	ff 4d 10             	decl   0x10(%ebp)
  800bdc:	eb 03                	jmp    800be1 <vprintfmt+0x3c3>
  800bde:	ff 4d 10             	decl   0x10(%ebp)
  800be1:	8b 45 10             	mov    0x10(%ebp),%eax
  800be4:	48                   	dec    %eax
  800be5:	8a 00                	mov    (%eax),%al
  800be7:	3c 25                	cmp    $0x25,%al
  800be9:	75 f3                	jne    800bde <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800beb:	90                   	nop
		}
	}
  800bec:	e9 35 fc ff ff       	jmp    800826 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf5:	5b                   	pop    %ebx
  800bf6:	5e                   	pop    %esi
  800bf7:	5d                   	pop    %ebp
  800bf8:	c3                   	ret    

00800bf9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf9:	55                   	push   %ebp
  800bfa:	89 e5                	mov    %esp,%ebp
  800bfc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bff:	8d 45 10             	lea    0x10(%ebp),%eax
  800c02:	83 c0 04             	add    $0x4,%eax
  800c05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c08:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 0c             	pushl  0xc(%ebp)
  800c12:	ff 75 08             	pushl  0x8(%ebp)
  800c15:	e8 04 fc ff ff       	call   80081e <vprintfmt>
  800c1a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1d:	90                   	nop
  800c1e:	c9                   	leave  
  800c1f:	c3                   	ret    

00800c20 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	8b 40 08             	mov    0x8(%eax),%eax
  800c29:	8d 50 01             	lea    0x1(%eax),%edx
  800c2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c35:	8b 10                	mov    (%eax),%edx
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	8b 40 04             	mov    0x4(%eax),%eax
  800c3d:	39 c2                	cmp    %eax,%edx
  800c3f:	73 12                	jae    800c53 <sprintputch+0x33>
		*b->buf++ = ch;
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	8b 00                	mov    (%eax),%eax
  800c46:	8d 48 01             	lea    0x1(%eax),%ecx
  800c49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4c:	89 0a                	mov    %ecx,(%edx)
  800c4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c51:	88 10                	mov    %dl,(%eax)
}
  800c53:	90                   	nop
  800c54:	5d                   	pop    %ebp
  800c55:	c3                   	ret    

00800c56 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c56:	55                   	push   %ebp
  800c57:	89 e5                	mov    %esp,%ebp
  800c59:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c65:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	01 d0                	add    %edx,%eax
  800c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c70:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7b:	74 06                	je     800c83 <vsnprintf+0x2d>
  800c7d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c81:	7f 07                	jg     800c8a <vsnprintf+0x34>
		return -E_INVAL;
  800c83:	b8 03 00 00 00       	mov    $0x3,%eax
  800c88:	eb 20                	jmp    800caa <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c8a:	ff 75 14             	pushl  0x14(%ebp)
  800c8d:	ff 75 10             	pushl  0x10(%ebp)
  800c90:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c93:	50                   	push   %eax
  800c94:	68 20 0c 80 00       	push   $0x800c20
  800c99:	e8 80 fb ff ff       	call   80081e <vprintfmt>
  800c9e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800caa:	c9                   	leave  
  800cab:	c3                   	ret    

00800cac <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb2:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb5:	83 c0 04             	add    $0x4,%eax
  800cb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	ff 75 0c             	pushl  0xc(%ebp)
  800cc5:	ff 75 08             	pushl  0x8(%ebp)
  800cc8:	e8 89 ff ff ff       	call   800c56 <vsnprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp
  800cd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd6:	c9                   	leave  
  800cd7:	c3                   	ret    

00800cd8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd8:	55                   	push   %ebp
  800cd9:	89 e5                	mov    %esp,%ebp
  800cdb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cde:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce5:	eb 06                	jmp    800ced <strlen+0x15>
		n++;
  800ce7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cea:	ff 45 08             	incl   0x8(%ebp)
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8a 00                	mov    (%eax),%al
  800cf2:	84 c0                	test   %al,%al
  800cf4:	75 f1                	jne    800ce7 <strlen+0xf>
		n++;
	return n;
  800cf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d08:	eb 09                	jmp    800d13 <strnlen+0x18>
		n++;
  800d0a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0d:	ff 45 08             	incl   0x8(%ebp)
  800d10:	ff 4d 0c             	decl   0xc(%ebp)
  800d13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d17:	74 09                	je     800d22 <strnlen+0x27>
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	8a 00                	mov    (%eax),%al
  800d1e:	84 c0                	test   %al,%al
  800d20:	75 e8                	jne    800d0a <strnlen+0xf>
		n++;
	return n;
  800d22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d33:	90                   	nop
  800d34:	8b 45 08             	mov    0x8(%ebp),%eax
  800d37:	8d 50 01             	lea    0x1(%eax),%edx
  800d3a:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d40:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d43:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d46:	8a 12                	mov    (%edx),%dl
  800d48:	88 10                	mov    %dl,(%eax)
  800d4a:	8a 00                	mov    (%eax),%al
  800d4c:	84 c0                	test   %al,%al
  800d4e:	75 e4                	jne    800d34 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d50:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d68:	eb 1f                	jmp    800d89 <strncpy+0x34>
		*dst++ = *src;
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	8d 50 01             	lea    0x1(%eax),%edx
  800d70:	89 55 08             	mov    %edx,0x8(%ebp)
  800d73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d76:	8a 12                	mov    (%edx),%dl
  800d78:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	8a 00                	mov    (%eax),%al
  800d7f:	84 c0                	test   %al,%al
  800d81:	74 03                	je     800d86 <strncpy+0x31>
			src++;
  800d83:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d86:	ff 45 fc             	incl   -0x4(%ebp)
  800d89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d8f:	72 d9                	jb     800d6a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d91:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d94:	c9                   	leave  
  800d95:	c3                   	ret    

00800d96 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da6:	74 30                	je     800dd8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da8:	eb 16                	jmp    800dc0 <strlcpy+0x2a>
			*dst++ = *src++;
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	8d 50 01             	lea    0x1(%eax),%edx
  800db0:	89 55 08             	mov    %edx,0x8(%ebp)
  800db3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbc:	8a 12                	mov    (%edx),%dl
  800dbe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc0:	ff 4d 10             	decl   0x10(%ebp)
  800dc3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc7:	74 09                	je     800dd2 <strlcpy+0x3c>
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 d8                	jne    800daa <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd8:	8b 55 08             	mov    0x8(%ebp),%edx
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dde:	29 c2                	sub    %eax,%edx
  800de0:	89 d0                	mov    %edx,%eax
}
  800de2:	c9                   	leave  
  800de3:	c3                   	ret    

00800de4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de4:	55                   	push   %ebp
  800de5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de7:	eb 06                	jmp    800def <strcmp+0xb>
		p++, q++;
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	84 c0                	test   %al,%al
  800df6:	74 0e                	je     800e06 <strcmp+0x22>
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	8a 10                	mov    (%eax),%dl
  800dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	38 c2                	cmp    %al,%dl
  800e04:	74 e3                	je     800de9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	8a 00                	mov    (%eax),%al
  800e0b:	0f b6 d0             	movzbl %al,%edx
  800e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e11:	8a 00                	mov    (%eax),%al
  800e13:	0f b6 c0             	movzbl %al,%eax
  800e16:	29 c2                	sub    %eax,%edx
  800e18:	89 d0                	mov    %edx,%eax
}
  800e1a:	5d                   	pop    %ebp
  800e1b:	c3                   	ret    

00800e1c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1c:	55                   	push   %ebp
  800e1d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e1f:	eb 09                	jmp    800e2a <strncmp+0xe>
		n--, p++, q++;
  800e21:	ff 4d 10             	decl   0x10(%ebp)
  800e24:	ff 45 08             	incl   0x8(%ebp)
  800e27:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2e:	74 17                	je     800e47 <strncmp+0x2b>
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	84 c0                	test   %al,%al
  800e37:	74 0e                	je     800e47 <strncmp+0x2b>
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 10                	mov    (%eax),%dl
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	38 c2                	cmp    %al,%dl
  800e45:	74 da                	je     800e21 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4b:	75 07                	jne    800e54 <strncmp+0x38>
		return 0;
  800e4d:	b8 00 00 00 00       	mov    $0x0,%eax
  800e52:	eb 14                	jmp    800e68 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8a 00                	mov    (%eax),%al
  800e59:	0f b6 d0             	movzbl %al,%edx
  800e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 c0             	movzbl %al,%eax
  800e64:	29 c2                	sub    %eax,%edx
  800e66:	89 d0                	mov    %edx,%eax
}
  800e68:	5d                   	pop    %ebp
  800e69:	c3                   	ret    

00800e6a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
  800e6d:	83 ec 04             	sub    $0x4,%esp
  800e70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e73:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e76:	eb 12                	jmp    800e8a <strchr+0x20>
		if (*s == c)
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e80:	75 05                	jne    800e87 <strchr+0x1d>
			return (char *) s;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	eb 11                	jmp    800e98 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 e5                	jne    800e78 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e93:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e98:	c9                   	leave  
  800e99:	c3                   	ret    

00800e9a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	83 ec 04             	sub    $0x4,%esp
  800ea0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea6:	eb 0d                	jmp    800eb5 <strfind+0x1b>
		if (*s == c)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb0:	74 0e                	je     800ec0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb2:	ff 45 08             	incl   0x8(%ebp)
  800eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	84 c0                	test   %al,%al
  800ebc:	75 ea                	jne    800ea8 <strfind+0xe>
  800ebe:	eb 01                	jmp    800ec1 <strfind+0x27>
		if (*s == c)
			break;
  800ec0:	90                   	nop
	return (char *) s;
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec4:	c9                   	leave  
  800ec5:	c3                   	ret    

00800ec6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec6:	55                   	push   %ebp
  800ec7:	89 e5                	mov    %esp,%ebp
  800ec9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed6:	76 63                	jbe    800f3b <memset+0x75>
		uint64 data_block = c;
  800ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edb:	99                   	cltd   
  800edc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800edf:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eec:	c1 e0 08             	shl    $0x8,%eax
  800eef:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eff:	c1 e0 10             	shl    $0x10,%eax
  800f02:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f05:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0e:	89 c2                	mov    %eax,%edx
  800f10:	b8 00 00 00 00       	mov    $0x0,%eax
  800f15:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f18:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1b:	eb 18                	jmp    800f35 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f20:	8d 41 08             	lea    0x8(%ecx),%eax
  800f23:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f29:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2c:	89 01                	mov    %eax,(%ecx)
  800f2e:	89 51 04             	mov    %edx,0x4(%ecx)
  800f31:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f39:	77 e2                	ja     800f1d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3f:	74 23                	je     800f64 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f44:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f47:	eb 0e                	jmp    800f57 <memset+0x91>
			*p8++ = (uint8)c;
  800f49:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4c:	8d 50 01             	lea    0x1(%eax),%edx
  800f4f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f55:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f57:	8b 45 10             	mov    0x10(%ebp),%eax
  800f5a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5d:	89 55 10             	mov    %edx,0x10(%ebp)
  800f60:	85 c0                	test   %eax,%eax
  800f62:	75 e5                	jne    800f49 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f67:	c9                   	leave  
  800f68:	c3                   	ret    

00800f69 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f72:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7f:	76 24                	jbe    800fa5 <memcpy+0x3c>
		while(n >= 8){
  800f81:	eb 1c                	jmp    800f9f <memcpy+0x36>
			*d64 = *s64;
  800f83:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f86:	8b 50 04             	mov    0x4(%eax),%edx
  800f89:	8b 00                	mov    (%eax),%eax
  800f8b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8e:	89 01                	mov    %eax,(%ecx)
  800f90:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f93:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f97:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f9f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa3:	77 de                	ja     800f83 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa9:	74 31                	je     800fdc <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb7:	eb 16                	jmp    800fcf <memcpy+0x66>
			*d8++ = *s8++;
  800fb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbc:	8d 50 01             	lea    0x1(%eax),%edx
  800fbf:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fcb:	8a 12                	mov    (%edx),%dl
  800fcd:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd5:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd8:	85 c0                	test   %eax,%eax
  800fda:	75 dd                	jne    800fb9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdf:	c9                   	leave  
  800fe0:	c3                   	ret    

00800fe1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff9:	73 50                	jae    80104b <memmove+0x6a>
  800ffb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	01 d0                	add    %edx,%eax
  801003:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801006:	76 43                	jbe    80104b <memmove+0x6a>
		s += n;
  801008:	8b 45 10             	mov    0x10(%ebp),%eax
  80100b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100e:	8b 45 10             	mov    0x10(%ebp),%eax
  801011:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801014:	eb 10                	jmp    801026 <memmove+0x45>
			*--d = *--s;
  801016:	ff 4d f8             	decl   -0x8(%ebp)
  801019:	ff 4d fc             	decl   -0x4(%ebp)
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	8a 10                	mov    (%eax),%dl
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801024:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801026:	8b 45 10             	mov    0x10(%ebp),%eax
  801029:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102c:	89 55 10             	mov    %edx,0x10(%ebp)
  80102f:	85 c0                	test   %eax,%eax
  801031:	75 e3                	jne    801016 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801033:	eb 23                	jmp    801058 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801035:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801038:	8d 50 01             	lea    0x1(%eax),%edx
  80103b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801041:	8d 4a 01             	lea    0x1(%edx),%ecx
  801044:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801047:	8a 12                	mov    (%edx),%dl
  801049:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104b:	8b 45 10             	mov    0x10(%ebp),%eax
  80104e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801051:	89 55 10             	mov    %edx,0x10(%ebp)
  801054:	85 c0                	test   %eax,%eax
  801056:	75 dd                	jne    801035 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105b:	c9                   	leave  
  80105c:	c3                   	ret    

0080105d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105d:	55                   	push   %ebp
  80105e:	89 e5                	mov    %esp,%ebp
  801060:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801069:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80106f:	eb 2a                	jmp    80109b <memcmp+0x3e>
		if (*s1 != *s2)
  801071:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801074:	8a 10                	mov    (%eax),%dl
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	38 c2                	cmp    %al,%dl
  80107d:	74 16                	je     801095 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80107f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801082:	8a 00                	mov    (%eax),%al
  801084:	0f b6 d0             	movzbl %al,%edx
  801087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	0f b6 c0             	movzbl %al,%eax
  80108f:	29 c2                	sub    %eax,%edx
  801091:	89 d0                	mov    %edx,%eax
  801093:	eb 18                	jmp    8010ad <memcmp+0x50>
		s1++, s2++;
  801095:	ff 45 fc             	incl   -0x4(%ebp)
  801098:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109b:	8b 45 10             	mov    0x10(%ebp),%eax
  80109e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a4:	85 c0                	test   %eax,%eax
  8010a6:	75 c9                	jne    801071 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ad:	c9                   	leave  
  8010ae:	c3                   	ret    

008010af <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010af:	55                   	push   %ebp
  8010b0:	89 e5                	mov    %esp,%ebp
  8010b2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bb:	01 d0                	add    %edx,%eax
  8010bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c0:	eb 15                	jmp    8010d7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	0f b6 d0             	movzbl %al,%edx
  8010ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cd:	0f b6 c0             	movzbl %al,%eax
  8010d0:	39 c2                	cmp    %eax,%edx
  8010d2:	74 0d                	je     8010e1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d4:	ff 45 08             	incl   0x8(%ebp)
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010dd:	72 e3                	jb     8010c2 <memfind+0x13>
  8010df:	eb 01                	jmp    8010e2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e1:	90                   	nop
	return (void *) s;
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e5:	c9                   	leave  
  8010e6:	c3                   	ret    

008010e7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e7:	55                   	push   %ebp
  8010e8:	89 e5                	mov    %esp,%ebp
  8010ea:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fb:	eb 03                	jmp    801100 <strtol+0x19>
		s++;
  8010fd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	3c 20                	cmp    $0x20,%al
  801107:	74 f4                	je     8010fd <strtol+0x16>
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	3c 09                	cmp    $0x9,%al
  801110:	74 eb                	je     8010fd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	3c 2b                	cmp    $0x2b,%al
  801119:	75 05                	jne    801120 <strtol+0x39>
		s++;
  80111b:	ff 45 08             	incl   0x8(%ebp)
  80111e:	eb 13                	jmp    801133 <strtol+0x4c>
	else if (*s == '-')
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	8a 00                	mov    (%eax),%al
  801125:	3c 2d                	cmp    $0x2d,%al
  801127:	75 0a                	jne    801133 <strtol+0x4c>
		s++, neg = 1;
  801129:	ff 45 08             	incl   0x8(%ebp)
  80112c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801133:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801137:	74 06                	je     80113f <strtol+0x58>
  801139:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113d:	75 20                	jne    80115f <strtol+0x78>
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 30                	cmp    $0x30,%al
  801146:	75 17                	jne    80115f <strtol+0x78>
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	40                   	inc    %eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 78                	cmp    $0x78,%al
  801150:	75 0d                	jne    80115f <strtol+0x78>
		s += 2, base = 16;
  801152:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801156:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115d:	eb 28                	jmp    801187 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80115f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801163:	75 15                	jne    80117a <strtol+0x93>
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 30                	cmp    $0x30,%al
  80116c:	75 0c                	jne    80117a <strtol+0x93>
		s++, base = 8;
  80116e:	ff 45 08             	incl   0x8(%ebp)
  801171:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801178:	eb 0d                	jmp    801187 <strtol+0xa0>
	else if (base == 0)
  80117a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117e:	75 07                	jne    801187 <strtol+0xa0>
		base = 10;
  801180:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 2f                	cmp    $0x2f,%al
  80118e:	7e 19                	jle    8011a9 <strtol+0xc2>
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	3c 39                	cmp    $0x39,%al
  801197:	7f 10                	jg     8011a9 <strtol+0xc2>
			dig = *s - '0';
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	0f be c0             	movsbl %al,%eax
  8011a1:	83 e8 30             	sub    $0x30,%eax
  8011a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a7:	eb 42                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	8a 00                	mov    (%eax),%al
  8011ae:	3c 60                	cmp    $0x60,%al
  8011b0:	7e 19                	jle    8011cb <strtol+0xe4>
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	3c 7a                	cmp    $0x7a,%al
  8011b9:	7f 10                	jg     8011cb <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	0f be c0             	movsbl %al,%eax
  8011c3:	83 e8 57             	sub    $0x57,%eax
  8011c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c9:	eb 20                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 40                	cmp    $0x40,%al
  8011d2:	7e 39                	jle    80120d <strtol+0x126>
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	3c 5a                	cmp    $0x5a,%al
  8011db:	7f 30                	jg     80120d <strtol+0x126>
			dig = *s - 'A' + 10;
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f be c0             	movsbl %al,%eax
  8011e5:	83 e8 37             	sub    $0x37,%eax
  8011e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ee:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f1:	7d 19                	jge    80120c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f3:	ff 45 08             	incl   0x8(%ebp)
  8011f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fd:	89 c2                	mov    %eax,%edx
  8011ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801202:	01 d0                	add    %edx,%eax
  801204:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801207:	e9 7b ff ff ff       	jmp    801187 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801211:	74 08                	je     80121b <strtol+0x134>
		*endptr = (char *) s;
  801213:	8b 45 0c             	mov    0xc(%ebp),%eax
  801216:	8b 55 08             	mov    0x8(%ebp),%edx
  801219:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80121f:	74 07                	je     801228 <strtol+0x141>
  801221:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801224:	f7 d8                	neg    %eax
  801226:	eb 03                	jmp    80122b <strtol+0x144>
  801228:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <ltostr>:

void
ltostr(long value, char *str)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80123a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801241:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801245:	79 13                	jns    80125a <ltostr+0x2d>
	{
		neg = 1;
  801247:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801254:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801257:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801262:	99                   	cltd   
  801263:	f7 f9                	idiv   %ecx
  801265:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801268:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126b:	8d 50 01             	lea    0x1(%eax),%edx
  80126e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801271:	89 c2                	mov    %eax,%edx
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	01 d0                	add    %edx,%eax
  801278:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127b:	83 c2 30             	add    $0x30,%edx
  80127e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801280:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801283:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801288:	f7 e9                	imul   %ecx
  80128a:	c1 fa 02             	sar    $0x2,%edx
  80128d:	89 c8                	mov    %ecx,%eax
  80128f:	c1 f8 1f             	sar    $0x1f,%eax
  801292:	29 c2                	sub    %eax,%edx
  801294:	89 d0                	mov    %edx,%eax
  801296:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801299:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129d:	75 bb                	jne    80125a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80129f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a9:	48                   	dec    %eax
  8012aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ad:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b1:	74 3d                	je     8012f0 <ltostr+0xc3>
		start = 1 ;
  8012b3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012ba:	eb 34                	jmp    8012f0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	01 d0                	add    %edx,%eax
  8012c4:	8a 00                	mov    (%eax),%al
  8012c6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	01 c2                	add    %eax,%edx
  8012d1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	01 c8                	add    %ecx,%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012dd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	01 c2                	add    %eax,%edx
  8012e5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e8:	88 02                	mov    %al,(%edx)
		start++ ;
  8012ea:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ed:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f6:	7c c4                	jl     8012bc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	01 d0                	add    %edx,%eax
  801300:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801303:	90                   	nop
  801304:	c9                   	leave  
  801305:	c3                   	ret    

00801306 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801306:	55                   	push   %ebp
  801307:	89 e5                	mov    %esp,%ebp
  801309:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130c:	ff 75 08             	pushl  0x8(%ebp)
  80130f:	e8 c4 f9 ff ff       	call   800cd8 <strlen>
  801314:	83 c4 04             	add    $0x4,%esp
  801317:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80131a:	ff 75 0c             	pushl  0xc(%ebp)
  80131d:	e8 b6 f9 ff ff       	call   800cd8 <strlen>
  801322:	83 c4 04             	add    $0x4,%esp
  801325:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801328:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80132f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801336:	eb 17                	jmp    80134f <strcconcat+0x49>
		final[s] = str1[s] ;
  801338:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	01 c2                	add    %eax,%edx
  801340:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	01 c8                	add    %ecx,%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134c:	ff 45 fc             	incl   -0x4(%ebp)
  80134f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801352:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801355:	7c e1                	jl     801338 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801357:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801365:	eb 1f                	jmp    801386 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801367:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136a:	8d 50 01             	lea    0x1(%eax),%edx
  80136d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801370:	89 c2                	mov    %eax,%edx
  801372:	8b 45 10             	mov    0x10(%ebp),%eax
  801375:	01 c2                	add    %eax,%edx
  801377:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80137a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137d:	01 c8                	add    %ecx,%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801383:	ff 45 f8             	incl   -0x8(%ebp)
  801386:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801389:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138c:	7c d9                	jl     801367 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801391:	8b 45 10             	mov    0x10(%ebp),%eax
  801394:	01 d0                	add    %edx,%eax
  801396:	c6 00 00             	movb   $0x0,(%eax)
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80139f:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ab:	8b 00                	mov    (%eax),%eax
  8013ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013bf:	eb 0c                	jmp    8013cd <strsplit+0x31>
			*string++ = 0;
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8d 50 01             	lea    0x1(%eax),%edx
  8013c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ca:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	74 18                	je     8013ee <strsplit+0x52>
  8013d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	0f be c0             	movsbl %al,%eax
  8013de:	50                   	push   %eax
  8013df:	ff 75 0c             	pushl  0xc(%ebp)
  8013e2:	e8 83 fa ff ff       	call   800e6a <strchr>
  8013e7:	83 c4 08             	add    $0x8,%esp
  8013ea:	85 c0                	test   %eax,%eax
  8013ec:	75 d3                	jne    8013c1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	84 c0                	test   %al,%al
  8013f5:	74 5a                	je     801451 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fa:	8b 00                	mov    (%eax),%eax
  8013fc:	83 f8 0f             	cmp    $0xf,%eax
  8013ff:	75 07                	jne    801408 <strsplit+0x6c>
		{
			return 0;
  801401:	b8 00 00 00 00       	mov    $0x0,%eax
  801406:	eb 66                	jmp    80146e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801408:	8b 45 14             	mov    0x14(%ebp),%eax
  80140b:	8b 00                	mov    (%eax),%eax
  80140d:	8d 48 01             	lea    0x1(%eax),%ecx
  801410:	8b 55 14             	mov    0x14(%ebp),%edx
  801413:	89 0a                	mov    %ecx,(%edx)
  801415:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141c:	8b 45 10             	mov    0x10(%ebp),%eax
  80141f:	01 c2                	add    %eax,%edx
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
  801424:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801426:	eb 03                	jmp    80142b <strsplit+0x8f>
			string++;
  801428:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	84 c0                	test   %al,%al
  801432:	74 8b                	je     8013bf <strsplit+0x23>
  801434:	8b 45 08             	mov    0x8(%ebp),%eax
  801437:	8a 00                	mov    (%eax),%al
  801439:	0f be c0             	movsbl %al,%eax
  80143c:	50                   	push   %eax
  80143d:	ff 75 0c             	pushl  0xc(%ebp)
  801440:	e8 25 fa ff ff       	call   800e6a <strchr>
  801445:	83 c4 08             	add    $0x8,%esp
  801448:	85 c0                	test   %eax,%eax
  80144a:	74 dc                	je     801428 <strsplit+0x8c>
			string++;
	}
  80144c:	e9 6e ff ff ff       	jmp    8013bf <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801451:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801452:	8b 45 14             	mov    0x14(%ebp),%eax
  801455:	8b 00                	mov    (%eax),%eax
  801457:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145e:	8b 45 10             	mov    0x10(%ebp),%eax
  801461:	01 d0                	add    %edx,%eax
  801463:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801469:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
  801473:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801483:	eb 4a                	jmp    8014cf <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	01 c2                	add    %eax,%edx
  80148d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801490:	8b 45 0c             	mov    0xc(%ebp),%eax
  801493:	01 c8                	add    %ecx,%eax
  801495:	8a 00                	mov    (%eax),%al
  801497:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801499:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149f:	01 d0                	add    %edx,%eax
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	3c 40                	cmp    $0x40,%al
  8014a5:	7e 25                	jle    8014cc <str2lower+0x5c>
  8014a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ad:	01 d0                	add    %edx,%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	3c 5a                	cmp    $0x5a,%al
  8014b3:	7f 17                	jg     8014cc <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	01 d0                	add    %edx,%eax
  8014bd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c0:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c3:	01 ca                	add    %ecx,%edx
  8014c5:	8a 12                	mov    (%edx),%dl
  8014c7:	83 c2 20             	add    $0x20,%edx
  8014ca:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cc:	ff 45 fc             	incl   -0x4(%ebp)
  8014cf:	ff 75 0c             	pushl  0xc(%ebp)
  8014d2:	e8 01 f8 ff ff       	call   800cd8 <strlen>
  8014d7:	83 c4 04             	add    $0x4,%esp
  8014da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014dd:	7f a6                	jg     801485 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e2:	c9                   	leave  
  8014e3:	c3                   	ret    

008014e4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e4:	55                   	push   %ebp
  8014e5:	89 e5                	mov    %esp,%ebp
  8014e7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014ea:	a1 10 40 80 00       	mov    0x804010,%eax
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	74 2d                	je     801520 <uheap_init+0x3c>
	{
		buddy_init();
  8014f3:	e8 d8 0d 00 00       	call   8022d0 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f8:	e8 82 0c 00 00       	call   80217f <sys_get_uheap_strategy>
  8014fd:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801502:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801509:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150c:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801513:	00 00 80 
		__firstTimeFlag = 0;
  801516:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80151d:	00 00 00 
	}
}
  801520:	90                   	nop
  801521:	c9                   	leave  
  801522:	c3                   	ret    

00801523 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801523:	55                   	push   %ebp
  801524:	89 e5                	mov    %esp,%ebp
  801526:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80152f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801532:	05 00 00 00 80       	add    $0x80000000,%eax
  801537:	c1 e8 0c             	shr    $0xc,%eax
  80153a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80153d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801545:	8b 45 08             	mov    0x8(%ebp),%eax
  801548:	05 00 00 08 00       	add    $0x80000,%eax
  80154d:	c1 e0 0c             	shl    $0xc,%eax
}
  801550:	5d                   	pop    %ebp
  801551:	c3                   	ret    

00801552 <uremgap>:

void uremgap(uint32 curgap)
{
  801552:	55                   	push   %ebp
  801553:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80155f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801564:	74 1d                	je     801583 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801566:	8b 45 08             	mov    0x8(%ebp),%eax
  801569:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801570:	8b 55 08             	mov    0x8(%ebp),%edx
  801573:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  80157a:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801581:	eb 0f                	jmp    801592 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80158d:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801592:	8b 45 08             	mov    0x8(%ebp),%eax
  801595:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80159c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015a1:	74 1d                	je     8015c0 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8015ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8015b0:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8015b7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8015be:	eb 0f                	jmp    8015cf <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015ca:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d2:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8015d9:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e0:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
  8015e7:	00 00 00 a0 
}
  8015eb:	90                   	nop
  8015ec:	5d                   	pop    %ebp
  8015ed:	c3                   	ret    

008015ee <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8015ee:	55                   	push   %ebp
  8015ef:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8015f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8015f7:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8015fe:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801605:	75 1a                	jne    801621 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801607:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80160d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801610:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  801617:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161a:	a3 08 40 80 00       	mov    %eax,0x804008
  80161f:	eb 21                	jmp    801642 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  80162b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162e:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  801635:	8b 45 08             	mov    0x8(%ebp),%eax
  801638:	8b 55 0c             	mov    0xc(%ebp),%edx
  80163b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801642:	8b 45 0c             	mov    0xc(%ebp),%eax
  801645:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80164c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801651:	74 16                	je     801669 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801653:	8b 45 0c             	mov    0xc(%ebp),%eax
  801656:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80165d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801660:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801667:	eb 08                	jmp    801671 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166c:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801671:	90                   	nop
  801672:	5d                   	pop    %ebp
  801673:	c3                   	ret    

00801674 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
  801677:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80167a:	83 ec 0c             	sub    $0xc,%esp
  80167d:	68 00 10 00 00       	push   $0x1000
  801682:	e8 6a 00 00 00       	call   8016f1 <malloc>
  801687:	83 c4 10             	add    $0x10,%esp
  80168a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80168d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801691:	75 07                	jne    80169a <create_buddy_space+0x26>
  801693:	b8 00 00 00 00       	mov    $0x0,%eax
  801698:	eb 22                	jmp    8016bc <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80169a:	83 ec 0c             	sub    $0xc,%esp
  80169d:	ff 75 f4             	pushl  -0xc(%ebp)
  8016a0:	e8 7e fe ff ff       	call   801523 <ugetindex>
  8016a5:	83 c4 10             	add    $0x10,%esp
  8016a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8016ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016ae:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
  8016b5:	01 00 00 00 
	return va;
  8016b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016bc:	c9                   	leave  
  8016bd:	c3                   	ret    

008016be <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016be:	55                   	push   %ebp
  8016bf:	89 e5                	mov    %esp,%ebp
  8016c1:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8016c4:	ff 75 08             	pushl  0x8(%ebp)
  8016c7:	e8 57 fe ff ff       	call   801523 <ugetindex>
  8016cc:	83 c4 04             	add    $0x4,%esp
  8016cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8016d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016d5:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8016dc:	00 00 00 00 
	free(va);
  8016e0:	83 ec 0c             	sub    $0xc,%esp
  8016e3:	ff 75 08             	pushl  0x8(%ebp)
  8016e6:	e8 50 02 00 00       	call   80193b <free>
  8016eb:	83 c4 10             	add    $0x10,%esp
}
  8016ee:	90                   	nop
  8016ef:	c9                   	leave  
  8016f0:	c3                   	ret    

008016f1 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016f1:	55                   	push   %ebp
  8016f2:	89 e5                	mov    %esp,%ebp
  8016f4:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016f7:	e8 e8 fd ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  8016fc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801700:	75 0a                	jne    80170c <malloc+0x1b>
  801702:	b8 00 00 00 00       	mov    $0x0,%eax
  801707:	e9 2d 02 00 00       	jmp    801939 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80170c:	8b 45 08             	mov    0x8(%ebp),%eax
  80170f:	83 c0 0a             	add    $0xa,%eax
  801712:	3d 00 08 00 00       	cmp    $0x800,%eax
  801717:	77 13                	ja     80172c <malloc+0x3b>
  801719:	83 ec 0c             	sub    $0xc,%esp
  80171c:	ff 75 08             	pushl  0x8(%ebp)
  80171f:	e8 66 0c 00 00       	call   80238a <alloc_block>
  801724:	83 c4 10             	add    $0x10,%esp
  801727:	e9 0d 02 00 00       	jmp    801939 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80172c:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801733:	8b 55 08             	mov    0x8(%ebp),%edx
  801736:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801739:	01 d0                	add    %edx,%eax
  80173b:	48                   	dec    %eax
  80173c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80173f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801742:	ba 00 00 00 00       	mov    $0x0,%edx
  801747:	f7 75 ec             	divl   -0x14(%ebp)
  80174a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174d:	29 d0                	sub    %edx,%eax
  80174f:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801752:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801759:	76 0a                	jbe    801765 <malloc+0x74>
  80175b:	b8 00 00 00 00       	mov    $0x0,%eax
  801760:	e9 d4 01 00 00       	jmp    801939 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801765:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80176c:	a1 08 40 80 00       	mov    0x804008,%eax
  801771:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801774:	eb 4b                	jmp    8017c1 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801776:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801779:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801780:	3b 45 08             	cmp    0x8(%ebp),%eax
  801783:	75 08                	jne    80178d <malloc+0x9c>
			mx = cur;
  801785:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801788:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80178b:	eb 3d                	jmp    8017ca <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80178d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801794:	74 18                	je     8017ae <malloc+0xbd>
  801796:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801799:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8017a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017aa:	39 c2                	cmp    %eax,%edx
  8017ac:	73 06                	jae    8017b4 <malloc+0xc3>
  8017ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017be:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017c1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017c8:	75 ac                	jne    801776 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017ca:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017d1:	0f 84 a3 00 00 00    	je     80187a <malloc+0x189>
  8017d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017da:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017e1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017e4:	0f 86 90 00 00 00    	jbe    80187a <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8017ea:	83 ec 0c             	sub    $0xc,%esp
  8017ed:	ff 75 f0             	pushl  -0x10(%ebp)
  8017f0:	e8 4d fd ff ff       	call   801542 <ugetaddr>
  8017f5:	83 c4 10             	add    $0x10,%esp
  8017f8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fe:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801805:	2b 45 08             	sub    0x8(%ebp),%eax
  801808:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	c1 e8 0c             	shr    $0xc,%eax
  801811:	89 c2                	mov    %eax,%edx
  801813:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801816:	01 d0                	add    %edx,%eax
  801818:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80181b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181e:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801825:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801828:	83 ec 0c             	sub    $0xc,%esp
  80182b:	ff 75 f0             	pushl  -0x10(%ebp)
  80182e:	e8 1f fd ff ff       	call   801552 <uremgap>
  801833:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801836:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801839:	8b 55 08             	mov    0x8(%ebp),%edx
  80183c:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  801843:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801846:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801849:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801850:	83 ec 08             	sub    $0x8,%esp
  801853:	ff 75 dc             	pushl  -0x24(%ebp)
  801856:	ff 75 d8             	pushl  -0x28(%ebp)
  801859:	e8 90 fd ff ff       	call   8015ee <uaddgap>
  80185e:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801861:	83 ec 08             	sub    $0x8,%esp
  801864:	ff 75 08             	pushl  0x8(%ebp)
  801867:	ff 75 e4             	pushl  -0x1c(%ebp)
  80186a:	e8 45 0a 00 00       	call   8022b4 <sys_allocate_user_mem>
  80186f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801872:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801875:	e9 bf 00 00 00       	jmp    801939 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80187a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801881:	74 51                	je     8018d4 <malloc+0x1e3>
  801883:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801886:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80188d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801890:	75 42                	jne    8018d4 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801892:	83 ec 0c             	sub    $0xc,%esp
  801895:	ff 75 f0             	pushl  -0x10(%ebp)
  801898:	e8 a5 fc ff ff       	call   801542 <ugetaddr>
  80189d:	83 c4 10             	add    $0x10,%esp
  8018a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8018a3:	83 ec 0c             	sub    $0xc,%esp
  8018a6:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a9:	e8 a4 fc ff ff       	call   801552 <uremgap>
  8018ae:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8018b7:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8018be:	83 ec 08             	sub    $0x8,%esp
  8018c1:	ff 75 08             	pushl  0x8(%ebp)
  8018c4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018c7:	e8 e8 09 00 00       	call   8022b4 <sys_allocate_user_mem>
  8018cc:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018d2:	eb 65                	jmp    801939 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018d4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018d9:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018de:	29 c2                	sub    %eax,%edx
  8018e0:	89 d0                	mov    %edx,%eax
  8018e2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e5:	73 07                	jae    8018ee <malloc+0x1fd>
  8018e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ec:	eb 4b                	jmp    801939 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8018ee:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018f3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018f6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018f9:	83 ec 0c             	sub    $0xc,%esp
  8018fc:	50                   	push   %eax
  8018fd:	e8 21 fc ff ff       	call   801523 <ugetindex>
  801902:	83 c4 10             	add    $0x10,%esp
  801905:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801908:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80190b:	8b 55 08             	mov    0x8(%ebp),%edx
  80190e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801915:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80191b:	8b 45 08             	mov    0x8(%ebp),%eax
  80191e:	01 d0                	add    %edx,%eax
  801920:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801925:	83 ec 08             	sub    $0x8,%esp
  801928:	ff 75 08             	pushl  0x8(%ebp)
  80192b:	ff 75 d0             	pushl  -0x30(%ebp)
  80192e:	e8 81 09 00 00       	call   8022b4 <sys_allocate_user_mem>
  801933:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801936:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801939:	c9                   	leave  
  80193a:	c3                   	ret    

0080193b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80193b:	55                   	push   %ebp
  80193c:	89 e5                	mov    %esp,%ebp
  80193e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801941:	8b 45 08             	mov    0x8(%ebp),%eax
  801944:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801947:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194a:	85 c0                	test   %eax,%eax
  80194c:	0f 89 fd 01 00 00    	jns    801b4f <free+0x214>
  801952:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801957:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80195a:	0f 83 ef 01 00 00    	jae    801b4f <free+0x214>
  801960:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801964:	0f 84 e5 01 00 00    	je     801b4f <free+0x214>
	uint32 index = ugetindex((void*)va);
  80196a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80196d:	50                   	push   %eax
  80196e:	e8 b0 fb ff ff       	call   801523 <ugetindex>
  801973:	83 c4 04             	add    $0x4,%esp
  801976:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801979:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197c:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801983:	85 c0                	test   %eax,%eax
  801985:	74 13                	je     80199a <free+0x5f>
		free_block(virtual_address);
  801987:	83 ec 0c             	sub    $0xc,%esp
  80198a:	ff 75 08             	pushl  0x8(%ebp)
  80198d:	e8 ae 0e 00 00       	call   802840 <free_block>
  801992:	83 c4 10             	add    $0x10,%esp
		return;
  801995:	e9 b9 01 00 00       	jmp    801b53 <free+0x218>
	}
	uint32 size = usz[index];
  80199a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80199d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019a4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019ad:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019b4:	a1 08 40 80 00       	mov    0x804008,%eax
  8019b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019bc:	eb 1b                	jmp    8019d9 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8019be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019c4:	73 1e                	jae    8019e4 <free+0xa9>
  8019c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019cf:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8019d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019d9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019e0:	75 dc                	jne    8019be <free+0x83>
  8019e2:	eb 01                	jmp    8019e5 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019e4:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019e5:	83 ec 08             	sub    $0x8,%esp
  8019e8:	ff 75 e0             	pushl  -0x20(%ebp)
  8019eb:	ff 75 f0             	pushl  -0x10(%ebp)
  8019ee:	e8 fb fb ff ff       	call   8015ee <uaddgap>
  8019f3:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019f9:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a00:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a03:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a06:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a0d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a10:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a17:	74 55                	je     801a6e <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a23:	c1 e8 0c             	shr    $0xc,%eax
  801a26:	89 c2                	mov    %eax,%edx
  801a28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a30:	75 3c                	jne    801a6e <free+0x133>
			usz[cur] += usz[nxt];
  801a32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a35:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801a3c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a3f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a46:	01 c2                	add    %eax,%edx
  801a48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4b:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801a52:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a55:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801a5c:	00 00 00 00 
			uremgap(nxt);
  801a60:	83 ec 0c             	sub    $0xc,%esp
  801a63:	ff 75 dc             	pushl  -0x24(%ebp)
  801a66:	e8 e7 fa ff ff       	call   801552 <uremgap>
  801a6b:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a6e:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a75:	74 5b                	je     801ad2 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a77:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a81:	c1 e8 0c             	shr    $0xc,%eax
  801a84:	89 c2                	mov    %eax,%edx
  801a86:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a89:	01 d0                	add    %edx,%eax
  801a8b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8e:	75 42                	jne    801ad2 <free+0x197>
			usz[prv] += usz[cur];
  801a90:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a93:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aa4:	01 c2                	add    %eax,%edx
  801aa6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aa9:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801ab0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab3:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801aba:	00 00 00 00 
			uremgap(cur);
  801abe:	83 ec 0c             	sub    $0xc,%esp
  801ac1:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac4:	e8 89 fa ff ff       	call   801552 <uremgap>
  801ac9:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801acc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801acf:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ad2:	83 ec 08             	sub    $0x8,%esp
  801ad5:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ad8:	ff 75 ec             	pushl  -0x14(%ebp)
  801adb:	e8 b8 07 00 00       	call   802298 <sys_free_user_mem>
  801ae0:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ae3:	eb 5c                	jmp    801b41 <free+0x206>
		uint32 tmp = ULastGap;
  801ae5:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801aea:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801aed:	83 ec 0c             	sub    $0xc,%esp
  801af0:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af3:	e8 4a fa ff ff       	call   801542 <ugetaddr>
  801af8:	83 c4 10             	add    $0x10,%esp
  801afb:	89 c2                	mov    %eax,%edx
  801afd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b00:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b07:	01 c2                	add    %eax,%edx
  801b09:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b0e:	39 c2                	cmp    %eax,%edx
  801b10:	75 40                	jne    801b52 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b12:	83 ec 0c             	sub    $0xc,%esp
  801b15:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b18:	e8 25 fa ff ff       	call   801542 <ugetaddr>
  801b1d:	83 c4 10             	add    $0x10,%esp
  801b20:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b25:	83 ec 0c             	sub    $0xc,%esp
  801b28:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b2b:	e8 22 fa ff ff       	call   801552 <uremgap>
  801b30:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b33:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b36:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b3d:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b41:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b46:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b4b:	75 98                	jne    801ae5 <free+0x1aa>
  801b4d:	eb 04                	jmp    801b53 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b4f:	90                   	nop
  801b50:	eb 01                	jmp    801b53 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b52:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b53:	c9                   	leave  
  801b54:	c3                   	ret    

00801b55 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b55:	55                   	push   %ebp
  801b56:	89 e5                	mov    %esp,%ebp
  801b58:	83 ec 38             	sub    $0x38,%esp
  801b5b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5e:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b61:	e8 7e f9 ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801b66:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b6a:	75 0a                	jne    801b76 <smalloc+0x21>
  801b6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b71:	e9 93 00 00 00       	jmp    801c09 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b76:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b83:	01 d0                	add    %edx,%eax
  801b85:	48                   	dec    %eax
  801b86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b8c:	ba 00 00 00 00       	mov    $0x0,%edx
  801b91:	f7 75 f4             	divl   -0xc(%ebp)
  801b94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b97:	29 d0                	sub    %edx,%eax
  801b99:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b9c:	83 ec 0c             	sub    $0xc,%esp
  801b9f:	ff 75 ec             	pushl  -0x14(%ebp)
  801ba2:	e8 4a fb ff ff       	call   8016f1 <malloc>
  801ba7:	83 c4 10             	add    $0x10,%esp
  801baa:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801bad:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801bb1:	75 07                	jne    801bba <smalloc+0x65>
  801bb3:	b8 00 00 00 00       	mov    $0x0,%eax
  801bb8:	eb 4f                	jmp    801c09 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801bba:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801bbe:	ff 75 e8             	pushl  -0x18(%ebp)
  801bc1:	50                   	push   %eax
  801bc2:	ff 75 0c             	pushl  0xc(%ebp)
  801bc5:	ff 75 08             	pushl  0x8(%ebp)
  801bc8:	e8 87 03 00 00       	call   801f54 <sys_create_shared_object>
  801bcd:	83 c4 10             	add    $0x10,%esp
  801bd0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801bd3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801bd7:	7f 15                	jg     801bee <smalloc+0x99>
		free(va);
  801bd9:	83 ec 0c             	sub    $0xc,%esp
  801bdc:	ff 75 e8             	pushl  -0x18(%ebp)
  801bdf:	e8 57 fd ff ff       	call   80193b <free>
  801be4:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801be7:	b8 00 00 00 00       	mov    $0x0,%eax
  801bec:	eb 1b                	jmp    801c09 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801bee:	83 ec 0c             	sub    $0xc,%esp
  801bf1:	ff 75 e8             	pushl  -0x18(%ebp)
  801bf4:	e8 2a f9 ff ff       	call   801523 <ugetindex>
  801bf9:	83 c4 10             	add    $0x10,%esp
  801bfc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801bff:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801c06:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c09:	c9                   	leave  
  801c0a:	c3                   	ret    

00801c0b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c0b:	55                   	push   %ebp
  801c0c:	89 e5                	mov    %esp,%ebp
  801c0e:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c11:	e8 ce f8 ff ff       	call   8014e4 <uheap_init>
	//==============================================================
	int size = 0;
  801c16:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	83 ec 04             	sub    $0x4,%esp
  801c23:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c26:	52                   	push   %edx
  801c27:	ff 75 0c             	pushl  0xc(%ebp)
  801c2a:	50                   	push   %eax
  801c2b:	e8 4e 03 00 00       	call   801f7e <sys_get_share_info>
  801c30:	83 c4 10             	add    $0x10,%esp
  801c33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801c36:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c3a:	7f 0a                	jg     801c46 <sget+0x3b>
  801c3c:	b8 00 00 00 00       	mov    $0x0,%eax
  801c41:	e9 91 00 00 00       	jmp    801cd7 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801c46:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c50:	89 c2                	mov    %eax,%edx
  801c52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c55:	01 d0                	add    %edx,%eax
  801c57:	48                   	dec    %eax
  801c58:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5e:	ba 00 00 00 00       	mov    $0x0,%edx
  801c63:	f7 75 f0             	divl   -0x10(%ebp)
  801c66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c69:	29 d0                	sub    %edx,%eax
  801c6b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c6e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c71:	83 ec 0c             	sub    $0xc,%esp
  801c74:	50                   	push   %eax
  801c75:	e8 77 fa ff ff       	call   8016f1 <malloc>
  801c7a:	83 c4 10             	add    $0x10,%esp
  801c7d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c80:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c84:	75 07                	jne    801c8d <sget+0x82>
  801c86:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8b:	eb 4a                	jmp    801cd7 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801c8d:	83 ec 08             	sub    $0x8,%esp
  801c90:	ff 75 e8             	pushl  -0x18(%ebp)
  801c93:	ff 75 f4             	pushl  -0xc(%ebp)
  801c96:	e8 01 03 00 00       	call   801f9c <sys_get_shared_object>
  801c9b:	83 c4 10             	add    $0x10,%esp
  801c9e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801ca1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ca5:	74 15                	je     801cbc <sget+0xb1>
		free(va);
  801ca7:	83 ec 0c             	sub    $0xc,%esp
  801caa:	ff 75 e8             	pushl  -0x18(%ebp)
  801cad:	e8 89 fc ff ff       	call   80193b <free>
  801cb2:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cb5:	b8 00 00 00 00       	mov    $0x0,%eax
  801cba:	eb 1b                	jmp    801cd7 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801cbc:	83 ec 0c             	sub    $0xc,%esp
  801cbf:	ff 75 e8             	pushl  -0x18(%ebp)
  801cc2:	e8 5c f8 ff ff       	call   801523 <ugetindex>
  801cc7:	83 c4 10             	add    $0x10,%esp
  801cca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ccd:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cd4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd7:	c9                   	leave  
  801cd8:	c3                   	ret    

00801cd9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801cd9:	55                   	push   %ebp
  801cda:	89 e5                	mov    %esp,%ebp
  801cdc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801ce5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce8:	85 c0                	test   %eax,%eax
  801cea:	79 6b                	jns    801d57 <sfree+0x7e>
  801cec:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cf1:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cf4:	73 61                	jae    801d57 <sfree+0x7e>
  801cf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf9:	25 ff 0f 00 00       	and    $0xfff,%eax
  801cfe:	85 c0                	test   %eax,%eax
  801d00:	75 55                	jne    801d57 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801d02:	ff 75 08             	pushl  0x8(%ebp)
  801d05:	e8 19 f8 ff ff       	call   801523 <ugetindex>
  801d0a:	83 c4 04             	add    $0x4,%esp
  801d0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801d10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d13:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d1a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801d1d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d21:	74 37                	je     801d5a <sfree+0x81>
  801d23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d26:	83 ec 08             	sub    $0x8,%esp
  801d29:	ff 75 08             	pushl  0x8(%ebp)
  801d2c:	50                   	push   %eax
  801d2d:	e8 87 02 00 00       	call   801fb9 <sys_delete_shared_object>
  801d32:	83 c4 10             	add    $0x10,%esp
  801d35:	85 c0                	test   %eax,%eax
  801d37:	75 21                	jne    801d5a <sfree+0x81>
	Shared_ID[i]=0;
  801d39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d43:	00 00 00 00 
	free(virtual_address);
  801d47:	83 ec 0c             	sub    $0xc,%esp
  801d4a:	ff 75 08             	pushl  0x8(%ebp)
  801d4d:	e8 e9 fb ff ff       	call   80193b <free>
  801d52:	83 c4 10             	add    $0x10,%esp
  801d55:	eb 04                	jmp    801d5b <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801d57:	90                   	nop
  801d58:	eb 01                	jmp    801d5b <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801d5a:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801d5b:	c9                   	leave  
  801d5c:	c3                   	ret    

00801d5d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d5d:	55                   	push   %ebp
  801d5e:	89 e5                	mov    %esp,%ebp
  801d60:	57                   	push   %edi
  801d61:	56                   	push   %esi
  801d62:	53                   	push   %ebx
  801d63:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d66:	8b 45 08             	mov    0x8(%ebp),%eax
  801d69:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d6c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d6f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d72:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d75:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d78:	cd 30                	int    $0x30
  801d7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d80:	83 c4 10             	add    $0x10,%esp
  801d83:	5b                   	pop    %ebx
  801d84:	5e                   	pop    %esi
  801d85:	5f                   	pop    %edi
  801d86:	5d                   	pop    %ebp
  801d87:	c3                   	ret    

00801d88 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d88:	55                   	push   %ebp
  801d89:	89 e5                	mov    %esp,%ebp
  801d8b:	83 ec 04             	sub    $0x4,%esp
  801d8e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d91:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d94:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d97:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9e:	6a 00                	push   $0x0
  801da0:	51                   	push   %ecx
  801da1:	52                   	push   %edx
  801da2:	ff 75 0c             	pushl  0xc(%ebp)
  801da5:	50                   	push   %eax
  801da6:	6a 00                	push   $0x0
  801da8:	e8 b0 ff ff ff       	call   801d5d <syscall>
  801dad:	83 c4 18             	add    $0x18,%esp
}
  801db0:	90                   	nop
  801db1:	c9                   	leave  
  801db2:	c3                   	ret    

00801db3 <sys_cgetc>:

int
sys_cgetc(void)
{
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801db6:	6a 00                	push   $0x0
  801db8:	6a 00                	push   $0x0
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 02                	push   $0x2
  801dc2:	e8 96 ff ff ff       	call   801d5d <syscall>
  801dc7:	83 c4 18             	add    $0x18,%esp
}
  801dca:	c9                   	leave  
  801dcb:	c3                   	ret    

00801dcc <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dcc:	55                   	push   %ebp
  801dcd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 03                	push   $0x3
  801ddb:	e8 7d ff ff ff       	call   801d5d <syscall>
  801de0:	83 c4 18             	add    $0x18,%esp
}
  801de3:	90                   	nop
  801de4:	c9                   	leave  
  801de5:	c3                   	ret    

00801de6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801de6:	55                   	push   %ebp
  801de7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801de9:	6a 00                	push   $0x0
  801deb:	6a 00                	push   $0x0
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 04                	push   $0x4
  801df5:	e8 63 ff ff ff       	call   801d5d <syscall>
  801dfa:	83 c4 18             	add    $0x18,%esp
}
  801dfd:	90                   	nop
  801dfe:	c9                   	leave  
  801dff:	c3                   	ret    

00801e00 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e00:	55                   	push   %ebp
  801e01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e03:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e06:	8b 45 08             	mov    0x8(%ebp),%eax
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	52                   	push   %edx
  801e10:	50                   	push   %eax
  801e11:	6a 08                	push   $0x8
  801e13:	e8 45 ff ff ff       	call   801d5d <syscall>
  801e18:	83 c4 18             	add    $0x18,%esp
}
  801e1b:	c9                   	leave  
  801e1c:	c3                   	ret    

00801e1d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e1d:	55                   	push   %ebp
  801e1e:	89 e5                	mov    %esp,%ebp
  801e20:	56                   	push   %esi
  801e21:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e22:	8b 75 18             	mov    0x18(%ebp),%esi
  801e25:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e28:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e31:	56                   	push   %esi
  801e32:	53                   	push   %ebx
  801e33:	51                   	push   %ecx
  801e34:	52                   	push   %edx
  801e35:	50                   	push   %eax
  801e36:	6a 09                	push   $0x9
  801e38:	e8 20 ff ff ff       	call   801d5d <syscall>
  801e3d:	83 c4 18             	add    $0x18,%esp
}
  801e40:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e43:	5b                   	pop    %ebx
  801e44:	5e                   	pop    %esi
  801e45:	5d                   	pop    %ebp
  801e46:	c3                   	ret    

00801e47 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e47:	55                   	push   %ebp
  801e48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	ff 75 08             	pushl  0x8(%ebp)
  801e55:	6a 0a                	push   $0xa
  801e57:	e8 01 ff ff ff       	call   801d5d <syscall>
  801e5c:	83 c4 18             	add    $0x18,%esp
}
  801e5f:	c9                   	leave  
  801e60:	c3                   	ret    

00801e61 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e61:	55                   	push   %ebp
  801e62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	ff 75 0c             	pushl  0xc(%ebp)
  801e6d:	ff 75 08             	pushl  0x8(%ebp)
  801e70:	6a 0b                	push   $0xb
  801e72:	e8 e6 fe ff ff       	call   801d5d <syscall>
  801e77:	83 c4 18             	add    $0x18,%esp
}
  801e7a:	c9                   	leave  
  801e7b:	c3                   	ret    

00801e7c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e7c:	55                   	push   %ebp
  801e7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e7f:	6a 00                	push   $0x0
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 0c                	push   $0xc
  801e8b:	e8 cd fe ff ff       	call   801d5d <syscall>
  801e90:	83 c4 18             	add    $0x18,%esp
}
  801e93:	c9                   	leave  
  801e94:	c3                   	ret    

00801e95 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e95:	55                   	push   %ebp
  801e96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 0d                	push   $0xd
  801ea4:	e8 b4 fe ff ff       	call   801d5d <syscall>
  801ea9:	83 c4 18             	add    $0x18,%esp
}
  801eac:	c9                   	leave  
  801ead:	c3                   	ret    

00801eae <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eae:	55                   	push   %ebp
  801eaf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 0e                	push   $0xe
  801ebd:	e8 9b fe ff ff       	call   801d5d <syscall>
  801ec2:	83 c4 18             	add    $0x18,%esp
}
  801ec5:	c9                   	leave  
  801ec6:	c3                   	ret    

00801ec7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ec7:	55                   	push   %ebp
  801ec8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 0f                	push   $0xf
  801ed6:	e8 82 fe ff ff       	call   801d5d <syscall>
  801edb:	83 c4 18             	add    $0x18,%esp
}
  801ede:	c9                   	leave  
  801edf:	c3                   	ret    

00801ee0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ee0:	55                   	push   %ebp
  801ee1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	ff 75 08             	pushl  0x8(%ebp)
  801eee:	6a 10                	push   $0x10
  801ef0:	e8 68 fe ff ff       	call   801d5d <syscall>
  801ef5:	83 c4 18             	add    $0x18,%esp
}
  801ef8:	c9                   	leave  
  801ef9:	c3                   	ret    

00801efa <sys_scarce_memory>:

void sys_scarce_memory()
{
  801efa:	55                   	push   %ebp
  801efb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801efd:	6a 00                	push   $0x0
  801eff:	6a 00                	push   $0x0
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 11                	push   $0x11
  801f09:	e8 4f fe ff ff       	call   801d5d <syscall>
  801f0e:	83 c4 18             	add    $0x18,%esp
}
  801f11:	90                   	nop
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
  801f17:	83 ec 04             	sub    $0x4,%esp
  801f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f20:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	50                   	push   %eax
  801f2d:	6a 01                	push   $0x1
  801f2f:	e8 29 fe ff ff       	call   801d5d <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	90                   	nop
  801f38:	c9                   	leave  
  801f39:	c3                   	ret    

00801f3a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f3a:	55                   	push   %ebp
  801f3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 14                	push   $0x14
  801f49:	e8 0f fe ff ff       	call   801d5d <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
}
  801f51:	90                   	nop
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
  801f57:	83 ec 04             	sub    $0x4,%esp
  801f5a:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f60:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f63:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f67:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6a:	6a 00                	push   $0x0
  801f6c:	51                   	push   %ecx
  801f6d:	52                   	push   %edx
  801f6e:	ff 75 0c             	pushl  0xc(%ebp)
  801f71:	50                   	push   %eax
  801f72:	6a 15                	push   $0x15
  801f74:	e8 e4 fd ff ff       	call   801d5d <syscall>
  801f79:	83 c4 18             	add    $0x18,%esp
}
  801f7c:	c9                   	leave  
  801f7d:	c3                   	ret    

00801f7e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f7e:	55                   	push   %ebp
  801f7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f81:	8b 55 10             	mov    0x10(%ebp),%edx
  801f84:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	52                   	push   %edx
  801f8c:	50                   	push   %eax
  801f8d:	ff 75 08             	pushl  0x8(%ebp)
  801f90:	6a 16                	push   $0x16
  801f92:	e8 c6 fd ff ff       	call   801d5d <syscall>
  801f97:	83 c4 18             	add    $0x18,%esp
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	52                   	push   %edx
  801fac:	50                   	push   %eax
  801fad:	6a 17                	push   $0x17
  801faf:	e8 a9 fd ff ff       	call   801d5d <syscall>
  801fb4:	83 c4 18             	add    $0x18,%esp
}
  801fb7:	c9                   	leave  
  801fb8:	c3                   	ret    

00801fb9 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fb9:	55                   	push   %ebp
  801fba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fbc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	52                   	push   %edx
  801fc9:	50                   	push   %eax
  801fca:	6a 18                	push   $0x18
  801fcc:	e8 8c fd ff ff       	call   801d5d <syscall>
  801fd1:	83 c4 18             	add    $0x18,%esp
}
  801fd4:	c9                   	leave  
  801fd5:	c3                   	ret    

00801fd6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fd6:	55                   	push   %ebp
  801fd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdc:	6a 00                	push   $0x0
  801fde:	ff 75 14             	pushl  0x14(%ebp)
  801fe1:	ff 75 10             	pushl  0x10(%ebp)
  801fe4:	ff 75 0c             	pushl  0xc(%ebp)
  801fe7:	50                   	push   %eax
  801fe8:	6a 19                	push   $0x19
  801fea:	e8 6e fd ff ff       	call   801d5d <syscall>
  801fef:	83 c4 18             	add    $0x18,%esp
}
  801ff2:	c9                   	leave  
  801ff3:	c3                   	ret    

00801ff4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	50                   	push   %eax
  802003:	6a 1a                	push   $0x1a
  802005:	e8 53 fd ff ff       	call   801d5d <syscall>
  80200a:	83 c4 18             	add    $0x18,%esp
}
  80200d:	90                   	nop
  80200e:	c9                   	leave  
  80200f:	c3                   	ret    

00802010 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802010:	55                   	push   %ebp
  802011:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802013:	8b 45 08             	mov    0x8(%ebp),%eax
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	50                   	push   %eax
  80201f:	6a 1b                	push   $0x1b
  802021:	e8 37 fd ff ff       	call   801d5d <syscall>
  802026:	83 c4 18             	add    $0x18,%esp
}
  802029:	c9                   	leave  
  80202a:	c3                   	ret    

0080202b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80202b:	55                   	push   %ebp
  80202c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 05                	push   $0x5
  80203a:	e8 1e fd ff ff       	call   801d5d <syscall>
  80203f:	83 c4 18             	add    $0x18,%esp
}
  802042:	c9                   	leave  
  802043:	c3                   	ret    

00802044 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802044:	55                   	push   %ebp
  802045:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 06                	push   $0x6
  802053:	e8 05 fd ff ff       	call   801d5d <syscall>
  802058:	83 c4 18             	add    $0x18,%esp
}
  80205b:	c9                   	leave  
  80205c:	c3                   	ret    

0080205d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802060:	6a 00                	push   $0x0
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 07                	push   $0x7
  80206c:	e8 ec fc ff ff       	call   801d5d <syscall>
  802071:	83 c4 18             	add    $0x18,%esp
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <sys_exit_env>:


void sys_exit_env(void)
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 1c                	push   $0x1c
  802085:	e8 d3 fc ff ff       	call   801d5d <syscall>
  80208a:	83 c4 18             	add    $0x18,%esp
}
  80208d:	90                   	nop
  80208e:	c9                   	leave  
  80208f:	c3                   	ret    

00802090 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802090:	55                   	push   %ebp
  802091:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	ff 75 10             	pushl  0x10(%ebp)
  80209a:	ff 75 0c             	pushl  0xc(%ebp)
  80209d:	ff 75 08             	pushl  0x8(%ebp)
  8020a0:	6a 13                	push   $0x13
  8020a2:	e8 b6 fc ff ff       	call   801d5d <syscall>
  8020a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8020aa:	90                   	nop
}
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 1e                	push   $0x1e
  8020bc:	e8 9c fc ff ff       	call   801d5d <syscall>
  8020c1:	83 c4 18             	add    $0x18,%esp
}
  8020c4:	c9                   	leave  
  8020c5:	c3                   	ret    

008020c6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020c6:	55                   	push   %ebp
  8020c7:	89 e5                	mov    %esp,%ebp
  8020c9:	83 ec 04             	sub    $0x4,%esp
  8020cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020d2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 00                	push   $0x0
  8020de:	50                   	push   %eax
  8020df:	6a 1f                	push   $0x1f
  8020e1:	e8 77 fc ff ff       	call   801d5d <syscall>
  8020e6:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e9:	90                   	nop
}
  8020ea:	c9                   	leave  
  8020eb:	c3                   	ret    

008020ec <rsttst>:
void rsttst()
{
  8020ec:	55                   	push   %ebp
  8020ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 00                	push   $0x0
  8020f9:	6a 21                	push   $0x21
  8020fb:	e8 5d fc ff ff       	call   801d5d <syscall>
  802100:	83 c4 18             	add    $0x18,%esp
	return ;
  802103:	90                   	nop
}
  802104:	c9                   	leave  
  802105:	c3                   	ret    

00802106 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802106:	55                   	push   %ebp
  802107:	89 e5                	mov    %esp,%ebp
  802109:	83 ec 04             	sub    $0x4,%esp
  80210c:	8b 45 14             	mov    0x14(%ebp),%eax
  80210f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802112:	8b 55 18             	mov    0x18(%ebp),%edx
  802115:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802119:	52                   	push   %edx
  80211a:	50                   	push   %eax
  80211b:	ff 75 10             	pushl  0x10(%ebp)
  80211e:	ff 75 0c             	pushl  0xc(%ebp)
  802121:	ff 75 08             	pushl  0x8(%ebp)
  802124:	6a 20                	push   $0x20
  802126:	e8 32 fc ff ff       	call   801d5d <syscall>
  80212b:	83 c4 18             	add    $0x18,%esp
	return ;
  80212e:	90                   	nop
}
  80212f:	c9                   	leave  
  802130:	c3                   	ret    

00802131 <chktst>:
void chktst(uint32 n)
{
  802131:	55                   	push   %ebp
  802132:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	ff 75 08             	pushl  0x8(%ebp)
  80213f:	6a 22                	push   $0x22
  802141:	e8 17 fc ff ff       	call   801d5d <syscall>
  802146:	83 c4 18             	add    $0x18,%esp
	return ;
  802149:	90                   	nop
}
  80214a:	c9                   	leave  
  80214b:	c3                   	ret    

0080214c <inctst>:

void inctst()
{
  80214c:	55                   	push   %ebp
  80214d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 23                	push   $0x23
  80215b:	e8 fd fb ff ff       	call   801d5d <syscall>
  802160:	83 c4 18             	add    $0x18,%esp
	return ;
  802163:	90                   	nop
}
  802164:	c9                   	leave  
  802165:	c3                   	ret    

00802166 <gettst>:
uint32 gettst()
{
  802166:	55                   	push   %ebp
  802167:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 24                	push   $0x24
  802175:	e8 e3 fb ff ff       	call   801d5d <syscall>
  80217a:	83 c4 18             	add    $0x18,%esp
}
  80217d:	c9                   	leave  
  80217e:	c3                   	ret    

0080217f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80217f:	55                   	push   %ebp
  802180:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802182:	6a 00                	push   $0x0
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	6a 00                	push   $0x0
  80218a:	6a 00                	push   $0x0
  80218c:	6a 25                	push   $0x25
  80218e:	e8 ca fb ff ff       	call   801d5d <syscall>
  802193:	83 c4 18             	add    $0x18,%esp
  802196:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80219b:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021a0:	c9                   	leave  
  8021a1:	c3                   	ret    

008021a2 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021a2:	55                   	push   %ebp
  8021a3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a8:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	ff 75 08             	pushl  0x8(%ebp)
  8021b8:	6a 26                	push   $0x26
  8021ba:	e8 9e fb ff ff       	call   801d5d <syscall>
  8021bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c2:	90                   	nop
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
  8021c8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021c9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021cc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d5:	6a 00                	push   $0x0
  8021d7:	53                   	push   %ebx
  8021d8:	51                   	push   %ecx
  8021d9:	52                   	push   %edx
  8021da:	50                   	push   %eax
  8021db:	6a 27                	push   $0x27
  8021dd:	e8 7b fb ff ff       	call   801d5d <syscall>
  8021e2:	83 c4 18             	add    $0x18,%esp
}
  8021e5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021e8:	c9                   	leave  
  8021e9:	c3                   	ret    

008021ea <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021ea:	55                   	push   %ebp
  8021eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f3:	6a 00                	push   $0x0
  8021f5:	6a 00                	push   $0x0
  8021f7:	6a 00                	push   $0x0
  8021f9:	52                   	push   %edx
  8021fa:	50                   	push   %eax
  8021fb:	6a 28                	push   $0x28
  8021fd:	e8 5b fb ff ff       	call   801d5d <syscall>
  802202:	83 c4 18             	add    $0x18,%esp
}
  802205:	c9                   	leave  
  802206:	c3                   	ret    

00802207 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802207:	55                   	push   %ebp
  802208:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80220a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80220d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802210:	8b 45 08             	mov    0x8(%ebp),%eax
  802213:	6a 00                	push   $0x0
  802215:	51                   	push   %ecx
  802216:	ff 75 10             	pushl  0x10(%ebp)
  802219:	52                   	push   %edx
  80221a:	50                   	push   %eax
  80221b:	6a 29                	push   $0x29
  80221d:	e8 3b fb ff ff       	call   801d5d <syscall>
  802222:	83 c4 18             	add    $0x18,%esp
}
  802225:	c9                   	leave  
  802226:	c3                   	ret    

00802227 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802227:	55                   	push   %ebp
  802228:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	ff 75 10             	pushl  0x10(%ebp)
  802231:	ff 75 0c             	pushl  0xc(%ebp)
  802234:	ff 75 08             	pushl  0x8(%ebp)
  802237:	6a 12                	push   $0x12
  802239:	e8 1f fb ff ff       	call   801d5d <syscall>
  80223e:	83 c4 18             	add    $0x18,%esp
	return ;
  802241:	90                   	nop
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802247:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224a:	8b 45 08             	mov    0x8(%ebp),%eax
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	6a 00                	push   $0x0
  802253:	52                   	push   %edx
  802254:	50                   	push   %eax
  802255:	6a 2a                	push   $0x2a
  802257:	e8 01 fb ff ff       	call   801d5d <syscall>
  80225c:	83 c4 18             	add    $0x18,%esp
	return;
  80225f:	90                   	nop
}
  802260:	c9                   	leave  
  802261:	c3                   	ret    

00802262 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802262:	55                   	push   %ebp
  802263:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	6a 2b                	push   $0x2b
  802271:	e8 e7 fa ff ff       	call   801d5d <syscall>
  802276:	83 c4 18             	add    $0x18,%esp
}
  802279:	c9                   	leave  
  80227a:	c3                   	ret    

0080227b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80227b:	55                   	push   %ebp
  80227c:	89 e5                	mov    %esp,%ebp
  80227e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802281:	83 ec 04             	sub    $0x4,%esp
  802284:	68 a8 3a 80 00       	push   $0x803aa8
  802289:	68 0a 01 00 00       	push   $0x10a
  80228e:	68 b8 3a 80 00       	push   $0x803ab8
  802293:	e8 7c 0d 00 00       	call   803014 <_panic>

00802298 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802298:	55                   	push   %ebp
  802299:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 00                	push   $0x0
  8022a1:	ff 75 0c             	pushl  0xc(%ebp)
  8022a4:	ff 75 08             	pushl  0x8(%ebp)
  8022a7:	6a 33                	push   $0x33
  8022a9:	e8 af fa ff ff       	call   801d5d <syscall>
  8022ae:	83 c4 18             	add    $0x18,%esp
	return;
  8022b1:	90                   	nop
}
  8022b2:	c9                   	leave  
  8022b3:	c3                   	ret    

008022b4 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022b4:	55                   	push   %ebp
  8022b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022b7:	6a 00                	push   $0x0
  8022b9:	6a 00                	push   $0x0
  8022bb:	6a 00                	push   $0x0
  8022bd:	ff 75 0c             	pushl  0xc(%ebp)
  8022c0:	ff 75 08             	pushl  0x8(%ebp)
  8022c3:	6a 34                	push   $0x34
  8022c5:	e8 93 fa ff ff       	call   801d5d <syscall>
  8022ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8022cd:	90                   	nop
}
  8022ce:	c9                   	leave  
  8022cf:	c3                   	ret    

008022d0 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022d0:	55                   	push   %ebp
  8022d1:	89 e5                	mov    %esp,%ebp
  8022d3:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022d6:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022dd:	eb 36                	jmp    802315 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022e2:	c1 e0 04             	shl    $0x4,%eax
  8022e5:	05 60 40 80 00       	add    $0x804060,%eax
  8022ea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f3:	c1 e0 04             	shl    $0x4,%eax
  8022f6:	05 64 40 80 00       	add    $0x804064,%eax
  8022fb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802301:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802304:	c1 e0 04             	shl    $0x4,%eax
  802307:	05 6c 40 80 00       	add    $0x80406c,%eax
  80230c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802312:	ff 45 fc             	incl   -0x4(%ebp)
  802315:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802319:	7e c4                	jle    8022df <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80231b:	90                   	nop
  80231c:	c9                   	leave  
  80231d:	c3                   	ret    

0080231e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
  802321:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802324:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80232b:	eb 24                	jmp    802351 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80232d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802330:	c1 e0 04             	shl    $0x4,%eax
  802333:	05 6c 40 80 00       	add    $0x80406c,%eax
  802338:	8b 00                	mov    (%eax),%eax
  80233a:	83 ec 04             	sub    $0x4,%esp
  80233d:	50                   	push   %eax
  80233e:	ff 75 f4             	pushl  -0xc(%ebp)
  802341:	68 c8 3a 80 00       	push   $0x803ac8
  802346:	e8 b4 e2 ff ff       	call   8005ff <cprintf>
  80234b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80234e:	ff 45 f4             	incl   -0xc(%ebp)
  802351:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802355:	7e d6                	jle    80232d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802357:	90                   	nop
  802358:	c9                   	leave  
  802359:	c3                   	ret    

0080235a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80235a:	55                   	push   %ebp
  80235b:	89 e5                	mov    %esp,%ebp
  80235d:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802360:	8b 45 08             	mov    0x8(%ebp),%eax
  802363:	83 e8 0a             	sub    $0xa,%eax
  802366:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802369:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80236c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80236f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802372:	8a 00                	mov    (%eax),%al
  802374:	0f b6 c0             	movzbl %al,%eax
  802377:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80237a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237d:	ba 01 00 00 00       	mov    $0x1,%edx
  802382:	88 c1                	mov    %al,%cl
  802384:	d3 e2                	shl    %cl,%edx
  802386:	89 d0                	mov    %edx,%eax

}
  802388:	c9                   	leave  
  802389:	c3                   	ret    

0080238a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80238a:	55                   	push   %ebp
  80238b:	89 e5                	mov    %esp,%ebp
  80238d:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802390:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802394:	75 0a                	jne    8023a0 <alloc_block+0x16>
  802396:	b8 00 00 00 00       	mov    $0x0,%eax
  80239b:	e9 9e 04 00 00       	jmp    80283e <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a3:	83 c0 0a             	add    $0xa,%eax
  8023a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023a9:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023b0:	eb 1e                	jmp    8023d0 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b5:	ba 01 00 00 00       	mov    $0x1,%edx
  8023ba:	88 c1                	mov    %al,%cl
  8023bc:	d3 e2                	shl    %cl,%edx
  8023be:	89 d0                	mov    %edx,%eax
  8023c0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023c3:	72 08                	jb     8023cd <alloc_block+0x43>
			level=i;
  8023c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023cb:	eb 09                	jmp    8023d6 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023cd:	ff 45 f0             	incl   -0x10(%ebp)
  8023d0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023d4:	7e dc                	jle    8023b2 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023d6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023e3:	eb 23                	jmp    802408 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023e8:	c1 e0 04             	shl    $0x4,%eax
  8023eb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023f0:	8b 00                	mov    (%eax),%eax
  8023f2:	85 c0                	test   %eax,%eax
  8023f4:	74 0f                	je     802405 <alloc_block+0x7b>
			found = 1;
  8023f6:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802400:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802403:	eb 09                	jmp    80240e <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802405:	ff 45 e4             	incl   -0x1c(%ebp)
  802408:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80240c:	7e d7                	jle    8023e5 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80240e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802412:	0f 85 4e 03 00 00    	jne    802766 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802418:	e8 57 f2 ff ff       	call   801674 <create_buddy_space>
  80241d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802420:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802424:	75 0a                	jne    802430 <alloc_block+0xa6>
  802426:	b8 00 00 00 00       	mov    $0x0,%eax
  80242b:	e9 0e 04 00 00       	jmp    80283e <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802433:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802436:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802439:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80243c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80243f:	05 00 08 00 00       	add    $0x800,%eax
  802444:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802447:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80244a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80244d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802450:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802454:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802457:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80245a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802461:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802464:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802467:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80246b:	75 14                	jne    802481 <alloc_block+0xf7>
  80246d:	83 ec 04             	sub    $0x4,%esp
  802470:	68 d8 3a 80 00       	push   $0x803ad8
  802475:	6a 5a                	push   $0x5a
  802477:	68 fb 3a 80 00       	push   $0x803afb
  80247c:	e8 93 0b 00 00       	call   803014 <_panic>
  802481:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802487:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248a:	89 50 02             	mov    %edx,0x2(%eax)
  80248d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802490:	8b 40 02             	mov    0x2(%eax),%eax
  802493:	85 c0                	test   %eax,%eax
  802495:	74 0d                	je     8024a4 <alloc_block+0x11a>
  802497:	a1 10 41 80 00       	mov    0x804110,%eax
  80249c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80249f:	89 50 06             	mov    %edx,0x6(%eax)
  8024a2:	eb 08                	jmp    8024ac <alloc_block+0x122>
  8024a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a7:	a3 14 41 80 00       	mov    %eax,0x804114
  8024ac:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024af:	a3 10 41 80 00       	mov    %eax,0x804110
  8024b4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024be:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024c3:	40                   	inc    %eax
  8024c4:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024c9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024cd:	75 14                	jne    8024e3 <alloc_block+0x159>
  8024cf:	83 ec 04             	sub    $0x4,%esp
  8024d2:	68 d8 3a 80 00       	push   $0x803ad8
  8024d7:	6a 5b                	push   $0x5b
  8024d9:	68 fb 3a 80 00       	push   $0x803afb
  8024de:	e8 31 0b 00 00       	call   803014 <_panic>
  8024e3:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024e9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ec:	89 50 02             	mov    %edx,0x2(%eax)
  8024ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024f2:	8b 40 02             	mov    0x2(%eax),%eax
  8024f5:	85 c0                	test   %eax,%eax
  8024f7:	74 0d                	je     802506 <alloc_block+0x17c>
  8024f9:	a1 10 41 80 00       	mov    0x804110,%eax
  8024fe:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802501:	89 50 06             	mov    %edx,0x6(%eax)
  802504:	eb 08                	jmp    80250e <alloc_block+0x184>
  802506:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802509:	a3 14 41 80 00       	mov    %eax,0x804114
  80250e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802511:	a3 10 41 80 00       	mov    %eax,0x804110
  802516:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802519:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802520:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802525:	40                   	inc    %eax
  802526:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80252b:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802532:	e9 2f 02 00 00       	jmp    802766 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802537:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80253a:	c1 e0 04             	shl    $0x4,%eax
  80253d:	05 60 40 80 00       	add    $0x804060,%eax
  802542:	8b 00                	mov    (%eax),%eax
  802544:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802547:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80254b:	75 14                	jne    802561 <alloc_block+0x1d7>
  80254d:	83 ec 04             	sub    $0x4,%esp
  802550:	68 13 3b 80 00       	push   $0x803b13
  802555:	6a 62                	push   $0x62
  802557:	68 fb 3a 80 00       	push   $0x803afb
  80255c:	e8 b3 0a 00 00       	call   803014 <_panic>
  802561:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802564:	8b 40 02             	mov    0x2(%eax),%eax
  802567:	85 c0                	test   %eax,%eax
  802569:	74 11                	je     80257c <alloc_block+0x1f2>
  80256b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80256e:	8b 40 02             	mov    0x2(%eax),%eax
  802571:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802574:	8b 52 06             	mov    0x6(%edx),%edx
  802577:	89 50 06             	mov    %edx,0x6(%eax)
  80257a:	eb 14                	jmp    802590 <alloc_block+0x206>
  80257c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80257f:	8b 40 06             	mov    0x6(%eax),%eax
  802582:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802585:	c1 e2 04             	shl    $0x4,%edx
  802588:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80258e:	89 02                	mov    %eax,(%edx)
  802590:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802593:	8b 40 06             	mov    0x6(%eax),%eax
  802596:	85 c0                	test   %eax,%eax
  802598:	74 11                	je     8025ab <alloc_block+0x221>
  80259a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259d:	8b 40 06             	mov    0x6(%eax),%eax
  8025a0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025a3:	8b 52 02             	mov    0x2(%edx),%edx
  8025a6:	89 50 02             	mov    %edx,0x2(%eax)
  8025a9:	eb 14                	jmp    8025bf <alloc_block+0x235>
  8025ab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ae:	8b 40 02             	mov    0x2(%eax),%eax
  8025b1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025b4:	c1 e2 04             	shl    $0x4,%edx
  8025b7:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025bd:	89 02                	mov    %eax,(%edx)
  8025bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d6:	c1 e0 04             	shl    $0x4,%eax
  8025d9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025de:	8b 00                	mov    (%eax),%eax
  8025e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e6:	c1 e0 04             	shl    $0x4,%eax
  8025e9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025ee:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f3:	48                   	dec    %eax
  8025f4:	ba 01 00 00 00       	mov    $0x1,%edx
  8025f9:	88 c1                	mov    %al,%cl
  8025fb:	d3 e2                	shl    %cl,%edx
  8025fd:	89 d0                	mov    %edx,%eax
  8025ff:	89 c2                	mov    %eax,%edx
  802601:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802604:	31 d0                	xor    %edx,%eax
  802606:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802609:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80260c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80260f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802612:	8d 50 ff             	lea    -0x1(%eax),%edx
  802615:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802618:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80261a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80261d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802621:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802624:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802628:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80262e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802631:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802633:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802637:	75 14                	jne    80264d <alloc_block+0x2c3>
  802639:	83 ec 04             	sub    $0x4,%esp
  80263c:	68 d8 3a 80 00       	push   $0x803ad8
  802641:	6a 69                	push   $0x69
  802643:	68 fb 3a 80 00       	push   $0x803afb
  802648:	e8 c7 09 00 00       	call   803014 <_panic>
  80264d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802650:	48                   	dec    %eax
  802651:	c1 e0 04             	shl    $0x4,%eax
  802654:	05 60 40 80 00       	add    $0x804060,%eax
  802659:	8b 10                	mov    (%eax),%edx
  80265b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265e:	89 50 02             	mov    %edx,0x2(%eax)
  802661:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802664:	8b 40 02             	mov    0x2(%eax),%eax
  802667:	85 c0                	test   %eax,%eax
  802669:	74 16                	je     802681 <alloc_block+0x2f7>
  80266b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266e:	48                   	dec    %eax
  80266f:	c1 e0 04             	shl    $0x4,%eax
  802672:	05 60 40 80 00       	add    $0x804060,%eax
  802677:	8b 00                	mov    (%eax),%eax
  802679:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80267c:	89 50 06             	mov    %edx,0x6(%eax)
  80267f:	eb 12                	jmp    802693 <alloc_block+0x309>
  802681:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802684:	48                   	dec    %eax
  802685:	c1 e0 04             	shl    $0x4,%eax
  802688:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80268e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802691:	89 02                	mov    %eax,(%edx)
  802693:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802696:	48                   	dec    %eax
  802697:	c1 e0 04             	shl    $0x4,%eax
  80269a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026a0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a3:	89 02                	mov    %eax,(%edx)
  8026a5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b2:	48                   	dec    %eax
  8026b3:	89 c2                	mov    %eax,%edx
  8026b5:	c1 e2 04             	shl    $0x4,%edx
  8026b8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026be:	8b 12                	mov    (%edx),%edx
  8026c0:	42                   	inc    %edx
  8026c1:	c1 e0 04             	shl    $0x4,%eax
  8026c4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c9:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026cb:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026cf:	75 14                	jne    8026e5 <alloc_block+0x35b>
  8026d1:	83 ec 04             	sub    $0x4,%esp
  8026d4:	68 d8 3a 80 00       	push   $0x803ad8
  8026d9:	6a 6a                	push   $0x6a
  8026db:	68 fb 3a 80 00       	push   $0x803afb
  8026e0:	e8 2f 09 00 00       	call   803014 <_panic>
  8026e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e8:	48                   	dec    %eax
  8026e9:	c1 e0 04             	shl    $0x4,%eax
  8026ec:	05 60 40 80 00       	add    $0x804060,%eax
  8026f1:	8b 10                	mov    (%eax),%edx
  8026f3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f6:	89 50 02             	mov    %edx,0x2(%eax)
  8026f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fc:	8b 40 02             	mov    0x2(%eax),%eax
  8026ff:	85 c0                	test   %eax,%eax
  802701:	74 16                	je     802719 <alloc_block+0x38f>
  802703:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802706:	48                   	dec    %eax
  802707:	c1 e0 04             	shl    $0x4,%eax
  80270a:	05 60 40 80 00       	add    $0x804060,%eax
  80270f:	8b 00                	mov    (%eax),%eax
  802711:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802714:	89 50 06             	mov    %edx,0x6(%eax)
  802717:	eb 12                	jmp    80272b <alloc_block+0x3a1>
  802719:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271c:	48                   	dec    %eax
  80271d:	c1 e0 04             	shl    $0x4,%eax
  802720:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802726:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802729:	89 02                	mov    %eax,(%edx)
  80272b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80272e:	48                   	dec    %eax
  80272f:	c1 e0 04             	shl    $0x4,%eax
  802732:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802738:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273b:	89 02                	mov    %eax,(%edx)
  80273d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802740:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802747:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274a:	48                   	dec    %eax
  80274b:	89 c2                	mov    %eax,%edx
  80274d:	c1 e2 04             	shl    $0x4,%edx
  802750:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802756:	8b 12                	mov    (%edx),%edx
  802758:	42                   	inc    %edx
  802759:	c1 e0 04             	shl    $0x4,%eax
  80275c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802761:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802763:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802766:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802769:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80276c:	0f 87 c5 fd ff ff    	ja     802537 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802772:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802775:	c1 e0 04             	shl    $0x4,%eax
  802778:	05 60 40 80 00       	add    $0x804060,%eax
  80277d:	8b 00                	mov    (%eax),%eax
  80277f:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802782:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802786:	75 14                	jne    80279c <alloc_block+0x412>
  802788:	83 ec 04             	sub    $0x4,%esp
  80278b:	68 13 3b 80 00       	push   $0x803b13
  802790:	6a 6e                	push   $0x6e
  802792:	68 fb 3a 80 00       	push   $0x803afb
  802797:	e8 78 08 00 00       	call   803014 <_panic>
  80279c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80279f:	8b 40 02             	mov    0x2(%eax),%eax
  8027a2:	85 c0                	test   %eax,%eax
  8027a4:	74 11                	je     8027b7 <alloc_block+0x42d>
  8027a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027a9:	8b 40 02             	mov    0x2(%eax),%eax
  8027ac:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027af:	8b 52 06             	mov    0x6(%edx),%edx
  8027b2:	89 50 06             	mov    %edx,0x6(%eax)
  8027b5:	eb 14                	jmp    8027cb <alloc_block+0x441>
  8027b7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ba:	8b 40 06             	mov    0x6(%eax),%eax
  8027bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027c0:	c1 e2 04             	shl    $0x4,%edx
  8027c3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027c9:	89 02                	mov    %eax,(%edx)
  8027cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ce:	8b 40 06             	mov    0x6(%eax),%eax
  8027d1:	85 c0                	test   %eax,%eax
  8027d3:	74 11                	je     8027e6 <alloc_block+0x45c>
  8027d5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d8:	8b 40 06             	mov    0x6(%eax),%eax
  8027db:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027de:	8b 52 02             	mov    0x2(%edx),%edx
  8027e1:	89 50 02             	mov    %edx,0x2(%eax)
  8027e4:	eb 14                	jmp    8027fa <alloc_block+0x470>
  8027e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e9:	8b 40 02             	mov    0x2(%eax),%eax
  8027ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ef:	c1 e2 04             	shl    $0x4,%edx
  8027f2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027f8:	89 02                	mov    %eax,(%edx)
  8027fa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802804:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802807:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80280e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802811:	c1 e0 04             	shl    $0x4,%eax
  802814:	05 6c 40 80 00       	add    $0x80406c,%eax
  802819:	8b 00                	mov    (%eax),%eax
  80281b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80281e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802821:	c1 e0 04             	shl    $0x4,%eax
  802824:	05 6c 40 80 00       	add    $0x80406c,%eax
  802829:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80282b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802832:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802835:	83 c0 0a             	add    $0xa,%eax
  802838:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80283b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80283e:	c9                   	leave  
  80283f:	c3                   	ret    

00802840 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802840:	55                   	push   %ebp
  802841:	89 e5                	mov    %esp,%ebp
  802843:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802846:	8b 45 08             	mov    0x8(%ebp),%eax
  802849:	83 e8 0a             	sub    $0xa,%eax
  80284c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80284f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802852:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802855:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802858:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80285c:	e9 1a 01 00 00       	jmp    80297b <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802861:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802864:	83 c0 0a             	add    $0xa,%eax
  802867:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80286a:	ff 75 ec             	pushl  -0x14(%ebp)
  80286d:	e8 e8 fa ff ff       	call   80235a <get_block_size>
  802872:	83 c4 04             	add    $0x4,%esp
  802875:	33 45 f4             	xor    -0xc(%ebp),%eax
  802878:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80287b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80287e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802884:	8a 40 01             	mov    0x1(%eax),%al
  802887:	3c 01                	cmp    $0x1,%al
  802889:	0f 85 f9 00 00 00    	jne    802988 <free_block+0x148>
  80288f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802892:	8a 10                	mov    (%eax),%dl
  802894:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802897:	8a 00                	mov    (%eax),%al
  802899:	38 c2                	cmp    %al,%dl
  80289b:	0f 85 e7 00 00 00    	jne    802988 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028a4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028a7:	73 06                	jae    8028af <free_block+0x6f>
  8028a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028af:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028b3:	75 17                	jne    8028cc <free_block+0x8c>
  8028b5:	83 ec 04             	sub    $0x4,%esp
  8028b8:	68 13 3b 80 00       	push   $0x803b13
  8028bd:	68 83 00 00 00       	push   $0x83
  8028c2:	68 fb 3a 80 00       	push   $0x803afb
  8028c7:	e8 48 07 00 00       	call   803014 <_panic>
  8028cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028cf:	8b 40 02             	mov    0x2(%eax),%eax
  8028d2:	85 c0                	test   %eax,%eax
  8028d4:	74 11                	je     8028e7 <free_block+0xa7>
  8028d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d9:	8b 40 02             	mov    0x2(%eax),%eax
  8028dc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028df:	8b 52 06             	mov    0x6(%edx),%edx
  8028e2:	89 50 06             	mov    %edx,0x6(%eax)
  8028e5:	eb 19                	jmp    802900 <free_block+0xc0>
  8028e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ea:	8a 00                	mov    (%eax),%al
  8028ec:	0f b6 d0             	movzbl %al,%edx
  8028ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f2:	8b 40 06             	mov    0x6(%eax),%eax
  8028f5:	c1 e2 04             	shl    $0x4,%edx
  8028f8:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028fe:	89 02                	mov    %eax,(%edx)
  802900:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802903:	8b 40 06             	mov    0x6(%eax),%eax
  802906:	85 c0                	test   %eax,%eax
  802908:	74 11                	je     80291b <free_block+0xdb>
  80290a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290d:	8b 40 06             	mov    0x6(%eax),%eax
  802910:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802913:	8b 52 02             	mov    0x2(%edx),%edx
  802916:	89 50 02             	mov    %edx,0x2(%eax)
  802919:	eb 19                	jmp    802934 <free_block+0xf4>
  80291b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291e:	8a 00                	mov    (%eax),%al
  802920:	0f b6 d0             	movzbl %al,%edx
  802923:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802926:	8b 40 02             	mov    0x2(%eax),%eax
  802929:	c1 e2 04             	shl    $0x4,%edx
  80292c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802932:	89 02                	mov    %eax,(%edx)
  802934:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802937:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80293e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802941:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802948:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294b:	8a 00                	mov    (%eax),%al
  80294d:	0f b6 c0             	movzbl %al,%eax
  802950:	89 c2                	mov    %eax,%edx
  802952:	c1 e2 04             	shl    $0x4,%edx
  802955:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80295b:	8b 12                	mov    (%edx),%edx
  80295d:	4a                   	dec    %edx
  80295e:	c1 e0 04             	shl    $0x4,%eax
  802961:	05 6c 40 80 00       	add    $0x80406c,%eax
  802966:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802968:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80296e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802971:	8a 00                	mov    (%eax),%al
  802973:	8d 50 01             	lea    0x1(%eax),%edx
  802976:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802979:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80297b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297e:	8a 00                	mov    (%eax),%al
  802980:	3c 0b                	cmp    $0xb,%al
  802982:	0f 86 d9 fe ff ff    	jbe    802861 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802988:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298b:	8a 00                	mov    (%eax),%al
  80298d:	3c 0b                	cmp    $0xb,%al
  80298f:	76 1c                	jbe    8029ad <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802991:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802994:	83 c0 0a             	add    $0xa,%eax
  802997:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80299a:	83 ec 0c             	sub    $0xc,%esp
  80299d:	ff 75 e0             	pushl  -0x20(%ebp)
  8029a0:	e8 19 ed ff ff       	call   8016be <delete_buddy_space>
  8029a5:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029a8:	e9 af 00 00 00       	jmp    802a5c <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ad:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029b1:	75 17                	jne    8029ca <free_block+0x18a>
  8029b3:	83 ec 04             	sub    $0x4,%esp
  8029b6:	68 d8 3a 80 00       	push   $0x803ad8
  8029bb:	68 8d 00 00 00       	push   $0x8d
  8029c0:	68 fb 3a 80 00       	push   $0x803afb
  8029c5:	e8 4a 06 00 00       	call   803014 <_panic>
  8029ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cd:	8a 00                	mov    (%eax),%al
  8029cf:	0f b6 c0             	movzbl %al,%eax
  8029d2:	c1 e0 04             	shl    $0x4,%eax
  8029d5:	05 60 40 80 00       	add    $0x804060,%eax
  8029da:	8b 10                	mov    (%eax),%edx
  8029dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029df:	89 50 02             	mov    %edx,0x2(%eax)
  8029e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e5:	8b 40 02             	mov    0x2(%eax),%eax
  8029e8:	85 c0                	test   %eax,%eax
  8029ea:	74 1a                	je     802a06 <free_block+0x1c6>
  8029ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ef:	8a 00                	mov    (%eax),%al
  8029f1:	0f b6 c0             	movzbl %al,%eax
  8029f4:	c1 e0 04             	shl    $0x4,%eax
  8029f7:	05 60 40 80 00       	add    $0x804060,%eax
  8029fc:	8b 00                	mov    (%eax),%eax
  8029fe:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a01:	89 50 06             	mov    %edx,0x6(%eax)
  802a04:	eb 16                	jmp    802a1c <free_block+0x1dc>
  802a06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a09:	8a 00                	mov    (%eax),%al
  802a0b:	0f b6 c0             	movzbl %al,%eax
  802a0e:	c1 e0 04             	shl    $0x4,%eax
  802a11:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1a:	89 02                	mov    %eax,(%edx)
  802a1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1f:	8a 00                	mov    (%eax),%al
  802a21:	0f b6 c0             	movzbl %al,%eax
  802a24:	c1 e0 04             	shl    $0x4,%eax
  802a27:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a30:	89 02                	mov    %eax,(%edx)
  802a32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3f:	8a 00                	mov    (%eax),%al
  802a41:	0f b6 c0             	movzbl %al,%eax
  802a44:	89 c2                	mov    %eax,%edx
  802a46:	c1 e2 04             	shl    $0x4,%edx
  802a49:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a4f:	8b 12                	mov    (%edx),%edx
  802a51:	42                   	inc    %edx
  802a52:	c1 e0 04             	shl    $0x4,%eax
  802a55:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a5a:	89 10                	mov    %edx,(%eax)
}
  802a5c:	90                   	nop
  802a5d:	c9                   	leave  
  802a5e:	c3                   	ret    

00802a5f <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a5f:	55                   	push   %ebp
  802a60:	89 e5                	mov    %esp,%ebp
  802a62:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802a65:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a69:	75 13                	jne    802a7e <realloc_block+0x1f>
  802a6b:	83 ec 0c             	sub    $0xc,%esp
  802a6e:	ff 75 0c             	pushl  0xc(%ebp)
  802a71:	e8 14 f9 ff ff       	call   80238a <alloc_block>
  802a76:	83 c4 10             	add    $0x10,%esp
  802a79:	e9 a7 03 00 00       	jmp    802e25 <realloc_block+0x3c6>
	if(newSize==0){
  802a7e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a82:	75 18                	jne    802a9c <realloc_block+0x3d>
		free_block(va);
  802a84:	83 ec 0c             	sub    $0xc,%esp
  802a87:	ff 75 08             	pushl  0x8(%ebp)
  802a8a:	e8 b1 fd ff ff       	call   802840 <free_block>
  802a8f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802a92:	b8 00 00 00 00       	mov    $0x0,%eax
  802a97:	e9 89 03 00 00       	jmp    802e25 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9f:	83 e8 0a             	sub    $0xa,%eax
  802aa2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802aa5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802aab:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aae:	83 c0 0a             	add    $0xa,%eax
  802ab1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802ab4:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802abb:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ac2:	eb 1e                	jmp    802ae2 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802ac4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac7:	ba 01 00 00 00       	mov    $0x1,%edx
  802acc:	88 c1                	mov    %al,%cl
  802ace:	d3 e2                	shl    %cl,%edx
  802ad0:	89 d0                	mov    %edx,%eax
  802ad2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802ad5:	72 08                	jb     802adf <realloc_block+0x80>
			needed_level=i;
  802ad7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802add:	eb 09                	jmp    802ae8 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802adf:	ff 45 f0             	incl   -0x10(%ebp)
  802ae2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ae6:	7e dc                	jle    802ac4 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802ae8:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802aec:	75 0a                	jne    802af8 <realloc_block+0x99>
  802aee:	b8 00 00 00 00       	mov    $0x0,%eax
  802af3:	e9 2d 03 00 00       	jmp    802e25 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802af8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802afb:	8a 00                	mov    (%eax),%al
  802afd:	0f b6 c0             	movzbl %al,%eax
  802b00:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b03:	0f 8c 0b 01 00 00    	jl     802c14 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b09:	e9 ed 00 00 00       	jmp    802bfb <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b11:	8a 00                	mov    (%eax),%al
  802b13:	0f b6 c0             	movzbl %al,%eax
  802b16:	48                   	dec    %eax
  802b17:	ba 01 00 00 00       	mov    $0x1,%edx
  802b1c:	88 c1                	mov    %al,%cl
  802b1e:	d3 e2                	shl    %cl,%edx
  802b20:	89 d0                	mov    %edx,%eax
  802b22:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b25:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b28:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b2b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b31:	8a 00                	mov    (%eax),%al
  802b33:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b39:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3e:	8a 10                	mov    (%eax),%dl
  802b40:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b43:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b45:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b48:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b4c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b50:	75 17                	jne    802b69 <realloc_block+0x10a>
  802b52:	83 ec 04             	sub    $0x4,%esp
  802b55:	68 d8 3a 80 00       	push   $0x803ad8
  802b5a:	68 b4 00 00 00       	push   $0xb4
  802b5f:	68 fb 3a 80 00       	push   $0x803afb
  802b64:	e8 ab 04 00 00       	call   803014 <_panic>
  802b69:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b6c:	8a 00                	mov    (%eax),%al
  802b6e:	0f b6 c0             	movzbl %al,%eax
  802b71:	c1 e0 04             	shl    $0x4,%eax
  802b74:	05 60 40 80 00       	add    $0x804060,%eax
  802b79:	8b 10                	mov    (%eax),%edx
  802b7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7e:	89 50 02             	mov    %edx,0x2(%eax)
  802b81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b84:	8b 40 02             	mov    0x2(%eax),%eax
  802b87:	85 c0                	test   %eax,%eax
  802b89:	74 1a                	je     802ba5 <realloc_block+0x146>
  802b8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8e:	8a 00                	mov    (%eax),%al
  802b90:	0f b6 c0             	movzbl %al,%eax
  802b93:	c1 e0 04             	shl    $0x4,%eax
  802b96:	05 60 40 80 00       	add    $0x804060,%eax
  802b9b:	8b 00                	mov    (%eax),%eax
  802b9d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ba0:	89 50 06             	mov    %edx,0x6(%eax)
  802ba3:	eb 16                	jmp    802bbb <realloc_block+0x15c>
  802ba5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba8:	8a 00                	mov    (%eax),%al
  802baa:	0f b6 c0             	movzbl %al,%eax
  802bad:	c1 e0 04             	shl    $0x4,%eax
  802bb0:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb9:	89 02                	mov    %eax,(%edx)
  802bbb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbe:	8a 00                	mov    (%eax),%al
  802bc0:	0f b6 c0             	movzbl %al,%eax
  802bc3:	c1 e0 04             	shl    $0x4,%eax
  802bc6:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bcc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcf:	89 02                	mov    %eax,(%edx)
  802bd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bde:	8a 00                	mov    (%eax),%al
  802be0:	0f b6 c0             	movzbl %al,%eax
  802be3:	89 c2                	mov    %eax,%edx
  802be5:	c1 e2 04             	shl    $0x4,%edx
  802be8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bee:	8b 12                	mov    (%edx),%edx
  802bf0:	42                   	inc    %edx
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf9:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802bfb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bfe:	8a 00                	mov    (%eax),%al
  802c00:	0f b6 c0             	movzbl %al,%eax
  802c03:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c06:	0f 8f 02 ff ff ff    	jg     802b0e <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0f:	e9 11 02 00 00       	jmp    802e25 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c17:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1d:	8a 00                	mov    (%eax),%al
  802c1f:	0f b6 c0             	movzbl %al,%eax
  802c22:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c25:	eb 42                	jmp    802c69 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c2a:	ba 01 00 00 00       	mov    $0x1,%edx
  802c2f:	88 c1                	mov    %al,%cl
  802c31:	d3 e2                	shl    %cl,%edx
  802c33:	89 d0                	mov    %edx,%eax
  802c35:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c38:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c3b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c3e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c41:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c44:	8a 40 01             	mov    0x1(%eax),%al
  802c47:	3c 01                	cmp    $0x1,%al
  802c49:	75 26                	jne    802c71 <realloc_block+0x212>
  802c4b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c4e:	8a 00                	mov    (%eax),%al
  802c50:	0f b6 c0             	movzbl %al,%eax
  802c53:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c56:	75 19                	jne    802c71 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c58:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c5b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c5e:	73 06                	jae    802c66 <realloc_block+0x207>
  802c60:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c63:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c66:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c6c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c6f:	7c b6                	jl     802c27 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c74:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c77:	0f 85 56 01 00 00    	jne    802dd3 <realloc_block+0x374>
		check_address=address;
  802c7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c80:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c86:	8a 00                	mov    (%eax),%al
  802c88:	0f b6 c0             	movzbl %al,%eax
  802c8b:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c8e:	e9 e4 00 00 00       	jmp    802d77 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c93:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c96:	ba 01 00 00 00       	mov    $0x1,%edx
  802c9b:	88 c1                	mov    %al,%cl
  802c9d:	d3 e2                	shl    %cl,%edx
  802c9f:	89 d0                	mov    %edx,%eax
  802ca1:	33 45 ec             	xor    -0x14(%ebp),%eax
  802ca4:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802ca7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802caa:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cad:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802cb1:	75 17                	jne    802cca <realloc_block+0x26b>
  802cb3:	83 ec 04             	sub    $0x4,%esp
  802cb6:	68 13 3b 80 00       	push   $0x803b13
  802cbb:	68 ca 00 00 00       	push   $0xca
  802cc0:	68 fb 3a 80 00       	push   $0x803afb
  802cc5:	e8 4a 03 00 00       	call   803014 <_panic>
  802cca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ccd:	8b 40 02             	mov    0x2(%eax),%eax
  802cd0:	85 c0                	test   %eax,%eax
  802cd2:	74 11                	je     802ce5 <realloc_block+0x286>
  802cd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd7:	8b 40 02             	mov    0x2(%eax),%eax
  802cda:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cdd:	8b 52 06             	mov    0x6(%edx),%edx
  802ce0:	89 50 06             	mov    %edx,0x6(%eax)
  802ce3:	eb 19                	jmp    802cfe <realloc_block+0x29f>
  802ce5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce8:	8a 00                	mov    (%eax),%al
  802cea:	0f b6 d0             	movzbl %al,%edx
  802ced:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf0:	8b 40 06             	mov    0x6(%eax),%eax
  802cf3:	c1 e2 04             	shl    $0x4,%edx
  802cf6:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802cfc:	89 02                	mov    %eax,(%edx)
  802cfe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d01:	8b 40 06             	mov    0x6(%eax),%eax
  802d04:	85 c0                	test   %eax,%eax
  802d06:	74 11                	je     802d19 <realloc_block+0x2ba>
  802d08:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0b:	8b 40 06             	mov    0x6(%eax),%eax
  802d0e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d11:	8b 52 02             	mov    0x2(%edx),%edx
  802d14:	89 50 02             	mov    %edx,0x2(%eax)
  802d17:	eb 19                	jmp    802d32 <realloc_block+0x2d3>
  802d19:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1c:	8a 00                	mov    (%eax),%al
  802d1e:	0f b6 d0             	movzbl %al,%edx
  802d21:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d24:	8b 40 02             	mov    0x2(%eax),%eax
  802d27:	c1 e2 04             	shl    $0x4,%edx
  802d2a:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d30:	89 02                	mov    %eax,(%edx)
  802d32:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d35:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d3f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d46:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	0f b6 c0             	movzbl %al,%eax
  802d4e:	89 c2                	mov    %eax,%edx
  802d50:	c1 e2 04             	shl    $0x4,%edx
  802d53:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d59:	8b 12                	mov    (%edx),%edx
  802d5b:	4a                   	dec    %edx
  802d5c:	c1 e0 04             	shl    $0x4,%eax
  802d5f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d64:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d69:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d6c:	73 06                	jae    802d74 <realloc_block+0x315>
  802d6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d71:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d74:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d7a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d7d:	0f 8c 10 ff ff ff    	jl     802c93 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d86:	83 c0 0a             	add    $0xa,%eax
  802d89:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8f:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d92:	74 23                	je     802db7 <realloc_block+0x358>
  802d94:	83 ec 0c             	sub    $0xc,%esp
  802d97:	ff 75 08             	pushl  0x8(%ebp)
  802d9a:	e8 bb f5 ff ff       	call   80235a <get_block_size>
  802d9f:	83 c4 10             	add    $0x10,%esp
  802da2:	83 e8 0a             	sub    $0xa,%eax
  802da5:	83 ec 04             	sub    $0x4,%esp
  802da8:	50                   	push   %eax
  802da9:	ff 75 08             	pushl  0x8(%ebp)
  802dac:	ff 75 c0             	pushl  -0x40(%ebp)
  802daf:	e8 2d e2 ff ff       	call   800fe1 <memmove>
  802db4:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802db7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dba:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc0:	88 c2                	mov    %al,%dl
  802dc2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc5:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802dc7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dca:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dce:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dd1:	eb 52                	jmp    802e25 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802dd3:	83 ec 0c             	sub    $0xc,%esp
  802dd6:	ff 75 0c             	pushl  0xc(%ebp)
  802dd9:	e8 ac f5 ff ff       	call   80238a <alloc_block>
  802dde:	83 c4 10             	add    $0x10,%esp
  802de1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802de4:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802de8:	74 36                	je     802e20 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802dea:	83 ec 0c             	sub    $0xc,%esp
  802ded:	ff 75 08             	pushl  0x8(%ebp)
  802df0:	e8 65 f5 ff ff       	call   80235a <get_block_size>
  802df5:	83 c4 10             	add    $0x10,%esp
  802df8:	83 e8 0a             	sub    $0xa,%eax
  802dfb:	83 ec 04             	sub    $0x4,%esp
  802dfe:	50                   	push   %eax
  802dff:	ff 75 08             	pushl  0x8(%ebp)
  802e02:	ff 75 b8             	pushl  -0x48(%ebp)
  802e05:	e8 5f e1 ff ff       	call   800f69 <memcpy>
  802e0a:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e0d:	83 ec 0c             	sub    $0xc,%esp
  802e10:	ff 75 08             	pushl  0x8(%ebp)
  802e13:	e8 28 fa ff ff       	call   802840 <free_block>
  802e18:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e1b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e1e:	eb 05                	jmp    802e25 <realloc_block+0x3c6>
	}
	return NULL;
  802e20:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e25:	c9                   	leave  
  802e26:	c3                   	ret    

00802e27 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802e27:	55                   	push   %ebp
  802e28:	89 e5                	mov    %esp,%ebp
  802e2a:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802e2d:	83 ec 04             	sub    $0x4,%esp
  802e30:	68 34 3b 80 00       	push   $0x803b34
  802e35:	6a 07                	push   $0x7
  802e37:	68 63 3b 80 00       	push   $0x803b63
  802e3c:	e8 d3 01 00 00       	call   803014 <_panic>

00802e41 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802e41:	55                   	push   %ebp
  802e42:	89 e5                	mov    %esp,%ebp
  802e44:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802e47:	83 ec 04             	sub    $0x4,%esp
  802e4a:	68 74 3b 80 00       	push   $0x803b74
  802e4f:	6a 0b                	push   $0xb
  802e51:	68 63 3b 80 00       	push   $0x803b63
  802e56:	e8 b9 01 00 00       	call   803014 <_panic>

00802e5b <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802e5b:	55                   	push   %ebp
  802e5c:	89 e5                	mov    %esp,%ebp
  802e5e:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802e61:	83 ec 04             	sub    $0x4,%esp
  802e64:	68 a0 3b 80 00       	push   $0x803ba0
  802e69:	6a 10                	push   $0x10
  802e6b:	68 63 3b 80 00       	push   $0x803b63
  802e70:	e8 9f 01 00 00       	call   803014 <_panic>

00802e75 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802e75:	55                   	push   %ebp
  802e76:	89 e5                	mov    %esp,%ebp
  802e78:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802e7b:	83 ec 04             	sub    $0x4,%esp
  802e7e:	68 d0 3b 80 00       	push   $0x803bd0
  802e83:	6a 15                	push   $0x15
  802e85:	68 63 3b 80 00       	push   $0x803b63
  802e8a:	e8 85 01 00 00       	call   803014 <_panic>

00802e8f <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802e8f:	55                   	push   %ebp
  802e90:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802e92:	8b 45 08             	mov    0x8(%ebp),%eax
  802e95:	8b 40 10             	mov    0x10(%eax),%eax
}
  802e98:	5d                   	pop    %ebp
  802e99:	c3                   	ret    

00802e9a <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802e9a:	55                   	push   %ebp
  802e9b:	89 e5                	mov    %esp,%ebp
  802e9d:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802ea0:	8b 55 08             	mov    0x8(%ebp),%edx
  802ea3:	89 d0                	mov    %edx,%eax
  802ea5:	c1 e0 02             	shl    $0x2,%eax
  802ea8:	01 d0                	add    %edx,%eax
  802eaa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802eb1:	01 d0                	add    %edx,%eax
  802eb3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802eba:	01 d0                	add    %edx,%eax
  802ebc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ec3:	01 d0                	add    %edx,%eax
  802ec5:	c1 e0 04             	shl    $0x4,%eax
  802ec8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802ecb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802ed2:	0f 31                	rdtsc  
  802ed4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802ed7:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802eda:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802edd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ee0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ee3:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802ee6:	eb 46                	jmp    802f2e <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802ee8:	0f 31                	rdtsc  
  802eea:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802eed:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802ef0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ef3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ef6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802ef9:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802efc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802eff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f02:	29 c2                	sub    %eax,%edx
  802f04:	89 d0                	mov    %edx,%eax
  802f06:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802f09:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0f:	89 d1                	mov    %edx,%ecx
  802f11:	29 c1                	sub    %eax,%ecx
  802f13:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802f16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f19:	39 c2                	cmp    %eax,%edx
  802f1b:	0f 97 c0             	seta   %al
  802f1e:	0f b6 c0             	movzbl %al,%eax
  802f21:	29 c1                	sub    %eax,%ecx
  802f23:	89 c8                	mov    %ecx,%eax
  802f25:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802f28:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f2b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802f2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f31:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f34:	72 b2                	jb     802ee8 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802f36:	90                   	nop
  802f37:	c9                   	leave  
  802f38:	c3                   	ret    

00802f39 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802f39:	55                   	push   %ebp
  802f3a:	89 e5                	mov    %esp,%ebp
  802f3c:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802f3f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802f46:	eb 03                	jmp    802f4b <busy_wait+0x12>
  802f48:	ff 45 fc             	incl   -0x4(%ebp)
  802f4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f4e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f51:	72 f5                	jb     802f48 <busy_wait+0xf>
	return i;
  802f53:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802f56:	c9                   	leave  
  802f57:	c3                   	ret    

00802f58 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802f58:	55                   	push   %ebp
  802f59:	89 e5                	mov    %esp,%ebp
  802f5b:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802f5e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f62:	74 1c                	je     802f80 <init_uspinlock+0x28>
  802f64:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802f68:	74 16                	je     802f80 <init_uspinlock+0x28>
  802f6a:	68 00 3c 80 00       	push   $0x803c00
  802f6f:	68 1f 3c 80 00       	push   $0x803c1f
  802f74:	6a 15                	push   $0x15
  802f76:	68 34 3c 80 00       	push   $0x803c34
  802f7b:	e8 94 00 00 00       	call   803014 <_panic>
	strcpy(lk->name, name);
  802f80:	8b 45 08             	mov    0x8(%ebp),%eax
  802f83:	83 c0 04             	add    $0x4,%eax
  802f86:	83 ec 08             	sub    $0x8,%esp
  802f89:	ff 75 0c             	pushl  0xc(%ebp)
  802f8c:	50                   	push   %eax
  802f8d:	e8 95 dd ff ff       	call   800d27 <strcpy>
  802f92:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802f95:	b8 01 00 00 00       	mov    $0x1,%eax
  802f9a:	2b 45 10             	sub    0x10(%ebp),%eax
  802f9d:	89 c2                	mov    %eax,%edx
  802f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa2:	89 10                	mov    %edx,(%eax)
}
  802fa4:	90                   	nop
  802fa5:	c9                   	leave  
  802fa6:	c3                   	ret    

00802fa7 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802fa7:	55                   	push   %ebp
  802fa8:	89 e5                	mov    %esp,%ebp
  802faa:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802fad:	90                   	nop
  802fae:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802fb4:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802fbb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fc1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fc4:	f0 87 02             	lock xchg %eax,(%edx)
  802fc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802fca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fcd:	85 c0                	test   %eax,%eax
  802fcf:	75 dd                	jne    802fae <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802fd1:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802fd6:	90                   	nop
  802fd7:	c9                   	leave  
  802fd8:	c3                   	ret    

00802fd9 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802fd9:	55                   	push   %ebp
  802fda:	89 e5                	mov    %esp,%ebp
  802fdc:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe2:	8b 00                	mov    (%eax),%eax
  802fe4:	85 c0                	test   %eax,%eax
  802fe6:	75 18                	jne    803000 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  802feb:	83 c0 04             	add    $0x4,%eax
  802fee:	50                   	push   %eax
  802fef:	68 44 3c 80 00       	push   $0x803c44
  802ff4:	6a 30                	push   $0x30
  802ff6:	68 34 3c 80 00       	push   $0x803c34
  802ffb:	e8 14 00 00 00       	call   803014 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  803000:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  803005:	8b 45 08             	mov    0x8(%ebp),%eax
  803008:	8b 55 08             	mov    0x8(%ebp),%edx
  80300b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  803011:	90                   	nop
  803012:	c9                   	leave  
  803013:	c3                   	ret    

00803014 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803014:	55                   	push   %ebp
  803015:	89 e5                	mov    %esp,%ebp
  803017:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80301a:	8d 45 10             	lea    0x10(%ebp),%eax
  80301d:	83 c0 04             	add    $0x4,%eax
  803020:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803023:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  803028:	85 c0                	test   %eax,%eax
  80302a:	74 16                	je     803042 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80302c:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  803031:	83 ec 08             	sub    $0x8,%esp
  803034:	50                   	push   %eax
  803035:	68 64 3c 80 00       	push   $0x803c64
  80303a:	e8 c0 d5 ff ff       	call   8005ff <cprintf>
  80303f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  803042:	a1 04 40 80 00       	mov    0x804004,%eax
  803047:	83 ec 0c             	sub    $0xc,%esp
  80304a:	ff 75 0c             	pushl  0xc(%ebp)
  80304d:	ff 75 08             	pushl  0x8(%ebp)
  803050:	50                   	push   %eax
  803051:	68 6c 3c 80 00       	push   $0x803c6c
  803056:	6a 74                	push   $0x74
  803058:	e8 cf d5 ff ff       	call   80062c <cprintf_colored>
  80305d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803060:	8b 45 10             	mov    0x10(%ebp),%eax
  803063:	83 ec 08             	sub    $0x8,%esp
  803066:	ff 75 f4             	pushl  -0xc(%ebp)
  803069:	50                   	push   %eax
  80306a:	e8 21 d5 ff ff       	call   800590 <vcprintf>
  80306f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803072:	83 ec 08             	sub    $0x8,%esp
  803075:	6a 00                	push   $0x0
  803077:	68 94 3c 80 00       	push   $0x803c94
  80307c:	e8 0f d5 ff ff       	call   800590 <vcprintf>
  803081:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803084:	e8 88 d4 ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  803089:	eb fe                	jmp    803089 <_panic+0x75>

0080308b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80308b:	55                   	push   %ebp
  80308c:	89 e5                	mov    %esp,%ebp
  80308e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803091:	a1 20 40 80 00       	mov    0x804020,%eax
  803096:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80309c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80309f:	39 c2                	cmp    %eax,%edx
  8030a1:	74 14                	je     8030b7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8030a3:	83 ec 04             	sub    $0x4,%esp
  8030a6:	68 98 3c 80 00       	push   $0x803c98
  8030ab:	6a 26                	push   $0x26
  8030ad:	68 e4 3c 80 00       	push   $0x803ce4
  8030b2:	e8 5d ff ff ff       	call   803014 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8030b7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8030be:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8030c5:	e9 c5 00 00 00       	jmp    80318f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8030ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d7:	01 d0                	add    %edx,%eax
  8030d9:	8b 00                	mov    (%eax),%eax
  8030db:	85 c0                	test   %eax,%eax
  8030dd:	75 08                	jne    8030e7 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8030df:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8030e2:	e9 a5 00 00 00       	jmp    80318c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8030e7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030ee:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8030f5:	eb 69                	jmp    803160 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8030f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8030fc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803102:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803105:	89 d0                	mov    %edx,%eax
  803107:	01 c0                	add    %eax,%eax
  803109:	01 d0                	add    %edx,%eax
  80310b:	c1 e0 03             	shl    $0x3,%eax
  80310e:	01 c8                	add    %ecx,%eax
  803110:	8a 40 04             	mov    0x4(%eax),%al
  803113:	84 c0                	test   %al,%al
  803115:	75 46                	jne    80315d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803117:	a1 20 40 80 00       	mov    0x804020,%eax
  80311c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803122:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803125:	89 d0                	mov    %edx,%eax
  803127:	01 c0                	add    %eax,%eax
  803129:	01 d0                	add    %edx,%eax
  80312b:	c1 e0 03             	shl    $0x3,%eax
  80312e:	01 c8                	add    %ecx,%eax
  803130:	8b 00                	mov    (%eax),%eax
  803132:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803135:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803138:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80313d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80313f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803142:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803149:	8b 45 08             	mov    0x8(%ebp),%eax
  80314c:	01 c8                	add    %ecx,%eax
  80314e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803150:	39 c2                	cmp    %eax,%edx
  803152:	75 09                	jne    80315d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803154:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80315b:	eb 15                	jmp    803172 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80315d:	ff 45 e8             	incl   -0x18(%ebp)
  803160:	a1 20 40 80 00       	mov    0x804020,%eax
  803165:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80316b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80316e:	39 c2                	cmp    %eax,%edx
  803170:	77 85                	ja     8030f7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803172:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803176:	75 14                	jne    80318c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803178:	83 ec 04             	sub    $0x4,%esp
  80317b:	68 f0 3c 80 00       	push   $0x803cf0
  803180:	6a 3a                	push   $0x3a
  803182:	68 e4 3c 80 00       	push   $0x803ce4
  803187:	e8 88 fe ff ff       	call   803014 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80318c:	ff 45 f0             	incl   -0x10(%ebp)
  80318f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803192:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803195:	0f 8c 2f ff ff ff    	jl     8030ca <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80319b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031a2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8031a9:	eb 26                	jmp    8031d1 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8031ab:	a1 20 40 80 00       	mov    0x804020,%eax
  8031b0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8031b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8031b9:	89 d0                	mov    %edx,%eax
  8031bb:	01 c0                	add    %eax,%eax
  8031bd:	01 d0                	add    %edx,%eax
  8031bf:	c1 e0 03             	shl    $0x3,%eax
  8031c2:	01 c8                	add    %ecx,%eax
  8031c4:	8a 40 04             	mov    0x4(%eax),%al
  8031c7:	3c 01                	cmp    $0x1,%al
  8031c9:	75 03                	jne    8031ce <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8031cb:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031ce:	ff 45 e0             	incl   -0x20(%ebp)
  8031d1:	a1 20 40 80 00       	mov    0x804020,%eax
  8031d6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8031dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031df:	39 c2                	cmp    %eax,%edx
  8031e1:	77 c8                	ja     8031ab <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8031e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8031e9:	74 14                	je     8031ff <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8031eb:	83 ec 04             	sub    $0x4,%esp
  8031ee:	68 44 3d 80 00       	push   $0x803d44
  8031f3:	6a 44                	push   $0x44
  8031f5:	68 e4 3c 80 00       	push   $0x803ce4
  8031fa:	e8 15 fe ff ff       	call   803014 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8031ff:	90                   	nop
  803200:	c9                   	leave  
  803201:	c3                   	ret    
  803202:	66 90                	xchg   %ax,%ax

00803204 <__udivdi3>:
  803204:	55                   	push   %ebp
  803205:	57                   	push   %edi
  803206:	56                   	push   %esi
  803207:	53                   	push   %ebx
  803208:	83 ec 1c             	sub    $0x1c,%esp
  80320b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80320f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803213:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803217:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80321b:	89 ca                	mov    %ecx,%edx
  80321d:	89 f8                	mov    %edi,%eax
  80321f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803223:	85 f6                	test   %esi,%esi
  803225:	75 2d                	jne    803254 <__udivdi3+0x50>
  803227:	39 cf                	cmp    %ecx,%edi
  803229:	77 65                	ja     803290 <__udivdi3+0x8c>
  80322b:	89 fd                	mov    %edi,%ebp
  80322d:	85 ff                	test   %edi,%edi
  80322f:	75 0b                	jne    80323c <__udivdi3+0x38>
  803231:	b8 01 00 00 00       	mov    $0x1,%eax
  803236:	31 d2                	xor    %edx,%edx
  803238:	f7 f7                	div    %edi
  80323a:	89 c5                	mov    %eax,%ebp
  80323c:	31 d2                	xor    %edx,%edx
  80323e:	89 c8                	mov    %ecx,%eax
  803240:	f7 f5                	div    %ebp
  803242:	89 c1                	mov    %eax,%ecx
  803244:	89 d8                	mov    %ebx,%eax
  803246:	f7 f5                	div    %ebp
  803248:	89 cf                	mov    %ecx,%edi
  80324a:	89 fa                	mov    %edi,%edx
  80324c:	83 c4 1c             	add    $0x1c,%esp
  80324f:	5b                   	pop    %ebx
  803250:	5e                   	pop    %esi
  803251:	5f                   	pop    %edi
  803252:	5d                   	pop    %ebp
  803253:	c3                   	ret    
  803254:	39 ce                	cmp    %ecx,%esi
  803256:	77 28                	ja     803280 <__udivdi3+0x7c>
  803258:	0f bd fe             	bsr    %esi,%edi
  80325b:	83 f7 1f             	xor    $0x1f,%edi
  80325e:	75 40                	jne    8032a0 <__udivdi3+0x9c>
  803260:	39 ce                	cmp    %ecx,%esi
  803262:	72 0a                	jb     80326e <__udivdi3+0x6a>
  803264:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803268:	0f 87 9e 00 00 00    	ja     80330c <__udivdi3+0x108>
  80326e:	b8 01 00 00 00       	mov    $0x1,%eax
  803273:	89 fa                	mov    %edi,%edx
  803275:	83 c4 1c             	add    $0x1c,%esp
  803278:	5b                   	pop    %ebx
  803279:	5e                   	pop    %esi
  80327a:	5f                   	pop    %edi
  80327b:	5d                   	pop    %ebp
  80327c:	c3                   	ret    
  80327d:	8d 76 00             	lea    0x0(%esi),%esi
  803280:	31 ff                	xor    %edi,%edi
  803282:	31 c0                	xor    %eax,%eax
  803284:	89 fa                	mov    %edi,%edx
  803286:	83 c4 1c             	add    $0x1c,%esp
  803289:	5b                   	pop    %ebx
  80328a:	5e                   	pop    %esi
  80328b:	5f                   	pop    %edi
  80328c:	5d                   	pop    %ebp
  80328d:	c3                   	ret    
  80328e:	66 90                	xchg   %ax,%ax
  803290:	89 d8                	mov    %ebx,%eax
  803292:	f7 f7                	div    %edi
  803294:	31 ff                	xor    %edi,%edi
  803296:	89 fa                	mov    %edi,%edx
  803298:	83 c4 1c             	add    $0x1c,%esp
  80329b:	5b                   	pop    %ebx
  80329c:	5e                   	pop    %esi
  80329d:	5f                   	pop    %edi
  80329e:	5d                   	pop    %ebp
  80329f:	c3                   	ret    
  8032a0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032a5:	89 eb                	mov    %ebp,%ebx
  8032a7:	29 fb                	sub    %edi,%ebx
  8032a9:	89 f9                	mov    %edi,%ecx
  8032ab:	d3 e6                	shl    %cl,%esi
  8032ad:	89 c5                	mov    %eax,%ebp
  8032af:	88 d9                	mov    %bl,%cl
  8032b1:	d3 ed                	shr    %cl,%ebp
  8032b3:	89 e9                	mov    %ebp,%ecx
  8032b5:	09 f1                	or     %esi,%ecx
  8032b7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8032bb:	89 f9                	mov    %edi,%ecx
  8032bd:	d3 e0                	shl    %cl,%eax
  8032bf:	89 c5                	mov    %eax,%ebp
  8032c1:	89 d6                	mov    %edx,%esi
  8032c3:	88 d9                	mov    %bl,%cl
  8032c5:	d3 ee                	shr    %cl,%esi
  8032c7:	89 f9                	mov    %edi,%ecx
  8032c9:	d3 e2                	shl    %cl,%edx
  8032cb:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032cf:	88 d9                	mov    %bl,%cl
  8032d1:	d3 e8                	shr    %cl,%eax
  8032d3:	09 c2                	or     %eax,%edx
  8032d5:	89 d0                	mov    %edx,%eax
  8032d7:	89 f2                	mov    %esi,%edx
  8032d9:	f7 74 24 0c          	divl   0xc(%esp)
  8032dd:	89 d6                	mov    %edx,%esi
  8032df:	89 c3                	mov    %eax,%ebx
  8032e1:	f7 e5                	mul    %ebp
  8032e3:	39 d6                	cmp    %edx,%esi
  8032e5:	72 19                	jb     803300 <__udivdi3+0xfc>
  8032e7:	74 0b                	je     8032f4 <__udivdi3+0xf0>
  8032e9:	89 d8                	mov    %ebx,%eax
  8032eb:	31 ff                	xor    %edi,%edi
  8032ed:	e9 58 ff ff ff       	jmp    80324a <__udivdi3+0x46>
  8032f2:	66 90                	xchg   %ax,%ax
  8032f4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8032f8:	89 f9                	mov    %edi,%ecx
  8032fa:	d3 e2                	shl    %cl,%edx
  8032fc:	39 c2                	cmp    %eax,%edx
  8032fe:	73 e9                	jae    8032e9 <__udivdi3+0xe5>
  803300:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803303:	31 ff                	xor    %edi,%edi
  803305:	e9 40 ff ff ff       	jmp    80324a <__udivdi3+0x46>
  80330a:	66 90                	xchg   %ax,%ax
  80330c:	31 c0                	xor    %eax,%eax
  80330e:	e9 37 ff ff ff       	jmp    80324a <__udivdi3+0x46>
  803313:	90                   	nop

00803314 <__umoddi3>:
  803314:	55                   	push   %ebp
  803315:	57                   	push   %edi
  803316:	56                   	push   %esi
  803317:	53                   	push   %ebx
  803318:	83 ec 1c             	sub    $0x1c,%esp
  80331b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80331f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803323:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803327:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80332b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80332f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803333:	89 f3                	mov    %esi,%ebx
  803335:	89 fa                	mov    %edi,%edx
  803337:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80333b:	89 34 24             	mov    %esi,(%esp)
  80333e:	85 c0                	test   %eax,%eax
  803340:	75 1a                	jne    80335c <__umoddi3+0x48>
  803342:	39 f7                	cmp    %esi,%edi
  803344:	0f 86 a2 00 00 00    	jbe    8033ec <__umoddi3+0xd8>
  80334a:	89 c8                	mov    %ecx,%eax
  80334c:	89 f2                	mov    %esi,%edx
  80334e:	f7 f7                	div    %edi
  803350:	89 d0                	mov    %edx,%eax
  803352:	31 d2                	xor    %edx,%edx
  803354:	83 c4 1c             	add    $0x1c,%esp
  803357:	5b                   	pop    %ebx
  803358:	5e                   	pop    %esi
  803359:	5f                   	pop    %edi
  80335a:	5d                   	pop    %ebp
  80335b:	c3                   	ret    
  80335c:	39 f0                	cmp    %esi,%eax
  80335e:	0f 87 ac 00 00 00    	ja     803410 <__umoddi3+0xfc>
  803364:	0f bd e8             	bsr    %eax,%ebp
  803367:	83 f5 1f             	xor    $0x1f,%ebp
  80336a:	0f 84 ac 00 00 00    	je     80341c <__umoddi3+0x108>
  803370:	bf 20 00 00 00       	mov    $0x20,%edi
  803375:	29 ef                	sub    %ebp,%edi
  803377:	89 fe                	mov    %edi,%esi
  803379:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80337d:	89 e9                	mov    %ebp,%ecx
  80337f:	d3 e0                	shl    %cl,%eax
  803381:	89 d7                	mov    %edx,%edi
  803383:	89 f1                	mov    %esi,%ecx
  803385:	d3 ef                	shr    %cl,%edi
  803387:	09 c7                	or     %eax,%edi
  803389:	89 e9                	mov    %ebp,%ecx
  80338b:	d3 e2                	shl    %cl,%edx
  80338d:	89 14 24             	mov    %edx,(%esp)
  803390:	89 d8                	mov    %ebx,%eax
  803392:	d3 e0                	shl    %cl,%eax
  803394:	89 c2                	mov    %eax,%edx
  803396:	8b 44 24 08          	mov    0x8(%esp),%eax
  80339a:	d3 e0                	shl    %cl,%eax
  80339c:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033a0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033a4:	89 f1                	mov    %esi,%ecx
  8033a6:	d3 e8                	shr    %cl,%eax
  8033a8:	09 d0                	or     %edx,%eax
  8033aa:	d3 eb                	shr    %cl,%ebx
  8033ac:	89 da                	mov    %ebx,%edx
  8033ae:	f7 f7                	div    %edi
  8033b0:	89 d3                	mov    %edx,%ebx
  8033b2:	f7 24 24             	mull   (%esp)
  8033b5:	89 c6                	mov    %eax,%esi
  8033b7:	89 d1                	mov    %edx,%ecx
  8033b9:	39 d3                	cmp    %edx,%ebx
  8033bb:	0f 82 87 00 00 00    	jb     803448 <__umoddi3+0x134>
  8033c1:	0f 84 91 00 00 00    	je     803458 <__umoddi3+0x144>
  8033c7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8033cb:	29 f2                	sub    %esi,%edx
  8033cd:	19 cb                	sbb    %ecx,%ebx
  8033cf:	89 d8                	mov    %ebx,%eax
  8033d1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8033d5:	d3 e0                	shl    %cl,%eax
  8033d7:	89 e9                	mov    %ebp,%ecx
  8033d9:	d3 ea                	shr    %cl,%edx
  8033db:	09 d0                	or     %edx,%eax
  8033dd:	89 e9                	mov    %ebp,%ecx
  8033df:	d3 eb                	shr    %cl,%ebx
  8033e1:	89 da                	mov    %ebx,%edx
  8033e3:	83 c4 1c             	add    $0x1c,%esp
  8033e6:	5b                   	pop    %ebx
  8033e7:	5e                   	pop    %esi
  8033e8:	5f                   	pop    %edi
  8033e9:	5d                   	pop    %ebp
  8033ea:	c3                   	ret    
  8033eb:	90                   	nop
  8033ec:	89 fd                	mov    %edi,%ebp
  8033ee:	85 ff                	test   %edi,%edi
  8033f0:	75 0b                	jne    8033fd <__umoddi3+0xe9>
  8033f2:	b8 01 00 00 00       	mov    $0x1,%eax
  8033f7:	31 d2                	xor    %edx,%edx
  8033f9:	f7 f7                	div    %edi
  8033fb:	89 c5                	mov    %eax,%ebp
  8033fd:	89 f0                	mov    %esi,%eax
  8033ff:	31 d2                	xor    %edx,%edx
  803401:	f7 f5                	div    %ebp
  803403:	89 c8                	mov    %ecx,%eax
  803405:	f7 f5                	div    %ebp
  803407:	89 d0                	mov    %edx,%eax
  803409:	e9 44 ff ff ff       	jmp    803352 <__umoddi3+0x3e>
  80340e:	66 90                	xchg   %ax,%ax
  803410:	89 c8                	mov    %ecx,%eax
  803412:	89 f2                	mov    %esi,%edx
  803414:	83 c4 1c             	add    $0x1c,%esp
  803417:	5b                   	pop    %ebx
  803418:	5e                   	pop    %esi
  803419:	5f                   	pop    %edi
  80341a:	5d                   	pop    %ebp
  80341b:	c3                   	ret    
  80341c:	3b 04 24             	cmp    (%esp),%eax
  80341f:	72 06                	jb     803427 <__umoddi3+0x113>
  803421:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803425:	77 0f                	ja     803436 <__umoddi3+0x122>
  803427:	89 f2                	mov    %esi,%edx
  803429:	29 f9                	sub    %edi,%ecx
  80342b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80342f:	89 14 24             	mov    %edx,(%esp)
  803432:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803436:	8b 44 24 04          	mov    0x4(%esp),%eax
  80343a:	8b 14 24             	mov    (%esp),%edx
  80343d:	83 c4 1c             	add    $0x1c,%esp
  803440:	5b                   	pop    %ebx
  803441:	5e                   	pop    %esi
  803442:	5f                   	pop    %edi
  803443:	5d                   	pop    %ebp
  803444:	c3                   	ret    
  803445:	8d 76 00             	lea    0x0(%esi),%esi
  803448:	2b 04 24             	sub    (%esp),%eax
  80344b:	19 fa                	sbb    %edi,%edx
  80344d:	89 d1                	mov    %edx,%ecx
  80344f:	89 c6                	mov    %eax,%esi
  803451:	e9 71 ff ff ff       	jmp    8033c7 <__umoddi3+0xb3>
  803456:	66 90                	xchg   %ax,%ax
  803458:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80345c:	72 ea                	jb     803448 <__umoddi3+0x134>
  80345e:	89 d9                	mov    %ebx,%ecx
  803460:	e9 62 ff ff ff       	jmp    8033c7 <__umoddi3+0xb3>
